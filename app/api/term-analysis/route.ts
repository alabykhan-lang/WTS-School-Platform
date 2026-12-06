import { NextRequest } from "next/server";
import { callPrivilegedRpc, IdentityApiError, isSameOrigin, noStoreHeaders, resultErrorResponse } from "../identity/_lib";
import { workspaceSessionFromRequest } from "../workspace-session/_lib";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function GET(request: NextRequest) {
  try {
    if (request.headers.get("origin") && !isSameOrigin(request)) throw new IdentityApiError("ORIGIN_NOT_ALLOWED", 403);
    const session = workspaceSessionFromRequest(request);
    if (!session) return Response.json({ ok: false, code: "STAFF_SESSION_REQUIRED" }, { status: 401, headers: noStoreHeaders() });
    const teacher = request.nextUrl.searchParams.get("teacher");
    if (teacher && !/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(teacher)) {
      return Response.json({ ok: false, code: "INVALID_TEACHER" }, { status: 400, headers: noStoreHeaders() });
    }
    const result = await callPrivilegedRpc<{ ok: boolean; code?: string }>("school_staff_term_analysis_read", {
      p_session_id: session.id, p_session_secret: session.secret, p_teacher_id: teacher || null,
    });
    return Response.json(result, { status: result.ok ? 200 : result.code === "ANALYSIS_ACCESS_DENIED" ? 403 : 401, headers: noStoreHeaders() });
  } catch (error) {
    return resultErrorResponse(error);
  }
}
