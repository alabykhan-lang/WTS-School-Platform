import { NextRequest } from "next/server";
import { examFail, examJson, examRpc, examSession } from "./_lib";
import { warningsForClient, type ExamData } from "./_lib/extract";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function GET(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  const view = request.nextUrl.searchParams.get("view") || "me";
  try {
    if (view === "me") return examJson(await examRpc("exam_collation_me", session), 200, session);
    if (view === "dashboard") return examJson(await examRpc("exam_collation_dashboard", session), 200, session);
    if (view === "setup") {
      const [setup, audit] = await Promise.all([
        examRpc<Record<string, unknown>>("exam_collation_setup", session),
        examRpc<Record<string, unknown>>("exam_collation_audit", session).catch(() => ({ ok: false, rows: [] })),
      ]);
      return examJson({ ...setup, audit: Array.isArray(audit?.rows) ? audit.rows : [] }, 200, session);
    }
    if (view === "submission") {
      const id = request.nextUrl.searchParams.get("id") || "";
      if (!/^[0-9a-fA-F-]{36}$/.test(id)) return examFail("INVALID_SUBMISSION", 400, {}, session);
      return examJson(await examRpc("exam_collation_submission_detail", session, { p_submission_id: id }), 200, session);
    }
    if (view === "extraction-preview") {
      const data = await examRpc<ExamData>("exam_collation_extraction_data", session);
      if (!data?.ok) return examJson(data, data?.code === "FORBIDDEN" ? 403 : 200, session);
      const warnings = warningsForClient(data);
      return examJson({
        ok: true,
        academic_session: data.academic_session,
        term: data.term,
        deadlines: data.deadlines,
        warnings,
        groups: warnings.groups,
      }, 200, session);
    }
    return examFail("UNKNOWN_VIEW", 400, {}, session);
  } catch {
    return examFail("EXAM_SERVICE_UNAVAILABLE", 503, {}, session);
  }
}
