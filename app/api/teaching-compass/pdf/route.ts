import { NextRequest } from "next/server";
import { callPrivilegedRpc, noStoreHeaders } from "../../identity/_lib";
import { workspaceSessionCookie, workspaceSessionFromRequest } from "../../workspace-session/_lib";
import { renderTeachingCompassPdf, teachingCompassFilename, type PdfSubject, type PdfWeek } from "./render";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";
export const maxDuration = 60;

type Session = { id: string; secret: string };
const SESSION_CODES = new Set(["STAFF_SESSION_REQUIRED", "STAFF_SESSION_NOT_ACTIVE", "RESULT_SESSION_REQUIRED"]);

function json(payload: unknown, status = 200, session?: Session | null) {
  const headers: Record<string, string> = { ...noStoreHeaders() };
  if (session) headers["Set-Cookie"] = workspaceSessionCookie(session.id, session.secret);
  return Response.json(payload, { status, headers });
}

export async function GET(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return json({ ok: false, code: "STAFF_SESSION_REQUIRED", error: "Your Staff Portal session has ended. Sign in again." }, 401);

  const subjectId = Number(request.nextUrl.searchParams.get("subject") || "");
  if (!Number.isFinite(subjectId) || subjectId <= 0) {
    return json({ ok: false, code: "SUBJECT_REQUIRED", error: "Choose a subject to download." }, 400, session);
  }

  try {
    const payload = await callPrivilegedRpc<{
      ok?: boolean;
      code?: string;
      error?: string;
      subject?: PdfSubject;
      weeks?: PdfWeek[];
    }>("teaching_compass_subject", {
      p_session_id: session.id,
      p_session_secret: session.secret,
      p_subject_id: subjectId,
    }, 15000);

    if (payload?.ok === false) {
      const status = SESSION_CODES.has(String(payload.code || "")) ? 401 : payload.code === "FORBIDDEN" ? 403 : 400;
      return json(payload, status, session);
    }
    if (!payload?.subject || !Array.isArray(payload.weeks) || payload.weeks.length === 0) {
      return json({ ok: false, code: "SUBJECT_NOT_FOUND", error: "This subject could not be found." }, 404, session);
    }

    const buffer = await renderTeachingCompassPdf(payload.subject, payload.weeks);
    const filename = teachingCompassFilename(payload.subject);
    return new Response(new Uint8Array(buffer), {
      status: 200,
      headers: {
        ...noStoreHeaders(),
        "Content-Type": "application/pdf",
        "Content-Disposition": `attachment; filename="${filename}"`,
        "Content-Length": String(buffer.length),
        "Set-Cookie": workspaceSessionCookie(session.id, session.secret),
      },
    });
  } catch (error) {
    console.error(JSON.stringify({ event: "teaching_compass_pdf_failure", subjectId, error: error instanceof Error ? error.message : String(error) }));
    return json({ ok: false, code: "TEACHING_COMPASS_PDF_UNAVAILABLE", error: "The PDF could not be prepared. Try again shortly." }, 503, session);
  }
}
