import { NextRequest } from "next/server";
import { after } from "next/server";
import { callPrivilegedRpc, noStoreHeaders, resultErrorResponse } from "../../../identity/_lib";
import { budgetViewFor, currentSession, proprietorBudgetPerson, readSchoolModel, runTurnFor, schoolModelSettings } from "../../engine";
import type { CurrentSession, ModelSettings } from "../../engine";

export const runtime = "nodejs";
export const maxDuration = 120;
export const dynamic = "force-dynamic";

/**
 * Runs one queued assistant job. The request that queued it never does the
 * work itself, so a closed app or a killed function only costs an attempt.
 * A job that keeps dying is restarted by the minute cron or by the app.
 */
export async function POST(request: NextRequest) {
  try {
    const body = await request.json().catch(() => null) as Record<string, unknown> | null;
    const jobId = typeof body?.job_id === "string" ? body.job_id : "";
    if (!/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(jobId)) {
      return Response.json({ ok: false, code: "ASSISTANT_JOB_INVALID" }, { status: 400, headers: noStoreHeaders() });
    }

    // The minute cron has no browser cookie; it proves itself with a header and
    // the job carries its own session.
    const tick = request.headers.get("x-assistant-tick") || "";
    const isTick = Boolean(process.env.ASSISTANT_TICK_SECRET) && tick === process.env.ASSISTANT_TICK_SECRET;

    let current: CurrentSession;
    let claim: Record<string, unknown>;

    if (isTick) {
      claim = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_job_claim_tick", { p_job_id: jobId });
      if (claim?.ok !== true || claim.claimed !== true) {
        return Response.json({ ok: true, status: "running" }, { headers: noStoreHeaders() });
      }
      const stored = claim.payload as Record<string, unknown> | undefined;
      const sessionId = String(stored?.session_id || "");
      const sessionSecret = String(stored?.session_secret || "");
      if (!sessionId || !sessionSecret) {
        await failJob(request, { id: sessionId, secret: sessionSecret, context: {} }, jobId, String(claim.thread_id || ""), String(stored?.person_id || ""), "The job lost its session.", "ASSISTANT_SESSION_LOST");
        return Response.json({ ok: false, code: "ASSISTANT_SESSION_LOST" }, { headers: noStoreHeaders() });
      }
      const context = await callPrivilegedRpc<Record<string, unknown>>("school_staff_workspace_read_session_api", {
        p_session_id: sessionId,
        p_session_secret: sessionSecret,
      }).catch(() => ({ ok: false }));
      if (context?.ok !== true) {
        await failJob(request, { id: sessionId, secret: sessionSecret, context: {} }, jobId, String(claim.thread_id || ""), String(stored?.person_id || ""), "The sign-in ended before the request finished.", "STAFF_SESSION_NOT_ACTIVE");
        return Response.json({ ok: false, code: "STAFF_SESSION_NOT_ACTIVE" }, { headers: noStoreHeaders() });
      }
      current = { id: sessionId, secret: sessionSecret, context };
    } else {
      current = await currentSession(request);
      claim = await callPrivilegedRpc<Record<string, unknown>>("school_assistant_job_claim", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_job_id: jobId,
      });
      if (claim?.ok !== true) {
        return Response.json({ ok: false, code: String(claim?.code || "ASSISTANT_JOB_NOT_FOUND") }, { status: 200, headers: noStoreHeaders() });
      }
      if (claim.claimed !== true) {
        return Response.json({ ok: true, running: claim.status === "running", status: claim.status }, { headers: noStoreHeaders() });
      }
    }

    const payload = (claim.payload || {}) as Record<string, unknown>;
    const savedSettings = (payload.settings || {}) as Record<string, unknown>;
    let settings: ModelSettings = {
      key: String(savedSettings.key || ""),
      url: String(savedSettings.url || ""),
      model: String(savedSettings.model || ""),
      label: String(savedSettings.model || ""),
      effort: typeof savedSettings.effort === "string" ? savedSettings.effort : "",
    };
    // A proprietor job does not carry the key; read the school model instead.
    if (payload.shared === true) {
      const shared = schoolModelSettings(await readSchoolModel(true), "proprietor");
      if (shared) settings = { ...shared };
    }
    const messages = Array.isArray(payload.messages) ? payload.messages as Record<string, unknown>[] : [];
    const isTestRun = payload.test === true;
    const threadId = String(claim.thread_id || "");

    // A heartbeat at most once a second keeps a working turn from looking dead.
    let lastBeat = 0;
    current.progress = (text) => {
      if (Date.now() - lastBeat < 1000) return;
      lastBeat = Date.now();
      void callPrivilegedRpc("school_assistant_job_heartbeat", {
        p_session_id: current.id,
        p_session_secret: current.secret,
        p_job_id: jobId,
        p_progress: text || null,
      }).catch(() => null);
    };

    current.budgetTest = isTestRun;
    current.budgetPerson = proprietorBudgetPerson(current);
    let payloadResult: Record<string, unknown>;
    try {
      payloadResult = await runTurnFor(current, settings, messages, Date.now());
      if (payloadResult.ok === true) {
        const budget = await budgetViewFor(current.budgetPerson).catch(() => null);
        if (budget) {
          payloadResult.budget = budget.account;
          payloadResult.usage = {
            percent: Math.max(0, Math.round((100 - budget.account.percent_used) * 10) / 10),
            cost: 0, days: 0, until: 0,
          };
          if (budget.account.warning_80) payloadResult.budget_warning = true;
        }
      }
    } catch (caught) {
      const failure = caught as Error;
      payloadResult = {
        ok: false,
        code: "ASSISTANT_REQUEST_FAILED",
        detail: failure?.message || "The request stopped unexpectedly.",
        model: settings.model,
      };
    }

    const attempts = Number(claim.attempts || 1);
    const finished = payloadResult.ok === true || attempts >= 3;
    const status = payloadResult.ok === true ? "done" : finished ? "error" : "queued";
    await callPrivilegedRpc("school_assistant_job_upsert", {
      p_session_id: current.id,
      p_session_secret: current.secret,
      p_job_id: jobId,
      p_status: status,
      p_result: payloadResult,
    });
    if (!finished) {
      // Another attempt, and the queue row is ready for whichever driver
      // picks it up next.
      after(async () => {
        await fetch(new URL("/api/assistant/jobs/run", request.url), {
          method: "POST",
          headers: { "Content-Type": "application/json", cookie: request.headers.get("cookie") || "", "x-assistant-tick": isTick ? tick : "" },
          body: JSON.stringify({ job_id: jobId }),
        }).catch(() => null);
      });
    }

    if (payloadResult.ok === true || finished) {
      await notifyJob(request, current, jobId, threadId, payloadResult, String(payload.person_id || "")).catch(() => null);
    }

    return Response.json({ ok: true, status }, { headers: noStoreHeaders() });
  } catch (caught) {
    return resultErrorResponse(caught);
  }
}

/** The completion notice is a normal notification, so it also lands in the bell. */
async function notifyJob(request: NextRequest, current: { context: Record<string, unknown> }, jobId: string, threadId: string, result: Record<string, unknown>, personId: string) {
  if (!/^[0-9a-f-]{36}$/i.test(personId)) return;
  const ok = result.ok === true;
  const text = String(result.text || result.detail || "").replace(/[#*_`>]/g, "").replace(/\s+/g, " ").trim();
  const firstLine = text.split(/(?<=[.!?])\s/)[0] || "";
  await callPrivilegedRpc("school_assistant_notification_create", {
    p_person_id: personId,
    p_kind: ok ? "job_done" : "job_failed",
    p_title: ok ? "Your request finished" : "Your request failed",
    p_body: firstLine.slice(0, 180) || (ok ? "Open the chat for the answer." : "Open the chat for the reason."),
    p_url: threadId ? `/assistant?chat=${encodeURIComponent(threadId)}&job=${encodeURIComponent(jobId)}` : "/assistant",
    p_meta: { job_id: jobId, ok },
    // Work asked for in the chat answers in the chat, so it reaches the bell
    // only; the phone buzzes for work done outside the chat.
    p_push: false,
  });
  // Push it now. The minute cron would otherwise hold a finished-task notice.
  await fetch(new URL("/api/assistant/notifications/dispatch", request.url).href, {
    method: "POST",
    headers: { "Content-Type": "application/json", "x-assistant-tick": process.env.ASSISTANT_TICK_SECRET || "" },
    signal: AbortSignal.timeout(5000),
  }).catch(() => null);
}

/** A job that cannot run any more writes its reason, and the app is told. */
async function failJob(request: NextRequest, current: CurrentSession, jobId: string, threadId: string, personId: string, reason: string, code: string) {
  const result = { ok: false, code, detail: reason, text: reason, model: "" };
  await callPrivilegedRpc("school_assistant_job_upsert", {
    p_session_id: current.id,
    p_session_secret: current.secret,
    p_job_id: jobId,
    p_status: "error",
    p_result: result,
  }).catch(() => null);
  await notifyJob(request, current, jobId, threadId, result, personId).catch(() => null);
}
