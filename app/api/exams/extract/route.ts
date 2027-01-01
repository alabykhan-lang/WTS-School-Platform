import { NextRequest } from "next/server";
import { examFail, examHeaders, examRpc, examSession, isPrimaryLevel, LEVEL_ORDER } from "../_lib";
import { buildCollationDocument, buildCollationZip, type ExamData } from "../_lib/extract";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

export async function GET(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  try {
    const data = await examRpc<ExamData>("exam_collation_extraction_data", session);
    if (!data?.ok) return examFail(data?.code || "FORBIDDEN", data?.code === "FORBIDDEN" ? 403 : 400, {}, session);
    const params = request.nextUrl.searchParams;
    const requestedLevel = params.get("level");
    const requestedGroup = params.get("group");
    if (requestedLevel || requestedGroup) {
      const level = LEVEL_ORDER.find((item) => item.toLowerCase() === String(requestedLevel || "").toLowerCase());
      const group = String(requestedGroup || "");
      if (!level || !["CA", "Exam"].includes(group) || (isPrimaryLevel(level) && group === "CA")) return examFail("EXTRACTION_GROUP_INVALID", 400, {}, session);
      const built = await buildCollationDocument(data, level, group as "CA" | "Exam");
      await examRpc("exam_collation_log_download", session, { p_detail: { kind: "extraction_single", level, group, groups: [built.filename] } }, 4000).catch(() => null);
      return new Response(new Uint8Array(built.buffer), { status: 200, headers: examHeaders(session, { "Content-Type": "application/vnd.openxmlformats-officedocument.wordprocessingml.document", "Content-Disposition": `attachment; filename="${built.filename}"`, "Content-Length": String(built.buffer.length) }) });
    }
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
