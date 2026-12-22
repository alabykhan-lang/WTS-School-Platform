/**
 * Isolation tests for the personalised staff assistant.
 * Run: bun test tests/staff-assistant-isolation.test.ts
 * Covers: teacher denied another class's Teaching Compass subject, bursar
 * denied the other site's finance, config-off denial, anonymous 401 gate,
 * writes off by default, and no generic registry/results/attendance tools.
 */
import { describe, expect, test } from "bun:test";
import {
  allowedToolNames, compassSubjectAllowed, financeSummary, policyGate,
  resolvePolicy, sessionGate, type StaffContext,
} from "../app/api/staff-assistant/_core";

const teacher: StaffContext = {
  ok: true,
  person: { full_name: "Teacher One", designation: "Class Teacher" },
  is_management: false,
  roles: ["class_teacher"],
  policy: { enabled: true, reads_enabled: true, writes_enabled: false, daily_cap: 30 },
  allocations: { classes: [{ class_key: "primary4" }], subjects: [], portfolios: [] },
  finance: { role: "none", site: null },
};

const bursar: StaffContext = {
  ...teacher,
  person: { full_name: "Bursar One", designation: "Bursar" },
  roles: [],
  finance: { role: "temporary_bursar", site: "Temporary Site" },
};

describe("anonymous", () => {
  test("no session is 401 before any tool or model call", () => {
    expect(sessionGate(null)).toEqual({ ok: false, status: 401, code: "STAFF_SESSION_REQUIRED" });
    expect(sessionGate({ id: "x", secret: "y" })).toEqual({ ok: true });
  });
});

describe("teacher isolation", () => {
  const ownState = {
    ok: true,
    classes: [{ class_key: "primary4", subjects: [{ id: 41 }, { id: 42 }] }],
  };
  test("own allocated subject is allowed", () => {
    expect(compassSubjectAllowed(ownState, 41)).toBe(true);
  });
  test("another class's subject is denied", () => {
    // Subject 99 belongs to a class the server-scoped state never returned.
    expect(compassSubjectAllowed(ownState, 99)).toBe(false);
    expect(compassSubjectAllowed({ ok: false }, 41)).toBe(false);
    expect(compassSubjectAllowed(null, 41)).toBe(false);
  });
  test("teacher gets only narrow read tools, no generic tools, no finance", () => {
    const tools = allowedToolNames(teacher);
    expect(tools).toEqual([
      "my_profile", "my_allocations", "my_teaching_compass", "my_notices", "my_scores_summary",
    ]);
    for (const banned of ["registry_request", "results_request", "attendance_request", "notification_request", "my_finance_summary", "compass_set_progress"]) {
      expect(tools).not.toContain(banned);
    }
  });
});

describe("bursar isolation", () => {
  const stateFor = (site: string) => ({
    ok: true,
    actor: { site, role: "temporary_bursar" },
    currentPeriodId: 3,
    periods: [{ id: 3, session: "2026/2027", term: "2nd Term" }],
    pupils: [{ id: "a" }, { id: "b" }],
    payments: [{ periodId: 3, amount: 5000 }, { periodId: 2, amount: 999 }],
    moneyOut: [{ periodId: 3, amount: 1200 }],
    reversals: [{ periodId: 3, amount: 500 }],
  });
  test("own site summary aggregates totals only", () => {
    const summary = financeSummary(stateFor("Temporary Site"), "Temporary Site");
    expect(summary).toMatchObject({
      ok: true, site: "Temporary Site", pupils: 2,
      payments_total: 5000, payments_count: 1, money_out_total: 1200, reversals_total: 500,
    });
  });
  test("other site is denied even if state somehow contains it", () => {
    expect(financeSummary(stateFor("Permanent Site"), "Temporary Site"))
      .toEqual({ ok: false, code: "FINANCE_SITE_DENIED" });
    expect(financeSummary(stateFor("Temporary Site"), null).ok).toBe(false);
  });
  test("bursar tool list adds finance summary only", () => {
    expect(allowedToolNames(bursar)).toContain("my_finance_summary");
  });
});

describe("management configuration", () => {
  test("config off denies the turn and removes every tool", () => {
    const off: StaffContext = { ...teacher, policy: { enabled: false, reads_enabled: true, writes_enabled: false, daily_cap: 30 } };
    expect(policyGate(resolvePolicy(off), false)).toEqual({ ok: false, status: 403, code: "STAFF_ASSISTANT_DISABLED" });
    expect(allowedToolNames(off)).toEqual([]);
  });
  test("reads off denies; writes default off, on only when management enables", () => {
    const readsOff: StaffContext = { ...teacher, policy: { enabled: true, reads_enabled: false, writes_enabled: true, daily_cap: 30 } };
    expect(policyGate(resolvePolicy(readsOff), false).ok).toBe(false);
    expect(allowedToolNames(teacher)).not.toContain("compass_set_progress");
    const writesOn: StaffContext = { ...teacher, policy: { enabled: true, reads_enabled: true, writes_enabled: true, daily_cap: 30 } };
    expect(allowedToolNames(writesOn)).toContain("compass_set_progress");
  });
  test("defaults for a new account: reads on, writes off, cap 30", () => {
    expect(resolvePolicy({ ok: true })).toEqual({
      enabled: true, reads_enabled: true, writes_enabled: false, daily_cap: 30,
    });
  });
  test("management is not restricted by staff policy", () => {
    const mgmt: StaffContext = { ...teacher, is_management: true, policy: { enabled: false, reads_enabled: false, writes_enabled: false, daily_cap: 0 } };
    expect(policyGate(resolvePolicy(mgmt), true)).toEqual({ ok: true });
    expect(allowedToolNames(mgmt)).toContain("compass_set_progress");
  });
});
