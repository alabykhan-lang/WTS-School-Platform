import { NextRequest } from "next/server";
import { portalOrigins } from "../../../data/portal-config";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

const NO_STORE = {
  "Cache-Control": "no-store, max-age=0",
  "X-Content-Type-Options": "nosniff",
  "Referrer-Policy": "strict-origin-when-cross-origin",
};

function json(payload: Record<string, unknown>, status = 200) {
  return Response.json(payload, { status, headers: NO_STORE });
}

export async function POST(request: NextRequest) {
  const input = await request.json().catch(() => null);
  if (!input || typeof input !== "object" || Array.isArray(input)) {
    return json({ ok: false, code: "INVALID_REQUEST" }, 400);
  }
  const body = input as Record<string, unknown>;
  const title = typeof body.title === "string" ? body.title.trim() : "";
  const fullName = typeof body.fullName === "string" ? body.fullName.trim() : "";
  const email = typeof body.email === "string" ? body.email.trim().toLowerCase() : "";
  const confirmPassword = body.confirmPassword;
  const password = typeof body.password === "string" ? body.password : "";
  // Seven characters is the whole rule; no capitals or digits are demanded.
  if (Array.from(password).length < 7 || password.length > 512) {
    return json({ ok: false, code: "PASSWORD_REQUIREMENTS_NOT_MET" }, 400);
  }

  if (password !== confirmPassword) return json({ ok: false, code: "PASSWORD_MISMATCH" }, 400);
  if (!["Miss", "Mrs", "Mr"].includes(title)) return json({ ok: false, code: "TITLE_REQUIRED" }, 400);
  if (fullName.length < 2 || fullName.length > 160) return json({ ok: false, code: "FULL_NAME_REQUIRED" }, 400);
  if (email.length > 254 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) return json({ ok: false, code: "VALID_EMAIL_REQUIRED" }, 400);

  const payload = { title, fullName, email, password, confirmPassword };

  try {
    const response = await fetch(new URL("/api/staff-registration", portalOrigins.centralRegistry + "/"), {
      method: "POST",
      headers: { "Content-Type": "application/json", Accept: "application/json" },
      body: JSON.stringify(payload),
      cache: "no-store",
      redirect: "error",
    });
    const result = await response.json().catch(() => null);
    if (response.ok && result?.ok === true && result.code === "STAFF_REGISTRATION_PENDING" && result.status === "pending") {
      return json({ ok: true, code: "STAFF_REGISTRATION_PENDING", status: "pending" }, response.status);
    }
    if (response.status === 409 && result?.code === "STAFF_REGISTRATION_ALREADY_ON_FILE") {
      return json({ ok: false, code: "STAFF_REGISTRATION_ALREADY_ON_FILE" }, 409);
    }
    return json({ ok: false, code: "STAFF_REGISTRATION_FAILED" }, response.ok ? 502 : response.status);
  } catch {
    return json({ ok: false, code: "STAFF_REGISTRATION_SERVICE_UNAVAILABLE" }, 502);
  }
}
