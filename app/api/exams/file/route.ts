import { NextRequest } from "next/server";
import { examFail, examHeaders, examJson, examRpc, examSession, getExamFile } from "../_lib";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

export async function GET(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  const id = request.nextUrl.searchParams.get("id") || "";
  const versionRaw = request.nextUrl.searchParams.get("version");
  const version = versionRaw && /^\d+$/.test(versionRaw) ? Number(versionRaw) : null;
  if (!/^[0-9a-fA-F-]{36}$/.test(id)) return examFail("INVALID_SUBMISSION", 400, {}, session);
  try {
    const result = await examRpc<{ ok?: boolean; code?: string; input_method?: string; file_path?: string | null; file_name?: string | null; text_content?: string | null; version?: number }>(
      "exam_collation_file", session, { p_submission_id: id, p_version: version },
    );
    if (!result?.ok) return examJson(result, result?.code === "FORBIDDEN" ? 403 : result?.code === "SUBMISSION_NOT_FOUND" ? 404 : 200, session);
    if (result.input_method === "text") {
      return examJson({ ok: true, input_method: "text", text_content: result.text_content || "", version: result.version }, 200, session);
    }
    if (!result.file_path) return examFail("FILE_MISSING", 404, {}, session);
    const bytes = await getExamFile(result.file_path);
    const fallback = result.input_method === "pdf" ? "questions.pdf" : "questions.docx";
    const name = (result.file_name || fallback).replace(/["\r\n]/g, "").slice(0, 140);
    return new Response(new Uint8Array(bytes), {
      status: 200,
      headers: examHeaders(session, {
        "Content-Type": result.input_method === "pdf" ? "application/pdf" : "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
        "Content-Disposition": `attachment; filename="${name}"`,
        "Content-Length": String(bytes.length),
      }),
    });
  } catch {
    return examFail("FILE_DOWNLOAD_FAILED", 503, {}, session);
  }
}
