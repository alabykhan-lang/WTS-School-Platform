import { callPrivilegedRpc, isSameOrigin, noStoreHeaders, storageRequest } from "../identity/_lib";
import { workspaceSessionCookie, workspaceSessionFromRequest } from "../workspace-session/_lib";

export { storageRequest };

export type ExamSession = { id: string; secret: string };

export const noStore = noStoreHeaders();
export const BUCKET = "exam-collation";
export const MAX_FILE_BYTES = 4 * 1024 * 1024;

export function examSession(request: Request): ExamSession | null {
  return workspaceSessionFromRequest(request);
}

export async function examRpc<T>(name: string, session: ExamSession, extra: Record<string, unknown> = {}, timeoutMs = 15000): Promise<T> {
  return callPrivilegedRpc<T>(name, { p_session_id: session.id, p_session_secret: session.secret, ...extra }, timeoutMs);
}

// Every exam response re-issues the Staff Portal session cookie (like /api/workspace),
// so a long upload or a slow phone network never drops the session mid-submission.
export function examHeaders(session?: ExamSession | null, extra: Record<string, string> = {}) {
  const headers: Record<string, string> = { ...noStore, ...extra };
  if (session) headers["Set-Cookie"] = workspaceSessionCookie(session.id, session.secret);
  return headers;
}

export function examJson(payload: unknown, status = 200, session?: ExamSession | null) {
  return Response.json(payload, { status, headers: examHeaders(session) });
}

export function examFail(code: string, status = 400, extra: Record<string, unknown> = {}, session?: ExamSession | null) {
  return examJson({ ok: false, code, ...extra }, status, session);
}

export function checkOrigin(request: Request) {
  const origin = request.headers.get("origin");
  return !origin || isSameOrigin(request);
}

export function safeFileName(name: string) {
  const cleaned = name.replace(/[^\w.\- ()]/g, "").replace(/\s+/g, " ").trim().slice(0, 120);
  return cleaned || "questions";
}

export function storagePath(fileName: string, session: ExamSession) {
  const day = new Date().toISOString().slice(0, 10);
  const random = Math.random().toString(36).slice(2, 8);
  const cleaned = safeFileName(fileName).replace(/\s+/g, "_");
  return `${day}/${session.id.slice(0, 8)}-${Date.now()}-${random}-${cleaned}`;
}

export async function putExamFile(path: string, bytes: Uint8Array, contentType: string) {
  const response = await storageRequest(`object/${BUCKET}/${path}`, {
    method: "POST",
    headers: { "Content-Type": contentType || "application/octet-stream", "x-upsert": "false" },
    body: new Uint8Array(bytes),
    signal: AbortSignal.timeout(12000),
  });
  if (!response.ok) throw new Error(`STORAGE_PUT_${response.status}`);
  return path;
}

export async function getExamFile(path: string) {
  const response = await storageRequest(`object/${BUCKET}/${encodeURI(path)}`, {
    method: "GET",
    signal: AbortSignal.timeout(12000),
  });
  if (!response.ok) throw new Error(`STORAGE_GET_${response.status}`);
  return Buffer.from(await response.arrayBuffer());
}

const CLASS_LABELS: Record<string, string> = {
  creche: "Creche", kg1: "KG 1", kg2: "KG 2", nursery1: "Nursery 1", nursery2: "Nursery 2",
  primary1: "Primary 1", primary2: "Primary 2", primary3: "Primary 3", primary4: "Primary 4", primary5: "Primary 5",
  jss1: "JSS 1", jss2: "JSS 2", jss3: "JSS 3",
  "ss1-general": "SS 1", "ss2-science": "SS 2 Science", "ss2-arts": "SS 2 Arts", "ss2-business": "SS 2 Business",
  "ss3-science": "SS 3 Science", "ss3-arts": "SS 3 Arts", "ss3-business": "SS 3 Business",
};

export function classLabel(classKey: string, fallback?: string) {
  return CLASS_LABELS[String(classKey || "").toLowerCase()] || fallback || classKey || "Class";
}

export function isSecondaryClass(classKey: string) {
  return /^(jss|ss)/i.test(String(classKey || ""));
}

export function levelGroup(classKey: string) {
  const key = String(classKey || "").toLowerCase();
  if (key.startsWith("jss1")) return "JSS1";
  if (key.startsWith("jss2")) return "JSS2";
  if (key.startsWith("jss3")) return "JSS3";
  if (key.startsWith("ss1")) return "SS1";
  if (key.startsWith("ss2")) return "SS2";
  if (key.startsWith("ss3")) return "SS3";
  return "Primary";
}

export const LEVEL_ORDER = ["Primary", "JSS1", "JSS2", "JSS3", "SS1", "SS2", "SS3"];
export const LEVEL_TITLE: Record<string, string> = {
  Primary: "Primary (Creche to Primary 5)", JSS1: "JSS 1", JSS2: "JSS 2", JSS3: "JSS 3",
  SS1: "SS 1", SS2: "SS 2", SS3: "SS 3",
};

export function formatLagosDate(iso: string | null | undefined) {
  if (!iso) return "";
  try {
    return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Lagos", day: "numeric", month: "long", year: "numeric" }).format(new Date(iso));
  } catch { return ""; }
}

export function formatLagosDateTime(iso: string | null | undefined) {
  if (!iso) return "";
  try {
    return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Lagos", day: "numeric", month: "short", year: "numeric", hour: "2-digit", minute: "2-digit" }).format(new Date(iso));
  } catch { return ""; }
}
