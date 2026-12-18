import { NextRequest } from "next/server";
import { examFail, examHeaders, examRpc, examSession } from "../_lib";
import { buildCollationZip, type ExamData } from "../_lib/extract";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

export async function GET(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  try {
    const data = await examRpc<ExamData>("exam_collation_extraction_data", session);
    if (!data?.ok) return examFail(data?.code || "FORBIDDEN", data?.code === "FORBIDDEN" ? 403 : 400, {}, session);
    const built = await buildCollationZip(data);
    await examRpc("exam_collation_log_download", session, {
      p_detail: {
        kind: "extraction",
        groups: built.included,
        missing: built.model.missing.length,
        pdf_only: built.model.pdfOnly.length,
        late: built.model.late.length,
      },
    }, 4000).catch(() => null);
    return new Response(new Uint8Array(built.buffer), {
      status: 200,
      headers: examHeaders(session, {
        "Content-Type": "application/zip",
        "Content-Disposition": `attachment; filename="${built.filename}"`,
        "Content-Length": String(built.buffer.length),
      }),
    });
  } catch {
    return examFail("EXTRACTION_FAILED", 503, {}, session);
  }
}
