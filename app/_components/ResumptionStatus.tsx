"use client";

import { useEffect, useState } from "react";

export type SchoolStatus = {
  academic_session: string;
  term: string;
  days: number;
  today: boolean;
  switched: boolean;
};

export function useResumptionStatus() {
  const [status, setStatus] = useState<SchoolStatus | null>(null);
  useEffect(() => {
    let pending: AbortController | undefined;
    let timer: number;
    async function refresh() {
      pending?.abort();
      window.clearTimeout(timer);
      pending = new AbortController();
      const { signal } = pending;
      setStatus(null);
      // Africa/Lagos midnight is 23:00 UTC. Only the RPC decides the day and term.
      const now = Date.now();
      const midnight = new Date(now);
      midnight.setUTCHours(23, 0, 0, 0);
      if (midnight.getTime() <= now) midnight.setUTCDate(midnight.getUTCDate() + 1);
      timer = window.setTimeout(refresh, midnight.getTime() - now);
      try {
        const response = await fetch("/api/resumption-status", { cache: "no-store", credentials: "omit", signal });
        if (!response.ok) throw new Error("Calendar unavailable");
        const value: SchoolStatus = await response.json();
        if (signal.aborted) return;
        setStatus(value);
        // The first midnight read can precede the database commit.
        if (!value.switched && value.days <= 0) {
          window.clearTimeout(timer);
          timer = window.setTimeout(refresh, 30_000);
        }
      } catch {
        if (signal.aborted) return;
        window.clearTimeout(timer);
        timer = window.setTimeout(refresh, Math.min(60_000, midnight.getTime() - Date.now()));
      }
    }
    function resume() {
      if (!document.hidden) void refresh();
    }
    void refresh();
    document.addEventListener("visibilitychange", resume);
    window.addEventListener("pageshow", resume);
    return () => {
      pending?.abort();
      window.clearTimeout(timer);
      document.removeEventListener("visibilitychange", resume);
      window.removeEventListener("pageshow", resume);
    };
  }, []);
  return status;
}

export function ResumptionStatus({ status }: { status: SchoolStatus | null }) {
  if (!status) return null;
  const message = status.today ? "Resumption is today — 2nd Term"
    : !status.switched && status.days > 0
      ? `2nd Term begins in ${status.days} ${status.days === 1 ? "day" : "days"}`
      : null;
  return <div className="staffPortalContext" role="status">
    <strong>{status.academic_session} · {status.term.replaceAll("_", " ")}</strong>
    {message && <strong>{message}</strong>}
  </div>;
}
