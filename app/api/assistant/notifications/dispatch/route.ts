import { NextRequest } from "next/server";
import { after } from "next/server";
import * as webpush from "web-push";
import { callPrivilegedRpc, noStoreHeaders, resultErrorResponse } from "../../../identity/_lib";
import { currentSession } from "../../engine";

export const runtime = "nodejs";
export const maxDuration = 60;
export const dynamic = "force-dynamic";

type Subscription = { subscription_id: string; endpoint: string; p256dh: string; auth: string };

const PUBLIC_KEY = process.env.NEXT_PUBLIC_VAPID_PUBLIC_KEY || "";
const PRIVATE_KEY = process.env.VAPID_PRIVATE_KEY || "";
const SUBJECT = process.env.VAPID_SUBJECT || "mailto:admin@waytosuccessschools.com";
if (PUBLIC_KEY && PRIVATE_KEY) webpush.setVapidDetails(SUBJECT, PUBLIC_KEY, PRIVATE_KEY);

/**
 * Drains queued notifications and restarts dead jobs. Called every minute by
 * pg_cron (with the tick secret), right after a job finishes, and on demand by
 * the app.
 */
export async function POST(request: NextRequest) {
  try {
    const tick = request.headers.get("x-assistant-tick") || "";
    const isTick = Boolean(process.env.ASSISTANT_TICK_SECRET) && tick === process.env.ASSISTANT_TICK_SECRET;
    if (!isTick) await currentSession(request);

    let sent = 0;
    let dead = 0;

    if (PUBLIC_KEY && PRIVATE_KEY) {
      const claimed = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_notification_dispatch", { p_limit: 50 });
      const items = Array.isArray(claimed?.items) ? claimed.items as Record<string, unknown>[] : [];
      for (const item of items) {
        const subscriptions = Array.isArray(item.subscriptions) ? item.subscriptions as Subscription[] : [];
        const notificationId = String(item.notification_id || "");
        if (!subscriptions.length) {
          await callPrivilegedRpc("school_assistant_notification_delivery", {
            p_notification_id: notificationId,
            p_status: "skipped",
          }).catch(() => null);
          continue;
        }
        const payload = JSON.stringify({
          title: String(item.title || "WTS Assistant"),
          body: String(item.body || ""),
          url: new URL(String(item.url || "/assistant"), request.url).href,
          tag: String(item.kind || "wts-assistant"),
          notification_id: notificationId,
        });
        let delivered = 0;
        for (const subscription of subscriptions) {
          try {
            await webpush.sendNotification({
              endpoint: subscription.endpoint,
              keys: { p256dh: subscription.p256dh, auth: subscription.auth },
            }, payload, { TTL: 3600, urgency: "high" });
            delivered += 1;
            await callPrivilegedRpc("school_assistant_notification_delivery", {
              p_notification_id: notificationId,
              p_status: "sent",
              p_subscription_id: subscription.subscription_id,
            }).catch(() => null);
          } catch (caught) {
            const status = Number((caught as { statusCode?: number })?.statusCode || 0);
            const gone = status === 404 || status === 410;
            if (gone) dead += 1;
            await callPrivilegedRpc("school_assistant_notification_delivery", {
              p_notification_id: notificationId,
              p_status: "failed",
              p_subscription_id: subscription.subscription_id,
              p_dead: gone,
            }).catch(() => null);
          }
        }
        // The last word covers the whole notification, not one device.
        await callPrivilegedRpc("school_assistant_notification_delivery", {
          p_notification_id: notificationId,
          p_status: delivered ? "sent" : "failed",
          p_retry: !delivered,
        }).catch(() => null);
        if (delivered) sent += 1;
      }
    }

    // Dead workers get another go; the claim RPC bounds the attempts.
    const stale = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_jobs_stale", { p_limit: 6 });
    const jobs = Array.isArray(stale) ? stale as Record<string, unknown>[] : [];
    for (const job of jobs) {
      const jobId = String(job.job_id || "");
      if (!jobId) continue;
      after(async () => {
        await fetch(new URL("/api/assistant/jobs/run", request.url), {
          method: "POST",
          headers: { "Content-Type": "application/json", "x-assistant-tick": process.env.ASSISTANT_TICK_SECRET || "" },
          body: JSON.stringify({ job_id: jobId }),
        }).catch(() => null);
      });
    }

    return Response.json({ ok: true, notifications: sent, dead, jobs: jobs.length }, { headers: noStoreHeaders() });
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}
