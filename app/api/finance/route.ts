import { NextRequest } from "next/server";
import { callPrivilegedRpc, noStoreHeaders } from "../identity/_lib";
import { workspaceSessionCookie, workspaceSessionFromRequest } from "../workspace-session/_lib";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

type Session = { id: string; secret: string };

const SESSION_CODES = new Set(["STAFF_SESSION_REQUIRED", "STAFF_SESSION_NOT_ACTIVE", "RESULT_SESSION_REQUIRED"]);

function json(payload: unknown, status = 200, session?: Session | null) {
  const headers: Record<string, string> = { ...noStoreHeaders() };
  if (session) headers["Set-Cookie"] = workspaceSessionCookie(session.id, session.secret);
  return Response.json(payload, { status, headers });
}

async function financeRpc<T>(name: string, session: Session, extra: Record<string, unknown> = {}): Promise<T> {
  return callPrivilegedRpc<T>(name, { p_session_id: session.id, p_session_secret: session.secret, ...extra }, 15000);
}

export async function GET(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return json({ ok: false, code: "STAFF_SESSION_REQUIRED", error: "Your Staff Portal session has ended. Sign in again." }, 401);
  try {
    const actor = await financeRpc<Record<string, unknown>>("finance_actor", session);
    const status = actor?.ok === false && SESSION_CODES.has(String(actor.code || "")) ? 401 : 200;
    return json(actor, status, session);
  } catch {
    return json({ ok: false, code: "FINANCE_SERVICE_UNAVAILABLE", error: "The finance service is temporarily unavailable. Try again shortly." }, 503, session);
  }
}

export async function POST(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return json({ ok: false, code: "STAFF_SESSION_REQUIRED", error: "Your Staff Portal session has ended. Sign in again." }, 401);

  let body: { action?: string; args?: Record<string, unknown> } = {};
  try {
    body = await request.json();
  } catch {
    return json({ ok: false, error: "The request could not be read. Try again." }, 400, session);
  }
  const args = body.args && typeof body.args === "object" ? body.args : {};
  const action = String(body.action || "");

  type Plan = { rpc: string; params: Record<string, unknown> };
  let plan: Plan;
  switch (action) {
    case "getState":
      plan = { rpc: "finance_state", params: {} };
      break;
    case "recordPayment":
      plan = {
        rpc: "finance_record_payment",
        params: {
          p_pupil_id: args.pupilId,
          p_lines: Array.isArray(args.lines)
            ? (args.lines as Record<string, unknown>[]).map((line) => ({
                chargeId: Number(line.chargeId),
                amount: Number(line.amount),
              }))
            : [],
          p_date: args.date,
          p_received_by: args.receivedBy,
          p_method: args.method,
        },
      };
      break;
    case "recordReversal":
      plan = {
        rpc: "finance_record_reversal",
        params: {
          p_payment_id: Number(args.paymentId),
          p_amount: Number(args.amount),
          p_date: args.date,
          p_reason: args.reason,
          p_note: typeof args.note === "string" ? args.note : "",
          p_corrected_by: args.correctedBy,
        },
      };
      break;
    case "recordMoneyOut":
      plan = {
        rpc: "finance_record_money_out",
        params: { p_date: args.date, p_paid_to: args.paidTo, p_purpose: args.purpose, p_amount: Number(args.amount) },
      };
      break;
    case "updateLevelCharges":
      plan = { rpc: "finance_update_level_charges", params: { p_charges: Array.isArray(args.charges) ? args.charges : [] } };
      break;
    case "addFeeCategory":
      plan = { rpc: "finance_add_fee_category", params: { p_name: args.name } };
      break;
    case "setFeeCategoryOn":
      plan = { rpc: "finance_set_category_on", params: { p_charge_id: Number(args.chargeId), p_is_on: Boolean(args.isOn) } };
      break;
    case "setGrace":
      plan = {
        rpc: "finance_set_grace",
        params: { p_pupil_id: args.pupilId, p_action: args.action, p_category: args.category ?? "", p_note: args.note ?? "" },
      };
      break;
    case "updateNames":
      plan = {
        rpc: "finance_update_names",
        params: { p_temporary_bursar: args.temporaryBursar ?? "", p_permanent_bursar: args.permanentBursar ?? "" },
      };
      break;
    case "setRole":
      plan = { rpc: "finance_set_role", params: { p_person_id: args.personId, p_role: args.role ?? "" } };
      break;
    case "proceedToNextTerm":
      plan = { rpc: "finance_proceed_to_next_term", params: { p_from_period_id: Number(args.fromPeriodId) } };
      break;
    default:
      return json({ ok: false, error: "That finance action was not recognised." }, 400, session);
  }

  try {
    const result = await financeRpc<Record<string, unknown>>(plan.rpc, session, plan.params);
    const status = result?.ok === false && SESSION_CODES.has(String(result.code || "")) ? 401 : 200;
    return json(result, status, session);
  } catch {
    return json({ ok: false, code: "FINANCE_SERVICE_UNAVAILABLE", error: "The finance service is temporarily unavailable. Try again shortly." }, 503, session);
  }
}
