"use client";

import Link from "next/link";
import { useCallback, useEffect, useMemo, useState } from "react";
import { ArrowLeft, BookOpenText, ChevronLeft, ChevronRight, Download, FileText, Flag, Loader2, ShieldCheck } from "lucide-react";
import { stripWeekLead, TeachingCompassMarkdown } from "./TeachingCompassMarkdown";

type SubjectSummary = {
  id: number;
  subject_key: string;
  subject_name: string;
  has_notes: boolean;
  sort_order: number;
  total_weeks: number;
};
type ClassSummary = {
  class_key: string;
  display_name: string;
  curriculum_label: string;
  sort_order: number;
  subjects: SubjectSummary[];
};
type StatePayload = {
  ok: boolean;
  code?: string;
  error?: string;
  actor?: { person_id: string; name: string; is_management: boolean; role_label: string };
  academic_session?: string;
  term_name?: string;
  classes?: ClassSummary[];
};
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
  code?: string;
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
    flags: string[] | null;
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
    if (response.status === 401) throw new Error("Your Staff Portal session has ended. Sign in again to continue.");
    throw new Error(typeof payload?.error === "string" && payload.error ? payload.error : "Teaching Compass is temporarily unavailable. Try again shortly.");
  }
  return payload as T;
}

export function TeachingCompassClient() {
  const [state, setState] = useState<StatePayload | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const [classKey, setClassKey] = useState("");
  const [subjectId, setSubjectId] = useState<number | null>(null);
  const [subject, setSubject] = useState<SubjectPayload | null>(null);
  const [subjectLoading, setSubjectLoading] = useState(false);
  const [subjectError, setSubjectError] = useState("");
  const [weekNo, setWeekNo] = useState(1);

  const loadState = useCallback(async () => {
    try {
      const payload = await compassApi<StatePayload>("state");
      setState(payload);
      setError("");
      setClassKey((current) => {
        const classes = payload.classes || [];
        if (current && classes.some((item) => item.class_key === current)) return current;
        return classes[0]?.class_key || "";
      });
    } catch (err) {
      setError(err instanceof Error ? err.message : "Teaching Compass could not load.");
    } finally {
      setLoading(false);
    }
  }, []);

  useEffect(() => { void loadState(); }, [loadState]);

  const classes = state?.classes || [];
  const activeClass = useMemo(() => classes.find((item) => item.class_key === classKey) || null, [classes, classKey]);
  const subjects = activeClass?.subjects || [];

  useEffect(() => {
    if (!activeClass) { setSubjectId(null); return; }
    setSubjectId((current) => {
      if (current && activeClass.subjects.some((item) => item.id === current)) return current;
      return activeClass.subjects[0]?.id ?? null;
    });
  }, [activeClass]);

  useEffect(() => {
    if (!subjectId) { setSubject(null); return; }
    let cancelled = false;
    setSubjectLoading(true); setSubjectError("");
    compassApi<SubjectPayload>("subject", { subjectId })
      .then((payload) => { if (!cancelled) { setSubject(payload); setWeekNo(1); } })
      .catch((err) => { if (!cancelled) setSubjectError(err instanceof Error ? err.message : "This subject could not load."); })
      .finally(() => { if (!cancelled) setSubjectLoading(false); });
    return () => { cancelled = true; };
  }, [subjectId]);

  const weeks = subject?.weeks || [];
  const currentWeek = weeks.find((item) => item.week_no === weekNo) || weeks[0] || null;
  const isManagement = state?.actor?.is_management === true;
  const flags = isManagement && Array.isArray(subject?.subject?.flags) ? subject!.subject!.flags! : [];

  if (loading) {
    return (
      <main className="tc-root" id="main-content" aria-busy="true">
        <div className="tc-shell tc-loading"><Loader2 className="tc-spin" size={22} aria-hidden /><span>Loading Teaching Compass…</span></div>
      </main>
    );
  }

  if (error || !state) {
    return (
      <main className="tc-root" id="main-content">
        <div className="tc-shell">
          <Link className="tc-back" href="/workspace"><ArrowLeft size={17} aria-hidden /> Staff Portal</Link>
          <section className="tc-card tc-empty" role="alert">
            <h1>Teaching Compass could not load</h1>
            <p>{error || "Please try again."}</p>
            <Link className="tc-btn tc-btn-primary" href="/workspace">Back to Staff Portal</Link>
          </section>
        </div>
      </main>
    );
  }

  const noClasses = classes.length === 0;
  const downloadHref = subject?.subject ? `/api/teaching-compass/pdf?subject=${subject.subject.id}` : "#";

  return (
    <main className="tc-root" id="main-content">
      <div className="tc-shell">
        <header className="tc-header">
          <div className="tc-header-top">
            <Link className="tc-back" href="/workspace"><ArrowLeft size={17} aria-hidden /> Staff Portal</Link>
            <span className="tc-session-chip">{state.academic_session || "2026/2027"} · {state.term_name || "2nd Term"}</span>
          </div>
          <div className="tc-title-row">
            <div className="tc-title-icon"><BookOpenText size={24} aria-hidden /></div>
            <div>
              <p className="tc-eyebrow">WAY TO SUCCESS STANDARD SCHOOLS</p>
              <h1>Teaching Compass</h1>
              <p className="tc-subtitle">Scheme of work, weekly breakdown and notes</p>
            </div>
          </div>
          <div className="tc-actor-line">
            <span>{state.actor?.name || "Staff member"} · {state.actor?.role_label || ""}</span>
            <span className="tc-actor-note">{isManagement ? "All classes" : "Your assigned class"}</span>
          </div>
        </header>

        {noClasses ? (
          <section className="tc-card tc-empty">
            <h2>No class assigned yet</h2>
            <p>Your Teaching Compass classes appear here once management assigns your class in the Central Registry.</p>
          </section>
        ) : (
          <>
            <section className="tc-controls" aria-label="Choose class and subject">
              <div className="tc-control-row">
                <label className="tc-field" htmlFor="tc-class">
                  <span>Class</span>
                  <select id="tc-class" value={classKey} onChange={(event) => { setClassKey(event.target.value); setSubjectId(null); }}>
                    {classes.map((cls) => <option key={cls.class_key} value={cls.class_key}>{cls.display_name} — {cls.curriculum_label}</option>)}
                  </select>
                </label>
                <div className="tc-class-label">
                  <strong>{activeClass?.display_name}</strong>
                  <span>{activeClass?.curriculum_label}</span>
                </div>
              </div>

              <div className="tc-subject-tabs" role="tablist" aria-label="Subjects">
                {subjects.map((item) => {
                  const selected = item.id === subjectId;
                  return (
                    <button key={item.id} type="button" role="tab" aria-selected={selected} className={`tc-subject-tab ${selected ? "is-active" : ""}`} onClick={() => setSubjectId(item.id)}>
                      <span>{item.subject_name}</span>
                    </button>
                  );
                })}
              </div>
            </section>

            {subjectLoading && (
              <section className="tc-card tc-empty"><Loader2 className="tc-spin" size={20} aria-hidden /><p>Loading {subjects.find((item) => item.id === subjectId)?.subject_name || "subject"}…</p></section>
            )}
            {subjectError && <section className="tc-card tc-empty" role="alert"><p>{subjectError}</p></section>}

            {!subjectLoading && !subjectError && subject?.subject && currentWeek && (
              <>
                <section className="tc-subject-bar">
                  <div>
                    <p className="tc-eyebrow">{subject.subject.display_name} · {subject.subject.curriculum_label}</p>
                    <h2>{subject.subject.subject_name}</h2>
                  </div>
                  <a className="tc-btn tc-btn-print" href={downloadHref} download>
                    <Download size={17} aria-hidden /> Download PDF
                  </a>
                </section>

                <section className="tc-card tc-scheme-card" aria-labelledby="tc-scheme-title">
                  <div className="tc-section-head">
                    <div>
                      <p className="tc-eyebrow">SCHEME OF WORK</p>
                      <h2 id="tc-scheme-title">Scheme table</h2>
                    </div>
                    <span className="tc-muted">Tap a row to open its week</span>
                  </div>
                  <div className="tc-table-wrap">
                    <table className="tc-table tc-scheme-table">
                      <thead>
                        <tr>{(subject.subject.scheme_headers || []).map((header, idx) => <th key={idx}>{header}</th>)}</tr>
                      </thead>
                      <tbody>
                        {weeks.map((week) => (
                          <tr key={week.week_no} className={`tc-scheme-row ${week.week_no === weekNo ? "is-selected" : ""}`} onClick={() => setWeekNo(week.week_no)}>
                            {(subject.subject!.scheme_headers || []).map((_, idx) => (
                              <td key={idx}>{idx === 0 ? <button type="button" className="tc-week-link" onClick={() => setWeekNo(week.week_no)}>{week.scheme_row[idx] || String(week.week_no)}</button> : week.scheme_row[idx] || ""}</td>
                            ))}
                          </tr>
                        ))}
                      </tbody>
                    </table>
                  </div>
                </section>

                <section className="tc-week-card" aria-labelledby="tc-week-title">
                  <div className="tc-week-top">
                    <div>
                      <p className="tc-eyebrow">WEEK {currentWeek.week_no} OF 10</p>
                      <h2 id="tc-week-title">{currentWeek.topic}</h2>
                    </div>
                    <div className="tc-week-arrows">
                      <button type="button" className="tc-icon-btn" aria-label="Previous week" onClick={() => setWeekNo((n) => Math.max(1, n - 1))} disabled={weekNo <= 1}><ChevronLeft size={20} aria-hidden /></button>
                      <button type="button" className="tc-icon-btn" aria-label="Next week" onClick={() => setWeekNo((n) => Math.min(10, n + 1))} disabled={weekNo >= 10}><ChevronRight size={20} aria-hidden /></button>
                    </div>
                  </div>

                  <div className="tc-week-nav" role="navigation" aria-label="Weeks">
                    {Array.from({ length: 10 }, (_, idx) => idx + 1).map((n) => (
                      <button key={n} type="button" className={`tc-week-dot ${n === weekNo ? "is-active" : ""}`} onClick={() => setWeekNo(n)} aria-label={`Week ${n}`} aria-current={n === weekNo ? "step" : undefined}>
                        <span>{n}</span>
                      </button>
                    ))}
                  </div>

                  <section className="tc-content-section" aria-labelledby="tc-breakdown-title">
                    <p className="tc-eyebrow">WEEKLY BREAKDOWN</p>
                    <h3 id="tc-breakdown-title">Week {currentWeek.week_no} breakdown</h3>
                    <TeachingCompassMarkdown text={stripWeekLead(currentWeek.breakdown || "", currentWeek.week_no)} />
                  </section>

                  {subject.subject.has_notes ? (
                    <section className="tc-content-section tc-notes-section" aria-labelledby="tc-notes-title">
                      <p className="tc-eyebrow">CONTENT NOTES</p>
                      <h3 id="tc-notes-title">Week {currentWeek.week_no} notes</h3>
                      <TeachingCompassMarkdown text={currentWeek.notes || ""} />
                    </section>
                  ) : (
                    <section className="tc-content-section">
                      <p className="tc-no-notes"><FileText size={16} aria-hidden /> Mathematics and English Studies are scheme and weekly breakdown only — teach from the school approved textbook.</p>
                    </section>
                  )}

                  {isManagement && flags.length > 0 && (
                    <details className="tc-flags">
                      <summary><Flag size={16} aria-hidden /> Admin flags and vetting notes ({flags.length})</summary>
                      <div className="tc-flags-body">
                        <p className="tc-muted"><ShieldCheck size={14} aria-hidden /> Management only — not shown to teachers or in the downloaded PDF.</p>
                        {flags.map((flag, idx) => <TeachingCompassMarkdown key={idx} text={flag} />)}
                      </div>
                    </details>
                  )}
                </section>
              </>
            )}
          </>
        )}

        <footer className="tc-footer">
          <Link href="/workspace">← Back to Staff Portal</Link>
          <span>Teaching Compass · MOA Digital Concepts</span>
        </footer>
      </div>
    </main>
  );
}
