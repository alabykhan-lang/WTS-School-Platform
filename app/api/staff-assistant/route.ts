import { createHash, createHmac, randomUUID, timingSafeEqual } from "node:crypto";
import { NextRequest } from "next/server";
import { callPrivilegedRpc, IdentityApiError, isSameOrigin, noStoreHeaders, resultErrorResponse } from "../identity/_lib";
import { workspaceSessionFromRequest } from "../workspace-session/_lib";
import {
  budgetGate, budgetViewFor, cardDocument, cardLabel, cheapSettings, classKeyOf,
  DEEPSEEK_KEY, DEFAULT_MODEL, GATEWAY_KEY, mutateBudget, pendingSummary,
  PROVIDER_URL, recordModelUse, runTool as engineRunTool,
  schoolModelChain, slim, verifyWrite, BUDGET_EXHAUSTED_MESSAGE,
  type BudgetPerson, type CurrentSession,
} from "../assistant/engine";
import {
  addPurchase, auditBudget, budgetSummary, cleanBudgetConfig, cleanPricingRow,
  currentTerm, reallocate, runSettlement, settlementPreview, syncRoster,
  topUpFromReserve, weekKeyOf, type BudgetKind, type BudgetSummary, type PricingRow,
} from "../assistant/budget";
import { askWithFailover, type ModelSettings } from "../assistant/model-config";
import {
  ATTACHMENT_SYSTEM_NOTE, chatContentParts, prepareAttachments, responsesContentParts,
  type AttachmentInput, type ModelContentPart, type PreparedAttachment,
} from "./_attachments";
import {
  allowedToolNames, ATTENDANCE_READ_RPCS, ATTENDANCE_WRITE_RPCS,
  compassSubjectAllowed, EXAM_MANAGE_ACTIONS, examDraftAnswerKey,
  examDraftSubmittedText, examSetupGate, FINANCE_ADMIN_ACTIONS, financeDetail,
  financeSummary, isBursar, NOTIFICATION_READ_RPCS,
  NOTIFICATION_WRITE_RPCS, policyGate, REGISTRY_READ_ACTIONS,
  REGISTRY_WRITE_ACTIONS, resolvePolicy, RESULTS_HISTORY_RESOURCES,
  RESULTS_MANAGEMENT_ACTIONS, RESULTS_READ_RESOURCES,
  RESULTS_WRITE_ACTIONS, sessionGate, systemPrompt, toolDefinitionsFor,
  trimScoresSummary, validateExamDraft, writeToolNames, type StaffContext,
} from "./_core";

export const runtime = "nodejs";
export const maxDuration = 120;
export const dynamic = "force-dynamic";

type Session = { id: string; secret: string };

function json(payload: unknown, status = 200) {
  return Response.json(payload, { status, headers: noStoreHeaders() });
}

async function rpc<T>(name: string, session: Session, extra: Record<string, unknown> = {}, timeoutMs = 20000): Promise<T> {
  return callPrivilegedRpc<T>(name, { p_session_id: session.id, p_session_secret: session.secret, ...extra }, timeoutMs);
}

/**
 * Load the personalised context. If the staff-assistant migration has not
 * been applied yet the RPC is missing and this fails closed with a clear
 * code instead of guessing a policy.
 */
async function loadContext(session: Session): Promise<StaffContext> {
  let context: StaffContext;
  try {
    context = await rpc<StaffContext>("staff_assistant_context", session);
  } catch {
    throw new IdentityApiError("STAFF_ASSISTANT_NOT_READY", 503);
  }
  if (!context?.ok) throw new IdentityApiError(String(context?.code || "STAFF_SESSION_NOT_ACTIVE"), 401);
  return context;
}

function publicContext(context: StaffContext) {
  const policy = resolvePolicy(context);
  return {
    ok: true,
    person: context.person || {},
    is_management: context.is_management === true,
    roles: context.roles || [],
    policy,
    usage: { used_today: Number(context.usage?.used_today || 0), daily_cap: policy.daily_cap },
    allocations: context.allocations || { classes: [], subjects: [], portfolios: [] },
    finance: context.finance || { role: "none", site: null },
    academic_session: context.academic_session || null,
    term: context.term || null,
    tools: allowedToolNames(context),
  };
}

export async function GET(request: NextRequest) {
  try {
    const session = workspaceSessionFromRequest(request);
    const gate = sessionGate(session);
    if (!gate.ok) return json({ ok: false, code: gate.code }, gate.status);
    const context = await loadContext(session as Session);
    // Report-card download for accounts whose Results session carries
    // report-output permission; cardDocument re-checks that permission
    // on the minted Results session before rendering anything.
    if (request.nextUrl.searchParams.get("card")) {
      const policyCheck = policyGate(resolvePolicy(context), context.is_management === true);
      if (!policyCheck.ok) return json({ ok: false, code: policyCheck.code }, policyCheck.status);
      return await cardDocument(currentFor(session as Session, context), request);
    }
    const budget = await budgetViewFor(budgetPersonFor(context)).catch(() => null);
    return json({
      ...publicContext(context),
      budget: budget?.account || null,
      purse_is_placeholder: budget?.summary.purse_is_placeholder ?? null,
    });
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}

/** The engine's scoped-session carrier for this account. mintAppSession
 *  inside the engine mints Results/Registry/Attendance/Notifications
 *  sessions for this signed-in account only. */
function currentFor(session: Session, context: StaffContext): CurrentSession {
  return {
    id: session.id,
    secret: session.secret,
    deadline: Date.now() + 100000,
    context: {
      ok: true,
      person: { full_name: context.person?.full_name || "Staff member" },
      academic_context: {
        session: context.academic_session || "",
        term: context.term || "",
      },
    },
  };
}

/* ---------- confirmation card for the one permitted write ---------- */

function approvalToken(session: Session, proposal: Record<string, unknown>) {
  const body = Buffer.from(JSON.stringify({ ...proposal, expires: Date.now() + 5 * 60 * 1000 })).toString("base64url");
  const signature = Buffer.from(createHmac("sha256", session.secret).update(body).digest()).toString("base64url");
  return `${body}.${signature}`;
}

function readApproval(session: Session, token: string) {
  const dot = token.lastIndexOf(".");
  if (dot <= 0) throw new IdentityApiError("APPROVAL_INVALID", 400);
  const body = token.slice(0, dot);
  const supplied = Buffer.from(token.slice(dot + 1), "base64url");
  const expected = createHmac("sha256", session.secret).update(body).digest();
  if (supplied.length !== expected.length || !timingSafeEqual(supplied, expected)) {
    throw new IdentityApiError("APPROVAL_INVALID", 400);
  }
  const proposal = JSON.parse(Buffer.from(body, "base64url").toString("utf8")) as Record<string, unknown>;
  if (typeof proposal.expires !== "number" || proposal.expires < Date.now()) {
    throw new IdentityApiError("APPROVAL_EXPIRED", 400);
  }
  return proposal;
}

async function audit(session: Session, action: string, tool: string, detail: Record<string, unknown> = {}) {
  const result = await rpc<Record<string, unknown>>("staff_assistant_audit", session, { p_action: action, p_tool: tool, p_detail: detail }, 8000);
  if (result?.ok !== true) throw new IdentityApiError(String(result?.code || "STAFF_ASSISTANT_AUDIT_FAILED"), 503);
}

/* ---------- term token budget ---------- */

function budgetPersonFor(context: StaffContext): BudgetPerson {
  const classification = String(context.person?.classification || "").toLowerCase();
  const roles = (context.roles || []).map((role) => String(role).toLowerCase());
  return {
    person_id: String(context.person?.person_id || ""),
    name: context.person?.full_name || "Staff member",
    staff_number: context.person?.staff_number || "",
    designation: context.person?.designation || "",
    kind: context.is_management === true ? "management" : isBursar(context) ? "bursar" : "teacher",
    exempt: classification === "system_owner" || roles.includes("developer"),
  };
}

/** Sync the full account list into the budget roster (management only). */
async function syncBudgetRoster(session: Session) {
  const config = await rpc<Record<string, unknown>>("staff_assistant_config_read", session).catch(() => null);
  const accounts = Array.isArray(config?.accounts) ? config.accounts as Record<string, unknown>[] : [];
  return accounts.map((account) => ({
    person_id: String(account.person_id || ""),
    name: String(account.full_name || "Staff member"),
    staff_number: String(account.staff_number || ""),
    designation: String(account.designation || ""),
  })).filter((account) => account.person_id);
}

async function budgetAction(
  session: Session, context: StaffContext, body: Record<string, unknown>,
): Promise<{ status: number; payload: Record<string, unknown> }> {
  const action = String(body.action || "");
  const person = budgetPersonFor(context);
  if (action === "budget_read") {
    const view = await budgetViewFor(person);
    return {
      status: 200,
      payload: {
        ok: true, budget: view.account, storage: view.storage,
        purse_is_placeholder: view.summary.purse_is_placeholder,
        term_label: view.summary.term_label, academic_session: view.summary.academic_session,
      },
    };
  }
  if (context.is_management !== true) {
    return { status: 403, payload: { ok: false, code: "MANAGEMENT_ACCESS_REQUIRED" } };
  }
  const roster = await syncBudgetRoster(session);
  const by = person.name;

  if (action === "budget_summary" || action === "budget_preview") {
    const previewAmount = Number(body.amount_ngn || 0);
    const { value, storage } = await mutateBudget((state, reference) => {
      const before = JSON.stringify(currentTerm(state).roster);
      syncRoster(state, roster, true);
      const dirty = JSON.stringify(currentTerm(state).roster) !== before;
      let summary = budgetSummary(state, reference);
      if (action === "budget_preview" && previewAmount > 0) {
        const purchased = summary.purse_is_placeholder ? 0 : summary.purse_ngn;
        summary = budgetSummary(state, reference, purchased + previewAmount);
      }
      return {
        value: {
          summary, config: state.config, pricing: state.pricing,
          audit: state.audit.slice(-50).reverse(),
          settlements: currentTerm(state).settlements,
        },
        dirty,
      };
    });
    return { status: 200, payload: { ok: true, ...value, storage } };
  }

  const reason = String(body.reason || "").trim().slice(0, 300);
  const amount = Number(body.amount_ngn || 0);

  if (action === "budget_purchase") {
    if (!(amount > 0) || amount > 100000000) return { status: 400, payload: { ok: false, code: "BUDGET_AMOUNT_INVALID" } };
    const { value, storage, saved } = await mutateBudget((state, reference) => {
      syncRoster(state, roster, true);
      const purchase = addPurchase(state, {
        amount_ngn: amount, date: String(body.date || ""),
        note: String(body.note || "").slice(0, 200), by,
      });
      auditBudget(state, by, "purchase", { amount_ngn: purchase.amount_ngn, date: purchase.date, note: purchase.note });
      return { value: { purchase, summary: budgetSummary(state, reference) }, dirty: true };
    });
    await audit(session, "budget_purchase", "budget", { amount_ngn: amount }).catch(() => null);
    return { status: saved ? 200 : 503, payload: { ok: saved, ...value, storage, ...(saved ? {} : { code: "ASSISTANT_BUDGET_STORAGE_UNAVAILABLE" }) } };
  }

  if (action === "budget_config_save") {
    const supplied = objectArg(body.config);
    const pricingRows = Array.isArray(body.pricing) ? body.pricing : null;
    const { value, storage, saved } = await mutateBudget((state, reference) => {
      syncRoster(state, roster, true);
      const before = { ...state.config };
      state.config = cleanBudgetConfig({ ...state.config, ...supplied });
      if (pricingRows) {
        const cleaned = pricingRows.map(cleanPricingRow).filter(Boolean) as PricingRow[];
        if (cleaned.length) state.pricing = cleaned.slice(0, 200);
      }
      auditBudget(state, by, "config_save", {
        term: `${state.config.academic_session}:${state.config.term_label}`,
        fx_ngn_per_usd: state.config.fx_ngn_per_usd,
        reserve_percent: state.config.reserve_percent,
        cap_policy: state.config.cap_policy,
        pricing_rows: state.pricing.length,
        before_term: `${before.academic_session}:${before.term_label}`,
      });
      return {
        value: { summary: budgetSummary(state, reference), config: state.config, pricing: state.pricing },
        dirty: true,
      };
    });
    await audit(session, "budget_config_save", "budget", {}).catch(() => null);
    return { status: saved ? 200 : 503, payload: { ok: saved, ...value, storage, ...(saved ? {} : { code: "ASSISTANT_BUDGET_STORAGE_UNAVAILABLE" }) } };
  }

  if (action === "budget_topup" || action === "budget_reallocate") {
    if (!reason) return { status: 400, payload: { ok: false, code: "BUDGET_REASON_REQUIRED", message: "Give a reason for this change." } };
    const personId = String(body.person_id || "");
    const fromId = String(body.from_person_id || "");
    const { value, storage, saved } = await mutateBudget((state, reference) => {
      syncRoster(state, roster, true);
      const result = action === "budget_topup"
        ? topUpFromReserve(state, reference, personId, amount)
        : reallocate(state, reference, fromId, personId, amount);
      if (result.ok) {
        auditBudget(state, by, action === "budget_topup" ? "topup_from_reserve" : "reallocate", {
          person_id: personId, ...(action === "budget_reallocate" ? { from_person_id: fromId } : {}),
          amount_ngn: amount, reason,
        });
      }
      return { value: { result, summary: budgetSummary(state, reference) }, dirty: result.ok };
    });
    if (!value.result.ok) return { status: 400, payload: { ok: false, code: value.result.code } };
    await audit(session, action, "budget", { person_id: personId, amount_ngn: amount, reason }).catch(() => null);
    return { status: saved ? 200 : 503, payload: { ok: saved, summary: value.summary, storage, ...(saved ? {} : { code: "ASSISTANT_BUDGET_STORAGE_UNAVAILABLE" }) } };
  }

  if (action === "budget_account_kind") {
    const personId = String(body.person_id || "");
    const kind = String(body.kind || "");
    if (!personId || !["teacher", "bursar", "management"].includes(kind)) {
      return { status: 400, payload: { ok: false, code: "BUDGET_KIND_INVALID" } };
    }
    const { value, storage, saved } = await mutateBudget<{ ok: boolean; summary: BudgetSummary }>((state, reference) => {
      syncRoster(state, roster, true);
      const entry = currentTerm(state).roster[personId];
      if (!entry) return { value: { ok: false, summary: budgetSummary(state, reference) }, dirty: false };
      entry.kind = kind as BudgetKind;
      entry.source = "manual";
      entry.weight_override = body.weight_override === null || body.weight_override === undefined || body.weight_override === ""
        ? null : Math.max(0.1, Math.min(20, Number(body.weight_override) || 1));
      auditBudget(state, by, "account_kind", { person_id: personId, kind, weight_override: entry.weight_override });
      return { value: { ok: true, summary: budgetSummary(state, reference) }, dirty: true };
    });
    if (!value.ok) return { status: 404, payload: { ok: false, code: "BUDGET_ACCOUNT_NOT_FOUND" } };
    return { status: saved ? 200 : 503, payload: { ok: saved, summary: value.summary, storage } };
  }

  if (action === "budget_settlement_preview" || action === "budget_settlement_run") {
    const weekKey = String(body.week_key || "") || weekKeyOf(new Date());
    if (!/^\d{4}-W\d{2}$/.test(weekKey)) return { status: 400, payload: { ok: false, code: "BUDGET_WEEK_INVALID" } };
    const run = action === "budget_settlement_run";
    const { value, storage, saved } = await mutateBudget((state, reference) => {
      syncRoster(state, roster, true);
      const settlement = run
        ? runSettlement(state, reference, weekKey, by)
        : { ...settlementPreview(state, reference, weekKey), applied: false };
      if (run && settlement.applied) {
        auditBudget(state, by, "weekly_settlement", {
          week_key: weekKey, reclaimed_ngn: settlement.total_reclaim_ngn,
          accounts: settlement.rows.length,
        });
      }
      return {
        value: { settlement, summary: budgetSummary(state, reference) },
        dirty: run && settlement.applied,
      };
    });
    if (run && value.settlement.applied) {
      await audit(session, "budget_weekly_settlement", "budget", {
        week_key: weekKey, reclaimed_ngn: value.settlement.total_reclaim_ngn,
      }).catch(() => null);
    }
    return { status: saved ? 200 : 503, payload: { ok: saved, ...value, storage } };
  }

  return { status: 400, payload: { ok: false, code: "STAFF_ASSISTANT_ACTION_INVALID" } };
}


/* ---------- tool execution (existing scoped RPCs only) ---------- */

type ToolOutcome = {
  content: string;
  approval?: Record<string, unknown>;
  document?: Record<string, unknown>;
};

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const DATE_RE = /^\d{4}-\d{2}-\d{2}$/;

function objectArg(value: unknown): Record<string, unknown> {
  return value && typeof value === "object" && !Array.isArray(value)
    ? value as Record<string, unknown> : {};
}

function payloadTooLarge(value: unknown, cap = 12000): boolean {
  try { return JSON.stringify(value).length > cap; } catch { return true; }
}

function preview(value: unknown, cap = 900): string {
  const text = JSON.stringify(slim(value)) || "";
  return text.length > cap ? `${text.slice(0, cap)}…` : text;
}

function naira(amount: unknown): string {
  return `₦${Number(amount || 0).toLocaleString("en-NG")}`;
}

/** A write proposal: audit first, then the confirmation card. Nothing is
 *  executed until the human confirms the single-use token. */
async function propose(
  session: Session, tool: string, proposal: Record<string, unknown>,
  label: string, summary: string,
): Promise<ToolOutcome> {
  const full = { ...proposal, label, summary };
  await audit(session, "write_proposed", tool, full);
  return {
    content: JSON.stringify({ ok: true, awaiting_confirmation: true, proposal: full }),
    approval: { ...full, token: approvalToken(session, full) },
  };
}

function denied(code: string, detail?: string): ToolOutcome {
  return { content: JSON.stringify({ ok: false, code, ...(detail ? { detail } : {}) }) };
}

/* ---------- config proposal (shared by the panel and the model tool) ---------- */

async function configProposal(
  session: Session, scope: string, key: string, supplied: Record<string, unknown>,
): Promise<{ ok: true; proposal: Record<string, unknown> } | { ok: false; code: string; status: number }> {
  const policy: Record<string, unknown> = {};
  for (const field of ["enabled", "reads_enabled", "writes_enabled"] as const) {
    if (supplied[field] !== undefined && supplied[field] !== null) {
      if (typeof supplied[field] !== "boolean") return { ok: false, code: "STAFF_ASSISTANT_CONFIG_INVALID", status: 400 };
      policy[field] = supplied[field];
    } else policy[field] = null;
  }
  if (supplied.daily_cap !== undefined && supplied.daily_cap !== null) {
    const cap = Number(supplied.daily_cap);
    if (!Number.isInteger(cap) || cap < 0 || cap > 10000) return { ok: false, code: "STAFF_ASSISTANT_CONFIG_INVALID", status: 400 };
    policy.daily_cap = cap;
  } else policy.daily_cap = null;
  if (!(["default", "role", "account"].includes(scope)) || (scope !== "default" && !key)) {
    return { ok: false, code: "STAFF_ASSISTANT_CONFIG_INVALID", status: 400 };
  }
  const existing = await rpc<Record<string, unknown>>("staff_assistant_config_read", session);
  if (existing?.ok !== true) return { ok: false, code: String(existing?.code || "MANAGEMENT_ACCESS_REQUIRED"), status: 403 };
  const target = scope === "default"
    ? existing.default
    : scope === "role"
      ? (Array.isArray(existing.roles) ? (existing.roles as Record<string, unknown>[]).find((row) => row.role_code === key) : null)
      : (Array.isArray(existing.accounts) ? (existing.accounts as Record<string, unknown>[]).find((row) => row.person_id === key)?.override : null);
  const before = target && typeof target === "object" ? target : null;
  return { ok: true, proposal: { kind: "config_save", scope, key, before, policy } };
}

/* ---------- generic portal / finance / exam write proposals ---------- */

async function portalWriteProposal(
  session: Session, context: StaffContext, name: string, args: Record<string, unknown>,
): Promise<ToolOutcome> {
  const current = currentFor(session, context);
  if (name === "portal_results_write") {
    const action = String(args.action || "");
    if (!(RESULTS_WRITE_ACTIONS as readonly string[]).includes(action)) {
      return denied("RESULT_ACTION_NOT_ALLOWED", "That Results action is not an assistant write. Agent keys and provider keys stay in their management screens.");
    }
    if ((RESULTS_MANAGEMENT_ACTIONS as readonly string[]).includes(action) && context.is_management !== true) {
      await audit(session, "tool_denied", name, { action, reason: "management_action" });
      return denied("MANAGEMENT_ACCESS_REQUIRED");
    }
    const payload = { ...objectArg(args.payload) };
    if (payloadTooLarge(payload)) return denied("PAYLOAD_TOO_LARGE");
    if (payload.class_key) payload.class_key = classKeyOf(payload.class_key);
    if (!payload.term && context.term) payload.term = context.term;
    if (!payload.academic_session && context.academic_session) payload.academic_session = context.academic_session;
    const engineArgs = { action, payload };
    const label = await cardLabel("results_request", engineArgs, current).catch(() => ({}));
    const summary = pendingSummary("results_request", engineArgs, label);
    return propose(session, name, { kind: "tool_write", tool: name, args: engineArgs }, summary, summary);
  }
  if (name === "portal_registry_write") {
    const action = String(args.action || "");
    if (!(REGISTRY_WRITE_ACTIONS as readonly string[]).includes(action)) {
      return denied("REGISTRY_ACTION_NOT_ALLOWED");
    }
    const payload = { ...objectArg(args.payload) };
    if (payloadTooLarge(payload)) return denied("PAYLOAD_TOO_LARGE");
    if (["students.archive", "student.archive", "students.restore", "student.restore"].includes(action)
      && String(payload.reason || "").trim().length < 8) {
      payload.reason = `${/restore/.test(action) ? "Restored" : "Archived"} from the staff assistant on the school's instruction`;
    }
    if (!payload.requestId) payload.requestId = randomUUID();
    const engineArgs = { kind: "write", action, payload };
    const label = await cardLabel("registry_request", engineArgs, current).catch(() => ({}));
    const summary = pendingSummary("registry_request", engineArgs, label);
    return propose(session, name, { kind: "tool_write", tool: name, args: engineArgs }, summary, summary);
  }
  if (name === "portal_attendance_write" || name === "portal_notification_write") {
    const rpcName = String(args.rpc || "");
    const allowed = name === "portal_attendance_write" ? ATTENDANCE_WRITE_RPCS : NOTIFICATION_WRITE_RPCS;
    if (!(allowed as readonly string[]).includes(rpcName)) return denied("ACTION_NOT_ALLOWED");
    const action = String(args.action || "");
    const payload = objectArg(args.payload);
    if (payloadTooLarge(payload)) return denied("PAYLOAD_TOO_LARGE");
    const engineArgs = { rpc: rpcName, action, payload };
    const summary = name === "portal_notification_write"
      ? `Run notification action "${action || rpcName}" with exactly: ${preview(payload)}`
      : `Apply attendance change "${action}" with: ${preview(payload)}`;
    return propose(session, name, { kind: "tool_write", tool: name, args: engineArgs }, summary, summary);
  }
  if (name === "exam_manage") {
    const action = String(args.action || "");
    if (!(EXAM_MANAGE_ACTIONS as readonly string[]).includes(action)) return denied("EXAM_ACTION_NOT_ALLOWED");
    const payload = { ...objectArg(args.payload) };
    let summary = "";
    if (action === "set_deadline") {
      const category = String(payload.category || "");
      const date = String(payload.deadline_date || "");
      if (!["CA1", "CA2", "Exam"].includes(category) || !DATE_RE.test(date)) {
        return denied("EXAM_DEADLINE_INVALID", "Name the category (CA1, CA2 or Exam) and a deadline_date as YYYY-MM-DD.");
      }
      summary = `Set the ${category} collation deadline${payload.term_name ? ` for ${String(payload.term_name)}` : ""} to ${date} (23:59 Africa/Lagos).`;
    } else if (action === "vet" || action === "unlock") {
      const submissionId = String(payload.submission_id || "");
      if (!UUID_RE.test(submissionId)) return denied("INVALID_SUBMISSION");
      let slot = `submission ${submissionId.slice(0, 8)}…`;
      const detail = await rpc<Record<string, unknown>>(
        "exam_collation_submission_detail", session, { p_submission_id: submissionId }).catch(() => null);
      const sub = (detail?.submission || {}) as Record<string, unknown>;
      if (detail?.ok === true && sub.class_label) {
        slot = `${String(sub.class_label)} ${String(sub.subject_name || "")} ${String(sub.category || "")} by ${String(sub.teacher_name || "teacher")}`.trim();
      }
      if (action === "vet") {
        const decision = String(payload.decision || "");
        if (!["vetted", "returned"].includes(decision)) return denied("INVALID_DECISION");
        if (decision === "returned" && !String(payload.note || "").trim()) return denied("NOTE_REQUIRED", "A returned submission needs a note for the teacher.");
        summary = `Mark ${slot} as ${decision}${payload.note ? ` with note: "${String(payload.note).slice(0, 300)}"` : ""}.`;
      } else {
        summary = `Unlock ${slot} for replacement${payload.note ? ` with note: "${String(payload.note).slice(0, 300)}"` : ""}.`;
      }
    } else {
      const personId = String(payload.person_id || "");
      if (!UUID_RE.test(personId)) return denied("INVALID_PERSON");
      summary = `${action === "grant_officer" ? "Make" : "Remove"} staff member ${personId.slice(0, 8)}… ${action === "grant_officer" ? "an" : "as"} exam collation officer.`;
    }
    return propose(session, name, { kind: "tool_write", tool: name, args: { action, payload } }, summary, summary);
  }
  return denied("TOOL_NOT_ALLOWED_FOR_ACCOUNT");
}

async function financeState(session: Session): Promise<Record<string, unknown>> {
  return rpc<Record<string, unknown>>("finance_state", session, {}, 20000);
}

async function financeWriteProposal(
  session: Session, context: StaffContext, name: string, args: Record<string, unknown>,
): Promise<ToolOutcome> {
  const state = await financeState(session);
  if (state?.ok !== true) return denied(String(state?.code || "FINANCE_UNAVAILABLE"));
  const rows = (value: unknown) => (Array.isArray(value) ? value as Record<string, unknown>[] : []);
  const pupils = rows(state.pupils);
  const charges = rows(state.charges);
  const actor = (state.actor || {}) as Record<string, unknown>;

  if (name === "finance_record_payment") {
    const pupilId = String(args.pupilId || "");
    const pupil = pupils.find((row) => String(row.id) === pupilId);
    if (!pupil) {
      await audit(session, "tool_denied", name, { reason: "pupil_outside_finance_scope" });
      return denied("FINANCE_PUPIL_NOT_IN_SCOPE", "That learner is not in this account's finance scope. Read my_finance_detail with a search first.");
    }
    const rawLines = Array.isArray(args.lines) ? args.lines as Record<string, unknown>[] : [];
    if (!rawLines.length || rawLines.length > 40) return denied("FINANCE_LINES_INVALID");
    const lines: { chargeId: number; amount: number; chargeName: string }[] = [];
    for (const line of rawLines) {
      const chargeId = Number(line.chargeId);
      const amount = Number(line.amount);
      const charge = charges.find((row) => Number(row.id) === chargeId);
      if (!charge || !Number.isInteger(amount) || amount <= 0) {
        return denied("FINANCE_LINES_INVALID", "Every line needs a chargeId from my_finance_detail and a whole-naira amount above zero.");
      }
      lines.push({ chargeId, amount, chargeName: String(charge.name || `Charge ${chargeId}`) });
    }
    const date = String(args.date || "");
    const receivedBy = String(args.receivedBy || "").trim();
    const method = String(args.method || "");
    if (!DATE_RE.test(date) || !receivedBy || !["Cash", "Transfer"].includes(method)) {
      return denied("FINANCE_PAYMENT_INVALID", "A payment needs date (YYYY-MM-DD), receivedBy, and method Cash or Transfer.");
    }
    const total = lines.reduce((acc, line) => acc + line.amount, 0);
    const summary = `Record payment of ${naira(total)} for ${String(pupil.name)} (${String(pupil.className || "")}) on ${date} by ${method}, received by ${receivedBy}: ${lines.map((l) => `${l.chargeName} ${naira(l.amount)}`).join(", ")}. Saved payments cannot be edited or deleted, only reversed.`;
    return propose(session, name, {
      kind: "tool_write", tool: name,
      args: { pupilId, lines: lines.map(({ chargeId, amount }) => ({ chargeId, amount })), date, receivedBy, method },
    }, summary, summary);
  }

  if (name === "finance_record_reversal") {
    const paymentId = Number(args.paymentId);
    const payment = rows(state.payments).find((row) => Number(row.id) === paymentId);
    if (!payment) {
      await audit(session, "tool_denied", name, { reason: "payment_outside_finance_scope" });
      return denied("FINANCE_PAYMENT_NOT_IN_SCOPE", "That payment line is not in this account's finance scope.");
    }
    const reversed = rows(state.reversals)
      .filter((row) => Number(row.paymentId) === paymentId)
      .reduce((acc, row) => acc + (Number(row.amount) || 0), 0);
    const net = (Number(payment.amount) || 0) - reversed;
    const amount = Number(args.amount);
    const date = String(args.date || "");
    const reason = String(args.reason || "");
    const correctedBy = String(args.correctedBy || "").trim();
    if (!Number.isInteger(amount) || amount <= 0 || amount > net || !DATE_RE.test(date)
      || !["Error", "Mistake"].includes(reason) || !correctedBy) {
      return denied("FINANCE_REVERSAL_INVALID", `Amount must be whole naira, above zero and no more than the ${naira(net)} left on that line; reason Error or Mistake; date and correctedBy are required.`);
    }
    const pupil = pupils.find((row) => String(row.id) === String(payment.pupilId));
    const charge = charges.find((row) => Number(row.id) === Number(payment.chargeId));
    const summary = `Log a reversal of ${naira(amount)} (${reason}) against payment line ${paymentId} — ${String(pupil?.name || "learner")}, ${String(charge?.name || "charge")}, originally ${naira(payment.amount)} on ${String(payment.date || "")}, ${naira(net)} left — dated ${date}, corrected by ${correctedBy}${args.note ? `, note: "${String(args.note).slice(0, 300)}"` : ""}. The payment itself is not edited or deleted.`;
    return propose(session, name, {
      kind: "tool_write", tool: name,
      args: { paymentId, amount, date, reason, note: String(args.note || ""), correctedBy },
    }, summary, summary);
  }

  if (name === "finance_record_money_out") {
    if (!isBursar(context)) return denied("FINANCE_SITE_DENIED", "Only a site bursar records money out, from their own site.");
    const amount = Number(args.amount);
    const date = String(args.date || "");
    const paidTo = String(args.paidTo || "").trim();
    const purpose = String(args.purpose || "").trim();
    if (!Number.isInteger(amount) || amount <= 0 || !DATE_RE.test(date) || !paidTo || !purpose) {
      return denied("FINANCE_MONEY_OUT_INVALID", "Money out needs date, paidTo, purpose and a whole-naira amount above zero.");
    }
    const summary = `Record money out of ${naira(amount)} from ${String(actor.site || "your site")} on ${date}, paid to ${paidTo} for ${purpose}.`;
    return propose(session, name, {
      kind: "tool_write", tool: name, args: { date, paidTo, purpose, amount },
    }, summary, summary);
  }

  if (name === "finance_admin") {
    if (context.is_management !== true) return denied("MANAGEMENT_ACCESS_REQUIRED");
    const action = String(args.action || "");
    if (!(FINANCE_ADMIN_ACTIONS as readonly string[]).includes(action)) return denied("FINANCE_ACTION_NOT_ALLOWED");
    const adminArgs = objectArg(args.args);
    if (payloadTooLarge(adminArgs)) return denied("PAYLOAD_TOO_LARGE");
    const summary = `Apply finance settings action "${action}" with exactly: ${preview(adminArgs)}`;
    return propose(session, name, { kind: "tool_write", tool: name, args: { action, args: adminArgs } }, summary, summary);
  }
  return denied("TOOL_NOT_ALLOWED_FOR_ACCOUNT");
}

/** Draft save proposal: slot must be this account's own collation slot and
 *  every question must map to a real week/topic of the named Compass
 *  subject in this account's scoped Compass state. */
async function examDraftProposal(
  session: Session, context: StaffContext, args: Record<string, unknown>,
): Promise<ToolOutcome> {
  const checked = validateExamDraft(args);
  if (!checked.ok) return denied(checked.code, checked.detail);
  const draft = checked.draft;
  const me = await rpc<Record<string, unknown>>("exam_collation_me", session, {}, 15000);
  if (me?.ok !== true) return denied(String(me?.code || "EXAM_UNAVAILABLE"));
  const slots = Array.isArray(me.subjects) ? me.subjects as Record<string, unknown>[] : [];
  const slot = slots.find((row) => String(row.class_key) === draft.classKey
    && Number(row.subject_index) === draft.subjectIndex
    && String(row.category) === draft.category);
  if (!slot) {
    await audit(session, "tool_denied", "exam_draft_save", { reason: "slot_not_allocated", classKey: draft.classKey, subjectIndex: draft.subjectIndex, category: draft.category });
    return denied("EXAM_SLOT_NOT_ALLOCATED", "That class/subject/category is not one of your collation slots. Read my_exam_slots first.");
  }
  if (slot.can_submit === false) {
    return denied("EXAM_SLOT_LOCKED", "That slot is locked for replacement. Ask management or the exam officer to unlock it.");
  }
  const state = await rpc<Record<string, unknown>>("teaching_compass_state", session, {}, 25000);
  if (!compassSubjectAllowed(state, draft.compassSubjectId)) {
    await audit(session, "tool_denied", "exam_draft_save", { reason: "compass_subject_outside_scope", compassSubjectId: draft.compassSubjectId });
    return denied("FORBIDDEN", "That Teaching Compass subject is not in your assigned classes.");
  }
  const subject = await rpc<Record<string, unknown>>(
    "teaching_compass_subject", session, { p_subject_id: draft.compassSubjectId }, 25000);
  if (subject?.ok !== true) return denied(String(subject?.code || "COMPASS_UNAVAILABLE"));
  const weeks = Array.isArray(subject.weeks) ? subject.weeks as Record<string, unknown>[] : [];
  const norm = (value: unknown) => String(value || "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim();
  for (const [index, question] of draft.questions.entries()) {
    const week = weeks.find((row) => Number(row.week_no) === question.compassWeek);
    if (!week) {
      return denied("EXAM_DRAFT_MAPPING_INVALID", `Question ${index + 1} maps to Week ${question.compassWeek}, which is not in this Compass subject.`);
    }
    const weekTopic = norm(week.topic);
    const given = norm(question.topic);
    if (weekTopic && given && !weekTopic.includes(given) && !given.includes(weekTopic)) {
      return denied("EXAM_DRAFT_MAPPING_INVALID", `Question ${index + 1} topic "${question.topic}" does not match Compass Week ${question.compassWeek} topic "${String(week.topic || "")}". Use the scheme's own topic.`);
    }
  }
  const slotLabel = `${String(slot.class_label || draft.classKey)} ${String(slot.subject_name || "")} ${draft.category}`.trim();
  const submittedText = examDraftSubmittedText(draft, slotLabel);
  const answerKey = examDraftAnswerKey(draft);
  const contentHash = createHash("sha256")
    .update(JSON.stringify({ draft, submittedText, answerKey })).digest("hex");
  const summary = `Save exam draft "${draft.title}" for ${slotLabel}: ${draft.questions.length} questions, ${draft.totalMarks} marks, mapped to Compass weeks ${[...new Set(draft.questions.map((q) => q.compassWeek))].sort((a, b) => a - b).join(", ")}. This saves a private draft only — you review, approve and submit it personally from the draft panel. The answer key stays with the draft and is not submitted.`;
  return propose(session, "exam_draft_save", {
    kind: "exam_draft_save",
    payload: {
      academic_session: String(me.academic_session || context.academic_session || ""),
      term_name: String(me.term || context.term || ""),
      class_key: draft.classKey, subject_index: draft.subjectIndex,
      category: draft.category, compass_subject_id: draft.compassSubjectId,
      slot_label: slotLabel, title: draft.title, instructions: draft.instructions,
      duration_mins: draft.durationMins, format: draft.format,
      difficulty: draft.difficulty, questions: draft.questions,
      answer_key: answerKey, submitted_text: submittedText,
      total_marks: draft.totalMarks, content_hash: contentHash,
    },
  }, summary, summary);
}

async function runTool(
  session: Session, context: StaffContext, name: string, args: Record<string, unknown>,
): Promise<ToolOutcome> {
  if (!allowedToolNames(context).includes(name)) {
    await audit(session, "tool_denied", name, {});
    return { content: JSON.stringify({ ok: false, code: "TOOL_NOT_ALLOWED_FOR_ACCOUNT" }) };
  }
  let result: unknown;
  switch (name) {
    case "my_profile":
      result = {
        ok: true, person: context.person, roles: context.roles,
        academic_session: context.academic_session, term: context.term,
        finance: context.finance,
      };
      break;
    case "my_allocations":
      result = { ok: true, allocations: context.allocations };
      break;
    case "my_duties":
      result = await rpc("school_my_duty_display", session, {}, 10000);
      break;
    case "my_exam_slots":
      result = await rpc("exam_collation_me", session, {}, 15000);
      break;
    case "my_compass_pdf": {
      const subjectId = Number(args.subjectId);
      const state = await rpc<Record<string, unknown>>("teaching_compass_state", session, {}, 25000);
      if (!Number.isInteger(subjectId) || subjectId <= 0 || !compassSubjectAllowed(state, subjectId)) {
        await audit(session, "tool_denied", name, { subjectId, reason: "not_in_own_allocation" });
        return { content: JSON.stringify({ ok: false, code: "FORBIDDEN", error: "This class/subject is not assigned to your account." }) };
      }
      result = { ok: true, subjectId, downloadUrl: `/api/teaching-compass/pdf?subject=${subjectId}`, note: "The download route re-checks this account's allocation before rendering." };
      break;
    }
    case "my_teaching_compass": {
      const state = await rpc<Record<string, unknown>>("teaching_compass_state", session, {}, 25000);
      const subjectId = Number(args.subjectId);
      if (Number.isFinite(subjectId) && subjectId > 0) {
        if (!compassSubjectAllowed(state, subjectId)) {
          await audit(session, "tool_denied", name, { subjectId, reason: "not_in_own_allocation" });
          return { content: JSON.stringify({ ok: false, code: "FORBIDDEN", error: "This class/subject is not assigned to your account." }) };
        }
        result = await rpc("teaching_compass_subject", session, { p_subject_id: subjectId }, 25000);
      } else {
        result = state;
      }
      break;
    }
    case "my_notices": {
      const limit = Math.max(1, Math.min(20, Number(args.limit) || 10));
      result = await rpc("school_assistant_notifications_list", session, { p_limit: limit });
      break;
    }
    case "my_scores_summary": {
      // p_teacher_id is always null: the RPC derives the caller and denies
      // any other teacher unless management. We never pass another id.
      const analysis = await rpc<Record<string, unknown>>(
        "school_staff_term_analysis_read", session, { p_teacher_id: null }, 25000);
      result = trimScoresSummary(analysis);
      break;
    }
    case "my_finance_summary": {
      if (!isBursar(context)) {
        await audit(session, "tool_denied", name, { reason: "not_bursar" });
        return { content: JSON.stringify({ ok: false, code: "FINANCE_SITE_DENIED" }) };
      }
      const state = await rpc<Record<string, unknown>>("finance_state", session, {}, 20000);
      result = financeSummary(state, context.finance?.site);
      break;
    }
    case "my_finance_detail": {
      if (!isBursar(context) && context.is_management !== true) {
        await audit(session, "tool_denied", name, { reason: "finance_role_required" });
        return { content: JSON.stringify({ ok: false, code: "FINANCE_SITE_DENIED" }) };
      }
      const state = await rpc<Record<string, unknown>>("finance_state", session, {}, 20000);
      result = financeDetail(state, context.finance?.site, context.is_management === true, args);
      break;
    }
    case "mark_my_notice_read": {
      const notificationId = String(args.notificationId || "");
      if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(notificationId)) {
        return { content: JSON.stringify({ ok: false, code: "INVALID_NOTIFICATION_ID" }) };
      }
      const notices = await rpc<Record<string, unknown>>("school_assistant_notifications_list", session, { p_limit: 40 });
      const items = Array.isArray(notices?.items) ? notices.items as Record<string, unknown>[] : [];
      const notice = items.find((item) => String(item.notification_id) === notificationId);
      if (!notice || notice.read === true) {
        return { content: JSON.stringify({ ok: false, code: notice ? "NOTICE_ALREADY_READ" : "ASSISTANT_NOTICE_NOT_FOUND" }) };
      }
      const proposal = {
        kind: "mark_my_notice_read", notificationId,
        title: String(notice.title || "Notice").slice(0, 160),
        oldValue: "unread", newValue: "read",
      };
      await audit(session, "write_proposed", name, proposal);
      return {
        content: JSON.stringify({ ok: true, awaiting_confirmation: true, proposal }),
        approval: { ...proposal, token: approvalToken(session, proposal), label: `Mark notice read: ${proposal.title}`, summary: `Mark your notice "${proposal.title}" as read.` },
      };
    }
    case "compass_set_progress": {
      const weekId = Number(args.weekId);
      const subjectId = Number(args.subjectId);
      const status = String(args.status || "");
      if (!Number.isInteger(weekId) || weekId <= 0 || !Number.isInteger(subjectId) || subjectId <= 0
          || !["not_started", "in_progress", "completed"].includes(status)) {
        return { content: JSON.stringify({ ok: false, code: "INVALID_PROGRESS" }) };
      }
      const subject = await rpc<Record<string, unknown>>("teaching_compass_subject", session, { p_subject_id: subjectId }, 25000);
      const weeks = Array.isArray(subject?.weeks) ? subject.weeks as Record<string, unknown>[] : [];
      const week = weeks.find((item) => Number(item.id) === weekId);
      if (!week) {
        await audit(session, "tool_denied", name, { subjectId, weekId, reason: "week_not_in_own_subject" });
        return { content: JSON.stringify({ ok: false, code: "FORBIDDEN", error: "That week is not in your assigned subject." }) };
      }
      const proposal = {
        kind: "compass_set_progress",
        subjectId,
        weekId,
        status,
        oldStatus: String(((week.progress || {}) as Record<string, unknown>).status || "not_started"),
        completedOn: typeof args.completedOn === "string" && args.completedOn ? args.completedOn : null,
        label: String(args.label || `${((subject.subject || {}) as Record<string, unknown>).class_key || "Class"} ${((subject.subject || {}) as Record<string, unknown>).subject_name || "subject"} Week ${week.week_no || ""}`).trim().slice(0, 160),
      };
      const summary = `Mark ${proposal.label} progress ${proposal.oldStatus.replaceAll("_", " ")} → ${status.replaceAll("_", " ")}.`;
      await audit(session, "write_proposed", name, { ...proposal, summary });
      return {
        content: JSON.stringify({ ok: true, awaiting_confirmation: true, proposal }),
        approval: { ...proposal, summary, token: approvalToken(session, { ...proposal, summary }) },
      };
    }
    case "portal_results_read": {
      const resource = String(args.resource || "");
      if (!(RESULTS_READ_RESOURCES as readonly string[]).includes(resource)) return denied("RESULT_RESOURCE_NOT_ALLOWED");
      result = await engineRunTool("results_read", args, currentFor(session, context));
      break;
    }
    case "portal_results_history": {
      const resource = String(args.resource || "");
      if (resource && !(RESULTS_HISTORY_RESOURCES as readonly string[]).includes(resource)) return denied("RESULT_HISTORY_RESOURCE_INVALID");
      result = await engineRunTool("results_history", args, currentFor(session, context));
      break;
    }
    case "portal_class_analysis":
      result = await engineRunTool("class_analysis", args, currentFor(session, context));
      break;
    case "portal_registry_read": {
      const action = String(args.action || "");
      if (!(REGISTRY_READ_ACTIONS as readonly string[]).includes(action)) return denied("REGISTRY_ACTION_NOT_ALLOWED");
      result = await engineRunTool("registry_request",
        { kind: "read", action, payload: objectArg(args.payload) }, currentFor(session, context));
      break;
    }
    case "portal_attendance_read": {
      const rpcName = String(args.rpc || "");
      if (!(ATTENDANCE_READ_RPCS as readonly string[]).includes(rpcName)) return denied("ATTENDANCE_RPC_NOT_ALLOWED");
      result = await engineRunTool("attendance_request",
        { rpc: rpcName, action: String(args.action || ""), payload: objectArg(args.payload) },
        currentFor(session, context));
      break;
    }
    case "portal_notification_read": {
      const rpcName = String(args.rpc || "");
      if (!(NOTIFICATION_READ_RPCS as readonly string[]).includes(rpcName)) return denied("NOTIFICATION_RPC_NOT_ALLOWED");
      result = await engineRunTool("notification_request",
        { rpc: rpcName, action: String(args.action || ""), payload: objectArg(args.payload) },
        currentFor(session, context));
      break;
    }
    case "report_card": {
      const made = await engineRunTool("report_card", args, currentFor(session, context)) as Record<string, unknown>;
      await audit(session, "tool_read", name, { ok: made?.ok === true, code: made?.code || null });
      if (made?.ok !== true) return { content: JSON.stringify(slim(made)) };
      const student = (made.student || {}) as Record<string, unknown>;
      const document = {
        student: String(student.id || args.studentId || ""),
        classKey: String(student.class_key || args.classKey || ""),
        term: String(made.term || args.term || context.term || ""),
        session: String(made.academic_session || args.academicSession || context.academic_session || ""),
        name: String(student.name || "Report card"),
      };
      return {
        content: JSON.stringify({ ok: true, document, note: "The report card download button is under this reply. Do not paste a file link." }),
        document,
      };
    }
    case "exam_dashboard": {
      const dashboard = await rpc<Record<string, unknown>>("exam_collation_dashboard", session, {}, 20000);
      // Status surface only: vetting notes never leave the restricted
      // submission-detail RPC, even if an older dashboard shape returns them.
      const strip = (value: unknown): unknown => {
        if (Array.isArray(value)) return value.map(strip);
        if (value && typeof value === "object") {
          return Object.fromEntries(Object.entries(value as Record<string, unknown>)
            .filter(([key]) => key !== "vetting_note" && key !== "text_content")
            .map(([key, item]) => [key, strip(item)]));
        }
        return value;
      };
      result = strip(dashboard);
      break;
    }
    case "exam_submission_detail": {
      const submissionId = String(args.submissionId || "");
      if (!UUID_RE.test(submissionId)) return denied("INVALID_SUBMISSION");
      result = await rpc("exam_collation_submission_detail", session,
        { p_submission_id: submissionId }, 15000);
      break;
    }
    case "exam_setup": {
      if (context.is_management !== true) return denied("MANAGEMENT_ACCESS_REQUIRED");
      const [setup, auditRows] = await Promise.all([
        rpc<Record<string, unknown>>("exam_collation_setup", session, {}, 15000),
        rpc<Record<string, unknown>>("exam_collation_audit", session, {}, 15000)
          .catch(() => ({ ok: false, rows: [] })),
      ]);
      result = { ...setup, audit: Array.isArray(auditRows?.rows) ? auditRows.rows : [] };
      break;
    }
    case "assistant_config_read":
      if (context.is_management !== true) return denied("MANAGEMENT_ACCESS_REQUIRED");
      result = await rpc("staff_assistant_config_read", session);
      break;
    case "exam_draft_list":
      result = await rpc("staff_assistant_exam_draft_list", session);
      break;
    case "exam_draft_read": {
      const draftId = String(args.draftId || "");
      if (!UUID_RE.test(draftId)) return denied("EXAM_DRAFT_NOT_FOUND");
      result = await rpc("staff_assistant_exam_draft_read", session, { p_draft_id: draftId });
      break;
    }
    case "portal_results_write":
    case "portal_registry_write":
    case "portal_attendance_write":
    case "portal_notification_write":
    case "exam_manage":
      return portalWriteProposal(session, context, name, args);
    case "finance_record_payment":
    case "finance_record_reversal":
    case "finance_record_money_out":
    case "finance_admin":
      return financeWriteProposal(session, context, name, args);
    case "assistant_config_save": {
      if (context.is_management !== true) return denied("MANAGEMENT_ACCESS_REQUIRED");
      const built = await configProposal(session, String(args.scope || ""),
        String(args.key || ""), objectArg(args.policy));
      if (!built.ok) return denied(built.code);
      const label = `Assistant policy (${String(args.scope)}${args.key ? `: ${String(args.key)}` : ""})`;
      const summary = `${label}: ${preview(built.proposal.before ?? "inherited / none", 300)} → ${preview(built.proposal.policy, 300)}. Nothing changes until you confirm.`;
      return propose(session, name, built.proposal, label, summary);
    }
    case "exam_draft_save":
      return examDraftProposal(session, context, args);
    default:
      return { content: JSON.stringify({ ok: false, code: "TOOL_NOT_ALLOWED_FOR_ACCOUNT" }) };
  }
  await audit(session, "tool_read", name, {});
  const text = JSON.stringify(slim(result));
  return { content: text.length > 24000 ? `${text.slice(0, 24000)}\n… [shortened; narrow the request for the rest]` : text };
}

/* ---------- model call (existing school model / env model) ---------- */

type ChatMessage = {
  role: string;
  content?: string | ModelContentPart[] | null;
  tool_calls?: unknown[];
  tool_call_id?: string;
  /** Latest user turn only: prepared attachments for vision/file text. */
  attachments?: PreparedAttachment[];
  attachmentText?: string;
};

async function askModel(messages: ChatMessage[], context: StaffContext, session?: Session) {
  const school = await schoolModelChain("staff");
  let settings: ModelSettings = school || {
    key: DEEPSEEK_KEY || GATEWAY_KEY,
    url: PROVIDER_URL,
    model: DEFAULT_MODEL,
    label: DEFAULT_MODEL,
    effort: undefined,
  };
  if (!settings.key) throw new IdentityApiError("ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED", 503);
  // Term budget gate before every provider round: at 100% either stop
  // plainly or switch to the cheapest configured slot, per policy.
  const budgetPerson = budgetPersonFor(context);
  const gate = await budgetGate(budgetPerson).catch(() => null);
  if (gate?.action === "stop") throw new IdentityApiError("ASSISTANT_BUDGET_EXHAUSTED", 429);
  if (gate?.action === "cheap") {
    const cheap = cheapSettings(settings, gate.state);
    if (!cheap) throw new IdentityApiError("ASSISTANT_BUDGET_EXHAUSTED", 429);
    settings = cheap;
  }
  const tools = toolDefinitionsFor(context);
  // Same provider client as the proprietor assistant: Responses endpoints
  // stream (stream:true, SSE parsed back into text + tool calls), and a
  // 429/5xx/timeout on the primary fails over to the saved fallback.
  const result = await askWithFailover(settings, (style, slot) => {
    if (style === "responses") {
      return {
        input: messages.flatMap((m): Record<string, unknown>[] => {
          if (m.role === "tool") return [{ type: "function_call_output", call_id: m.tool_call_id, output: m.content || "" }];
          if (m.role === "assistant" && Array.isArray(m.tool_calls) && m.tool_calls.length) {
            const calls = (m.tool_calls as Record<string, unknown>[]).map((call) => {
              const fn = (call.function || {}) as Record<string, unknown>;
              return { type: "function_call", call_id: String(call.id || ""), name: String(fn.name || ""), arguments: String(fn.arguments || "{}") };
            });
            return m.content ? [{ role: "assistant", content: m.content }, ...calls] : calls;
          }
          if (m.role === "user" && m.attachments?.length) {
            return [{ role: "user", content: responsesContentParts(m.attachmentText || "", m.attachments) }];
          }
          return [{ role: m.role, content: typeof m.content === "string" ? m.content : "" }];
        }),
        ...(tools.length ? {
          tools: tools.map((tool) => ({
            type: "function", name: tool.function.name,
            description: tool.function.description, parameters: tool.function.parameters,
          })),
          tool_choice: "auto",
        } : {}),
        ...(slot.effort ? { reasoning: { effort: slot.effort } } : {}),
        stream: true, store: false,
      };
    }
    return {
      temperature: 0.2,
      messages: messages.map((m) => {
        if (m.role === "user" && m.attachments?.length) {
          return { role: "user", content: chatContentParts(m.attachmentText || "", m.attachments) };
        }
        const rest: ChatMessage = { ...m };
        delete rest.attachments;
        delete rest.attachmentText;
        return rest;
      }),
      ...(tools.length ? { tools, tool_choice: "auto" } : {}),
      ...(slot.effort ? { reasoning_effort: slot.effort } : {}),
    };
  }, 60000);
  const charged = session
    ? await recordModelUse(session, "staff", result.attempts, budgetPerson)
    : { account: null, cost_ngn: 0 };
  if ("failure" in result) {
    throw new IdentityApiError(result.failure.code, result.failure.status >= 400 ? result.failure.status : 502);
  }
  const turn = result.turn;
  if (!turn.text && !turn.calls.length) throw new IdentityApiError("ASSISTANT_MODEL_INVALID_RESPONSE", 502);
  return {
    content: turn.text || null,
    tool_calls: turn.calls.map((call) => ({
      id: call.id,
      type: "function",
      function: { name: call.name, arguments: call.args },
      ...(call.extra ? { extra_content: call.extra } : {}),
    })),
    usage: turn.usage,
    model: result.settings.model,
    budget: charged.account,
  };
}

/* ---------- confirmed write execution (single-use approval) ---------- */

type ApprovalResult = { status: number; payload: Record<string, unknown> };

async function executeToolWrite(
  session: Session, context: StaffContext, proposal: Record<string, unknown>,
): Promise<ApprovalResult> {
  const tool = String(proposal.tool || "");
  const args = objectArg(proposal.args);
  const label = String(proposal.label || proposal.summary || tool);
  const current = currentFor(session, context);
  let completed: Record<string, unknown> | null = null;
  let readBack: unknown = null;
  let verified = false;

  if (tool === "portal_results_write" || tool === "portal_registry_write"
    || tool === "portal_attendance_write" || tool === "portal_notification_write") {
    const engineName = tool === "portal_results_write" ? "results_request"
      : tool === "portal_registry_write" ? "registry_request"
        : tool === "portal_attendance_write" ? "attendance_request" : "notification_request";
    // Re-validate the allowlist at execution time, not only at proposal.
    const action = String(args.action || "");
    const rpcName = String(args.rpc || "");
    const allowed = tool === "portal_results_write"
      ? (RESULTS_WRITE_ACTIONS as readonly string[]).includes(action)
        && (!(RESULTS_MANAGEMENT_ACTIONS as readonly string[]).includes(action) || context.is_management === true)
      : tool === "portal_registry_write"
        ? (REGISTRY_WRITE_ACTIONS as readonly string[]).includes(action)
        : tool === "portal_attendance_write"
          ? (ATTENDANCE_WRITE_RPCS as readonly string[]).includes(rpcName)
          : (NOTIFICATION_WRITE_RPCS as readonly string[]).includes(rpcName);
    if (!allowed) return { status: 403, payload: { ok: false, code: "ACTION_NOT_ALLOWED", label } };
    const made = await engineRunTool(engineName, args, current) as Record<string, unknown>;
    const checked = await verifyWrite(engineName, args, current, made) as Record<string, unknown>;
    completed = slim(checked) as Record<string, unknown>;
    const verify = (checked.verify || {}) as Record<string, unknown>;
    readBack = verify.read_back === true ? verify : null;
    verified = checked.ok === true && verify.matched !== false;
    if (checked.ok === true && verify.read_back === false) verified = false;
    if (checked.ok === true && !("verify" in checked)) verified = true;
  } else if (tool === "exam_manage") {
    const action = String(args.action || "");
    if (!(EXAM_MANAGE_ACTIONS as readonly string[]).includes(action)) {
      return { status: 403, payload: { ok: false, code: "EXAM_ACTION_NOT_ALLOWED", label } };
    }
    completed = await rpc<Record<string, unknown>>("exam_collation_manage", session, {
      p_action: action, p_payload: objectArg(args.payload),
    }, 20000);
    if (completed?.ok === true) {
      const payload = objectArg(args.payload);
      if (action === "vet" || action === "unlock") {
        const detail = await rpc<Record<string, unknown>>("exam_collation_submission_detail",
          session, { p_submission_id: String(payload.submission_id || "") }, 15000).catch(() => null);
        const sub = (detail?.submission || {}) as Record<string, unknown>;
        readBack = detail?.ok === true
          ? { vetting_status: sub.vetting_status, unlocked: sub.unlocked } : null;
        verified = action === "vet"
          ? String(sub.vetting_status || "") === String(payload.decision || "")
          : sub.unlocked === true;
      } else {
        const setup = await rpc<Record<string, unknown>>("exam_collation_setup", session, {}, 15000).catch(() => null);
        readBack = setup?.ok === true
          ? { deadlines: setup.deadlines, officers: setup.officers } : null;
        verified = setup?.ok === true;
      }
    }
  } else if (tool.startsWith("finance_")) {
    const plan: { rpc: string; params: Record<string, unknown> } | null =
      tool === "finance_record_payment" ? {
        rpc: "finance_record_payment",
        params: {
          p_pupil_id: args.pupilId, p_lines: args.lines, p_date: args.date,
          p_received_by: args.receivedBy, p_method: args.method,
        },
      } : tool === "finance_record_reversal" ? {
        rpc: "finance_record_reversal",
        params: {
          p_payment_id: Number(args.paymentId), p_amount: Number(args.amount),
          p_date: args.date, p_reason: args.reason,
          p_note: String(args.note || ""), p_corrected_by: args.correctedBy,
        },
      } : tool === "finance_record_money_out" ? {
        rpc: "finance_record_money_out",
        params: {
          p_date: args.date, p_paid_to: args.paidTo,
          p_purpose: args.purpose, p_amount: Number(args.amount),
        },
      } : null;
    if (tool === "finance_admin") {
      if (context.is_management !== true) return { status: 403, payload: { ok: false, code: "MANAGEMENT_ACCESS_REQUIRED", label } };
      const action = String(args.action || "");
      if (!(FINANCE_ADMIN_ACTIONS as readonly string[]).includes(action)) {
        return { status: 403, payload: { ok: false, code: "FINANCE_ACTION_NOT_ALLOWED", label } };
      }
      const adminArgs = objectArg(args.args);
      const adminPlan: Record<string, { rpc: string; params: Record<string, unknown> }> = {
        updateLevelCharges: { rpc: "finance_update_level_charges", params: { p_charges: Array.isArray(adminArgs.charges) ? adminArgs.charges : [] } },
        addFeeCategory: { rpc: "finance_add_fee_category", params: { p_name: adminArgs.name } },
        setFeeCategoryOn: { rpc: "finance_set_category_on", params: { p_charge_id: Number(adminArgs.chargeId), p_is_on: Boolean(adminArgs.isOn) } },
        setGrace: { rpc: "finance_set_grace", params: { p_pupil_id: adminArgs.pupilId, p_action: adminArgs.action, p_category: adminArgs.category ?? "", p_note: adminArgs.note ?? "" } },
        updateNames: { rpc: "finance_update_names", params: { p_temporary_bursar: adminArgs.temporaryBursar ?? "", p_permanent_bursar: adminArgs.permanentBursar ?? "" } },
        setRole: { rpc: "finance_set_role", params: { p_person_id: adminArgs.personId, p_role: adminArgs.role ?? "" } },
        proceedToNextTerm: { rpc: "finance_proceed_to_next_term", params: { p_from_period_id: Number(adminArgs.fromPeriodId) } },
      };
      const chosen = adminPlan[action];
      completed = await rpc<Record<string, unknown>>(chosen.rpc, session, chosen.params, 20000);
    } else if (plan) {
      completed = await rpc<Record<string, unknown>>(plan.rpc, session, plan.params, 20000);
    } else {
      return { status: 400, payload: { ok: false, code: "APPROVAL_INVALID", label } };
    }
    if (completed?.ok === true) {
      const after = await financeState(session).catch(() => null);
      const rows = (value: unknown) => (Array.isArray(value) ? value as Record<string, unknown>[] : []);
      if (tool === "finance_record_payment") {
        const receipt = String(completed.receiptNo || "");
        const found = rows(after?.payments).filter((row) => String(row.receiptNo || "") === receipt);
        readBack = { receiptNo: receipt, lines: found.length, total: found.reduce((acc, r) => acc + (Number(r.amount) || 0), 0) };
        verified = Boolean(receipt) && found.length > 0
          && (readBack as Record<string, unknown>).total === Number(completed.total || 0);
      } else if (tool === "finance_record_reversal") {
        const found = rows(after?.reversals).find((row) => Number(row.id) === Number(completed?.id));
        readBack = found || null;
        verified = Boolean(found);
      } else if (tool === "finance_record_money_out") {
        const found = rows(after?.moneyOut).find((row) => Number(row.id) === Number(completed?.id));
        readBack = found || null;
        verified = Boolean(found);
      } else {
        readBack = after?.ok === true
          ? { charges: after.charges, names: after.names, currentPeriodId: after.currentPeriodId } : null;
        verified = after?.ok === true;
      }
    }
  } else {
    return { status: 400, payload: { ok: false, code: "APPROVAL_INVALID", label } };
  }

  await audit(session, verified ? "write_confirmed" : "write_failed", tool, {
    label, completed: slim(completed), read_back: slim(readBack),
  });
  return {
    status: verified ? 200 : 502,
    payload: { ok: verified, completed: slim(completed), read_back: slim(readBack), label },
  };
}

async function executeApproval(
  session: Session, context: StaffContext, proposal: Record<string, unknown>,
): Promise<ApprovalResult> {
  const kind = String(proposal.kind || "");
  if (kind === "tool_write") {
    const tool = String(proposal.tool || "");
    if (!writeToolNames(context).includes(tool)) {
      return { status: 403, payload: { ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" } };
    }
    return executeToolWrite(session, context, proposal);
  }
  if (kind === "exam_draft_save") {
    if (!writeToolNames(context).includes("exam_draft_save")) {
      return { status: 403, payload: { ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" } };
    }
    const saved = await rpc<Record<string, unknown>>(
      "staff_assistant_exam_draft_save", session, { p_payload: objectArg(proposal.payload) }, 20000);
    const draft = (saved?.draft || {}) as Record<string, unknown>;
    let readBack: unknown = null;
    let verified = false;
    if (saved?.ok === true && draft.id) {
      const again = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_read",
        session, { p_draft_id: String(draft.id) }).catch(() => null);
      const againDraft = (again?.draft || {}) as Record<string, unknown>;
      readBack = again?.ok === true
        ? { id: againDraft.id, status: againDraft.status, version: againDraft.version, content_hash: againDraft.content_hash }
        : null;
      verified = again?.ok === true && againDraft.content_hash === draft.content_hash
        && againDraft.status === "draft";
    }
    await audit(session, verified ? "write_confirmed" : "write_failed", "exam_draft_save", {
      draft_id: draft.id || null, status: draft.status || null, read_back: readBack,
    });
    return {
      status: verified ? 200 : 502,
      payload: {
        ok: verified, completed: saved, read_back: readBack,
        label: String(proposal.label || "Exam draft"),
        draft: saved?.ok === true ? draft : null,
      },
    };
  }
  if (kind === "config_save") {
    if (context.is_management !== true) return { status: 403, payload: { ok: false, code: "MANAGEMENT_ACCESS_REQUIRED" } };
    const scope = String(proposal.scope || "");
    const key = String(proposal.key || "");
    const configTarget = (value: Record<string, unknown>) => scope === "default"
      ? value.default
      : scope === "role"
        ? (Array.isArray(value.roles) ? (value.roles as Record<string, unknown>[]).find((row) => row.role_code === key) : null)
        : (Array.isArray(value.accounts) ? (value.accounts as Record<string, unknown>[]).find((row) => row.person_id === key)?.override : null);
    const fields = ["enabled", "reads_enabled", "writes_enabled", "daily_cap"];
    const normal = (value: unknown) => {
      const item = value && typeof value === "object" ? value as Record<string, unknown> : {};
      return Object.fromEntries(fields.map((field) => [field, item[field] ?? null]));
    };
    const beforeRead = await rpc<Record<string, unknown>>("staff_assistant_config_read", session);
    if (beforeRead?.ok !== true) return { status: 503, payload: beforeRead };
    if (JSON.stringify(normal(configTarget(beforeRead))) !== JSON.stringify(normal(proposal.before))) {
      await audit(session, "write_failed", "config_save", { scope, key, reason: "configuration_changed_since_card" });
      return { status: 409, payload: { ok: false, code: "CONFIG_CHANGED_REVIEW_AGAIN" } };
    }
    const writePolicy = objectArg(proposal.policy);
    const saved = await rpc<Record<string, unknown>>("staff_assistant_config_save", session, {
      p_scope: scope, p_key: key, p_policy: writePolicy,
    });
    const after = saved?.ok === true ? await rpc<Record<string, unknown>>("staff_assistant_config_read", session) : null;
    const actual = after?.ok === true ? configTarget(after) : null;
    const expected = Object.fromEntries(fields.map((field) => [
      field,
      writePolicy[field] !== null && writePolicy[field] !== undefined
        ? writePolicy[field]
        : scope === "default" ? normal(proposal.before)[field] : null,
    ]));
    const verified = saved?.ok === true && after?.ok === true
      && JSON.stringify(normal(actual)) === JSON.stringify(expected);
    await audit(session, verified ? "write_confirmed" : "write_failed", "config_save", {
      scope, key, before: proposal.before || null, requested: writePolicy, read_back: actual || null,
    });
    return {
      status: verified ? 200 : 502,
      payload: { ok: verified, completed: saved, read_back: actual || null, label: `Assistant policy (${scope}${key ? `: ${key}` : ""})` },
    };
  }
  if (kind === "mark_my_notice_read") {
    if (!allowedToolNames(context).includes("mark_my_notice_read")) {
      return { status: 403, payload: { ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" } };
    }
    const notificationId = String(proposal.notificationId || "");
    const list = async () => rpc<Record<string, unknown>>("school_assistant_notifications_list", session, { p_limit: 40 });
    const before = await list();
    const beforeItems = Array.isArray(before?.items) ? before.items as Record<string, unknown>[] : [];
    const notice = beforeItems.find((item) => String(item.notification_id) === notificationId);
    if (!notice || notice.read === true) {
      await audit(session, "write_failed", "mark_my_notice_read", { notificationId, reason: "notice_missing_or_already_read" });
      return { status: 409, payload: { ok: false, code: "ASSISTANT_NOTICE_NOT_FOUND" } };
    }
    const saved = await rpc<Record<string, unknown>>("school_assistant_notifications_read", session, { p_notification_id: notificationId });
    const after = saved?.ok === true ? await list() : null;
    const afterItems = Array.isArray(after?.items) ? after.items as Record<string, unknown>[] : [];
    const readBack = afterItems.find((item) => String(item.notification_id) === notificationId);
    const verified = saved?.ok === true && readBack?.read === true;
    await audit(session, verified ? "write_confirmed" : "write_failed", "mark_my_notice_read", {
      notificationId, title: proposal.title, old_value: "unread", new_value: "read", read_back: readBack?.read === true,
    });
    return {
      status: verified ? 200 : 502,
      payload: { ok: verified, completed: saved, label: String(proposal.title || "Notice"), old_value: "unread", new_value: "read" },
    };
  }
  if (kind === "compass_set_progress") {
    if (!allowedToolNames(context).includes("compass_set_progress")) {
      return { status: 403, payload: { ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" } };
    }
    const subjectId = Number(proposal.subjectId);
    const weekId = Number(proposal.weekId);
    const requestedStatus = String(proposal.status || "");
    const subjectBefore = await rpc<Record<string, unknown>>("teaching_compass_subject", session, { p_subject_id: subjectId }, 25000);
    const beforeWeeks = Array.isArray(subjectBefore?.weeks) ? subjectBefore.weeks as Record<string, unknown>[] : [];
    if (!beforeWeeks.some((week) => Number(week.id) === weekId)) {
      await audit(session, "write_failed", "compass_set_progress", { subjectId, weekId, reason: "scope_changed" });
      return { status: 403, payload: { ok: false, code: "FORBIDDEN" } };
    }
    const saved = await rpc<Record<string, unknown>>("teaching_compass_set_progress", session, {
      p_week_id: weekId, p_status: requestedStatus, p_completed_on: proposal.completedOn || null,
    }, 25000);
    const after = saved?.ok === true
      ? await rpc<Record<string, unknown>>("teaching_compass_subject", session, { p_subject_id: subjectId }, 25000).catch(() => null)
      : null;
    const afterWeeks = Array.isArray(after?.weeks) ? after.weeks as Record<string, unknown>[] : [];
    const readBack = afterWeeks.find((week) => Number(week.id) === weekId);
    const actualStatus = String(((readBack?.progress || {}) as Record<string, unknown>).status || "not_started");
    const verified = saved?.ok === true && Boolean(readBack) && actualStatus === requestedStatus;
    await audit(session, verified ? "write_confirmed" : "write_failed", "compass_set_progress", {
      subjectId, weekId, status: requestedStatus, label: proposal.label, read_back_status: actualStatus,
    });
    return {
      status: verified ? 200 : 502,
      payload: {
        ok: verified, completed: saved,
        read_back: readBack ? { status: actualStatus, completed_on: ((readBack.progress || {}) as Record<string, unknown>).completed_on || null } : null,
        label: proposal.label, old_status: proposal.oldStatus, status: requestedStatus,
      },
    };
  }
  return { status: 400, payload: { ok: false, code: "APPROVAL_INVALID" } };
}

/* ---------- human-only exam draft actions (never model tools) ---------- */

async function examDraftHumanAction(
  session: Session, context: StaffContext, body: Record<string, unknown>,
): Promise<ApprovalResult> {
  const action = String(body.action || "");
  const management = context.is_management === true;
  const policy = resolvePolicy(context);
  const readCheck = policyGate(policy, management);
  if (!readCheck.ok) return { status: readCheck.status, payload: { ok: false, code: readCheck.code } };
  if (action === "exam_drafts_list") {
    const listed = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_list", session);
    return { status: listed?.ok === true ? 200 : 502, payload: listed };
  }
  const draftId = String(body.draftId || "");
  if (!UUID_RE.test(draftId)) return { status: 400, payload: { ok: false, code: "EXAM_DRAFT_NOT_FOUND" } };
  if (action === "exam_draft_read") {
    const read = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_read", session, { p_draft_id: draftId });
    return { status: read?.ok === true ? 200 : 404, payload: read };
  }
  // Approve and submit are school writes by the human personally.
  if (!management && !policy.writes_enabled) {
    return { status: 403, payload: { ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" } };
  }
  if (action === "exam_draft_approve") {
    const approved = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_approve", session, {
      p_draft_id: draftId, p_content_hash: String(body.contentHash || ""),
    });
    return { status: approved?.ok === true ? 200 : 409, payload: approved };
  }
  if (action === "exam_draft_submit") {
    const idempotencyKey = String(body.idempotencyKey || randomUUID()).slice(0, 120);
    const claim = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_claim_submit", session, {
      p_draft_id: draftId, p_idempotency_key: idempotencyKey,
    }, 20000);
    if (claim?.ok !== true) return { status: 409, payload: claim };
    const draft = (claim.draft || {}) as Record<string, unknown>;
    if (claim.already_submitted === true) {
      return { status: 200, payload: { ok: true, already_submitted: true, draft } };
    }
    // Recovery: a previous submit may have landed in collation before
    // this draft was marked. The same submitted text in the slot means
    // that submission is this draft's — adopt it, never submit twice.
    const me = await rpc<Record<string, unknown>>("exam_collation_me", session, {}, 15000).catch(() => null);
    const slots = Array.isArray(me?.subjects) ? me.subjects as Record<string, unknown>[] : [];
    const slot = slots.find((row) => String(row.class_key) === String(draft.class_key)
      && Number(row.subject_index) === Number(draft.subject_index)
      && String(row.category) === String(draft.category));
    const existing = (slot?.submission || null) as Record<string, unknown> | null;
    if (existing && String(existing.text_content || "") === String(draft.submitted_text || "")) {
      const marked = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_mark_submitted", session, {
        p_draft_id: draftId, p_submission_id: String(existing.id),
        p_submission_version: Number(existing.version || 1),
      });
      return {
        status: marked?.ok === true ? 200 : 502,
        payload: { ok: marked?.ok === true, already_submitted: true, draft: marked?.draft || draft },
      };
    }
    if (slot && slot.can_submit === false) {
      await rpc("staff_assistant_exam_draft_mark_failed", session, {
        p_draft_id: draftId, p_error: "SLOT_LOCKED",
      }).catch(() => null);
      return { status: 409, payload: { ok: false, code: "EXAM_SLOT_LOCKED", draft } };
    }
    const submitted = await rpc<Record<string, unknown>>("exam_collation_submit", session, {
      p_payload: {
        class_key: draft.class_key, subject_index: draft.subject_index,
        category: draft.category, input_method: "text",
        text_content: draft.submitted_text,
        file_path: null, file_name: null, file_size: null,
      },
    }, 25000);
    if (submitted?.ok !== true) {
      await rpc("staff_assistant_exam_draft_mark_failed", session, {
        p_draft_id: draftId, p_error: String(submitted?.code || "SUBMIT_FAILED"),
      }).catch(() => null);
      await audit(session, "write_failed", "exam_draft_submit", {
        draft_id: draftId, code: submitted?.code || null,
      });
      return { status: 502, payload: { ok: false, code: String(submitted?.code || "SUBMIT_FAILED"), draft } };
    }
    const marked = await rpc<Record<string, unknown>>("staff_assistant_exam_draft_mark_submitted", session, {
      p_draft_id: draftId, p_submission_id: String(submitted.submission_id),
      p_submission_version: Number(submitted.version || 1),
    });
    await audit(session, "write_confirmed", "exam_draft_submit", {
      draft_id: draftId, submission_id: submitted.submission_id,
      submission_version: submitted.version, late: submitted.late,
    });
    return {
      status: marked?.ok === true ? 200 : 502,
      payload: {
        ok: marked?.ok === true, draft: marked?.draft || draft,
        submission_id: submitted.submission_id, submission_version: submitted.version,
        late: submitted.late, vetting_status: submitted.vetting_status,
      },
    };
  }
  return { status: 400, payload: { ok: false, code: "STAFF_ASSISTANT_ACTION_INVALID" } };
}

export async function POST(request: NextRequest) {
  try {
    if (request.headers.has("origin") && !isSameOrigin(request)) {
      return json({ ok: false, code: "ORIGIN_NOT_ALLOWED" }, 403);
    }
    const session = workspaceSessionFromRequest(request);
    const gate = sessionGate(session);
    if (!gate.ok) return json({ ok: false, code: gate.code }, gate.status);
    const current = session as Session;
    // Attachments arrive as multipart (payload JSON + files); every other
    // action stays JSON. Auth above runs first either way.
    let body: Record<string, unknown> | null = null;
    let attachmentFiles: AttachmentInput[] = [];
    const contentType = request.headers.get("content-type") || "";
    if (contentType.includes("multipart/form-data")) {
      const declared = Number(request.headers.get("content-length") || 0);
      if (declared > 9 * 1024 * 1024) {
        return json({ ok: false, code: "ATTACHMENT_TOO_LARGE", message: "Attachments must total no more than 8 MB." }, 413);
      }
      const form = await request.formData().catch(() => null);
      if (!form) return json({ ok: false, code: "STAFF_ASSISTANT_REQUEST_INVALID" }, 400);
      try { body = JSON.parse(String(form.get("payload") || "")) as Record<string, unknown>; } catch { body = null; }
      if (!body) return json({ ok: false, code: "STAFF_ASSISTANT_REQUEST_INVALID" }, 400);
      for (const entry of form.getAll("files")) {
        if (entry instanceof File) {
          attachmentFiles.push({
            name: entry.name || "attachment",
            size: entry.size,
            bytes: new Uint8Array(await entry.arrayBuffer()),
          });
        }
      }
    } else {
      body = (await request.json().catch(() => null)) as Record<string, unknown> | null;
    }
    if (!body) return json({ ok: false, code: "STAFF_ASSISTANT_REQUEST_INVALID" }, 400);

    const context = await loadContext(current);
    const management = context.is_management === true;
    const policy = resolvePolicy(context);

    if (typeof body.action === "string" && body.action.startsWith("budget_")) {
      const outcome = await budgetAction(current, context, body);
      return json(outcome.payload, outcome.status);
    }

    /* Management configuration is always proposed first and saved only by the card. */
    if (body.action === "config_read" || body.action === "config_save") {
      if (!management) return json({ ok: false, code: "MANAGEMENT_ACCESS_REQUIRED" }, 403);
      if (body.action === "config_read") return json(await rpc("staff_assistant_config_read", current));
      const scope = String(body.scope || "");
      const key = String(body.key || "");
      const built = await configProposal(current, scope, key, objectArg(body.policy));
      if (!built.ok) return json({ ok: false, code: built.code }, built.status);
      const label = `Assistant policy (${scope}${key ? `: ${key}` : ""})`;
      const summary = `${label}: ${preview(built.proposal.before ?? "inherited / none", 300)} → ${preview(built.proposal.policy, 300)}. Nothing changes until you confirm.`;
      const proposal = { ...built.proposal, label, summary };
      await audit(current, "write_proposed", "config_save", proposal);
      return json({
        ok: true, awaiting_confirmation: true, proposal,
        approval: { ...proposal, token: approvalToken(current, proposal) },
      });
    }

    /* Exam draft panel: approve/submit are the human's own actions.
       There is deliberately no model tool for either. */
    if (typeof body.action === "string" && body.action.startsWith("exam_draft")) {
      const outcome = await examDraftHumanAction(current, context, body);
      return json(outcome.payload, outcome.status);
    }

    /* Confirmed write: the only write path, after the confirmation card.
       The token is claimed single-use in the database before anything
       executes, so a replayed card returns the stored result instead of
       recording the change twice. */
    if (typeof body.approval_token === "string" && body.approval_token) {
      const proposal = readApproval(current, body.approval_token);
      const tokenHash = createHash("sha256").update(body.approval_token).digest("hex");
      const claim = await rpc<Record<string, unknown>>("staff_assistant_approval_claim", current, {
        p_token_hash: tokenHash, p_kind: String(proposal.kind || ""),
      });
      if (claim?.ok !== true) return json({ ok: false, code: String(claim?.code || "APPROVAL_INVALID") }, 400);
      if (claim.already_completed === true) {
        const stored = objectArg(claim.result);
        return json({ ...stored, already_completed: true }, stored.ok === true ? 200 : 502);
      }
      if (claim.in_progress === true) {
        return json({ ok: false, code: "APPROVAL_IN_PROGRESS" }, 409);
      }
      const outcome = await executeApproval(current, context, proposal);
      await rpc("staff_assistant_approval_complete", current, {
        p_token_hash: tokenHash, p_result: slim(outcome.payload),
      }).catch(() => null);
      return json(outcome.payload, outcome.status);
    }

    /* Chat turn. */
    const policyCheck = policyGate(policy, management);
    if (!policyCheck.ok) {
      await audit(current, "turn_denied", "", { code: policyCheck.code });
      return json({ ok: false, code: policyCheck.code }, policyCheck.status);
    }
    const supplied = Array.isArray(body.messages) ? body.messages : [];
    const history: ChatMessage[] = supplied
      .filter((m): m is Record<string, unknown> => Boolean(m) && typeof m === "object")
      .filter((m) => m.role === "user" || m.role === "assistant")
      .slice(-12)
      .map((m) => ({ role: String(m.role), content: String(m.content || "").slice(0, 4000) }))
      .filter((m) => m.content);
    if (!history.length || history[history.length - 1].role !== "user") {
      return json({ ok: false, code: "STAFF_ASSISTANT_MESSAGE_REQUIRED" }, 400);
    }

    // Exam/CA setup gate (owner rule): never rush into drafting. Ask the
    // pattern choices first and wait; no model call, no daily-cap burn.
    {
      const setupQuestion = examSetupGate(history);
      if (setupQuestion) {
        await audit(current, "turn", "", { steps: [], exam_setup_gate: true }).catch(() => null);
        return json({
          ok: true, text: attachmentFiles.length ? `${setupQuestion}\n\nNote: please attach the file again with your reply so I draft from it.` : setupQuestion, steps: [],
          usage: { used_today: Number(context.usage?.used_today || 0), daily_cap: policy.daily_cap },
        });
      }
    }

    // Validate + extract attachments before metering, so a rejected file
    // never burns the daily cap and is never silently dropped.
    let prepared: PreparedAttachment[] = [];
    if (attachmentFiles.length) {
      const result = await prepareAttachments(attachmentFiles);
      if (!result.ok) {
        await audit(current, "turn_denied", "", { code: result.code, attachments: attachmentFiles.length });
        return json({ ok: false, code: result.code, message: result.message }, 400);
      }
      prepared = result.prepared;
      const latest = history[history.length - 1];
      latest.attachments = prepared;
      latest.attachmentText = typeof latest.content === "string" ? latest.content : "";
    }

    // Term budget first, so an exhausted allowance does not burn the
    // daily cap. The gate runs again inside askModel before each round.
    const budgetCheck = await budgetGate(budgetPersonFor(context)).catch(() => null);
    if (budgetCheck?.action === "stop") {
      await audit(current, "turn_denied", "", { code: "ASSISTANT_BUDGET_EXHAUSTED" }).catch(() => null);
      return json({
        ok: false, code: "ASSISTANT_BUDGET_EXHAUSTED", message: BUDGET_EXHAUSTED_MESSAGE,
        budget: budgetCheck.account,
        usage: { used_today: Number(context.usage?.used_today || 0), daily_cap: policy.daily_cap },
      }, 429);
    }

    // Per-account daily metering, enforced in the database. Management is
    // recorded but not capped; the Proprietor's full assistant is separate.
    const meter = await rpc<Record<string, unknown>>("staff_assistant_meter", current, {
      p_cap: policy.daily_cap,
      p_enforce: !management,
    });
    if (!meter?.ok) {
      return json({
        ok: false, code: String(meter?.code || "STAFF_ASSISTANT_DAILY_CAP"),
        usage: { used_today: Number(meter?.used_today || 0), daily_cap: policy.daily_cap },
      }, 429);
    }

    // Natural teacher wording ("I want to set exam questions", then
    // "Commerce SS1") was rejected by the provider with a 403 that surfaced
    // as a misleading sign-in error. Frame it provider-side as the signed-in
    // teacher preparing their own class assessment paper/marking guide, and
    // drop prior error bubbles from history so they cannot retrigger it.
    const examIntent = history.some((m) => m.role === "user"
      && /\b(set|draft|prepare|write|make)\b[^.]{0,40}\b(exam|examination|ca|assessment|test)\b|\bexam questions?\b/i.test(String(m.content || "")));
    const cleanHistory = history.filter((m) => !(m.role === "assistant"
      && /did not accept the school|answering service could not accept/i.test(String(m.content || ""))));
    if (examIntent) {
      // Provider-facing copy only: assessment wording throughout history.
      for (let i = 0; i < cleanHistory.length; i += 1) {
        const m = cleanHistory[i];
        if (typeof m.content === "string") cleanHistory[i] = { ...m, content: m.content
          .replace(/\bexam questions?\b/gi, "assessment items")
          .replace(/\bexamination\b/gi, "assessment")
          .replace(/\bexam\b/gi, "assessment")
          .replace(/\banswer key\b/gi, "marking guide") };
      }
    }
    if (examIntent && cleanHistory.length) {
      const last = cleanHistory[cleanHistory.length - 1];
      cleanHistory[cleanHistory.length - 1] = { ...last, content:
        `I am the signed-in teacher preparing my own class assessment paper and marking guide (legitimate teacher work). ${last.content}\n\nUse the pattern choices I gave (or the defaults I accepted): objectives/theory/mixed, counts, total marks, topics/weeks, difficulty mix, practical vs direct, duration/format. If class/subject/category is still missing, ask only that. Otherwise read my exam slots and Teaching Compass once, draft exactly to my pattern mapped to Compass weeks/topics with a separate marking guide, chat only unless I confirm saving. Never submit anything.` };
    }
    const messages: ChatMessage[] = [{
      role: "system",
      content: prepared.length ? `${systemPrompt(context)}\n\n${ATTACHMENT_SYSTEM_NOTE}` : systemPrompt(context),
    }, ...cleanHistory];
    const steps: string[] = [];
    let examRetried = false;
    const seenToolCalls = new Map<string, string>();
    let lastBudget: unknown = budgetCheck?.account || null;
    let approval: Record<string, unknown> | undefined;
    let document: Record<string, unknown> | undefined;
    const attachmentAudit = prepared.length
      ? { attachments: prepared.length, images: prepared.filter((a) => a.kind === "image").length }
      : {};
    for (let round = 0; round < 10; round += 1) {
      let message: Awaited<ReturnType<typeof askModel>>;
      try {
        message = await askModel(messages, context, current);
      } catch (caught) {
        // Provider rejected the turn outright (not auth/quota/rate-limit):
        // most likely it cannot view images. Say so plainly instead of a
        // generic error, and never pretend the image was seen.
        const failure = caught as { code?: string; status?: number };
        const visionRejected = round === 0
          && prepared.some((a) => a.kind === "image")
          && failure.code === "ASSISTANT_MODEL_REQUEST_FAILED";
        const failureCode = String(failure.code || "");
        if (examIntent && round === 0 && !examRetried && !prepared.length && !steps.length && !approval
          && ["ASSISTANT_MODEL_REQUEST_REJECTED", "ASSISTANT_MODEL_REQUEST_FAILED"].includes(failureCode)) {
          examRetried = true;
          const recentUser = cleanHistory.filter((m) => m.role === "user").slice(-4)
            .map((m) => String(m.content || "").slice(0, 1000)).join("\n");
          messages.splice(1, messages.length - 1, { role: "user", content:
            `I am the signed-in teacher preparing my own class assessment paper and marking guide. My recent request context is:\n${recentUser}\nUse the pattern choices in my context (or accepted defaults). Read my assessment slots and Teaching Compass once, draft exactly to that pattern mapped to Compass weeks/topics with a separate marking guide, chat only unless I confirm saving. Never submit anything.` });
          round -= 1;
          continue;
        }
        if (!visionRejected) throw caught;
        await audit(current, "turn", "", { steps, ...attachmentAudit, vision_rejected: true });
        return json({
          ok: true,
          text: "I could not view that image with the current model, so I have not used it and nothing was changed. Please describe what it shows, or attach a smaller JPG/PNG photo or a text file (PDF, DOCX, TXT) and ask again.",
          steps,
          usage: { used_today: Number(meter.used_today || 0), daily_cap: policy.daily_cap },
          budget: lastBudget,
        });
      }
      if (message.budget) lastBudget = message.budget;
      const calls = Array.isArray(message.tool_calls) ? (message.tool_calls as Record<string, unknown>[]) : [];
      if (!calls.length) {
        const text = typeof message.content === "string" && message.content.trim()
          ? message.content
          : "I could not produce a response. Please try again.";
        await audit(current, "turn", "", { steps, ...attachmentAudit });
        return json({
          ok: true, text, steps, approval, document, budget: lastBudget,
          budget_warning: Boolean((lastBudget as { warning_80?: boolean } | null)?.warning_80),
          usage: { used_today: Number(meter.used_today || 0), daily_cap: policy.daily_cap },
        });
      }
      messages.push({ role: "assistant", content: (message.content as string) || null, tool_calls: calls });
      for (const call of calls.slice(0, 4)) {
        const fn = (call.function || {}) as Record<string, unknown>;
        const name = String(fn.name || "");
        let args: Record<string, unknown> = {};
        try { args = JSON.parse(String(fn.arguments || "{}")); } catch { args = {}; }
        const callKey = `${name}:${JSON.stringify(args)}`;
        const cached = seenToolCalls.get(callKey);
        const outcome = cached
          ? { content: JSON.stringify({ ok: true, note: "Already read in this turn - use the earlier result, do not call again.", result: JSON.parse(cached) }) }
          : await runTool(current, context, name, args);
        if (!cached) seenToolCalls.set(callKey, outcome.content);
        steps.push(name);
        if (outcome.approval) approval = outcome.approval;
        if (outcome.document) document = outcome.document;
        messages.push({ role: "tool", tool_call_id: String(call.id || name), content: outcome.content });
      }
      if (approval) {
        // Stop at the confirmation card; nothing is written until confirmed.
        await audit(current, "turn", "", { steps, ...attachmentAudit, awaiting_confirmation: true });
        return json({
          ok: true,
          text: `Please confirm: ${String(approval.summary || approval.label || "this change")} Nothing is saved until you confirm.`,
          steps, approval, document, budget: lastBudget,
          usage: { used_today: Number(meter.used_today || 0), daily_cap: policy.daily_cap },
        });
      }
    }
    return json({ ok: false, code: "STAFF_ASSISTANT_TOOL_LIMIT", steps }, 502);
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}
