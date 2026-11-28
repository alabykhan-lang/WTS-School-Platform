import { NextRequest } from "next/server";
import { callPrivilegedRpc, isSameOrigin, noStoreHeaders, resultErrorResponse } from "../../identity/_lib";
import { currentSession } from "../engine";

export const runtime = "nodejs";
export const maxDuration = 30;
export const dynamic = "force-dynamic";

/** The bell list, one notice's full detail, and the push subscription. */
export async function GET(request: NextRequest) {
  try {
    const current = await currentSession(request);
    const wanted = request.nextUrl.searchParams.get("id") || "";
    if (wanted) {
      if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(wanted)) {
        return Response.json({ ok: false, code: "ASSISTANT_NOTICE_NOT_FOUND" }, { status: 200, headers: noStoreHeaders() });
      }
      const detail = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_notification_detail", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_notification_id: wanted,
      });
      return Response.json(detail, { headers: noStoreHeaders() });
    }
    const listed = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_notifications_list", {
      p_session_id: current.id,
      p_session_secret: current.secret,
      p_limit: 40,
    });
    return Response.json(listed, { headers: noStoreHeaders() });
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}

export async function POST(request: NextRequest) {
  try {
    if (!isSameOrigin(request)) return Response.json({ ok: false, code: "ORIGIN_NOT_ALLOWED" }, { status: 403, headers: noStoreHeaders() });
    const current = await currentSession(request);
    const body = await request.json().catch(() => null) as Record<string, unknown> | null;
    const action = String(body?.action || "");

    if (action === "subscribe") {
      const subscription = (body?.subscription || {}) as Record<string, unknown>;
      const keys = (subscription.keys || {}) as Record<string, unknown>;
      const saved = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_push_subscribe", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_endpoint: String(subscription.endpoint || ""),
        p_p256dh: String(keys.p256dh || ""),
        p_auth: String(keys.auth || ""),
        p_user_agent: request.headers.get("user-agent") || "",
        p_is_app: body?.is_app === true,
      });
      return Response.json(saved, { headers: noStoreHeaders() });
    }

    if (action === "unsubscribe") {
      const saved = await callPrivilegedRpc("school_assistant_push_unsubscribe", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_endpoint: String(body?.endpoint || ""),
      });
      return Response.json(saved, { headers: noStoreHeaders() });
    }

    if (action === "test") {
      const made = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_test_notification", {
        p_session_id: current.id,
        p_session_secret: current.secret,
      });
      if (!made?.ok) return Response.json(made || { ok: false, code: "ASSISTANT_TEST_FAILED" }, { headers: noStoreHeaders() });
      if (Number(made.devices || 0) === 0) {
        return Response.json({ ...made, pushed: false, code: "ASSISTANT_NO_DEVICE" }, { headers: noStoreHeaders() });
      }
      // Drain now, so the test lands while the proprietor is still looking.
      const drained = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_notification_dispatch", { p_limit: 50 });
      const items = Array.isArray(drained?.items) ? drained.items as Record<string, unknown>[] : [];
      const ran = items.some((item) => item.notification_id === made.notification_id);
      return Response.json({ ...made, pushed: ran }, { headers: noStoreHeaders() });
    }

    if (action === "read") {
      const saved = await callPrivilegedRpc("school_assistant_notifications_read", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_notification_id: String(body?.notification_id || ""),
      });
      return Response.json(saved, { headers: noStoreHeaders() });
    }

    if (action === "read_all") {
      const saved = await callPrivilegedRpc("school_assistant_notifications_read_all", {
        p_session_id: current.id,
        p_session_secret: current.secret,
      });
      return Response.json(saved, { headers: noStoreHeaders() });
    }

    return Response.json({ ok: false, code: "ASSISTANT_NOTIFY_ACTION_INVALID" }, { status: 400, headers: noStoreHeaders() });
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}
