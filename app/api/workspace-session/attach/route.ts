import { NextRequest, NextResponse } from "next/server";
import { WORKSPACE_SESSION_COOKIE, WORKSPACE_SESSION_MAX_AGE } from "../_lib";

export const dynamic = "force-dynamic";

/**
 * Put an existing workspace session into this browser and continue to the
 * assistant. Used when the browser has no cookie yet (a new install) and by
 * checks that hold a session pair.
 */
export async function GET(request: NextRequest) {
  const id = String(request.nextUrl.searchParams.get("id") || "");
  const secret = String(request.nextUrl.searchParams.get("secret") || "");
  const target = new URL("/assistant", request.url);
  const response = NextResponse.redirect(target);
  if (!/^[0-9a-f-]{36}$/i.test(id) || secret.length < 16) return response;
  response.cookies.set(WORKSPACE_SESSION_COOKIE, `${id}.${secret}`, {
    path: "/",
    maxAge: WORKSPACE_SESSION_MAX_AGE,
    httpOnly: true,
    secure: true,
    sameSite: "lax",
  });
  return response;
}
