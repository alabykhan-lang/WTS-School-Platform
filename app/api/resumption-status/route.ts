import { callPrivilegedRpc, noStoreHeaders } from "../identity/_lib";

export const dynamic = "force-dynamic";

// Public calendar only. Never forward caller input, session data or RPC errors.
export async function GET() {
  const headers = noStoreHeaders();
  try {
    const { academic_session, term, days, today, switched } =
      await callPrivilegedRpc<Record<string, unknown>>("school_resumption_status", {}, 5000);
    if (typeof academic_session !== "string" || !academic_session.trim() ||
        typeof term !== "string" || !term.trim() || !Number.isSafeInteger(days) ||
        typeof today !== "boolean" || typeof switched !== "boolean") {
      throw new Error("Invalid calendar status");
    }
    return Response.json({ academic_session, term, days, today, switched }, { headers });
  } catch {
    return Response.json(null, { status: 503, headers });
  }
}
