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

async function compassRpc<T>(name: string, session: Session, extra: Record<string, unknown> = {}): Promise<T> {
  return callPrivilegedRpc<T>(name, { p_session_id: session.id, p_session_secret: session.secret, ...extra }, 15000);
}

export async function GET(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return json({ ok: false, code: "STAFF_SESSION_REQUIRED", error: "Your Staff Portal session has ended. Sign in again." }, 401);
  try {
    const state = await compassRpc<Record<string, unknown>>("teaching_compass_state", session);
    const status = state?.ok === false && SESSION_CODES.has(String(state.code || "")) ? 401 : 200;
    return json(state, status, session);
  } catch {
    return json({ ok: false, code: "TEACHING_COMPASS_UNAVAILABLE", error: "Teaching Compass is temporarily unavailable. Try again shortly." }, 503, session);
  }
}

export async function POST(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return json({ ok: false, code: "STAFF_SESSION_REQUIRED", error: "Your Staff Portal session has ended. Sign in again." }, 401);

  let body: { action?: string; args?: Record<string, unknown> } = {};
  try { body = await request.json(); } catch { return json({ ok: false, error: "The request could not be read. Try again." }, 400, session); }
  const args = body.args && typeof body.args === "object" ? body.args : {};
  const action = String(body.action || "");

  let rpc = "";
  let params: Record<string, unknown> = {};
  switch (action) {
    case "state":
      rpc = "teaching_compass_state";
      break;
    case "subject":
      rpc = "teaching_compass_subject";
      params = { p_subject_id: Number(args.subjectId) };
      break;
    case "setProgress":
      rpc = "teaching_compass_set_progress";
      params = {
        p_week_id: Number(args.weekId),
        p_status: String(args.status || ""),
        p_completed_on: typeof args.completedOn === "string" && args.completedOn ? args.completedOn : null,
      };
      break;
    default:
      return json({ ok: false, error: "That Teaching Compass action was not recognised." }, 400, session);
  }

  try {
    const result = await compassRpc<Record<string, unknown>>(rpc, session, params);
    const status = result?.ok === false && SESSION_CODES.has(String(result.code || "")) ? 401 : 200;
    return json(result, status, session);
  } catch {
    return json({ ok: false, code: "TEACHING_COMPASS_UNAVAILABLE", error: "Teaching Compass is temporarily unavailable. Try again shortly." }, 503, session);
  }
}
