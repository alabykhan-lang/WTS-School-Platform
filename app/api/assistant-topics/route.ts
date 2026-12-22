import { NextRequest } from "next/server";
import { callPrivilegedRpc, isSameOrigin, noStoreHeaders, resultErrorResponse } from "../identity/_lib";
import { workspaceSessionFromRequest } from "../workspace-session/_lib";
import { currentSession } from "../assistant/engine";
import { policyGate, resolvePolicy, type StaffContext } from "../staff-assistant/_core";

const uuid = /^[a-f0-9]{8}-(?:[a-f0-9]{4}-){3}[a-f0-9]{12}$/i;
function json(data: unknown, status = 200) {
  return Response.json(data, { status, headers: noStoreHeaders() });
}

// No browser-supplied owner is used for lookup. On writes it serves only as
// a precondition, so a tab left open across a login cannot copy old messages.
export async function POST(request: NextRequest) {
  try {
    if (!isSameOrigin(request)) return json({ ok: false }, 403);
    const session = workspaceSessionFromRequest(request);
    if (!session) return json({ ok: false }, 401);
    const body = await request.json().catch(() => null);
    const invalid = () => json({ ok: false }, 400);
    const surface = body?.surface;
    let person: unknown;
    if (surface === "management") {
      const current = await currentSession(request);
      const profile = (current.context.person || {}) as Record<string, unknown>;
      person = profile.staff_id || profile.person_id || current.id;
    } else if (surface === "staff") {
      const ctx = await callPrivilegedRpc<StaffContext>("staff_assistant_context", {
        p_session_id: session.id, p_session_secret: session.secret,
      });
      if (!ctx?.ok) return json({ ok: false }, 401);
      const gate = policyGate(resolvePolicy(ctx), ctx.is_management === true);
      if (!gate.ok) return json({ ok: false, code: gate.code }, gate.status);
      person = ctx.person?.person_id;
    } else return invalid();
    const { action, id, revision, owner, topic } = body;
    const list = action === "list";
    if (!list && (!uuid.test(id) || !uuid.test(owner) || (revision != null && !uuid.test(revision)))) return invalid();
    let clean = null;
    if (action === "save") {
      if (typeof topic?.title !== "string" || !topic.title.trim() || !Array.isArray(topic.messages)) return invalid();
      const messages = [];
      for (const m of topic.messages) {
        if ((m?.role !== "user" && m?.role !== "assistant") || typeof m.content !== "string") return invalid();
        // Never persist file bytes, tool responses, preview URLs or approval tokens.
        messages.push({ role: m.role, content: m.content, failed: m.failed === true });
      }
      clean = { id, title: topic.title.trim().slice(0, 100), archived: topic.archived === true, messages };
    } else if (!list && action !== "delete") return invalid();
    const result = await callPrivilegedRpc<{ok: boolean}>("assistant_topics_session", {
      p_session_id: session.id, p_session_secret: session.secret, p_surface: surface, p_owner: list ? null : owner,
      p_id: list ? null : id, p_revision: list ? null : revision ?? null, p_topic: clean,
    });
    return json({ ...result, person }, result.ok ? 200 : 409);
  } catch (error) { return resultErrorResponse(error); }
}
