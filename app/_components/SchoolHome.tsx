import { useEffect, useState } from "react";
import { BarChart3, FolderOpen, Bot, ArrowUpRight, RefreshCw, FileText, Wallet, Compass, CalendarCheck, Bell, ChevronDown, GraduationCap, BriefcaseBusiness } from "lucide-react";
import type { SchoolStatus } from "./ResumptionStatus";
import { classDisplayLabel } from "../../data/class-display";
import { getIndexablePublicNewsItems } from "../../data/news";

type Duty = { classKey: string; label: string };
type Sheet = { name: string; open: boolean };
type Display = { session: string; term: string; current: (Duty & { sheets: Sheet[] })[]; history: { session: string; term: string; duties: Duty[] }[] };

export function useDuties(status: SchoolStatus | null, ready: boolean) {
  const [data, setData] = useState<Display | null>(null);
  const [failed, setFailed] = useState(false);
  const [attempt, retry] = useState(0);
  const session = status?.academic_session, term = status?.term;
  useEffect(() => {
    setData(null); setFailed(false);
    if (!ready || !session || !term) return;
    let pending: AbortController | undefined;
    async function load() {
      if (document.hidden) return;
      pending?.abort(); pending = new AbortController(); const { signal } = pending;
      try {
        const res = await fetch("/api/my-duties", { signal, cache: "no-store", credentials: "same-origin" });
        const result = await res.json();
        if (!res.ok || !result.ok || result.session !== session || result.term !== term || !Array.isArray(result.current) || !Array.isArray(result.history)) throw Error();
        if (!signal.aborted) { setData(result); setFailed(false); }
      } catch { if (!signal.aborted) { setData(null); setFailed(true); } }
    }
    void load(); const timer = window.setInterval(load, 60000);
    window.addEventListener("focus", load); document.addEventListener("visibilitychange", load);
    return () => { pending?.abort(); window.clearInterval(timer); window.removeEventListener("focus", load); document.removeEventListener("visibilitychange", load); };
  }, [session, term, ready, attempt]);
  return { data: data && data.session === session && data.term === term ? data : null, failed, reload: () => retry((n) => n + 1) };
}

export function DutyCard({ view, calendar, portfolios, results, registry, management, analysis }: {
  view: ReturnType<typeof useDuties>; calendar: boolean; portfolios: string[];
  results?: string; registry?: string; management: boolean; analysis: () => void;
}) {
  const current = view.data?.current || [];
  const classes = current.filter(item => item.label.startsWith("Class teacher"));
  const subjects = current.filter(item => !item.label.startsWith("Class teacher"));
  return (
    <section className="sp-assignments" aria-labelledby="duties-heading">
      <h2 id="duties-heading">My Duties &amp; Responsibilities</h2>
      <div className="sp-groups">
        {[{ title: "Class teacher", rows: classes }, { title: "Subject teaching", rows: subjects }].map(({ title, rows }) => rows.length > 0 && (
          <details className="sp-group" key={title}>
            <summary><GraduationCap aria-hidden /><span>{title}<small>{uniqueClasses(rows)}</small></span><b>{rows.length}</b><ChevronDown aria-hidden /></summary>
            {rows.map(({ label, classKey, sheets }, i) => {
              const href = sheets.length ? results : registry;
              const content = <span>{label} · {classDisplayLabel(classKey)}</span>;
              return <div key={i} className="sp-assignment">
                {href ? <a href={href}>{content}<ArrowUpRight size={16} aria-hidden /></a> : content}
                {sheets.map((sheet, index) => <div className="sp-sheet" key={index}><span>{sheet.name}</span><strong className={sheet.open ? "is-open-text" : ""}>{sheet.open ? "Open" : "Closed"}</strong></div>)}
              </div>;
            })}
          </details>
        ))}
        {portfolios.length > 0 && <details className="sp-group">
          <summary><BriefcaseBusiness aria-hidden /><span>School portfolios<small>{portfolios[0]}</small></span><b>{portfolios.length}</b><ChevronDown aria-hidden /></summary>
          {portfolios.map(name => <div className="sp-assignment" key={name}>{name}</div>)}
        </details>}
        {management && <details className="sp-group">
          <summary><BarChart3 aria-hidden /><span>Management<small>My authorised scope</small></span><ChevronDown aria-hidden /></summary>
          <div className="sp-assignment"><button type="button" onClick={analysis}>Term analysis <ArrowUpRight size={16} aria-hidden /></button>
            {registry && <a href={registry}>Central Registry <ArrowUpRight size={16} aria-hidden /></a>}</div>
        </details>}
      </div>
      {!calendar ? <p className="sp-muted" role="status">Waiting for the school calendar…</p>
        : view.failed ? <p className="sp-muted" role="status">Duties and score entry status are unavailable. <button className="sp-btn sp-btn-ghost" onClick={view.reload}><RefreshCw size={16} aria-hidden /> Try again</button></p>
        : !view.data ? <p className="sp-muted" role="status">Loading your duties…</p>
        : !current.length && !portfolios.length && !management ? <p className="sp-muted">No duties listed for you this term.</p> : null}
    </section>
  );
}

function uniqueClasses(rows: Duty[]) {
  return [...new Set(rows.map(row => classDisplayLabel(row.classKey)))].join(", ");
}

export function DutyHistory({ view }: { view: ReturnType<typeof useDuties> }) {
  return (
    <section className="sp-card" aria-labelledby="past-duties-heading">
      <div className="sp-card-head"><div><p className="sp-eyebrow">PREVIOUS TERMS</p><h2 id="past-duties-heading">Past duties</h2></div></div>
      {!view.data ? <p className="sp-muted">{view.failed ? "Duty history is unavailable." : "Waiting for duty history…"}</p>
        : view.data.history.length ? view.data.history.map((group) => (
          <details className="sp-history-group" key={group.session + group.term}>
            <summary>{group.session} · {group.term}</summary>
            {group.duties.length ? group.duties.map((item, i) => <p key={i}><span>{classDisplayLabel(item.classKey)}</span> · {item.label}</p>) : <p className="sp-muted">No duties recorded for this term.</p>}
          </details>
        )) : <p className="sp-muted">No previous terms recorded.</p>}
    </section>
  );
}

export function Notices({ home = false }: { home?: boolean }) {
  const items = getIndexablePublicNewsItems().filter((x) => ["announcements", "examination-notices", "resumption-holiday-notices"].includes(x.category));
  if (home && !items.length) return null;
  return (
    <section className="sp-card" aria-labelledby="notices-heading">
      <h2 id="notices-heading">School Updates</h2>
      {items.length ? items.map((x) => (
        <article className="sp-notice" key={x.id}><h3>{x.title}</h3><p>{x.summary}</p></article>
      )) : <div className="sp-empty"><strong>No notices right now</strong><p>Messages from the school will appear here.</p></div>}
    </section>
  );
}

const moduleIcon = { results: BarChart3, registry: FolderOpen, assistant: Bot, exams: FileText, finance: Wallet, compass: Compass, attendance: CalendarCheck, notifications: Bell } as const;

export function ModuleCard({ href, title, description, icon, launch }: { href?: string; title: string; description: string; icon: keyof typeof moduleIcon; launch?: (label: string) => void }) {
  if (!href) return null;
  const Icon = moduleIcon[icon];
  return (
    <a className="sp-module" data-module={icon} href={href} onClick={() => launch?.(title)}>
      <span className="sp-module-icon"><Icon size={22} strokeWidth={1.75} aria-hidden /></span>
      <span className="sp-module-copy"><strong>{title}</strong><span>{description}</span></span>
      <span className="sp-module-go" aria-hidden><ArrowUpRight size={18} /></span>
    </a>
  );
}
