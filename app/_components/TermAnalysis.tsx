"use client";

import { useEffect, useRef, useState } from "react";
import Link from "next/link";
import type { SchoolStatus } from "./ResumptionStatus";
import { classDisplayLabel } from "../../data/class-display";
import styles from "./TermAnalysis.module.css";

type StudentScore = { name: string; score: number };
type SubjectSummary = { subject_name: string; complete: number; average: number | null; pass_rate: number | null };
type Analysis = {
  academic_session: string;
  term: string;
  kind: "subject" | "class";
  class_key: string;
  subject_index: number;
  analysis: {
    class_name: string;
    subject_name: string;
    expected?: number | null; // Legacy maximum of roster and recorded; not a roster.
    roster_count?: number | null;
    roster_basis?: "current_register" | "unavailable";
    recorded: number;
    complete: number;
    average: number | null;
    pass_rate: number | null;
    pass_mark: number;
    highest: number | null;
    lowest: number | null;
    ca_average: number | null;
    exam_average: number | null;
    best_students: StudentScore[];
    support_students: StudentScore[];
    subjects?: SubjectSummary[];
  };
  updated_at: string;
};
type Teacher = { person_id: string; full_name: string };
type Payload = {
  ok: true;
  can_view_all: boolean;
  teachers: Teacher[];
  person_id: string;
  current_session: string;
  current_term: string;
  analyses: Analysis[];
};

function number(value: number | null | undefined, suffix = "") {
  return value == null || !Number.isFinite(value) ? "—" : `${value.toLocaleString(undefined, { maximumFractionDigits: 1 })}${suffix}`;
}

function termLabel(term: string) {
  return term.replaceAll("_", " ").replace(/\b\w/g, (letter) => letter.toUpperCase());
}

function updatedLabel(value: string) {
  const date = new Date(value);
  return Number.isNaN(date.getTime()) ? null : date.toLocaleString();
}

function learnerWords(classKey?: string) {
  const secondary = /^(jss|ss)/i.test(String(classKey || ""));
  return { one: secondary ? "student" : "pupil", many: secondary ? "students" : "pupils", Many: secondary ? "Students" : "Pupils" };
}

function StudentList({ title, students, emptyText }: { title: string; students: StudentScore[]; emptyText?: string }) {
  return <div className={styles.students}>
    <h5>{title}</h5>
    {students.length ? <ul>{students.map((student, index) => <li key={`${student.name}-${index}`}><span>{student.name}</span><strong>{number(student.score)} / 100</strong></li>)}</ul> : <p>{emptyText || "No students listed yet."}</p>}
  </div>;
}

function rosterCount(a: Analysis["analysis"]) {
  // A legacy expected value is score-derived and cannot establish enrollment.
  return a.roster_basis === "current_register" && a.roster_count != null ? a.roster_count : null;
}

function isPartialAnalysis(item: Analysis) {
  const a = item.analysis;
  const roster = rosterCount(a);
  return a.complete < a.recorded || (roster != null && a.complete < roster)
    || (item.kind === "class" && (!a.subjects?.length || a.subjects.some((subject) => subject.complete < a.recorded || (roster != null && subject.complete < roster))));
}

function AnalysisCard({ item }: { item: Analysis }) {
  const words = learnerWords(item.class_key);
  const a = item.analysis;
  const isClass = item.kind === "class";
  const ready = a.complete > 0;
  const subjects = a.subjects || [];
  const roster = rosterCount(a);
  const incomplete = isPartialAnalysis(item);
  const partial = isPartialAnalysis(item);
  const updated = updatedLabel(item.updated_at);
  const caPercent = a.ca_average == null ? null : a.ca_average / 30 * 100;
  const examPercent = a.exam_average == null ? null : a.exam_average / 70 * 100;
  const gap = caPercent == null || examPercent == null ? null : caPercent - examPercent;
  const support = a.support_students || [];
  const belowPass = support.filter((student) => student.score < a.pass_mark);
  const weakSubjects = subjects.filter((subject) => subject.complete > 0 && subject.average != null)
    .sort((left, right) => (left.average || 0) - (right.average || 0)).slice(0, 3);

  return <article className={styles.card}>
    <div className={styles.cardHeading}>
      <div><p className={styles.kicker}>{isClass ? "Class teacher · Full class overview" : "Subject teacher"}</p><h4>{isClass ? classDisplayLabel(item.class_key, a.class_name) : a.subject_name || "Subject analysis"}</h4>{!isClass ? <p>{classDisplayLabel(item.class_key, a.class_name)}</p> : null}</div>
      <span className={`${styles.badge} ${!ready || partial ? styles.pending : ""}`}>{!ready ? "Pending marks" : partial ? "Partial analysis" : rosterCount(a) == null ? "Coverage not verified" : "Available"}</span>
    </div>
    <p className={styles.readiness}>Roster: {roster == null ? "unavailable" : roster} · Recorded: {a.recorded} · Completed: {a.complete} {roster == null ? "· Coverage not verified" : ""} {isClass ? `${words.many} included in the overview` : "with complete marks"}.</p>
    {!isClass ? <p className={styles.note}>A complete result needs CA1, CA2, CA3 and exam marks. A recorded zero counts as a mark.</p> : <p className={styles.notice}>Each {words.one}’s class score is their average across completed subjects only. {incomplete || !ready ? "This full class overview is incomplete; missing subject results can change averages, pass rates and rankings." : `Check subject coverage below before comparing ${words.many}; their averages may cover different sets of subjects.`}</p>}
    {!ready ? <p className={styles.notice}>Analysis is pending. No complete {isClass ? "subject results are available for this overview" : `${words.one} results are available`} yet. This view updates automatically as CA and exam marks arrive from the Results System. There is nothing to fill in or submit here.</p> : <>
      <dl className={styles.metrics}>
        <div><dt>Average / 100</dt><dd>{number(a.average)}</dd></div>
        <div><dt>Pass rate</dt><dd>{number(a.pass_rate, "%")}</dd></div>
        <div><dt>Highest / 100</dt><dd>{number(a.highest)}</dd></div>
        <div><dt>Lowest / 100</dt><dd>{number(a.lowest)}</dd></div>
      </dl>
      <div className={styles.prose}>
        {isClass && weakSubjects.length ? <p><strong>Subjects to review first:</strong> {weakSubjects.map((subject) => `${subject.subject_name} (average ${number(subject.average)} / 100; pass rate ${number(subject.pass_rate, "%")})`).join("; ")}. These have the lowest available averages. Meet their teachers to review students’ work, identify difficult topics and plan revision early next term.</p> : null}
        <p>{a.average == null ? "An average is not available yet." : `The ${isClass ? "class" : "subject"} average is ${number(a.average)} out of 100, ${a.average >= a.pass_mark ? "at or above" : "below"} the ${a.pass_mark}-mark pass threshold.`} {a.pass_rate == null ? "The pass rate is not available yet." : `${number(a.pass_rate, "%")} of students included in this analysis reached at least ${a.pass_mark} out of 100.`} {incomplete ? "These figures describe the results available so far and may change as remaining marks arrive." : "Use both the average and pass rate to judge overall performance; the average alone can hide students who need support."}</p>
        {!isClass ? <p>CA average: <strong>{number(a.ca_average)} / 30</strong>. Exam average: <strong>{number(a.exam_average)} / 70</strong>. {gap == null ? "Both averages are needed to compare CA and exam performance." : `On the same percentage scale, CA is ${number(caPercent, "%")} and exam performance is ${number(examPercent, "%")}. ${Math.abs(gap) < 1 ? "Performance is similar across both components. Continue balanced practice and feedback." : gap > 0 ? "Exam performance is weaker. Review exam scripts, practise timed responses and check how students apply learning independently." : "CA performance is weaker. Review ongoing assessment completion, provide regular practice and give prompt feedback."}`} These totals do not identify weak topics; use students’ actual work to plan targeted teaching.</p> : <p>Review subject coverage and performance together below. Prioritise subjects with low averages or pass rates, coordinate with their teachers, and check missing results before drawing conclusions about the whole class.</p>}
        <p><strong>What to do next term or session:</strong> {belowPass.length ? "Start with the students below the pass mark. Review their work individually, plan short weekly revision sessions and check progress with a short assessment each fortnight." : support.length ? "Review the students with the lowest available scores for support needs, even where they have reached the pass mark. Revisit their difficult work early and check progress with short regular assessments." : "Review individual results before deciding who needs extra help."} Recognise the strongest results and offer more challenging work. Lists include {words.many} with tied scores.</p>
      </div>
      <div className={styles.studentGrid}>
        <StudentList title="Strongest results" students={a.best_students || []} emptyText={`No ${words.many} listed yet.`} />
        <StudentList title={`${words.Many} to review for support`} students={support} emptyText={`No ${words.many} listed yet.`} />
      </div>
    </>}
    <p className={styles.note}>{roster == null ? "Roster unavailable: this saved analysis has no verified roster provenance. " : "Roster uses the current register, not a historical term register. "}Recorded means a student has a score row; completed means all four components are present for at least one included subject. Matching counts alone do not verify roster membership or full subject coverage.</p>
    {isClass ? <div className={styles.subjects}>
      <h5>Subject coverage and performance</h5>
      {subjects.length ? <div className={styles.tableWrap} tabIndex={0} role="region" aria-label={`${classDisplayLabel(item.class_key, a.class_name)} subject performance`}><table><thead><tr><th scope="col">Subject</th><th scope="col">Complete {words.many}</th><th scope="col">Average / 100</th><th scope="col">Pass rate</th></tr></thead><tbody>{subjects.map((subject, index) => <tr key={`${subject.subject_name}-${index}`}><th scope="row">{subject.subject_name}</th><td>{subject.complete}{roster == null ? "" : ` / ${roster}`}</td><td>{subject.complete ? number(subject.average) : "—"}</td><td>{subject.complete ? number(subject.pass_rate, "%") : "—"}</td></tr>)}</tbody></table></div> : <p>Subject summaries are not available yet. The class overview is awaiting subject coverage.</p>}
    </div> : null}
    {updated ? <p className={styles.updated}>Analysis updated <time dateTime={item.updated_at}>{updated}</time></p> : null}
  </article>;
}

function analysisKey(item: Analysis) {
  return JSON.stringify([item.academic_session, item.term, item.kind, item.class_key, item.subject_index]);
}

function AnalysisRows({ items, teacher }: { items: Analysis[]; teacher: string }) {
  return <ul className={styles.rows}>{items.map((item) => {
    const a = item.analysis;
    const partial = isPartialAnalysis(item);
    const query = new URLSearchParams({ item: analysisKey(item) });
    if (teacher) query.set("teacher", teacher);
    return <li key={analysisKey(item)}><Link className={styles.row} href={`/workspace/analysis?${query}`}>
      <span className={styles.rowTitle}><strong>{item.kind === "class" ? "Full class overview" : a.subject_name || "Subject analysis"}</strong><small>{classDisplayLabel(item.class_key, a.class_name)}</small></span>
      <span className={`${styles.badge} ${!a.complete || partial ? styles.pending : ""}`}>{!a.complete ? "Pending marks" : partial ? "Partial analysis" : rosterCount(a) == null ? "Coverage not verified" : "Available"}</span>
      <span className={styles.rowMetric}><small>Average / 100</small><strong>{number(a.average)}</strong></span>
      <span className={styles.rowMetric}><small>Pass rate</small><strong>{number(a.pass_rate, "%")}</strong></span>
      <span className={styles.chevron} aria-hidden="true">›</span>
    </Link></li>;
  })}</ul>;
}

export function TermAnalysis({ status, detail, historyIntro, mode = "both", initialTeacher = "" }: { historyIntro?: React.ReactNode; mode?: "current" | "history" | "both"; status: SchoolStatus | null; detail?: string; initialTeacher?: string }) {
  const [teacher, setTeacher] = useState(initialTeacher);
  const [directory, setDirectory] = useState<{ canViewAll: boolean; teachers: Teacher[] }>({ canViewAll: false, teachers: [] });
  const [result, setResult] = useState<{ teacher: string; payload: Payload } | null>(null);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState("");
  const refresh = useRef<() => void>(() => {});
  const controller = useRef<AbortController | null>(null);

  useEffect(() => {
    let active = true;
    async function load() {
      controller.current?.abort();
      const request = new AbortController();
      controller.current = request;
      setLoading(true);
      setError("");
      try {
        const response = await fetch(`/api/term-analysis${teacher ? `?teacher=${encodeURIComponent(teacher)}` : ""}`, { credentials: "same-origin", cache: "no-store", headers: { Accept: "application/json" }, signal: request.signal });
        const payload = await response.json();
        if (!response.ok || payload?.ok !== true || !Array.isArray(payload.analyses)) throw new Error("REQUEST_FAILED");
        if (!active || request.signal.aborted) return;
        setResult({ teacher, payload: payload as Payload });
        setDirectory({ canViewAll: payload.can_view_all === true, teachers: payload.teachers || [] });
      } catch {
        if (active && !request.signal.aborted) setError("Term analysis could not be refreshed. Please try again.");
      } finally {
        if (active && !request.signal.aborted) setLoading(false);
      }
    }
    refresh.current = () => { void load(); };
    void load();
    const interval = window.setInterval(() => { if (document.visibilityState === "visible") void load(); }, 60_000);
    const onFocus = () => { void load(); };
    window.addEventListener("focus", onFocus);
    return () => {
      active = false;
      controller.current?.abort();
      window.clearInterval(interval);
      window.removeEventListener("focus", onFocus);
    };
  }, [teacher]);

  const data = result?.teacher === teacher ? result.payload : null;
  const isCurrent = (item: Analysis) => status && item.academic_session === status.academic_session && item.term === status.term;
  const current = data?.analyses.filter(isCurrent) || [];
  const history = new Map<string, { session: string; term: string; items: Analysis[] }>();
  for (const item of data?.analyses || []) {
    if (isCurrent(item)) continue;
    const key = JSON.stringify([item.academic_session, item.term]);
    const group = history.get(key) || { session: item.academic_session, term: item.term, items: [] };
    group.items.push(item);
    history.set(key, group);
  }
  const termOrder = (value: string) => /third|3/i.test(value) ? 3 : /second|2/i.test(value) ? 2 : /first|1/i.test(value) ? 1 : 0;
  const historyGroups = [...history.values()].sort((a, b) => b.session.localeCompare(a.session, undefined, { numeric: true }) || termOrder(b.term) - termOrder(a.term) || b.term.localeCompare(a.term));
  const selectedName = directory.teachers.find((item) => item.person_id === teacher)?.full_name;
  const selected = data?.analyses.find((item) => analysisKey(item) === detail);
  const dashboardUrl = `/workspace${teacher ? `?teacher=${encodeURIComponent(teacher)}` : ""}#term-analysis`;

  return <>
  {mode !== "history" && <section id="term-analysis" className={`sp-card sp-analysis ${styles.section}`} aria-labelledby="term-analysis-heading">
    {detail !== undefined ? <Link className={styles.backLink} href={dashboardUrl}>← My Term Analysis</Link> : null}
    <div className="staffPortalSectionHeading"><div><p className="staffPortalKicker">RESULTS AND PROGRESS</p><h2 id="term-analysis-heading">{detail !== undefined ? "Term analysis details" : "My Term Analysis"}</h2></div><p>{detail !== undefined ? "Your full report and guidance. Read-only and updated as marks become available." : "Select a subject or class to open its full analysis."}</p></div>
    <div className={styles.toolbar}>
      {directory.canViewAll && detail === undefined ? <label className={styles.teacherLabel} htmlFor="term-analysis-teacher">View teacher<select id="term-analysis-teacher" value={teacher} onChange={(event) => { controller.current?.abort(); setTeacher(event.target.value); setError(""); setLoading(true); }}><option value="">My analysis</option>{directory.teachers.map((item) => <option key={item.person_id} value={item.person_id}>{item.full_name}</option>)}</select></label> : <p>Only authorised teaching responsibilities are shown.</p>}
      <button className={styles.button} type="button" onClick={() => refresh.current()} disabled={loading}>{loading ? "Refreshing…" : "Refresh analysis"}</button>
    </div>
    <p className={styles.refreshNote} role="status">{loading ? "Checking for available results…" : "Refreshes every 60 seconds while visible and when you return to this window."}</p>
    {error ? <div className={styles.error} role="alert"><p>{error} {data ? "The figures below are from the last successful refresh and may be out of date." : ""}</p><button className={styles.button} type="button" onClick={() => refresh.current()} disabled={loading}>Try again</button></div> : null}
    {data ? <>
      {teacher ? <p className={styles.viewing}>Viewing {selectedName || "selected teacher"}</p> : null}
      {detail !== undefined ? selected ? <>
        <h3 className={styles.groupHeading}>{selected.academic_session} · {termLabel(selected.term)}</h3>
        <AnalysisCard item={selected} />
      </> : <p className={styles.empty}>This analysis is not available for this profile. Return to My Term Analysis to choose an available report.</p> : <>
        {status && <>
          <h3 className={styles.groupHeading}>Current term · {status.academic_session} · {termLabel(status.term)}</h3>
          {current.length ? <AnalysisRows items={current} teacher={teacher} /> : <p className={styles.empty}>No current-term analysis is available yet. Assigned subjects and classes will appear as their analysis becomes available.</p>}
        </>}

      </>}
    </> : !loading && !error ? <p className={styles.empty}>No analysis is available yet.</p> : null}
  </section>}
  {historyIntro}
  {mode !== "current" && status && data && <section className="sp-card sp-analysis sp-past">{teacher && <p className="sp-muted">Analyses for {selectedName || "selected teacher"}</p>}<h2 className="sp-history-title">Past term analyses</h2><div className={styles.history}>{historyGroups.length ? historyGroups.map((group) => <details key={JSON.stringify([group.session, group.term])}><summary>{group.session} · {termLabel(group.term)} <span>({group.items.length} {group.items.length === 1 ? "analysis" : "analyses"})</span></summary><AnalysisRows items={group.items} teacher={teacher} /></details>) : <p className={styles.refreshNote}>No other term analysis is available.</p>}</div></section>}
  </>;
}