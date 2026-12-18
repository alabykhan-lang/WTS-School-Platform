import { NextRequest } from "next/server";
import { checkOrigin, examFail, examJson, examRpc, examSession } from "../_lib";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function POST(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  if (!checkOrigin(request)) return examFail("ORIGIN_NOT_ALLOWED", 403, {}, session);
  try {
    const body = await request.json().catch(() => null) as { action?: string; payload?: Record<string, unknown> } | null;
    if (!body?.action) return examFail("ACTION_REQUIRED", 400, {}, session);
    const result = await examRpc<Record<string, unknown>>("exam_collation_manage", session, {
      p_action: body.action,
      p_payload: body.payload || {},
    });
    return examJson(result, 200, session);
  } catch {
    return examFail("EXAM_SERVICE_UNAVAILABLE", 503, {}, session);
  }
}
