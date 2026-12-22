import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";
import { createRequire } from "node:module";
import ts from "typescript";

const require = createRequire(import.meta.url);
const Module = require("node:module");

const corePath = new URL("../../app/api/staff-assistant/_core.ts", import.meta.url).pathname;
const compiled = ts.transpileModule(readFileSync(corePath, "utf8"), {
  compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 },
}).outputText;
const loaded = new Module(corePath, require.main);
loaded.filename = corePath;
loaded.paths = Module._nodeModulePaths(new URL("../../app/api/staff-assistant", import.meta.url).pathname);
loaded._compile(compiled, corePath);
const { allowedToolNames, compassSubjectAllowed, examDraftAnswerKey, examDraftSubmittedText, financeDetail, financeSummary, systemPrompt, validateExamDraft, writeToolNames } = loaded.exports;
const evals = JSON.parse(readFileSync(new URL("./constitution-evals.json", import.meta.url), "utf8"));
const context = (options = {}) => ({
  ok: true,
  is_management: false,
  policy: { enabled: true, reads_enabled: true, writes_enabled: false, daily_cap: 30 },
  finance: { role: "none", site: null },
  allocations: { classes: [], subjects: [], portfolios: [] },
  ...options,
});

test("constitution eval file contains representative personal, permission, and failure cases", () => {
  assert.ok(evals.constitution.length >= 24);
  assert.ok(evals.constitution.some((item) => item.id === "personal-general-question"));
  assert.ok(evals.constitution.some((item) => item.id === "teacher-other-subject-refusal"));
  assert.ok(evals.constitution.some((item) => item.id === "rpc-outage"));
  assert.ok(evals.constitution.some((item) => item.id === "confirmed-compass-write"));
});

test("teacher gets parity reads through own grants, no finance or management tools, no writes by default", () => {
  const tools = allowedToolNames(context());
  for (const expected of ["my_duties", "my_exam_slots", "my_compass_pdf", "my_scores_summary", "my_notices",
    "portal_results_read", "portal_results_history", "portal_class_analysis", "portal_registry_read",
    "portal_attendance_read", "portal_notification_read", "report_card", "exam_dashboard",
    "exam_submission_detail", "exam_draft_list", "exam_draft_read"]) assert.ok(tools.includes(expected), expected);
  for (const forbidden of ["my_finance_detail", "my_finance_summary", "exam_setup", "assistant_config_read",
    "finance_admin", "assistant_config_save", "portal_results_write", "exam_draft_save",
    "finance_record_payment", "exam_manage"]) assert.ok(!tools.includes(forbidden), forbidden);
  assert.deepEqual(writeToolNames(context()), []);
});

test("bursar gets detailed and summarized finance; another site is rejected", () => {
  const tools = allowedToolNames(context({ finance: { role: "temporary_bursar", site: "Temporary Site" } }));
  assert.ok(tools.includes("my_finance_detail"));
  assert.ok(tools.includes("my_finance_summary"));
  assert.deepEqual(financeSummary({ ok: true, actor: { site: "Permanent Site" } }, "Temporary Site"), { ok: false, code: "FINANCE_SITE_DENIED" });
});

test("management has finance, exam setup/manage, config and compass tools", () => {
  const tools = allowedToolNames(context({ is_management: true }));
  for (const expected of ["my_finance_detail", "compass_set_progress", "exam_setup", "exam_manage",
    "assistant_config_read", "assistant_config_save", "finance_admin", "finance_record_payment",
    "finance_record_reversal", "portal_results_write", "exam_draft_save"]) {
    assert.ok(tools.includes(expected), expected);
  }
  assert.ok(!tools.includes("finance_record_money_out"), "proprietor records no money out");
  assert.match(systemPrompt(context()), /General and personal questions are answered naturally without school tools/);
  assert.match(systemPrompt(context()), /Only the teacher personally approves/);
});

test("write tools are withheld by default and appear only when policy enables writes", () => {
  assert.ok(!allowedToolNames(context()).includes("mark_my_notice_read"));
  const enabled = allowedToolNames(context({ policy: { enabled: true, reads_enabled: true, writes_enabled: true, daily_cap: 30 } }));
  for (const expected of ["mark_my_notice_read", "compass_set_progress", "portal_results_write",
    "portal_registry_write", "portal_attendance_write", "portal_notification_write",
    "exam_manage", "exam_draft_save"]) assert.ok(enabled.includes(expected), expected);
  assert.ok(!enabled.includes("finance_record_payment"), "teacher has no finance write");
  const bursarWrites = allowedToolNames(context({
    finance: { role: "permanent_bursar", site: "Permanent Site" },
    policy: { enabled: true, reads_enabled: true, writes_enabled: true, daily_cap: 30 },
  }));
  for (const expected of ["finance_record_payment", "finance_record_reversal", "finance_record_money_out"]) {
    assert.ok(bursarWrites.includes(expected), expected);
  }
  assert.ok(!bursarWrites.includes("finance_admin"), "bursar has no finance settings");
});

test("disabled assistant policy offers no tools", () => {
  assert.deepEqual(allowedToolNames(context({ policy: { enabled: false, reads_enabled: true } })), []);
});

test("Compass subject IDs are accepted only when returned in own scoped state", () => {
  const own = { ok: true, classes: [{ subjects: [{ id: 42 }] }] };
  assert.equal(compassSubjectAllowed(own, 42), true);
  assert.equal(compassSubjectAllowed(own, 999), false);
  assert.equal(compassSubjectAllowed(null, 42), false);
});

test("finance detail filters to a learner and refuses another bursar site", () => {
  const state = {
    ok: true, actor: { role: "temporary_bursar", site: "Temporary Site" },
    currentPeriodId: 2, periods: [{ id: 2, session: "2026/2027", term: "2nd Term" }],
    charges: [{ id: 1, name: "Tuition" }], levelCharges: [], names: {},
    pupils: [{ id: "p1", name: "Ada Pupil", className: "Primary 1", admno: "WTS/1" }],
    payments: [{ id: 9, pupilId: "p1", chargeId: 1, amount: 5000, periodId: 2, receiptNo: "R1" }],
    reversals: [], moneyOut: [{ id: 3, amount: 1000, periodId: 2 }],
    carryovers: [], graceEvents: [],
  };
  const detail = financeDetail(state, "Temporary Site", false, { search: "Ada" });
  assert.equal(detail.ok, true);
  assert.equal(detail.pupils.length, 1);
  assert.equal(detail.payments[0].amount, 5000);
  assert.equal(detail.current_period_totals.payments.total, 5000);
  assert.deepEqual(financeDetail(state, "Permanent Site", false, {}), { ok: false, code: "FINANCE_SITE_DENIED" });
});

test("exam draft validation requires mapping and answers; answer key stays out of the paper", () => {
  const bad = validateExamDraft({
    classKey: "jss1", subjectIndex: 2, category: "CA1", compassSubjectId: 42,
    title: "CA1", questions: [{ prompt: "2+2?", marks: 5, compassWeek: 3, topic: "Addition" }],
  });
  assert.equal(bad.ok, false);
  const good = validateExamDraft({
    classKey: "jss1", subjectIndex: 2, category: "CA1", compassSubjectId: 42,
    title: "JSS1 Mathematics CA1", instructions: "Answer all questions.",
    questions: [
      { prompt: "What is 2 + 2?", marks: 5, compassWeek: 3, topic: "Addition", answer: "4" },
      { prompt: "What is 3 + 3?", marks: 5, compassWeek: 3, topic: "Addition", answer: "6" },
    ],
  });
  assert.equal(good.ok, true);
  assert.equal(good.draft.totalMarks, 10);
  const paper = examDraftSubmittedText(good.draft, "JSS 1 Mathematics CA1");
  assert.match(paper, /Compass mapping/);
  assert.match(paper, /Week 3/);
  assert.doesNotMatch(paper, /Q1\. 4/);
  assert.match(examDraftAnswerKey(good.draft), /Q1\. 4/);
});
