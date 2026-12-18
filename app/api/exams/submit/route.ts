import { NextRequest } from "next/server";
import { checkOrigin, examFail, examJson, examRpc, examSession, MAX_FILE_BYTES, putExamFile, safeFileName, storagePath } from "../_lib";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

export async function POST(request: NextRequest) {
  const session = examSession(request);
  if (!session) return examFail("STAFF_SESSION_REQUIRED", 401);
  if (!checkOrigin(request)) return examFail("ORIGIN_NOT_ALLOWED", 403, {}, session);
  try {
    const form = await request.formData().catch(() => null);
    if (!form) return examFail("FORM_REQUIRED", 400, {}, session);
    const classKey = String(form.get("class_key") || "").trim();
    const subjectRaw = String(form.get("subject_index") || "").trim();
    const category = String(form.get("category") || "").trim();
    const method = String(form.get("input_method") || "").trim().toLowerCase();
    const subjectIndex = Number(subjectRaw);
    if (!classKey || !Number.isInteger(subjectIndex) || !["CA1", "CA2", "Exam"].includes(category)) {
      return examFail("INVALID_SLOT", 400, {}, session);
    }
    if (!["text", "docx", "pdf"].includes(method)) return examFail("INVALID_METHOD", 400, {}, session);

    let filePath: string | null = null;
    let fileName = "";
    let fileSize: number | null = null;
    if (method === "text") {
      const text = String(form.get("text_content") || "").trim();
      if (!text) return examFail("CONTENT_REQUIRED", 400, {}, session);
    } else {
      const entry = form.get("file");
      if (!(entry instanceof File) || entry.size === 0) return examFail("FILE_REQUIRED", 400, {}, session);
      if (entry.size > MAX_FILE_BYTES) return examFail("FILE_TOO_LARGE", 413, {}, session);
      fileName = safeFileName(entry.name || (method === "pdf" ? "questions.pdf" : "questions.docx"));
      const lower = fileName.toLowerCase();
      if (method === "docx" && !lower.endsWith(".docx")) return examFail("INVALID_FILE_TYPE", 400, {}, session);
      if (method === "pdf" && !lower.endsWith(".pdf")) return examFail("INVALID_FILE_TYPE", 400, {}, session);
      const bytes = new Uint8Array(await entry.arrayBuffer());
      filePath = storagePath(fileName, session);
      try {
        await putExamFile(filePath, bytes, method === "pdf" ? "application/pdf" : "application/vnd.openxmlformats-officedocument.wordprocessingml.document");
      } catch {
        return examFail("FILE_STORAGE_UNAVAILABLE", 503, {}, session);
      }
      fileSize = entry.size;
    }

    const payload = {
      class_key: classKey,
      subject_index: subjectIndex,
      category,
      input_method: method,
      text_content: method === "text" ? String(form.get("text_content") || "") : null,
      file_path: filePath,
      file_name: fileName || null,
      file_size: fileSize,
    };
    const result = await examRpc<Record<string, unknown>>("exam_collation_submit", session, { p_payload: payload }, 25000);
    return examJson(result, 200, session);
  } catch {
    return examFail("SUBMIT_FAILED", 503, {}, session);
  }
}

