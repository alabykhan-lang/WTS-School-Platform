import { createHmac, timingSafeEqual } from "node:crypto";
import { NextRequest } from "next/server";
import { callPrivilegedRpc, IdentityApiError, isSameOrigin, noStoreHeaders, resultErrorResponse } from "../identity/_lib";
import { workspaceSessionFromRequest } from "../workspace-session/_lib";
import {
  DEEPSEEK_KEY, DEFAULT_MODEL, GATEWAY_KEY, PROVIDER_URL,
  readSchoolModel, schoolModelSettings,
} from "../assistant/engine";
import {
  allowedToolNames, compassSubjectAllowed, financeSummary, isBursar,
  policyGate, resolvePolicy, sessionGate, systemPrompt, toolDefinitionsFor,
  trimScoresSummary, type StaffContext,
} from "./_core";

export const runtime = "nodejs";
export const maxDuration = 90;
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
    return json(publicContext(context));
  } catch (caught) {
    return resultErrorResponse(caught);
  }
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
  await rpc("staff_assistant_audit", session, { p_action: action, p_tool: tool, p_detail: detail }, 8000).catch(() => null);
}

/* ---------- tool execution (existing scoped RPCs only) ---------- */

type ToolOutcome = { content: string; approval?: Record<string, unknown> };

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
    case "compass_set_progress": {
      const weekId = Number(args.weekId);
      const status = String(args.status || "");
      if (!Number.isFinite(weekId) || !["not_started", "in_progress", "completed"].includes(status)) {
        return { content: JSON.stringify({ ok: false, code: "INVALID_PROGRESS" }) };
      }
      const proposal = {
        kind: "compass_set_progress",
        weekId,
        status,
        completedOn: typeof args.completedOn === "string" && args.completedOn ? args.completedOn : null,
        label: String(args.label || `Teaching Compass week ${weekId}`).slice(0, 160),
      };
      await audit(session, "write_proposed", name, proposal);
      return {
        content: JSON.stringify({ ok: true, awaiting_confirmation: true, proposal }),
        approval: { ...proposal, token: approvalToken(session, proposal) },
      };
    }
    default:
      return { content: JSON.stringify({ ok: false, code: "TOOL_NOT_ALLOWED_FOR_ACCOUNT" }) };
  }
  await audit(session, "tool_read", name, {});
  const text = JSON.stringify(result);
  return { content: text.length > 9000 ? `${text.slice(0, 9000)}\n… [shortened]` : text };
}

/* ---------- model call (existing school model / env model) ---------- */

type ChatMessage = { role: string; content?: string | null; tool_calls?: unknown[]; tool_call_id?: string };

async function askModel(messages: ChatMessage[], context: StaffContext) {
  const school = schoolModelSettings(await readSchoolModel(true));
  const settings = school || {
    key: DEEPSEEK_KEY || GATEWAY_KEY,
    url: PROVIDER_URL,
    model: DEFAULT_MODEL,
    label: DEFAULT_MODEL,
    effort: undefined as string | undefined,
  };
  if (!settings.key) throw new IdentityApiError("ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED", 503);
  const tools = toolDefinitionsFor(context);
  const responsesStyle = /\/responses$/.test(settings.url);
  const body = responsesStyle
    ? {
        model: settings.model,
        input: messages.flatMap((m): Record<string, unknown>[] => {
          if (m.role === "tool") return [{ type: "function_call_output", call_id: m.tool_call_id, output: m.content || "" }];
          if (m.role === "assistant" && Array.isArray(m.tool_calls) && m.tool_calls.length) {
            return (m.tool_calls as Record<string, unknown>[]).map((call) => {
              const fn = (call.function || {}) as Record<string, unknown>;
              return { type: "function_call", call_id: String(call.id || ""), name: String(fn.name || ""), arguments: String(fn.arguments || "{}") };
            });
          }
          return [{ role: m.role, content: m.content || "" }];
        }),
        ...(tools.length ? {
          tools: tools.map((tool) => ({
            type: "function", name: tool.function.name,
            description: tool.function.description, parameters: tool.function.parameters,
          })),
          tool_choice: "auto",
        } : {}),
        stream: false, store: false,
      }
    : {
        model: settings.model,
        temperature: 0.2,
        messages,
        ...(tools.length ? { tools, tool_choice: "auto" } : {}),
      };
  const response = await fetch(settings.url, {
    method: "POST",
    headers: { Authorization: `Bearer ${settings.key}`, "Content-Type": "application/json" },
    body: JSON.stringify(body),
    cache: "no-store",
    signal: AbortSignal.timeout(60000),
  });
  const payload = (await response.json().catch(() => null)) as Record<string, unknown> | null;
  if (!response.ok || !payload) throw new IdentityApiError("ASSISTANT_MODEL_REQUEST_FAILED", 502);
  if (responsesStyle) {
    const output = Array.isArray(payload.output) ? (payload.output as Record<string, unknown>[]) : [];
    let text = typeof payload.output_text === "string" ? payload.output_text : "";
    const calls: Record<string, unknown>[] = [];
    for (const item of output) {
      if (item.type === "message" && Array.isArray(item.content)) {
        for (const part of item.content as Record<string, unknown>[]) {
          if (part.type === "output_text" && typeof part.text === "string") text += part.text;
        }
      }
      if (item.type === "function_call") {
        calls.push({
          id: String(item.call_id || item.id || ""),
          type: "function",
          function: { name: String(item.name || ""), arguments: String(item.arguments || "{}") },
        });
      }
    }
    if (!text && !calls.length) throw new IdentityApiError("ASSISTANT_MODEL_INVALID_RESPONSE", 502);
    return { content: text || null, tool_calls: calls };
  }
  const choices = Array.isArray(payload.choices) ? payload.choices : [];
  const message = (choices[0] as Record<string, unknown> | undefined)?.message as Record<string, unknown> | undefined;
  if (!message) throw new IdentityApiError("ASSISTANT_MODEL_INVALID_RESPONSE", 502);
  return message;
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
    const body = (await request.json().catch(() => null)) as Record<string, unknown> | null;
    if (!body) return json({ ok: false, code: "STAFF_ASSISTANT_REQUEST_INVALID" }, 400);

    const context = await loadContext(current);
    const management = context.is_management === true;
    const policy = resolvePolicy(context);

    /* Management configuration (default / role / account). */
    if (body.action === "config_read" || body.action === "config_save") {
      if (!management) return json({ ok: false, code: "MANAGEMENT_ACCESS_REQUIRED" }, 403);
      if (body.action === "config_read") {
        return json(await rpc("staff_assistant_config_read", current));
      }
      const saved = await rpc<Record<string, unknown>>("staff_assistant_config_save", current, {
        p_scope: String(body.scope || ""),
        p_key: String(body.key || ""),
        p_policy: (body.policy && typeof body.policy === "object") ? body.policy : {},
      });
      return json(saved, saved?.ok ? 200 : 400);
    }

    /* Confirmed write: the only write path, after the confirmation card. */
    if (typeof body.approval_token === "string" && body.approval_token) {
      if (!allowedToolNames(context).includes("compass_set_progress")) {
        return json({ ok: false, code: "STAFF_ASSISTANT_WRITES_DISABLED" }, 403);
      }
      const proposal = readApproval(current, body.approval_token);
      if (proposal.kind !== "compass_set_progress") return json({ ok: false, code: "APPROVAL_INVALID" }, 400);
      const saved = await rpc<Record<string, unknown>>("teaching_compass_set_progress", current, {
        p_week_id: Number(proposal.weekId),
        p_status: String(proposal.status || ""),
        p_completed_on: proposal.completedOn || null,
      }, 25000);
      await audit(current, saved?.ok ? "write_confirmed" : "write_failed", "compass_set_progress", {
        weekId: proposal.weekId, status: proposal.status, label: proposal.label,
      });
      return json({ ok: saved?.ok === true, completed: saved, label: proposal.label, status: proposal.status });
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

    const messages: ChatMessage[] = [{ role: "system", content: systemPrompt(context) }, ...history];
    const steps: string[] = [];
    let approval: Record<string, unknown> | undefined;
    for (let round = 0; round < 4; round += 1) {
      const message = await askModel(messages, context);
      const calls = Array.isArray(message.tool_calls) ? (message.tool_calls as Record<string, unknown>[]) : [];
      if (!calls.length) {
        const text = typeof message.content === "string" && message.content.trim()
          ? message.content
          : "I could not produce a response. Please try again.";
        await audit(current, "turn", "", { steps });
        return json({
          ok: true, text, steps, approval,
          usage: { used_today: Number(meter.used_today || 0), daily_cap: policy.daily_cap },
        });
      }
      messages.push({ role: "assistant", content: (message.content as string) || null, tool_calls: calls });
      for (const call of calls.slice(0, 4)) {
        const fn = (call.function || {}) as Record<string, unknown>;
        const name = String(fn.name || "");
        let args: Record<string, unknown> = {};
        try { args = JSON.parse(String(fn.arguments || "{}")); } catch { args = {}; }
        const outcome = await runTool(current, context, name, args);
        steps.push(name);
        if (outcome.approval) approval = outcome.approval;
        messages.push({ role: "tool", tool_call_id: String(call.id || name), content: outcome.content });
      }
      if (approval) {
        // Stop at the confirmation card; nothing is written until confirmed.
        await audit(current, "turn", "", { steps, awaiting_confirmation: true });
        return json({
          ok: true,
          text: `Please confirm: mark ${String(approval.label)} as ${String(approval.status).replace("_", " ")}. Nothing is saved until you confirm.`,
          steps, approval,
          usage: { used_today: Number(meter.used_today || 0), daily_cap: policy.daily_cap },
        });
      }
    }
    return json({ ok: false, code: "STAFF_ASSISTANT_TOOL_LIMIT", steps }, 502);
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}
