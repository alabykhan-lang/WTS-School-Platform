"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { ArrowLeft, Loader2, Printer } from "lucide-react";
import { stripWeekLead, TeachingCompassMarkdown } from "./TeachingCompassMarkdown";

type Week = {
  id: number;
  week_no: number;
  topic: string;
  scheme_row: string[];
  breakdown: string;
  notes: string | null;
};
type SubjectPayload = {
  ok: boolean;
  error?: string;
  subject?: {
    id: number;
    class_key: string;
    display_name: string;
    curriculum_label: string;
    subject_key: string;
    subject_name: string;
    has_notes: boolean;
    scheme_headers: string[];
  };
  weeks?: Week[];
};

async function compassApi<T>(action: string, args: Record<string, unknown> = {}): Promise<T> {
  const response = await fetch("/api/teaching-compass", {
    method: "POST",
    credentials: "same-origin",
    headers: { "Content-Type": "application/json", Accept: "application/json" },
    body: JSON.stringify({ action, args }),
  });
  const payload = await response.json().catch(() => ({ ok: false, error: "Teaching Compass gave an unexpected reply." }));
  if (!response.ok || payload?.ok === false) {
    throw new Error(response.status === 401 ? "Your Staff Portal session has ended. Sign in again to view the print page." : (payload?.error || "This subject could not load."));
  }
  return payload as T;
}

export function TeachingCompassPrintClient({ subjectId }: { subjectId: number }) {
  const [data, setData] = useState<SubjectPayload | null>(null);
  const [error, setError] = useState("");

  useEffect(() => {
    let cancelled = false;
    if (!Number.isFinite(subjectId) || subjectId <= 0) { setError("No subject was selected."); return; }
    compassApi<SubjectPayload>("subject", { subjectId })
      .then((payload) => { if (!cancelled) setData(payload); })
      .catch((err) => { if (!cancelled) setError(err instanceof Error ? err.message : "This subject could not load."); });
    return () => { cancelled = true; };
  }, [subjectId]);

  if (error) {
    return (
      <main className="tc-print-root">
        <div className="tc-print-toolbar no-print"><Link href="/teaching-compass"><ArrowLeft size={16} aria-hidden /> Back to Teaching Compass</Link></div>
        <div className="tc-print-error" role="alert">{error}</div>
      </main>
    );
  }
  if (!data?.subject || !data.weeks) {
    return (
      <main className="tc-print-root">
        <div className="tc-print-loading"><Loader2 className="tc-spin" size={20} aria-hidden /> Preparing print view…</div>
      </main>
    );
  }

  const subject = data.subject;
  const weeks = data.weeks;
  return (
    <main className="tc-print-root">
      <div className="tc-print-toolbar no-print">
        <Link href="/teaching-compass"><ArrowLeft size={16} aria-hidden /> Back to Teaching Compass</Link>
        <button type="button" className="tc-btn tc-btn-primary" onClick={() => window.print()}><Printer size={16} aria-hidden /> Print / Save PDF</button>
      </div>

      <article className="tc-print-doc">
        <header className="tc-print-head">
          <p className="tc-eyebrow">WAY TO SUCCESS STANDARD SCHOOLS</p>
          <h1>Teaching Compass</h1>
          <p className="tc-print-meta">{subject.display_name} · {subject.curriculum_label} · {subject.subject_name} · Second Term · Weeks 1–10</p>
        </header>

        <section className="tc-print-section">
          <h2>Scheme of Work</h2>
          <div className="tc-print-table-wrap">
          <table className="tc-print-table">
            <thead>
              <tr>{(subject.scheme_headers || []).map((header, idx) => <th key={idx}>{header}</th>)}</tr>
            </thead>
            <tbody>
              {weeks.map((week) => (
                <tr key={week.id}>
                  {(subject.scheme_headers || []).map((_, idx) => <td key={idx}>{week.scheme_row[idx] || ""}</td>)}
                </tr>
              ))}
            </tbody>
          </table>
          </div>
        </section>

        <section className="tc-print-section">
          <h2>Weekly Breakdown{subject.has_notes ? " and Notes" : ""}</h2>
          {weeks.map((week) => (
            <article className="tc-print-week" key={week.id}>
              <h3>Week {week.week_no} — {week.topic}</h3>
              <div className="tc-print-part">
                <h4>Weekly breakdown</h4>
                <TeachingCompassMarkdown text={stripWeekLead(week.breakdown || "", week.week_no)} />
              </div>
              {subject.has_notes && (
                <div className="tc-print-part tc-print-notes">
                  <h4>Notes</h4>
                  <TeachingCompassMarkdown text={week.notes || ""} />
                </div>
              )}
            </article>
          ))}
        </section>
      </article>
    </main>
  );
}
