import { NextRequest } from "next/server";
import { checkOrigin, examFail, examJson, examRpc, examSession, storageRequest, BUCKET } from "../_lib";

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
    if (body.action.toLowerCase() === "delete" && result?.ok) {
      // DB row is already gone; storage removal is best-effort and must never fail the response.
      const paths = Array.isArray(result.file_paths)
        ? result.file_paths.filter((path): path is string => typeof path === "string" && path.trim().length > 0)
        : [];
      let removed = 0;
      for (const path of paths) {
        try {
          const response = await storageRequest(`object/${BUCKET}/${encodeURI(path)}`, {
            method: "DELETE",
            signal: AbortSignal.timeout(12000),
          });
          if (response.ok) removed += 1;
        } catch { /* best-effort: orphaned object noted, DB delete already committed */ }
      }
      return examJson({ ...result, storage_cleanup: { attempted: paths.length, removed } }, 200, session);
    }
    return examJson(result, 200, session);
  } catch {
    return examFail("EXAM_SERVICE_UNAVAILABLE", 503, {}, session);
  }
}
