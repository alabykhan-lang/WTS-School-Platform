"use client";
import { useCallback, useEffect, useMemo, useRef, useState, type ReactNode } from "react";
import {
ArrowDownLeft, ArrowUpRight, Building2, Banknote, BookOpenText, CalendarDays, Check,
ChevronLeft, ChevronRight, Download, FileText, Lock, Pencil, Plus, Printer,
HeartHandshake, Search, Settings, ShieldCheck, Trash2, Undo2, Users, X,
} from "lucide-react";
import {
  downloadListPdf, downloadReceiptPdf,
  type ListDocument, type ReceiptDocument,
} from "./finance-pdf";

// The school's real crest, bundled in /public/finance.
const schoolLogo = "/finance/wts-school-logo.jpg";

// Live data shapes mirror the approved prototype, keyed to the Registry pupil ID.
export type FinState = {
  private: boolean;
  rosterLoaded: boolean;
  periods: { id: number; session: string; term: string; sort: number; isCurrent: boolean }[];
  currentPeriodId: number;
  levelCharges: { id: number; periodId: number; level: string; chargeId: number; amount: number; isOn: boolean }[];
  carryovers: { id: number; periodId: number; pupilId: string; amount: number }[];
  graceEvents: { id: number; pupilId: string; periodId: number; action: string; category: string; note: string; actor: string; date: string }[];
  charges: { id: number; name: string; amount: number }[];
  pupils: { id: string; name: string; className: string; admno: string }[];
  payments: { id: number; pupilId: string; chargeId: number; amount: number; date: string; receiptNo: string; receivedBy: string; method: string; periodId: number }[];
  reversals: { id: number; paymentId: number; amount: number; date: string; reason: string; note: string; correctedBy: string }[];
  moneyOut: { id: number; date: string; paidTo: string; purpose: string; paidFrom: string; recordedBy: string; amount: number; periodId: number }[];
  names: { temporaryBursar: string; permanentBursar: string; proprietor: string };
  actor: { person_id: string; name: string; role: string; site: string | null; is_proprietor: boolean; label: string };
  staff: { id: string; name: string; designation: string; role: string }[];
};
type State = FinState;
type Pupil = State["pupils"][number];
type PaymentLine = State["payments"][number];
type Reversal = State["reversals"][number];
type GraceEvent = State["graceEvents"][number];
type Person = "Temporary Site Bursar" | "Permanent Site Bursar" | "Proprietor";
type Site = "Temporary Site" | "Permanent Site";

const FIELDS: Record<string, any> = {
  setGrace: { note: {} }, addFeeCategory: { name: {} },
  updateLevelCharges: { charges: { amount: {} } },
  updateNames: { temporaryBursar: {}, permanentBursar: {} },
  recordPayment: { lines: { amount: {} } },
  recordMoneyOut: { amount: {}, paidTo: {}, purpose: {} },
  addPupil: { name: {} }, recordReversal: { amount: {}, note: {} },
};

async function finApi(action: string, args: Record<string, unknown> = {}) {
  const response = await fetch("/api/finance", {
    method: "POST", credentials: "same-origin",
    headers: { "Content-Type": "application/json", Accept: "application/json" },
    body: JSON.stringify({ action, args }),
  });
  const payload = await response.json().catch(() => ({ ok: false, error: "The finance service gave an unexpected reply." }));
  if (!response.ok || payload?.ok === false) {
    if (response.status === 401) throw new Error("Your Staff Portal session has ended. Sign in again.");
    throw new Error(typeof payload?.error === "string" && payload.error ? payload.error : "The finance service is temporarily unavailable. Try again shortly.");
  }
  return payload;
}

const api = {
  getState: (_a: unknown) => finApi("getState") as Promise<State>,
  setGrace: (a: any) => finApi("setGrace", a),
  setFeeCategoryOn: (a: any) => finApi("setFeeCategoryOn", a),
  addFeeCategory: (a: any) => finApi("addFeeCategory", a),
  updateLevelCharges: (a: any) => finApi("updateLevelCharges", a),
  proceedToNextTerm: (a: any) => finApi("proceedToNextTerm", a),
  updateNames: (a: any) => finApi("updateNames", a),
  recordPayment: (a: any) => finApi("recordPayment", a),
  recordMoneyOut: (a: any) => finApi("recordMoneyOut", a),
  recordReversal: (a: any) => finApi("recordReversal", a),
  setRole: (a: any) => finApi("setRole", a),
  addPupil: (a: any) => finApi("addPupil", a),
  updatePupil: (a: any) => finApi("updatePupil", a),
  deletePupil: (a: any) => finApi("deletePupil", a),
};

type QueryState = { data?: State; error?: Error; isPending: boolean };
const refreshListeners = new Set<(s?: State) => void>();
function pushState(s?: State) { refreshListeners.forEach((f) => f(s)); }

function useFinState() {
  const [state, setState] = useState<QueryState>({ isPending: true });
  const load = useCallback(async () => {
    try {
      const data = await api.getState({});
      setState({ data, isPending: false });
      return data;
    } catch (error) {
      setState({ error: error instanceof Error ? error : new Error("The finance records could not open."), isPending: false });
      return undefined;
    }
  }, []);
  const refetch = useCallback(() => { void load(); }, [load]);
  useEffect(() => {
    void load();
    const listener = (s?: State) => {
      if (s) setState({ data: s, isPending: false });
      else void load();
    };
    refreshListeners.add(listener);
    return () => { refreshListeners.delete(listener); };
  }, [load]);
  return { ...state, refetch };
}

function useInvalidate() {
  return useCallback(async () => {
    try { const data = await api.getState({}); pushState(data); } catch { pushState(); }
  }, []);
}

function useMutation<TArgs = void, TRes = any>({
  mutationFn, onSuccess, onError,
}: {
  mutationFn: (args: TArgs) => Promise<TRes>;
  onSuccess?: (res: TRes, args: TArgs) => void | Promise<void>;
  onError?: (error: Error) => void;
}) {
  const [isPending, setPending] = useState(false);
  const run = useCallback(async (args: TArgs) => {
    setPending(true);
    try {
      const result = await mutationFn(args);
      await onSuccess?.(result, args);
      return result;
    } catch (error) {
      const err = error instanceof Error ? error : new Error(String(error));
      onError?.(err);
      throw err;
    } finally {
      setPending(false);
    }
  }, [mutationFn, onSuccess, onError]);
  return {
    isPending,
    mutate: (args: TArgs) => { void run(args).catch(() => {}); },
    mutateAsync: run,
  };
}







const SITES: Site[] = ["Temporary Site", "Permanent Site"];
// Lines saved together share one receipt — together they are one payment.
interface PaymentGroup {
  receiptNo: string; pupilId: string; date: string; periodId: number;
  receivedBy: string; method: string; lines: PaymentLine[];
  total: number; corrected: number; net: number;
}
type Tab = "today" | "classes" | "cash" | "settings";

const CLASSES = [
  "Creche", "KG 1", "KG 2", "Nursery 1", "Nursery 2",
  "Primary 1", "Primary 2", "Primary 3", "Primary 4", "Primary 5",
  "JSS 1", "JSS 2", "JSS 3", "SS1 General",
  "SS2 Arts", "SS2 Business", "SS2 Science",
  "SS3 Arts", "SS3 Business", "SS3 Science",
];
const isSecondary = (c: string) => CLASSES.indexOf(c) >= 10;
// The site follows the class automatically — nobody ever chooses a site.
// Temporary Site: early childhood to Primary 1. Permanent Site: Primary 2
// to SS3.
const siteFor = (className: string): Site =>
  CLASSES.indexOf(className) >= 0 && CLASSES.indexOf(className) < 6
    ? "Temporary Site" : "Permanent Site";
const bursarFor = (site: Site): Person =>
  site === "Temporary Site" ? "Temporary Site Bursar" : "Permanent Site Bursar";
const bursarForClass = (className: string) => bursarFor(siteFor(className));
const siteClasses = (site: Site) => CLASSES.filter((c) => siteFor(c) === site);
const shortRole = (person: string) =>
  person === "Temporary Site Bursar" ? "Temporary Bursar"
    : person === "Permanent Site Bursar" ? "Permanent Bursar" : person;
/** A bursar's own name once set in Settings, otherwise his role. */
function personLabel(data: State, person: string): string {
  if (person === "Temporary Site Bursar") return data.names.temporaryBursar || person;
  if (person === "Permanent Site Bursar") return data.names.permanentBursar || person;
  return person;
}
const personShort = (data: State, person: Person) =>
  personLabel(data, person) === person ? shortRole(person) : personLabel(data, person);

/**
 * What one view may see. A bursar gets only his own site's pupils, their
 * payments (whoever received them, so a parent's transfer to the Proprietor
 * still shows on the pupil), and his own money out.
 * The other site is removed here, once, so no screen, search, list or
 * receipt can show it. The Proprietor sees everything — both sites.
 */
function scopeData(data: State, site: Site | null): State {
  if (!site) return data;
  const bursar = bursarFor(site);
  const pupils = data.pupils.filter((x) => siteFor(x.className) === site);
  const pupilIds = new Set(pupils.map((x) => x.id));
  const payments = data.payments.filter((x) => pupilIds.has(x.pupilId));
  const lineIds = new Set(payments.map((x) => x.id));
  return {
    ...data, pupils, payments,
    reversals: data.reversals.filter((x) => lineIds.has(x.paymentId)),
    carryovers: data.carryovers.filter((x) => pupilIds.has(x.pupilId)),
    graceEvents: data.graceEvents.filter((x) => pupilIds.has(x.pupilId)),
    moneyOut: data.moneyOut.filter((x) => x.paidFrom === bursar),
  };
}
// Charges are set by level, separately for every term.
const LEVELS = ["Early Childhood", "Primary", "Junior Secondary", "Senior Secondary"] as const;
type Level = (typeof LEVELS)[number];
const levelFor = (className: string): Level => {
  const i = CLASSES.indexOf(className);
  return i < 5 ? "Early Childhood" : i < 10 ? "Primary"
    : i < 13 ? "Junior Secondary" : "Senior Secondary";
};
const levelClasses: Record<Level, string> = {
  "Early Childhood": "Creche, KG 1, KG 2, Nursery 1, Nursery 2",
  "Primary": "Primary 1 to Primary 5",
  "Junior Secondary": "JSS 1 to JSS 3",
  "Senior Secondary": "SS1 to SS3, all arms",
};
// Payment line chargeId 0 = "Previous balance".
const PREVIOUS = 0;
const periodOf = (data: State, periodId: number) =>
  data.periods.find((x) => x.id === periodId);
const periodLabel = (data: State, periodId: number) => {
  const x = periodOf(data, periodId);
  return x ? `${x.session} · ${x.term}` : "";
};
/** 1st -> 2nd -> 3rd, then 1st Term of the next session. */
function nextPeriodOf(session: string, term: string) {
  if (term === "1st Term") return { session, term: "2nd Term" };
  if (term === "2nd Term") return { session, term: "3rd Term" };
  const start = Number(session.split("/")[0]);
  const first = Number.isFinite(start) ? start + 1 : 2027;
  return { session: `${first}/${first + 1}`, term: "1st Term" };
}
const termFor = (c: string) => (isSecondary(c) ? "student" : "pupil");
const naira = (n: number) => `₦${Math.abs(n).toLocaleString("en-NG")}`;
const signedNaira = (n: number) => (n < 0 ? `−${naira(n)}` : naira(n));
const localToday = () => new Intl.DateTimeFormat("en-CA").format(new Date());
function shiftDate(iso: string, days: number) {
  const d = new Date(`${iso}T12:00:00`);
  d.setDate(d.getDate() + days);
  return new Intl.DateTimeFormat("en-CA").format(d);
}
const prettyDate = (iso: string) =>
  new Date(`${iso}T12:00:00`).toLocaleDateString("en-GB", {
    weekday: "short", day: "numeric", month: "short", year: "numeric",
  });
const parseAmount = (s: string) => Math.floor(Number(s.replace(/[₦,\s]/g, "")));

/** A clean A4 document open over the app: a class list, or one receipt. */
type PrintDoc =
  | { kind: "list"; className: string; list: "paid" | "debtors"; periodId: number }
  | { kind: "receipt"; receiptNo: string };

type Sheet =
  | { kind: "payment"; pupilId?: string; date: string }
  | { kind: "moneyOut"; date: string }
  | { kind: "pupil"; pupil?: Pupil; className: string }
  | { kind: "reversal"; receiptNo: string; date: string }
  | null;

export function FinanceClient() {
  const query = useFinState();
  const [tab, setTab] = useState<Tab>("today");
  const [className, setClassName] = useState<string | null>(null);
  const [pupilId, setPupilId] = useState<string | null>(null);
  const [sheet, setSheet] = useState<Sheet>(null);
  const [printDoc, setPrintDoc] = useState<PrintDoc | null>(null);
  const [cashDate, setCashDate] = useState(localToday());
  // Term being viewed for classes, balances and charges. Null = current.
  const [periodChoice, setPeriodChoice] = useState<number | null>(null);
  // Proprietor oversight only: which site the whole finance portal is showing.
  // "all" = All School (total); otherwise one site. Bursars stay locked to theirs.
  const [siteChoice, setSiteChoice] = useState<"all" | Site>("all");
  const today = localToday();
  const full = query.data;
  const view: Person = full?.actor?.role === "temporary_bursar" ? "Temporary Site Bursar"
    : full?.actor?.role === "permanent_bursar" ? "Permanent Site Bursar" : "Proprietor";
  const site: Site | null = view === "Proprietor"
    ? (siteChoice === "all" ? null : siteChoice)
    : view === "Temporary Site Bursar" ? "Temporary Site" : "Permanent Site";
  const data = full ? scopeData(full, site) : full;
  const periodId = full && periodChoice && full.periods.some((x) => x.id === periodChoice)
    ? periodChoice : full?.currentPeriodId ?? 0;
  const readOnly = !!full && periodId !== full.currentPeriodId;
  const scopeKey = `${view}-${siteChoice}-${site ?? "all"}-${periodId}`;
  const changeScope = (next: () => void) => {
    next(); setClassName(null); setPupilId(null); setSheet(null); setPrintDoc(null);
  };

  const openPupil = (p: Pupil) => {
    setTab("classes");
    setClassName(p.className);
    setPupilId(p.id);
  };

  // Settings is for the Proprietor only — a bursar view has no Settings
  // tab or screen at all, on the phone or on desktop.
  const navItems = [
    ["today", "Today", CalendarDays],
    ["classes", "Classes", Users],
    ["cash", "Cash Book", BookOpenText],
    ...(view === "Proprietor" ? [["settings", "Settings", Settings]] as const : []),
  ] as const;

  return (
    <div className={`fin-root min-h-screen bg-[var(--bg)] text-[var(--text)] ${printDoc ? "has-print-doc" : ""}`}>
      {/* Desktop app shell: navy sidebar. The phone keeps its bottom nav. */}
      <nav aria-label="Finance"
        className="no-print fixed inset-y-0 left-0 z-30 hidden w-[228px] flex-col bg-[var(--navy)] px-3 py-8 text-white lg:flex">
        <div className="mb-8 px-3.5">
          <span className="inline-flex rounded-lg bg-white p-1.5">
            <img src={schoolLogo} alt="" className="h-16 w-auto object-contain" />
          </span>
          <p className="mt-3 font-bold leading-tight">Way to Success Standard Schools</p>
          <p className="mt-0.5 text-xs font-semibold text-[var(--teal)]">Ifedapo Community, Ejigbo</p>
        </div>
        <a href="/workspace"
          className="mb-5 flex min-h-11 items-center gap-1.5 rounded-md border border-white/20 px-3 text-sm font-bold text-white hover:bg-white/10">
          <ChevronLeft size={18} aria-hidden /> Staff Portal
        </a>
        <div className="grid gap-1">
          {navItems.map(([key, label, Icon]) => (
            <button key={key} type="button" aria-current={tab === key ? "page" : undefined}
              onClick={() => setTab(key)}
              className={`flex min-h-12 items-center gap-3 rounded-md px-3.5 text-left font-semibold ${
                tab === key ? "bg-white/12 text-white" : "text-white/65 hover:bg-white/6 hover:text-white"}`}>
              <Icon size={19} strokeWidth={2.1} className={tab === key ? "text-[var(--teal)]" : ""} />
              {label}
              {tab === key && <span className="ml-auto h-5 w-[3px] bg-[var(--teal)]" aria-hidden="true" />}
            </button>
          ))}
        </div>
        <p className="mt-auto px-3.5 text-xs leading-relaxed text-white/55">
          Real pupils · amounts not set.<br />Two sites, three money handlers.
        </p>
      </nav>

      <main className="fin-main no-print mx-auto w-full max-w-[720px] px-4 pb-32 pt-0 sm:px-6 lg:ml-[228px] lg:max-w-[980px] lg:px-10 lg:pb-16 lg:pt-0">
        <div className="fin-topbar no-print -mx-4 mb-4 flex items-center justify-between gap-3 border-b border-[var(--border)] bg-[var(--bg)] px-4 pb-2 sm:-mx-6 sm:px-6 lg:-mx-10 lg:px-10">
          <a href="/workspace"
            className="inline-flex min-h-11 items-center gap-1 rounded-md pr-2 text-[15px] font-bold text-[var(--navy)]">
            <ChevronLeft size={20} aria-hidden /> Staff Portal
          </a>
          <span className="text-xs font-semibold uppercase tracking-[0.08em] text-[var(--dim)]">School Finance</span>
        </div>
        {query.isPending && (
          <div className="py-16 text-center">
            <span className="inline-flex rounded-xl border border-[var(--border)] bg-white p-2">
              <img src={schoolLogo} alt="Way to Success Standard Schools logo"
                className="h-24 w-auto object-contain" />
            </span>
            <p className="mt-4 text-[var(--dim)]">Opening the cash book…</p>
          </div>
        )}
        {query.error && (
          <div className="py-16 text-center">
            <span className="mb-4 inline-flex rounded-xl border border-[var(--border)] bg-white p-2">
              <img src={schoolLogo} alt="" className="h-20 w-auto object-contain" />
            </span>
            <p className="font-semibold">
              {query.error instanceof Error ? query.error.message : "The finance records could not open."}
            </p>
            <button type="button" onClick={() => query.refetch()}
              className="mt-4 rounded-md bg-[var(--navy)] px-5 font-semibold text-white">Try again</button>
          </div>
        )}
        {data?.private && (
          <div className="py-16 text-center">
            <span className="inline-flex rounded-xl border border-[var(--border)] bg-white p-2">
              <img src={schoolLogo} alt="Way to Success Standard Schools logo"
                className="h-24 w-auto object-contain" />
            </span>
            <h1 className="mt-4 text-xl font-bold">Private test finance portal</h1>
            <p className="mx-auto mt-2 max-w-[420px] text-[var(--dim)]">
              This test version is private to its owner. No finance records are shown here.
            </p>
          </div>
        )}
        {data && !data.private && data.charges.length === 0 && (
          <div className="py-16 text-center">
            <span className="inline-flex rounded-xl border border-[var(--border)] bg-white p-2">
              <img src={schoolLogo} alt="Way to Success Standard Schools logo"
                className="h-24 w-auto object-contain" />
            </span>
            <p className="mt-4 text-[var(--dim)]">Opening the finance portal…</p>
          </div>
        )}
        {data && full && data.charges.length > 0 && (
          <>
            {tab === "today" ? (<>
            {/* Brand header (phone/tablet; desktop carries it in the sidebar) */}
            <header className="mb-4 flex items-center gap-3 lg:hidden">
              <span className="inline-flex shrink-0 rounded-lg border border-[var(--border)] bg-white p-1">
                <img src={schoolLogo} alt="" className="h-12 w-auto object-contain" />
              </span>
              <div className="min-w-0">
                <p className="font-bold leading-tight">Way to Success Standard Schools</p>
                <p className="text-xs font-semibold text-[var(--accent)]">Ifedapo Community, Ejigbo</p>
              </div>
            </header>
            <AccountCard data={full} />
            <TermSwitch data={full} periodId={periodId} readOnly={readOnly}
              onPeriod={(id) => changeScope(() => setPeriodChoice(id))} />
            </>) : (
              <p className="mb-3 text-sm font-semibold text-[var(--dim)]">
                {view === "Proprietor" ? "Proprietor" : view === "Temporary Site Bursar" ? "Temporary Bursar" : "Permanent Bursar"}
                {" · "}{periodLabel(full, periodId)}{readOnly ? " · read-only" : ""}
              </p>
            )}
            {view === "Proprietor" && tab !== "settings" && (
              <SiteSwitcher value={siteChoice} onChange={(next) => changeScope(() => setSiteChoice(next))} />
            )}
            {tab === "today" && (
              <Today key={scopeKey} data={data} view={view} site={site}
                today={today} setSheet={setSheet} openPupil={openPupil}
                goCash={() => { setCashDate(today); setTab("cash"); }} />
            )}
            {tab === "classes" && (
              <Classes key={scopeKey} data={data} view={view} site={site}
                periodId={periodId} readOnly={readOnly}
                className={className} setClassName={setClassName}
                pupilId={pupilId} setPupilId={setPupilId} setSheet={setSheet} today={today}
                openPupil={openPupil} setPrintDoc={setPrintDoc} />
            )}
            {tab === "cash" && (
              <CashBook key={scopeKey} data={data} view={view} site={site}
                date={cashDate} setDate={setCashDate} setSheet={setSheet} openPupil={openPupil} />
            )}
            {tab === "settings" && view === "Proprietor" && (
              <SettingsScreen key={scopeKey} data={full} view={view} periodId={periodId}
                readOnly={readOnly} onProceeded={() => setPeriodChoice(null)} />
            )}
          </>
        )}
      </main>

      <nav aria-label="Finance" className="fin-bottom-nav no-print fixed inset-x-0 bottom-0 z-30 border-t border-[var(--border)] bg-[var(--surface)] lg:hidden">
        <div className={`mx-auto grid max-w-[720px] ${view === "Proprietor" ? "grid-cols-4" : "grid-cols-3"}`}>
          {navItems.map(([key, label, Icon]) => (
            <button key={key} type="button" aria-current={tab === key ? "page" : undefined}
              onClick={() => setTab(key)}
              className={`flex min-h-16 flex-col items-center justify-center gap-1 text-xs font-semibold transition-colors ${
                tab === key ? "text-[var(--accent)]" : "text-[var(--dim)]"}`}>
              <span className={`flex h-7 w-12 items-center justify-center rounded-full ${tab === key ? "bg-[var(--paid-bg)]" : ""}`}>
                <Icon size={20} strokeWidth={2.2} />
              </span>
              {label}
            </button>
          ))}
        </div>
      </nav>

      {data && printDoc && (
        <PrintView data={data} doc={printDoc} today={today} onClose={() => setPrintDoc(null)} />
      )}

      {data && sheet && (
        <SheetShell onClose={() => setSheet(null)}>
          {sheet.kind === "payment" && (
            <PaymentForm data={data} view={view} initialPupilId={sheet.pupilId} initialDate={sheet.date}
              onClose={() => setSheet(null)}
              onReceipt={(receiptNo) => { setSheet(null); setPrintDoc({ kind: "receipt", receiptNo }); }} />
          )}
          {sheet.kind === "moneyOut" && (
            <MoneyOutForm data={full ?? data} view={view} initialDate={sheet.date}
              onClose={() => setSheet(null)} />
          )}
          {sheet.kind === "pupil" && (
            <PupilForm pupil={sheet.pupil} view={view} initialClass={sheet.className}
              hasPayments={sheet.pupil ? data.payments.some((x) => x.pupilId === sheet.pupil?.id) : false}
              onClose={() => setSheet(null)}
              onDeleted={() => { setSheet(null); setPupilId(null); }} />
          )}
          {sheet.kind === "reversal" && (
            <ReversalForm data={data} view={view} receiptNo={sheet.receiptNo} initialDate={sheet.date}
              onClose={() => setSheet(null)} />
          )}
        </SheetShell>
      )}
    </div>
  );
}

/**
 * The one selector at the top. View As alone decides scope: Proprietor =
 * all school, Temporary Bursar = Temporary Site only, Permanent Bursar =
 * Permanent Site only. No second All School / Temporary / Permanent row.
 */
function AccountCard({ data }: { data: State }) {
  const role = data.actor.role;
  const short = role === "temporary_bursar" ? "Temporary Bursar" : role === "permanent_bursar" ? "Permanent Bursar" : "Proprietor";
  const name = data.actor.name || (role === "temporary_bursar" ? data.names.temporaryBursar : role === "permanent_bursar" ? data.names.permanentBursar : data.names.proprietor);
  const scope = role === "proprietor" ? "sees everything"
    : role === "temporary_bursar" ? "Creche–Primary 1" : "Primary 2–SS3";
  return (
    <section aria-label="Signed in account" className="mb-5 rounded-lg border border-[var(--border)] bg-[var(--surface)] p-3">
      <div className="flex flex-wrap items-baseline justify-between gap-2 px-1">
        <h2 className="text-xs font-bold uppercase tracking-[0.08em] text-[var(--dim)]">Signed in</h2>
        <p className="text-xs text-[var(--dim)]">Locked to your account and site</p>
      </div>
      <div role="group" aria-label="Signed in as" className="mt-2 rounded-md bg-[var(--navy)] px-4 py-3 text-white">
        <p className="text-sm font-bold">{name || short}</p>
        <p className="text-xs font-medium text-white/65">{name && name !== short ? `${short} · ` : ""}{scope}</p>
      </div>
      {role !== "proprietor" && (
        <p className="mt-2 flex items-center gap-1.5 px-1 text-xs text-[var(--dim)]">
          <Building2 size={14} className="shrink-0" />
          {role === "temporary_bursar"
            ? "Temporary Site only — Creche to Primary 1. The other site is not shown."
            : "Permanent Site only — Primary 2 to SS3. The other site is not shown."}
        </p>
      )}
    </section>
  );
}

/** Proprietor only: choose the whole portal's view — All School, or one site. */
function SiteSwitcher({ value, onChange }: { value: "all" | Site; onChange: (v: "all" | Site) => void }) {
  const options: { key: "all" | Site; label: string; hint: string }[] = [
    { key: "all", label: "All School", hint: "Both sites · total" },
    { key: "Temporary Site", label: "Temporary Site", hint: "Creche–Primary 1" },
    { key: "Permanent Site", label: "Permanent Site", hint: "Primary 2–SS3" },
  ];
  return (
    <section aria-label="Site view" className="mb-5 rounded-lg border border-[var(--border)] bg-[var(--surface)] p-3">
      <div className="flex flex-wrap items-baseline justify-between gap-2 px-1">
        <h2 className="text-xs font-bold uppercase tracking-[0.08em] text-[var(--dim)]">Site view</h2>
        <p className="text-xs text-[var(--dim)]">All School = Temporary Site + Permanent Site</p>
      </div>
      <div role="group" aria-label="Choose site view" className="mt-2 grid grid-cols-3 gap-1.5">
        {options.map((o) => {
          const active = value === o.key;
          return (
            <button key={o.key} type="button" aria-pressed={active}
              onClick={() => onChange(o.key)}
              className={`min-h-14 rounded-md border px-2 py-2 text-left text-sm font-bold leading-tight transition-colors ${
                active ? "border-[var(--navy)] bg-[var(--navy)] text-white" : "border-[var(--border)] bg-[var(--surface)] text-[var(--text)]"
              }`}>
              {o.label}
              <span className={`mt-0.5 block text-[11px] font-medium ${active ? "text-white/70" : "text-[var(--dim)]"}`}>{o.hint}</span>
            </button>
          );
        })}
      </div>
    </section>
  );
}

/** Current session/term, and a simple selector for past terms (read-only). */
function TermSwitch({ data, periodId, readOnly, onPeriod }: {
  data: State; periodId: number; readOnly: boolean; onPeriod: (id: number) => void;
}) {
  const current = periodOf(data, data.currentPeriodId);
  return (
    <section aria-label="Session and term"
      className="mb-5 rounded-lg border border-[var(--border)] bg-[var(--surface)] p-3">
      <div className="px-1">
        <div className="flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1">
          <p className="text-xs font-bold uppercase tracking-[0.08em] text-[var(--dim)]">Current term</p>
          <p className="whitespace-nowrap text-lg font-extrabold leading-tight">
            {current ? `${current.session} · ${current.term}` : "—"}
          </p>
        </div>
        <label className="mt-3 block">
          <span className="mb-1 block text-xs font-bold uppercase tracking-[0.08em] text-[var(--dim)]">
            Viewing term
          </span>
          <select aria-label="Viewing term" value={periodId}
            onChange={(e) => onPeriod(Number(e.target.value))}
            className="min-h-11 w-full rounded-md border border-[var(--border)] bg-[var(--bg)] px-3 font-bold sm:w-auto sm:min-w-72">
            {[...data.periods].reverse().map((x) => (
              <option key={x.id} value={x.id}>
                {x.session} · {x.term}{x.isCurrent ? " (current)" : ""}
              </option>
            ))}
          </select>
        </label>
      </div>
      {readOnly && (
        <p className="mt-2 flex items-start gap-1.5 px-1 text-xs font-semibold text-[var(--part-text)]">
          <Lock size={14} className="mt-0.5 shrink-0" />
          Past term, read-only: Classes show {periodLabel(data, periodId)} exactly
          as it closed. Today and the Cash Book stay on the current money.
        </p>
      )}
    </section>
  );
}

/* ---------- shared bits ---------- */


const reversalsFor = (data: State, lineId: number) =>
  data.reversals.filter((r) => r.paymentId === lineId);
const lineCorrected = (data: State, line: PaymentLine) =>
  reversalsFor(data, line.id).reduce((sum, r) => sum + r.amount, 0);
const lineNet = (data: State, line: PaymentLine) => line.amount - lineCorrected(data, line);

function groupPayments(data: State, lines: PaymentLine[] = data.payments): PaymentGroup[] {
  const byReceipt = new Map<string, PaymentLine[]>();
  for (const line of lines) {
    const group = byReceipt.get(line.receiptNo);
    if (group) group.push(line); else byReceipt.set(line.receiptNo, [line]);
  }
  return [...byReceipt.values()].flatMap((group) => {
    const first = group[0];
    if (!first) return [];
    const total = group.reduce((sum, l) => sum + l.amount, 0);
    const corrected = group.reduce((sum, l) => sum + lineCorrected(data, l), 0);
    return [{
      receiptNo: first.receiptNo, pupilId: first.pupilId, date: first.date, periodId: first.periodId,
      receivedBy: first.receivedBy, method: first.method, lines: group,
      total, corrected, net: total - corrected,
    }];
  });
}

/**
 * The fee categories that belong to one term, with their On/Off switch for
 * that term. A category added in a later term has no rows in earlier terms,
 * so it never appears there; past terms keep exactly their own categories.
 */
function categoriesForPeriod(data: State, periodId: number) {
  return data.charges.flatMap((charge) => {
    const rows = data.levelCharges.filter((x) =>
      x.periodId === periodId && x.chargeId === charge.id);
    return rows.length > 0 ? [{ charge, isOn: rows.some((x) => x.isOn) }] : [];
  });
}

/**
 * This term's On categories for one class, at its level amount. Off
 * categories are hidden here, so they leave Record Payment, the class and
 * pupil breakdowns, expected amounts and balances — while payments already
 * recorded under them stay in history, receipts and realised totals.
 */
function chargesFor(data: State, periodId: number, className: string) {
  const level = levelFor(className);
  return data.charges.flatMap((charge) => {
    const row = data.levelCharges.find((x) =>
      x.periodId === periodId && x.level === level && x.chargeId === charge.id);
    return row && row.isOn ? [{ ...charge, amount: row.amount }] : [];
  });
}

const chargeNameOf = (data: State, chargeId: number) =>
  chargeId === PREVIOUS ? "Previous balance"
    : data.charges.find((c) => c.id === chargeId)?.name ?? "Charge";

/**
 * Grace in one term: the latest activation/removal in that term or any
 * earlier one, so grace continues into following terms until management
 * removes it, and a removal never rewrites a past term.
 */
function graceFor(data: State, pupilId: string, periodId: number): GraceEvent | null {
  const period = periodOf(data, periodId);
  if (!period) return null;
  const sortOf = new Map(data.periods.map((x) => [x.id, x.sort]));
  const mine = data.graceEvents
    .filter((e) => e.pupilId === pupilId && (sortOf.get(e.periodId) ?? 0) <= period.sort);
  const last = mine[mine.length - 1];
  return last?.action === "activated" ? last : null;
}

const chargePaid = (data: State, pupilId: string, chargeId: number, periodId: number) =>
  data.payments
    .filter((x) => x.pupilId === pupilId && x.chargeId === chargeId && x.periodId === periodId)
    .reduce((sum, x) => sum + lineNet(data, x), 0);

/**
 * One pupil in one term, kept separate: previous balance carried in,
 * this term's level charges, what was paid to each, and total outstanding.
 * A grace pupil owes nothing here — removed from expected, never a debtor.
 */
function totals(data: State, pupilId: string, periodId: number) {
  const pupil = data.pupils.find((x) => x.id === pupilId);
  const grace = graceFor(data, pupilId, periodId);
  const levelDue = pupil
    ? chargesFor(data, periodId, pupil.className).reduce((sum, c) => sum + c.amount, 0) : 0;
  const carried = data.carryovers
    .find((c) => c.periodId === periodId && c.pupilId === pupilId)?.amount ?? 0;
  const due = grace ? 0 : levelDue;
  const previous = grace ? 0 : carried;
  const previousPaid = chargePaid(data, pupilId, PREVIOUS, periodId);
  const termPaid = data.payments
    .filter((x) => x.pupilId === pupilId && x.periodId === periodId && x.chargeId !== PREVIOUS)
    .reduce((sum, x) => sum + lineNet(data, x), 0);
  const paid = termPaid + previousPaid;
  const balance = grace ? 0 : previous + due - paid;
  const status = grace ? "On grace"
    : due === 0 && previous === 0 ? "Amounts not set yet"
    : balance <= 0 ? "Paid" : paid <= 0 ? "Not paid" : "Part-paid";
  return {
    grace, levelDue, carried, due, previous, previousPaid,
    previousLeft: previous - previousPaid, termPaid, paid, balance, status,
  };
}

type ChargeStatus = "Fully paid" | "Part-paid" | "Not paid" | "Amounts not set yet";
const chargeStatus = (paid: number, amount: number): ChargeStatus =>
  amount <= 0 ? "Amounts not set yet" : paid >= amount ? "Fully paid" : paid <= 0 ? "Not paid" : "Part-paid";

/**
 * One class in one term, reconciled. Expected is the paying pupils times
 * their level charges for that term — grace pupils are removed from
 * expected, realised and every paid/debtor count (money already received
 * from them still sits in the Cash Book). Realised is this term's charges
 * only; the previous balance carried, and payments to it, are separate,
 * and total outstanding is the two leftovers together.
 */
function classSummary(data: State, className: string, periodId: number) {
  const members = data.pupils.filter((x) => x.className === className);
  const rows = members.map((pupil) => ({ pupil, t: totals(data, pupil.id, periodId) }));
  const paying = rows.filter((r) => !r.t.grace);
  const dueEach = chargesFor(data, periodId, className).reduce((sum, c) => sum + c.amount, 0);
  const expected = paying.length * dueEach;
  const realised = paying.reduce((sum, r) => sum + r.t.termPaid, 0);
  const previous = paying.reduce((sum, r) => sum + r.t.previous, 0);
  const previousPaid = paying.reduce((sum, r) => sum + r.t.previousPaid, 0);
  const charges = chargesFor(data, periodId, className).map((charge) => {
    const per = paying.map(({ pupil }) => {
      const paid = chargePaid(data, pupil.id, charge.id, periodId);
      return { pupil, paid, balance: charge.amount - paid, status: chargeStatus(paid, charge.amount) };
    });
    const chargeRealised = per.reduce((sum, r) => sum + r.paid, 0);
    return {
      charge, per,
      expected: paying.length * charge.amount,
      realised: chargeRealised,
      outstanding: paying.length * charge.amount - chargeRealised,
      fullyPaid: per.filter((r) => r.status === "Fully paid").length,
      partPaid: per.filter((r) => r.status === "Part-paid").length,
      notPaid: per.filter((r) => r.status === "Not paid").length,
    };
  });
  return {
    members, rows, paying, dueEach, expected, realised, previous, previousPaid,
    previousLeft: previous - previousPaid,
    termOutstanding: expected - realised,
    outstanding: (previous - previousPaid) + (expected - realised),
    percent: expected > 0 ? Math.round((realised / expected) * 100) : 100,
    grace: rows.length - paying.length,
    fullyPaid: paying.filter((r) => r.t.balance <= 0).length,
    partPaid: paying.filter((r) => r.t.status === "Part-paid").length,
    notPaid: paying.filter((r) => r.t.status === "Not paid").length,
    charges,
  };
}

/** A site, or the whole school, built by adding its classes up — so the
 *  two site subtotals always reconcile exactly to All School. */
function siteSummary(data: State, site: Site | null, periodId: number) {
  const classes = (site ? siteClasses(site) : CLASSES).map((c) => classSummary(data, c, periodId));
  const sum = (pick: (c: (typeof classes)[number]) => number) =>
    classes.reduce((total, c) => total + pick(c), 0);
  const expected = sum((c) => c.expected);
  const realised = sum((c) => c.realised);
  const previous = sum((c) => c.previous);
  const previousPaid = sum((c) => c.previousPaid);
  return {
    members: sum((c) => c.members.length), grace: sum((c) => c.grace),
    fullyPaid: sum((c) => c.fullyPaid), partPaid: sum((c) => c.partPaid),
    notPaid: sum((c) => c.notPaid), expected, realised, previous, previousPaid,
    previousLeft: previous - previousPaid,
    termOutstanding: expected - realised,
    outstanding: (previous - previousPaid) + (expected - realised),
    percent: expected > 0 ? Math.round((realised / expected) * 100) : 100,
    owing: classes.reduce((n, c) => n + c.paying.filter((r) => r.t.balance > 0).length, 0),
  };
}

function Choice<T extends string>({ label, options, value, onChange, labelFor }: {
  label: string; options: readonly T[]; value: T; onChange: (v: T) => void;
  labelFor?: (v: T) => string;
}) {
  return (
    <div role="group" aria-label={label} className={`grid gap-2 ${
      options.length >= 4 ? "grid-cols-2 sm:grid-cols-4"
        : options.length === 3 ? "grid-cols-3" : options.length === 1 ? "grid-cols-1" : "grid-cols-2"}`}>
      {options.map((option) => (
        <button key={option} type="button" aria-pressed={value === option} aria-label={option}
          onClick={() => onChange(option)}
          className={`flex min-h-13 items-center justify-center gap-1.5 rounded-md border px-2 py-2.5 font-bold ${
            value === option
              ? "border-[var(--accent)] bg-[var(--paid-bg)] text-[var(--paid-text)]"
              : "border-[var(--border)] bg-[var(--bg)] text-[var(--dim)]"}`}>
          {value === option && <Check size={17} strokeWidth={3} className="shrink-0" />}
          <span className="leading-tight">{labelFor ? labelFor(option) : option}</span>
        </button>
      ))}
    </div>
  );
}

function StatusPill({ status }: { status: string }) {
  const style = status === "Amounts not set yet"
    ? "bg-[var(--surface-alt)] text-[var(--dim)] border border-[var(--border)]"
    : status === "On grace"
    ? "bg-[var(--bg)] text-[var(--accent)] border border-[var(--accent)]"
    : status === "Paid" || status === "Fully paid"
    ? "bg-[var(--paid-bg)] text-[var(--paid-text)]"
    : status === "Part-paid"
      ? "bg-[var(--part-bg)] text-[var(--part-text)]"
      : "bg-[var(--unpaid-bg)] text-[var(--unpaid-text)]";
  return <span className={`shrink-0 rounded-full px-2.5 py-1 text-xs font-bold ${style}`}>{status}</span>;
}

function amountsUnset(data: State, periodId: number, className?: string): boolean {
  const rows = data.levelCharges.filter((l) => l.periodId === periodId && l.isOn
    && (!className || l.level === levelFor(className)));
  return rows.length === 0 || rows.every((l) => l.amount === 0);
}

function TestBadge({ data, periodId }: { data: State; periodId: number }) {
  if (!amountsUnset(data, periodId)) return null;
  return (
    <span className="inline-flex items-center gap-1.5 rounded-full bg-[var(--part-bg)] px-2.5 py-1 text-xs font-bold text-[var(--part-text)]">
      Real pupils · amounts not set
    </span>
  );
}

function PupilSearch({ data, onPick, label, periodId }: {
  data: State; onPick: (p: Pupil) => void; label: string; periodId: number;
}) {
  const [q, setQ] = useState("");
  const [showCount, setShowCount] = useState(30);
  const results = useMemo(() => {
    const needle = q.trim().toLowerCase();
    if (!needle) return [];
    return data.pupils.filter((p) =>
      p.name.toLowerCase().includes(needle) || p.admno.toLowerCase().includes(needle));
  }, [q, data.pupils]);
  return (
    <div>
      <label className="flex items-center gap-2 rounded-lg border border-[var(--border)] bg-[var(--surface)] px-4">
        <Search size={19} className="shrink-0 text-[var(--dim)]" />
        <input aria-label={label} value={q} onChange={(e) => { setQ(e.target.value); setShowCount(30); }}
          placeholder="Search by name or admission number…" autoComplete="off"
          className="h-12 w-full bg-transparent text-base outline-none placeholder:text-[var(--dim)]" />
        {q && (
          <button type="button" aria-label="Clear search" onClick={() => setQ("")} className="shrink-0 text-[var(--dim)]">
            <X size={18} />
          </button>
        )}
      </label>
      {q.trim() && (
        <div className="mt-2 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
          {results.length === 0 && <p className="px-4 py-3 text-sm text-[var(--dim)]">No one matches “{q.trim()}”.</p>}
          {results.slice(0, showCount).map((p) => {
            const t = totals(data, p.id, periodId);
            return (
              <button key={p.id} type="button" onClick={() => onPick(p)}
                className="flex w-full items-center gap-3 border-b border-[var(--border)] px-4 py-3 text-left last:border-b-0">
                <span className="min-w-0 flex-1">
                  <span className="block truncate font-semibold">{p.name}</span>
                  <span className="block text-sm text-[var(--dim)]">
                    {p.className} · {siteFor(p.className)}{p.admno ? ` · ${p.admno}` : ""}{t.grace ? ` · ${t.grace.category}` : ""}
                  </span>
                </span>
                <StatusPill status={t.status} />
              </button>
            );
          })}
          {results.length > showCount && (
            <button type="button" onClick={() => setShowCount((c) => c + 30)}
              className="min-h-11 w-full px-4 py-3 text-sm font-bold text-[var(--accent)]">
              Load more ({results.length - showCount} more)
            </button>
          )}
        </div>
      )}
    </div>
  );
}

function PaymentRow({ data, payment, onClick }: { data: State; payment: PaymentGroup; onClick?: () => void }) {
  const pupil = data.pupils.find((p) => p.id === payment.pupilId);
  const chargeNames = payment.lines.map((l) => chargeNameOf(data, l.chargeId)).join(" + ");
  const inner = (
    <>
      <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--paid-bg)] text-[var(--paid-text)]">
        <ArrowDownLeft size={19} />
      </span>
      <span className="min-w-0 flex-1">
        <span className="block truncate font-semibold">{pupil?.name ?? "Removed pupil"}</span>
        <span className="block text-sm leading-snug text-[var(--dim)]">
          {pupil?.className}{pupil ? ` · ${siteFor(pupil.className)}` : ""} · {chargeNames} · {payment.receiptNo} · {periodLabel(data, payment.periodId)}
        </span>
        <span className="block text-sm leading-snug text-[var(--dim)]">
          Received by <strong className="text-[var(--text)]">{personLabel(data, payment.receivedBy)}</strong> · {payment.method}
        </span>
        {payment.corrected > 0 && (
          <span className="money block text-sm font-semibold leading-snug text-[var(--unpaid-text)]">
            {naira(payment.total)} − {naira(payment.corrected)} correction = {naira(payment.net)} net
          </span>
        )}
      </span>
      <span className="money shrink-0 font-bold text-[var(--paid-text)]">+{naira(payment.total)}</span>
    </>
  );
  const cls = "flex w-full items-center gap-3 border-b border-[var(--border)] px-4 py-3 text-left last:border-b-0";
  return onClick
    ? <button type="button" onClick={onClick} className={cls}>{inner}</button>
    : <div className={cls}>{inner}</div>;
}

function ReversalRow({ data, reversal, onClick }: { data: State; reversal: Reversal; onClick?: () => void }) {
  const line = data.payments.find((p) => p.id === reversal.paymentId);
  const pupil = data.pupils.find((p) => p.id === line?.pupilId);
  const charge = line ? chargeNameOf(data, line.chargeId) : undefined;
  const inner = (
    <>
      <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--unpaid-bg)] text-[var(--unpaid-text)]">
        <Undo2 size={19} />
      </span>
      <span className="min-w-0 flex-1">
        <span className="block truncate font-semibold">Correction · {pupil?.name ?? "Removed pupil"}</span>
        <span className="block text-sm leading-snug text-[var(--dim)]">
          Withdrawn from {charge} · Receipt {line?.receiptNo} · {reversal.reason}
          {reversal.note ? ` — ${reversal.note}` : ""}
        </span>
        <span className="block text-sm leading-snug text-[var(--dim)]">
          Corrected by {personLabel(data, reversal.correctedBy)} · from the {line ? personLabel(data, line.receivedBy) : ""} record
        </span>
      </span>
      <span className="money shrink-0 font-bold text-[var(--unpaid-text)]">−{naira(reversal.amount)}</span>
    </>
  );
  const cls = "flex w-full items-center gap-3 border-b border-[var(--border)] px-4 py-3 text-left last:border-b-0";
  return onClick
    ? <button type="button" onClick={onClick} className={cls}>{inner}</button>
    : <div className={cls}>{inner}</div>;
}

/**
 * Money removed, plainly: no approval is needed, but the record always
 * shows what went out, when, to whom, what for, whose money it came from
 * and who recorded it.
 */
function MoneyOutText({ data, date, paidTo, purpose, paidFrom, recordedBy }: {
  data: State; date: string; paidTo: string; purpose: string; paidFrom: string; recordedBy: string;
}) {
  return (
    <span className="min-w-0 flex-1">
      <span className="block truncate font-semibold">{paidTo}</span>
      <span className="block text-sm leading-snug text-[var(--dim)]">{purpose} · {prettyDate(date)}</span>
      <span className="block text-sm leading-snug text-[var(--dim)]">
        Money removed from the <strong className="text-[var(--text)]">{personLabel(data, paidFrom)}</strong> record
        {recordedBy
          ? <> · recorded by <strong className="text-[var(--text)]">{personLabel(data, recordedBy)}</strong></>
          : " · recorder not tracked on this older test record"}
      </span>
    </span>
  );
}

/** Money in, money out. Balance is simply receipts minus corrections and money out. */
function dayFigures(data: State, date: string) {
  const sum = (rows: { amount: number }[]) => rows.reduce((x, r) => x + r.amount, 0);
  const opening = sum(data.payments.filter((x) => x.date < date))
    - sum(data.reversals.filter((x) => x.date < date))
    - sum(data.moneyOut.filter((x) => x.date < date));
  const dayLines = data.payments.filter((x) => x.date === date);
  const corrections = data.reversals.filter((x) => x.date === date);
  const out = data.moneyOut.filter((x) => x.date === date);
  const inTotal = sum(dayLines), correctionTotal = sum(corrections), outTotal = sum(out);
  return { opening, moneyIn: groupPayments(data, dayLines), corrections, out,
    inTotal, correctionTotal, outTotal,
    closing: opening + inTotal - correctionTotal - outTotal };
}

/* ---------- Today ---------- */

function Today({ data, view, site, today, setSheet, openPupil, goCash }: {
  data: State; view: Person; site: Site | null; today: string;
  setSheet: (s: Sheet) => void; openPupil: (p: Pupil) => void; goCash: () => void;
}) {
  const f = dayFigures(data, today);
  const openFrom = (pupilId: string | undefined) => {
    const pupil = data.pupils.find((x) => x.id === pupilId);
    if (pupil) openPupil(pupil);
  };
  return (
    <div>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h1 className="text-2xl font-extrabold tracking-tight">Today</h1>
          <p className="text-sm text-[var(--dim)]">
            {prettyDate(today)} · {periodLabel(data, data.currentPeriodId)} · {site ?? "All School — both sites"}
          </p>
        </div>
        <TestBadge data={data} periodId={data.currentPeriodId} />
      </div>

      {/* KPI strip: one flat navy panel, figures divided by hairlines. */}
      <section aria-label="Today's money" className="mt-4 overflow-hidden rounded-lg bg-[var(--navy)] text-white">
        <div className="flex flex-wrap items-end justify-between gap-2 px-5 pb-4 pt-5">
          <div>
            <p className="text-xs font-semibold uppercase tracking-[0.08em] text-white/60">{site ?? "All School"} balance</p>
            <p className="money mt-1 text-4xl font-bold">{signedNaira(f.closing)}</p>
          </div>
          <p className="money text-sm text-white/60">Opening {signedNaira(f.opening)}</p>
        </div>
        <div className="grid grid-cols-2 divide-x divide-white/15 border-t border-white/15">
          <div className="px-5 py-4">
            <p className="flex items-center gap-1.5 text-xs font-semibold uppercase tracking-[0.08em] text-[var(--teal)]">
              <ArrowDownLeft size={14} /> Money in today
            </p>
            <p className="money mt-1.5 text-xl font-bold">{naira(f.inTotal)}</p>
            <p className="text-xs text-white/60">{f.moneyIn.length} payment{f.moneyIn.length === 1 ? "" : "s"} today</p>
            {f.correctionTotal > 0 && (
              <p className="money mt-0.5 text-xs font-semibold text-[#f3a49a]">Corrections −{naira(f.correctionTotal)}</p>
            )}
          </div>
          <div className="px-5 py-4">
            <p className="flex items-center gap-1.5 text-xs font-semibold uppercase tracking-[0.08em] text-[#f5cd6b]">
              <ArrowUpRight size={14} /> Money out today
            </p>
            <p className="money mt-1.5 text-xl font-bold">{naira(f.outTotal)}</p>
            <p className="text-xs text-white/60">{f.out.length} record{f.out.length === 1 ? "" : "s"} today</p>
          </div>
        </div>
      </section>

      <button type="button" onClick={() => setSheet({ kind: "payment", date: today })}
        className="mt-4 flex min-h-16 w-full items-center justify-center gap-2 rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">
        <Banknote size={24} /> Record Payment
      </button>
      {view !== "Proprietor" && (
        <button type="button" onClick={() => setSheet({ kind: "moneyOut", date: today })}
          className="mt-3 flex min-h-13 w-full items-center justify-center gap-2 rounded-lg border border-[var(--border)] bg-[var(--surface)] px-2 py-3 text-sm font-bold">
          <ArrowUpRight size={18} className="shrink-0 text-[var(--dim)]" /> Record money out
        </button>
      )}

      <div className="mt-6">
        <PupilSearch data={data} onPick={openPupil} label="Search pupils and students" periodId={data.currentPeriodId} />
      </div>

      <div className="mt-7 flex items-baseline justify-between">
        <h2 className="text-lg font-bold">Today&rsquo;s records</h2>
        <button type="button" onClick={goCash} className="min-h-11 px-1 text-sm font-bold text-[var(--accent)]">
          Open Cash Book
        </button>
      </div>
      {f.moneyIn.length === 0 && f.corrections.length === 0 && f.out.length === 0 ? (
        <p className="rounded-lg border border-dashed border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
          Nothing recorded yet today.<br />Tap <strong className="text-[var(--text)]">Record Payment</strong> when money comes in.
        </p>
      ) : (
        <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
          {f.moneyIn.map((payment) => (
            <PaymentRow key={payment.receiptNo} data={data} payment={payment}
              onClick={() => openFrom(payment.pupilId)} />
          ))}
          {f.corrections.map((r) => (
            <ReversalRow key={r.id} data={data} reversal={r}
              onClick={() => openFrom(data.payments.find((x) => x.id === r.paymentId)?.pupilId)} />
          ))}
          {f.out.map((m) => (
            <div key={m.id} className="flex items-center gap-3 border-b border-[var(--border)] px-4 py-3 last:border-b-0">
              <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--part-bg)] text-[var(--part-text)]">
                <ArrowUpRight size={19} />
              </span>
              <MoneyOutText data={data} {...m} />
              <span className="money shrink-0 font-bold text-[var(--part-text)]">−{naira(m.amount)}</span>
            </div>
          ))}
        </div>
      )}

      <p className="mt-6 flex items-center justify-center gap-1.5 text-center text-xs font-medium text-[var(--dim)]">
        <ShieldCheck size={15} /> Finance is for the two site bursars, the Proprietor and Mubarak only — teachers do not use it.
      </p>
    </div>
  );
}

/* ---------- Classes ---------- */

function ProgressBar({ percent, onNavy }: { percent: number; onNavy?: boolean }) {
  return (
    <div className={`h-1.5 overflow-hidden ${onNavy ? "bg-white/15" : "bg-[var(--bg)]"}`} aria-hidden="true">
      <div className="h-full bg-[var(--teal)]" style={{ width: `${Math.min(100, Math.max(0, percent))}%` }} />
    </div>
  );
}

function Classes({ data, view, site, periodId, readOnly, className, setClassName, pupilId, setPupilId, setSheet, today, openPupil, setPrintDoc }: {
  data: State; view: Person; site: Site | null; periodId: number; readOnly: boolean;
  className: string | null; setClassName: (c: string | null) => void;
  pupilId: string | null; setPupilId: (id: string | null) => void;
  setSheet: (s: Sheet) => void; today: string; openPupil: (p: Pupil) => void;
  setPrintDoc: (d: PrintDoc) => void;
}) {
  const pupil = pupilId ? data.pupils.find((p) => p.id === pupilId) : undefined;
  if (pupil) {
    return <PupilDetail data={data} pupil={pupil} today={today} setSheet={setSheet} view={view}
      periodId={periodId} readOnly={readOnly}
      setPrintDoc={setPrintDoc} onBack={() => setPupilId(null)} />;
  }
  if (className && (!site || siteFor(className) === site)) {
    return <ClassDetail data={data} className={className} periodId={periodId} readOnly={readOnly}
      setSheet={setSheet} setPrintDoc={setPrintDoc}
      onBack={() => setClassName(null)} onPick={(p) => setPupilId(p.id)} />;
  }
  const shownSites = site ? [site] : SITES;
  return (
    <div>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h1 className="text-2xl font-extrabold tracking-tight">Classes</h1>
          <p className="text-sm text-[var(--dim)]">
            {periodLabel(data, periodId)}{readOnly ? " · read-only" : ""} · {site ?? "All School — both sites"}
          </p>
        </div>
        <TestBadge data={data} periodId={data.currentPeriodId} />
      </div>
      <div className="mt-4">
        <PupilSearch data={data} onPick={openPupil} label="Search pupils and students by name" periodId={periodId} />
      </div>
      {view === "Proprietor" && !site && (
        <div className="mt-5">
          <ScopeTotal data={data} site={null} periodId={periodId} navy />
          <p className="mt-2 text-xs text-[var(--dim)]">
            The two site subtotals below add up exactly to this All School total.
          </p>
        </div>
      )}
      {shownSites.map((oneSite) => (
        <section key={oneSite} aria-label={oneSite} className="mt-7">
          <h2 className="flex items-center gap-2 text-lg font-bold">
            <Building2 size={19} className="text-[var(--accent)]" /> {oneSite}
            <span className="text-sm font-medium text-[var(--dim)]">
              {oneSite === "Temporary Site" ? "Creche to Primary 1" : "Primary 2 to SS3"}
              {" · "}{personLabel(data, bursarFor(oneSite))}
            </span>
          </h2>
          <div className="mt-2"><ScopeTotal data={data} site={oneSite} periodId={periodId} /></div>
          <div className="mt-3 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
            {siteClasses(oneSite).map((name) => {
              const c = classSummary(data, name, periodId);
              return (
                <button key={name} type="button" onClick={() => setClassName(name)}
                  className="block min-h-16 w-full border-b border-[var(--border)] px-4 py-3.5 text-left last:border-b-0 hover:bg-[var(--surface-alt)]">
                  <span className="flex items-center gap-3">
                    <span className="min-w-0 flex-1">
                      <span className="flex flex-wrap items-baseline gap-x-2.5">
                        <span className="font-bold">{name}</span>
                        <span className="text-sm text-[var(--dim)]">{c.members.length} {termFor(name)}s</span>
                      </span>
                      {c.members.length > 0 && (
                        <>
                          <span className="mt-0.5 block text-sm text-[var(--dim)]">
                            {c.expected === 0
                              ? "Amounts not set yet"
                              : <>{c.fullyPaid} fully paid · {c.partPaid} part-paid · {c.notPaid} not paid</>}
                            {c.grace > 0 ? ` · ${c.grace} on grace` : ""}
                          </span>
                          <span className="money mt-0.5 block text-sm text-[var(--dim)]">
                            This term realised <strong className="text-[var(--text)]">{naira(c.realised)}</strong> of {naira(c.expected)}
                            {" · "}total outstanding {signedNaira(c.outstanding)}
                          </span>
                          {c.previous > 0 && (
                            <span className="money mt-0.5 block text-sm text-[var(--dim)]">
                              Previous balance carried {naira(c.previous)} · {naira(c.previousLeft)} still owing
                            </span>
                          )}
                        </>
                      )}
                    </span>
                    {c.members.length > 0 && c.expected > 0 && (
                      <span className="money shrink-0 text-lg font-bold text-[var(--accent)]">{c.percent}%</span>
                    )}
                    <ChevronRight size={19} className="shrink-0 text-[var(--dim)]" />
                  </span>
                  {c.members.length > 0 && c.expected > 0 && (
                    <span className="mt-2.5 block"><ProgressBar percent={c.percent} /></span>
                  )}
                </button>
              );
            })}
          </div>
        </section>
      ))}
    </div>
  );
}

/** Expected, realised and outstanding for one site, or All School. */
function ScopeTotal({ data, site, periodId, navy }: {
  data: State; site: Site | null; periodId: number; navy?: boolean;
}) {
  const t = siteSummary(data, site, periodId);
  const who = site === "Temporary Site" ? "pupils" : "pupils and students";
  const dim = navy ? "text-white/60" : "text-[var(--dim)]";
  return (
    <section aria-label={`${site ?? "All School"} total`}
      className={navy
        ? "overflow-hidden rounded-lg bg-[var(--navy)] text-white"
        : "overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]"}>
      <div className="flex flex-wrap items-end justify-between gap-2 px-4 pt-4 sm:px-5">
        <div>
          <p className={`text-xs font-semibold uppercase tracking-[0.08em] ${dim}`}>
            {site ? `${site} subtotal · this term realised` : "All School · this term realised"}
          </p>
          <p className="money mt-1 text-2xl font-bold">{naira(t.realised)}</p>
          <p className={`mt-0.5 text-xs ${dim}`}>
            {t.members} {who} · {t.expected === 0
              ? "Amounts not set yet"
              : <>{t.fullyPaid} fully paid · {t.partPaid} part-paid · {t.notPaid} not paid</>}
            {t.grace > 0 ? ` · ${t.grace} on grace` : ""}
          </p>
        </div>
        {t.expected > 0 && (
          <p className={`money text-xl font-bold ${navy ? "text-[var(--teal)]" : "text-[var(--accent)]"}`}>
            {t.percent}%
          </p>
        )}
      </div>
      {t.expected > 0
        ? <div className="px-4 pb-3.5 pt-3 sm:px-5"><ProgressBar percent={t.percent} onNavy={navy} /></div>
        : <div className="pb-3.5" />}
      <div className={`grid grid-cols-2 divide-x border-t ${
        navy ? "divide-white/15 border-white/15" : "divide-[var(--border)] border-[var(--border)]"}`}>
        <div className="min-w-0 px-4 py-3 sm:px-5">
          <p className={`text-xs font-semibold uppercase tracking-[0.08em] ${dim}`}>This term expected</p>
          <p className="money mt-1 font-bold">{naira(t.expected)}</p>
          {t.previous > 0 && (
            <p className={`money mt-1 text-xs ${dim}`}>
              Previous balance carried {naira(t.previous)} · paid {naira(t.previousPaid)}
            </p>
          )}
        </div>
        <div className="min-w-0 px-4 py-3 sm:px-5">
          <p className={`text-xs font-semibold uppercase tracking-[0.08em] ${dim}`}>Total outstanding</p>
          <p className="money mt-1 font-bold">{signedNaira(t.outstanding)}</p>
          {t.previous > 0 && (
            <p className={`money mt-1 text-xs ${dim}`}>
              previous {signedNaira(t.previousLeft)} + this term {signedNaira(t.termOutstanding)}
            </p>
          )}
        </div>
      </div>
    </section>
  );
}

function BackButton({ label, onBack }: { label: string; onBack: () => void }) {
  return (
    <button type="button" onClick={onBack}
      className="-ml-2 flex min-h-11 items-center gap-1 px-2 font-bold text-[var(--accent)]">
      <ChevronLeft size={20} /> {label}
    </button>
  );
}

function ClassDetail({ data, className, periodId, readOnly, setSheet, setPrintDoc, onBack, onPick }: {
  data: State; className: string; periodId: number; readOnly: boolean; setSheet: (s: Sheet) => void;
  setPrintDoc: (d: PrintDoc) => void;
  onBack: () => void; onPick: (p: Pupil) => void;
}) {
  const [filter, setFilter] = useState("All");
  const [chargeId, setChargeId] = useState<number | null>(null);
  const [showCount, setShowCount] = useState(30);
  const c = classSummary(data, className, periodId);
  const term = termFor(className);
  const selected = c.charges.find((x) => x.charge.id === chargeId);
  const options = selected
    ? ["All", "Fully paid", "Part-paid", "Not paid"]
    : ["All", "Fully paid", "Part-paid", "Debtors", "On grace"];

  const rows = selected
    ? selected.per
      .filter((r) => filter === "All" || r.status === filter)
      .map((r) => ({
        pupil: r.pupil, paid: r.paid, due: selected.charge.amount,
        balance: r.balance, status: r.status as string, note: "",
      }))
    : c.rows
      .map(({ pupil, t }) => ({
        pupil, paid: t.paid, due: t.previous + t.due, balance: t.balance,
        status: t.grace ? "On grace"
          : t.due === 0 && t.previous === 0 ? "Amounts not set yet"
          : t.balance <= 0 ? "Fully paid" : t.status,
        note: t.grace ? t.grace.category
          : t.previous > 0 ? `previous ${naira(t.previous)} · this term ${naira(t.due)}` : "",
      }))
      .filter((r) => filter === "All"
        || (filter === "Debtors" ? r.balance > 0 : r.status === filter));

  const pickCharge = (id: number) => {
    setShowCount(30);
    if (chargeId === id) { setChargeId(null); setFilter("All"); }
    else { setChargeId(id); setFilter("Fully paid"); }
  };

  return (
    <div>
      <BackButton label="Classes" onBack={onBack} />
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h1 className="text-2xl font-bold tracking-tight">{className}</h1>
          <p className="text-sm text-[var(--dim)]">
            {siteFor(className)} · {levelFor(className)} · {periodLabel(data, periodId)}
            {readOnly ? " · read-only" : ""}{amountsUnset(data, periodId, className) ? " · amounts not set" : ""}
          </p>
        </div>
      </div>

      {/* KPI strip: how many, and where they stand. */}
      {c.expected === 0 ? (
        <section aria-label={`${className} summary`}
          className="mt-4 rounded-lg border border-[var(--border)] bg-[var(--surface)] px-4 py-3.5">
          <p className="text-sm font-bold text-[var(--dim)]">Amounts not set yet</p>
          <p className="mt-0.5 text-sm text-[var(--dim)]">
            {c.members.length} {term}s{c.grace > 0 ? ` · ${c.grace} on grace` : ""} · set this term&rsquo;s amounts in Settings to see paid positions.
          </p>
        </section>
      ) : (
      <section aria-label={`${className} summary`}
        className="mt-4 grid grid-cols-5 divide-x divide-[var(--border)] overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {([
          [`Total ${term}s`, c.members.length, ""],
          ["Fully paid", c.fullyPaid, "text-[var(--paid-text)]"],
          ["Part-paid", c.partPaid, "text-[var(--part-text)]"],
          ["Not paid", c.notPaid, "text-[var(--unpaid-text)]"],
          ["Grace", c.grace, "text-[var(--accent)]"],
        ] as const).map(([label, value, cls]) => (
          <div key={label} className="min-w-0 px-2 py-3.5 sm:px-4">
            <p className={`money text-2xl font-bold ${cls}`}>{value}</p>
            <p className="mt-0.5 text-xs font-medium leading-tight text-[var(--dim)]">{label}</p>
          </div>
        ))}
      </section>
      )}

      {/* Expected, realised, outstanding — always reconciled. */}
      <section aria-label={`${className} money`} className="mt-3 overflow-hidden rounded-lg bg-[var(--navy)] text-white">
        <div className="flex flex-wrap items-end justify-between gap-2 px-5 pt-5">
          <div>
            <p className="text-xs font-semibold uppercase tracking-[0.08em] text-white/60">This term realised</p>
            <p className="money mt-1 text-3xl font-bold">{naira(c.realised)}</p>
          </div>
          {c.expected > 0
            ? <p className="money text-2xl font-bold text-[var(--teal)]">{c.percent}%</p>
            : <p className="text-sm font-bold text-white/70">Amounts not set yet</p>}
        </div>
        {c.expected > 0
          ? <div className="px-5 pb-4 pt-3"><ProgressBar percent={c.percent} onNavy /></div>
          : <div className="pb-4" />}
        <div className="grid grid-cols-2 divide-x divide-white/15 border-t border-white/15">
          <div className="min-w-0 px-5 py-3.5">
            <p className="text-xs font-semibold uppercase tracking-[0.08em] text-white/60">This term expected</p>
            <p className="money mt-1 text-lg font-bold">{naira(c.expected)}</p>
            <p className="money text-xs text-white/60">
              {c.paying.length} paying × {naira(c.dueEach)} ({levelFor(className)})
              {c.grace > 0 ? ` · ${c.grace} on grace removed` : ""}
            </p>
            {c.previous > 0 && (
              <p className="money mt-1.5 text-xs text-white/60">
                Previous balance carried <strong className="text-white">{naira(c.previous)}</strong>
                {" · "}paid {naira(c.previousPaid)} · {naira(c.previousLeft)} still owing
              </p>
            )}
          </div>
          <div className="min-w-0 px-5 py-3.5">
            <p className="text-xs font-semibold uppercase tracking-[0.08em] text-white/60">Total outstanding</p>
            <p className="money mt-1 text-lg font-bold">{signedNaira(c.outstanding)}</p>
            <p className="money text-xs text-white/60">
              {c.previous > 0
                ? `previous ${signedNaira(c.previousLeft)} + this term ${signedNaira(c.termOutstanding)}`
                : "this term expected − realised"}
            </p>
          </div>
        </div>
      </section>
      <p className="mt-2 text-xs text-[var(--dim)]">
        Realised is net money received for this term&rsquo;s charges — saved payments minus
        logged corrections. Grace {term}s are removed from expected and are never debtors;
        open a {term} to see grace.
      </p>

      <div className="mt-4 grid grid-cols-2 gap-2.5">
        <button type="button" onClick={() => setPrintDoc({ kind: "list", className, list: "paid", periodId })}
          className="flex min-h-12 items-center justify-center gap-2 rounded-md border border-[var(--border)] bg-[var(--surface)] px-2 text-sm font-bold hover:border-[var(--accent)]">
          <Printer size={17} className="shrink-0 text-[var(--accent)]" /> Print paid list
        </button>
        <button type="button" onClick={() => setPrintDoc({ kind: "list", className, list: "debtors", periodId })}
          className="flex min-h-12 items-center justify-center gap-2 rounded-md border border-[var(--border)] bg-[var(--surface)] px-2 text-sm font-bold hover:border-[var(--accent)]">
          <Printer size={17} className="shrink-0 text-[var(--accent)]" /> Print debtors list
        </button>
      </div>

      <h2 className="mt-7 text-lg font-bold">By charge</h2>
      <p className="mb-2 text-sm text-[var(--dim)]">
        {levelFor(className)} charges for {periodLabel(data, periodId)}. Tap a charge to see
        who has paid it, part-paid it, or not paid it. Grace {term}s are not in these rows.
      </p>
      <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        <div aria-hidden="true"
          className="hidden grid-cols-[1.6fr_1fr_1fr_1fr_20px] gap-3 border-b border-[var(--border)] bg-[var(--surface-alt)] px-4 py-2.5 text-xs font-semibold uppercase tracking-[0.06em] text-[var(--dim)] sm:grid">
          <span>Charge</span><span className="text-right">Expected</span>
          <span className="text-right">Realised</span><span className="text-right">Outstanding</span><span />
        </div>
        {c.charges.length === 0 && (
          <p className="px-4 py-6 text-center text-[var(--dim)]">
            Every fee category is switched Off for this term, so nothing is expected.
          </p>
        )}
        {c.charges.map((row) => {
          const active = chargeId === row.charge.id;
          return (
            <button key={row.charge.id} type="button" aria-pressed={active}
              onClick={() => pickCharge(row.charge.id)}
              className={`block w-full border-b border-[var(--border)] px-4 py-3.5 text-left last:border-b-0 ${
                active ? "bg-[var(--paid-bg)]" : "hover:bg-[var(--surface-alt)]"}`}>
              <span className="sm:grid sm:grid-cols-[1.6fr_1fr_1fr_1fr_20px] sm:items-center sm:gap-3">
                <span className="flex items-center gap-2 sm:block">
                  <span className="min-w-0 flex-1">
                    <span className="block font-bold">{row.charge.name}</span>
                    <span className="mt-0.5 block text-sm text-[var(--dim)]">
                      {row.charge.amount <= 0
                        ? "Amounts not set yet"
                        : <>{row.fullyPaid} fully paid · {row.partPaid} part-paid · {row.notPaid} not paid</>}
                    </span>
                  </span>
                  {active && <Check size={18} strokeWidth={2.6} className="shrink-0 text-[var(--accent)] sm:hidden" />}
                </span>
                <span className="mt-3 grid grid-cols-3 gap-2 sm:contents">
                  {([
                    ["Expected", naira(row.expected), ""],
                    ["Realised", naira(row.realised), "text-[var(--paid-text)]"],
                    ["Outstanding", signedNaira(row.outstanding), ""],
                  ] as const).map(([label, value, cls]) => (
                    <span key={label} className="min-w-0 sm:text-right">
                      <span className="block text-xs text-[var(--dim)] sm:hidden">{label}</span>
                      <span className={`money block text-[15px] font-bold ${cls}`}>{value}</span>
                    </span>
                  ))}
                </span>
                <span className="hidden sm:block">
                  {active
                    ? <Check size={18} strokeWidth={2.6} className="text-[var(--accent)]" />
                    : <ChevronRight size={17} className="text-[var(--dim)]" />}
                </span>
              </span>
            </button>
          );
        })}
        {c.previous > 0 && (
          <div className="border-t border-[var(--border)] bg-[var(--surface-alt)] px-4 py-3.5">
            <p className="font-bold">Previous balance carried</p>
            <p className="money mt-0.5 text-sm text-[var(--dim)]">
              Carried {naira(c.previous)} · paid {naira(c.previousPaid)} ·
              {" "}{naira(c.previousLeft)} still owing — kept separate from this term&rsquo;s charges
            </p>
          </div>
        )}
        <div className="flex flex-wrap items-baseline justify-between gap-2 bg-[var(--navy)] px-4 py-3 text-white">
          <span className="font-bold">Class total · this term</span>
          <span className="money text-sm font-semibold">
            {naira(c.realised)} of {naira(c.expected)} · total outstanding {signedNaira(c.outstanding)}
          </span>
        </div>
      </div>

      <div className="mt-7 flex flex-wrap items-center justify-between gap-2">
        <h2 className="text-lg font-bold">
          {selected ? `${selected.charge.name} — ${term}s` : `${term === "pupil" ? "Pupils" : "Students"}`}
        </h2>
        {selected && (
          <button type="button" onClick={() => { setChargeId(null); setFilter("All"); setShowCount(30); }}
            className="min-h-11 px-1 text-sm font-bold text-[var(--accent)]">
            Show all charges
          </button>
        )}
      </div>
      <div className="mt-2 flex flex-wrap gap-2" role="group"
        aria-label={selected ? `Show by ${selected.charge.name}` : "Show"}>
        {options.map((f) => (
          <button key={f} type="button" aria-pressed={filter === f} onClick={() => { setFilter(f); setShowCount(30); }}
            className={`min-h-11 rounded-md px-3.5 text-sm font-bold ${
              filter === f ? "bg-[var(--navy)] text-white" : "border border-[var(--border)] bg-[var(--surface)] text-[var(--dim)]"}`}>
            {f}
          </button>
        ))}
      </div>

      {rows.length === 0 ? (
        <p className="mt-3 rounded-lg border border-dashed border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
          {c.members.length === 0
            ? `No ${term}s in this class yet.`
            : `No ${term} here is “${filter}”${selected ? ` for ${selected.charge.name}` : ""}.`}
        </p>
      ) : (
        <div className="mt-3 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
          {rows.slice(0, showCount).map((r) => (
            <button key={r.pupil.id} type="button" onClick={() => onPick(r.pupil)}
              className="flex min-h-16 w-full items-center gap-3 border-b border-[var(--border)] px-4 py-3 text-left last:border-b-0 hover:bg-[var(--surface-alt)]">
              <span className="min-w-0 flex-1">
                <span className="block truncate font-bold">{r.pupil.name}</span>
                {r.pupil.admno && <span className="block text-xs text-[var(--dim)]">{r.pupil.admno}</span>}
                <span className="money block text-sm text-[var(--dim)]">
                  {r.status === "On grace"
                    ? `On grace${r.note ? ` · ${r.note}` : ""} · removed from expected`
                    : r.status === "Amounts not set yet"
                      ? "Amounts not set yet"
                      : <>
                          {r.balance > 0 ? `Balance ${naira(r.balance)}` : r.balance < 0 ? `Overpaid ${naira(r.balance)}` : "Fully paid"}
                          {" · "}paid {naira(r.paid)} of {naira(r.due)}
                          {r.note ? ` · ${r.note}` : ""}
                        </>}
                </span>
              </span>
              <StatusPill status={r.status} />
              <ChevronRight size={18} className="shrink-0 text-[var(--dim)]" />
            </button>
          ))}
          {rows.length > showCount && (
            <button type="button" onClick={() => setShowCount((n) => n + 30)}
              className="min-h-11 w-full px-4 py-3 text-sm font-bold text-[var(--accent)]">
              Load more ({rows.length - showCount} more)
            </button>
          )}
        </div>
      )}
    </div>
  );
}


function PupilDetail({ data, pupil, today, view, periodId, readOnly, setSheet, setPrintDoc, onBack }: {
  data: State; pupil: Pupil; today: string; view: Person; periodId: number; readOnly: boolean;
  setSheet: (s: Sheet) => void;
  setPrintDoc: (d: PrintDoc) => void; onBack: () => void;
}) {
  const t = totals(data, pupil.id, periodId);
  const payments = groupPayments(data, data.payments
    .filter((x) => x.pupilId === pupil.id && x.periodId === periodId)).reverse();
  return (
    <div>
      <BackButton label={pupil.className} onBack={onBack} />
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div>
          <h1 className="text-2xl font-extrabold tracking-tight">{pupil.name}</h1>
          <p className="text-sm text-[var(--dim)]">
            {pupil.className} · {siteFor(pupil.className)} · {levelFor(pupil.className)}
            {pupil.admno ? ` · ${pupil.admno}` : ""}
            {" · "}{periodLabel(data, periodId)}{readOnly ? " · read-only" : ""}
          </p>
        </div>
      </div>

      <section aria-label="Balance" className="mt-4 rounded-lg bg-[var(--navy)] p-5 text-white">
        <div className="flex items-center justify-between gap-3">
          <p className="text-sm font-medium text-white/70">
            {t.grace ? "On grace — nothing owing" : t.balance < 0 ? "Overpaid" : "Total balance remaining"}
          </p>
          <StatusPill status={t.status} />
        </div>
        <p className="money mt-1 text-4xl font-extrabold">{naira(t.balance)}</p>
        {t.grace ? (
          <p className="money mt-2 text-sm text-white/70">
            {t.grace.category} · removed from the expected amount
            {t.paid > 0 ? ` · ${naira(t.paid)} already received this term stays in the Cash Book` : ""}
          </p>
        ) : (
          <div className="money mt-2 grid gap-1 text-sm text-white/70">
            {t.previous > 0 && (
              <p>Previous balance carried {naira(t.previous)} · paid {naira(t.previousPaid)} · {naira(t.previousLeft)} left</p>
            )}
            <p>This term expected {naira(t.due)} ({levelFor(pupil.className)}) · realised {naira(t.termPaid)}</p>
          </div>
        )}
      </section>

      {!readOnly && (
        <button type="button" onClick={() => setSheet({ kind: "payment", pupilId: pupil.id, date: today })}
          className="mt-4 flex min-h-14 w-full items-center justify-center gap-2 rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">
          <Banknote size={22} /> Record Payment
        </button>
      )}

      <GraceSection data={data} pupil={pupil} view={view} periodId={periodId} readOnly={readOnly} />

      <h2 className="mb-2 mt-7 text-lg font-bold">
        Charges · {levelFor(pupil.className)} · {periodLabel(data, periodId)}
      </h2>
      {t.grace && (
        <p className="mb-2 text-sm text-[var(--dim)]">
          Shown for reference only — grace removes this {termFor(pupil.className)} from expected.
        </p>
      )}
      <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {t.previous > 0 && (
          <div className="border-b border-[var(--border)] bg-[var(--surface-alt)] px-4 py-3.5">
            <div className="flex items-baseline justify-between gap-3">
              <p className="font-bold">Previous balance</p>
              <p className="money shrink-0 text-sm font-bold">
                {t.previousLeft > 0 ? `${naira(t.previousLeft)} left` : "Done"}
              </p>
            </div>
            <p className="money mt-1.5 text-sm text-[var(--dim)]">
              Carried over automatically · paid {naira(t.previousPaid)} of {naira(t.previous)}
            </p>
          </div>
        )}
        {t.previous <= 0 && chargesFor(data, periodId, pupil.className).length === 0 && (
          <p className="px-4 py-6 text-center text-[var(--dim)]">
            Every fee category is switched Off for this term, so nothing is expected.
          </p>
        )}
        {chargesFor(data, periodId, pupil.className).map((c) => {
          const paid = chargePaid(data, pupil.id, c.id, periodId);
          const left = c.amount - paid;
          const pct = c.amount > 0 ? Math.min(100, Math.max(0, Math.round((paid / c.amount) * 100))) : 100;
          return (
            <div key={c.id} className="border-b border-[var(--border)] px-4 py-3.5 last:border-b-0">
              <div className="flex items-baseline justify-between gap-3">
                <p className="font-bold">{c.name}</p>
                <p className={`money shrink-0 text-sm font-bold ${c.amount > 0 && left <= 0 ? "text-[var(--paid-text)]" : "text-[var(--dim)]"}`}>
                  {c.amount <= 0 ? "Amounts not set yet" : left > 0 ? `${naira(left)} left` : left < 0 ? `${naira(left)} over` : "Done"}
                </p>
              </div>
              <div className="mt-2 h-2 overflow-hidden rounded-full bg-[var(--bg)]" aria-hidden="true">
                <div className="h-full rounded-full bg-[var(--teal)]" style={{ width: `${c.amount > 0 ? pct : 0}%` }} />
              </div>
              <p className="money mt-1.5 text-sm text-[var(--dim)]">Paid {naira(paid)} of {naira(c.amount)}</p>
            </div>
          );
        })}
      </div>

      <h2 className="mb-1 mt-7 text-lg font-bold">Payments · {periodLabel(data, periodId)}</h2>
      <p className="mb-3 flex items-start gap-1.5 text-sm text-[var(--dim)]">
        <Lock size={16} className="mt-0.5 shrink-0" />
        Saved payments can never be edited or deleted — by anybody. A mistake is corrected
        only with a logged withdrawal, so the audit stays clean.
      </p>
      {payments.length === 0 ? (
        <p className="rounded-lg border border-dashed border-[var(--border)] bg-[var(--surface)] px-4 py-8 text-center text-[var(--dim)]">
          No payment in this term yet.
        </p>
      ) : (
        <div className="grid gap-3">
          {payments.map((payment) => (
            <article key={payment.receiptNo} aria-label={`Payment ${payment.receiptNo}`}
              className="rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4">
              <div className="flex items-start justify-between gap-3">
                <div className="min-w-0">
                  <p className="font-extrabold">Receipt {payment.receiptNo}</p>
                  <p className="text-sm text-[var(--dim)]">
                    {prettyDate(payment.date)} · {periodLabel(data, payment.periodId)} · Received by <strong className="text-[var(--text)]">{personLabel(data, payment.receivedBy)}</strong> · {payment.method}
                  </p>
                </div>
                <p className="money shrink-0 text-lg font-extrabold text-[var(--paid-text)]">+{naira(payment.total)}</p>
              </div>

              <div className="mt-3 grid gap-2">
                {payment.lines.map((line) => {
                  const charge = chargeNameOf(data, line.chargeId);
                  const corrections = reversalsFor(data, line.id);
                  return (
                    <div key={line.id} className="rounded-md bg-[var(--bg)] px-3.5 py-2.5">
                      <div className="flex items-baseline justify-between gap-3">
                        <p className="font-bold">{charge}</p>
                        <p className="money shrink-0 font-bold">{naira(line.amount)}</p>
                      </div>
                      {corrections.map((r) => (
                        <div key={r.id} className="mt-1.5 flex items-start justify-between gap-3 text-sm">
                          <p className="min-w-0 text-[var(--unpaid-text)]">
                            <strong>Correction withdrawn</strong> · {r.reason}
                            {r.note ? ` — ${r.note}` : ""}<br />
                            <span className="text-[var(--dim)]">{prettyDate(r.date)} · corrected by {personLabel(data, r.correctedBy)}</span>
                          </p>
                          <p className="money shrink-0 font-bold text-[var(--unpaid-text)]">−{naira(r.amount)}</p>
                        </div>
                      ))}
                      {corrections.length > 0 && (
                        <p className="money mt-1.5 text-sm font-bold">
                          {naira(line.amount)} − {naira(lineCorrected(data, line))} correction = {naira(lineNet(data, line))} net
                        </p>
                      )}
                    </div>
                  );
                })}
              </div>

              {payment.corrected > 0 && (
                <p className="money mt-3 font-extrabold">
                  Net paid on this receipt: {naira(payment.total)} − {naira(payment.corrected)} = {naira(payment.net)}
                </p>
              )}
              <div className="mt-3 grid gap-2.5 sm:grid-cols-2">
                <button type="button"
                  onClick={() => setPrintDoc({ kind: "receipt", receiptNo: payment.receiptNo })}
                  aria-label={`Receipt ${payment.receiptNo}`}
                  className="flex min-h-12 items-center justify-center gap-2 rounded-md bg-[var(--navy)] font-bold text-white">
                  <FileText size={18} /> Receipt
                </button>
                {payment.net > 0 && !readOnly && (
                  <button type="button"
                    onClick={() => setSheet({ kind: "reversal", receiptNo: payment.receiptNo, date: today })}
                    aria-label={`Correct a mistake on receipt ${payment.receiptNo}`}
                    className="flex min-h-12 items-center justify-center gap-2 rounded-md border border-[var(--border)] font-bold text-[var(--unpaid-text)]">
                    <Undo2 size={18} /> Correct a mistake
                  </button>
                )}
              </div>
              {payment.net <= 0 && (
                <p className="mt-3 text-sm font-semibold text-[var(--dim)]">
                  Fully withdrawn by correction — the original stays here for auditing.
                </p>
              )}
            </article>
          ))}
        </div>
      )}
    </div>
  );
}

/**
 * Grace for one pupil: Proprietor's children, staff children, scholarship
 * and the like. Only the Proprietor view can activate or remove it in this
 * prototype; bursars see the status for their own site. Every change is a
 * dated audit event, and grace continues into following terms.
 */
function GraceSection({ data, pupil, view, periodId, readOnly }: {
  data: State; pupil: Pupil; view: Person; periodId: number; readOnly: boolean;
}) {
  const invalidate = useInvalidate();
  const grace = graceFor(data, pupil.id, periodId);
  const events = data.graceEvents.filter((e) => e.pupilId === pupil.id);
  const categories = ["Proprietor's child", "Staff child", "Scholarship", "Other"] as const;
  const [category, setCategory] = useState<(typeof categories)[number]>("Staff child");
  const [note, setNote] = useState("");
  const [confirming, setConfirming] = useState(false);
  const [error, setError] = useState("");
  const save = useMutation({
    mutationFn: (action: "activated" | "removed") => api.setGrace({
      actingAs: view, pupilId: pupil.id, action,
      category: action === "activated" ? category : "", note: note.trim(),
    }),
    onSuccess: () => { setNote(""); setConfirming(false); invalidate(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Grace could not be saved. Try again."),
  });
  const term = termFor(pupil.className);
  return (
    <section aria-label="Grace" className="mt-7">
      <h2 className="flex items-center gap-2 text-lg font-bold">
        <HeartHandshake size={19} className="text-[var(--accent)]" /> Grace
      </h2>
      <div className="mt-2 rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4">
        {grace ? (
          <>
            <div className="flex flex-wrap items-center gap-2">
              <StatusPill status="On grace" />
              <p className="font-bold">{grace.category}</p>
            </div>
            <p className="mt-2 text-sm text-[var(--dim)]">
              Removed from the expected amount and never a debtor. Grace continues into
              following terms until management removes it.
              {grace.note ? ` Note: ${grace.note}.` : ""}
            </p>
            <p className="mt-1 text-sm text-[var(--dim)]">
              Activated by {grace.actor} · {prettyDate(grace.date)} · {periodLabel(data, grace.periodId)}
            </p>
          </>
        ) : (
          <p className="text-sm text-[var(--dim)]">
            Not on grace. Grace is for a {term} who does not pay — Proprietor&rsquo;s child,
            staff child, scholarship and the like. It removes the {term} from the expected amount.
          </p>
        )}

        {readOnly ? (
          <p className="mt-3 flex items-center gap-1.5 text-xs font-semibold text-[var(--dim)]">
            <Lock size={14} /> Past term — grace can only be changed in the current term.
          </p>
        ) : view !== "Proprietor" ? (
          <p className="mt-3 flex items-center gap-1.5 text-xs font-semibold text-[var(--dim)]">
            <ShieldCheck size={14} /> Only the Proprietor can activate or remove grace.
          </p>
        ) : grace ? (
          confirming ? (
            <div className="mt-4 rounded-md bg-[var(--bg)] p-3.5">
              <p className="text-sm font-semibold">
                Remove grace? This term&rsquo;s expected amount comes back for {pupil.name},
                minus any payments already made. Past terms do not change.
              </p>
              <label className="mb-1.5 mt-3 block text-sm font-bold" htmlFor="grace-remove-note">
                Note (optional)
              </label>
              <input {...FIELDS.setGrace.note} id="grace-remove-note" value={note}
                onChange={(e) => setNote(e.target.value)} className={inputCls} />
              <div className="mt-3 flex gap-2">
                <button type="button" onClick={() => setConfirming(false)}
                  className="min-h-12 flex-1 rounded-md bg-[var(--surface)] font-bold">Keep grace</button>
                <button type="button" disabled={save.isPending}
                  onClick={() => { setError(""); save.mutate("removed"); }}
                  className="min-h-12 flex-1 rounded-md bg-[var(--navy)] font-bold text-white disabled:opacity-50">
                  {save.isPending ? "Saving…" : "Yes, remove grace"}
                </button>
              </div>
            </div>
          ) : (
            <button type="button" onClick={() => setConfirming(true)}
              className="mt-4 min-h-12 w-full rounded-md border border-[var(--border)] font-bold">
              Remove grace
            </button>
          )
        ) : (
          <div className="mt-4">
            <label className="mb-1.5 block text-sm font-bold" htmlFor="grace-category">Grace category</label>
            <select id="grace-category" value={category}
              onChange={(e) => setCategory(e.target.value as (typeof categories)[number])}
              className={inputCls}>
              {categories.map((c) => <option key={c} value={c}>{c}</option>)}
            </select>
            <label className="mb-1.5 mt-3 block text-sm font-bold" htmlFor="grace-note">Note (optional)</label>
            <input {...FIELDS.setGrace.note} id="grace-note" value={note}
              onChange={(e) => setNote(e.target.value)}
              placeholder="e.g. Staff child" className={inputCls} />
            <button type="button" disabled={save.isPending}
              onClick={() => { setError(""); save.mutate("activated"); }}
              className="mt-3 flex min-h-12 w-full items-center justify-center gap-2 rounded-md bg-[var(--navy)] font-bold text-white disabled:opacity-50">
              <HeartHandshake size={18} /> {save.isPending ? "Saving…" : "Activate grace"}
            </button>
          </div>
        )}
        {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}

        {events.length > 0 && (
          <div className="mt-4 border-t border-[var(--border)] pt-3">
            <p className="text-xs font-bold uppercase tracking-[0.08em] text-[var(--dim)]">Grace audit trail</p>
            <div className="mt-2 grid gap-1.5">
              {[...events].reverse().map((e) => (
                <p key={e.id} className="text-sm text-[var(--dim)]">
                  <strong className="text-[var(--text)]">
                    {e.action === "activated" ? "Grace activated" : "Grace removed"}
                  </strong>
                  {e.category ? ` · ${e.category}` : ""} · {e.actor} · {prettyDate(e.date)}
                  {" · "}{periodLabel(data, e.periodId)}{e.note ? ` — ${e.note}` : ""}
                </p>
              ))}
            </div>
          </div>
        )}
      </div>
    </section>
  );
}

/* ---------- print / PDF documents ---------- */

/**
 * Receipt / list letterhead: the school's real crest, centred and larger.
 * Its banner already carries the school name, Ifedapo Community, Ejigbo and
 * Est. 2017, so no duplicate name text is set beside it.
 */
function SchoolHeader() {
  return (
    <header>
      <div className="flex justify-center">
        <img src={schoolLogo} alt="Way to Success Standard Schools, Ifedapo Community, Ejigbo — school crest"
          className="h-28 w-auto object-contain sm:h-36" />
      </div>
      <div className="mt-4 h-[3px] bg-[#1a2a4a]" aria-hidden="true" />
      <div className="h-[2px] bg-[#7dd4b0]" aria-hidden="true" />
    </header>
  );
}

function listDocument(
  data: State, className: string, list: "paid" | "debtors", periodId: number, today: string,
): ListDocument {
  const c = classSummary(data, className, periodId);
  const term = termFor(className);
  const fileClass = className.replace(/\s+/g, "-");
  const period = periodLabel(data, periodId);
  // Grace pupils are in neither list — only their count, here in the header.
  const graceLine = `${c.grace} on grace (excluded)`;
  const unset = c.expected === 0;
  if (list === "paid") {
    const rows = unset ? [] : c.paying.filter((r) => r.t.balance <= 0);
    return {
      filename: `${fileClass}-fully-paid-list.pdf`,
      title: `${className} — Fully Paid List`,
      subtitle: `${siteFor(className)} · ${period} · Fully paid ${term}s only`,
      meta: [
        `Date generated: ${prettyDate(today)} · ${levelFor(className)} charges`,
        `${rows.length} fully paid of ${c.members.length} ${term}s · ${graceLine}`,
        `This term expected ${naira(c.expected)} · realised ${naira(c.realised)} (${c.percent}%)`
          + (c.previous > 0 ? ` · previous carried ${naira(c.previous)}` : ""),
      ],
      columns: [
        { label: "S/N", share: 0.5, align: "center" },
        { label: "Name", share: 2.6, align: "left" },
        { label: "Previous", share: 1.1, align: "right" },
        { label: "This term", share: 1.1, align: "right" },
        { label: "Paid", share: 1.1, align: "right" },
        { label: "Balance", share: 1.2, align: "right" },
      ],
      rows: rows.map((r, i) => [
        String(i + 1), r.pupil.name, naira(r.t.previous), naira(r.t.due), naira(r.t.paid),
        r.t.balance < 0 ? `Overpaid ${naira(r.t.balance)}` : naira(0),
      ]),
      totals: ["", `Total · ${rows.length} ${term}${rows.length === 1 ? "" : "s"}`,
        naira(rows.reduce((x, r) => x + r.t.previous, 0)),
        naira(rows.reduce((x, r) => x + r.t.due, 0)),
        naira(rows.reduce((x, r) => x + r.t.paid, 0)), ""],
      emptyText: unset ? "Amounts not set yet — set this term’s fee amounts in Settings." : `No paying ${term} in ${className} is fully paid yet.`,
      footer: `Way to Success Standard Schools, Ejigbo · ${period} · Real pupils · amounts not set`,
    };
  }
  const rows = unset ? [] : c.paying.filter((r) => r.t.balance > 0);
  return {
    filename: `${fileClass}-debtors-list.pdf`,
    title: `${className} — Debtors List`,
    subtitle: `${siteFor(className)} · ${period} · Every ${term} owing money`,
    meta: [
      `Date generated: ${prettyDate(today)} · ${levelFor(className)} charges`,
      `${rows.length} owing of ${c.members.length} ${term}s · ${graceLine}`,
      `Total outstanding ${naira(rows.reduce((x, r) => x + r.t.balance, 0))}`
        + (c.previous > 0 ? ` · previous carried ${naira(c.previous)}, ${naira(c.previousLeft)} still owing` : ""),
    ],
    columns: [
      { label: "S/N", share: 0.45, align: "center" },
      { label: "Name", share: 2.1, align: "left" },
      { label: "Status", share: 0.95, align: "left" },
      { label: "Previous", share: 1, align: "right" },
      { label: "This term", share: 1, align: "right" },
      { label: "Paid", share: 1, align: "right" },
      { label: "Owing", share: 1.1, align: "right" },
    ],
    rows: rows.map((r, i) => [
      String(i + 1), r.pupil.name, r.t.status,
      naira(r.t.previous), naira(r.t.due), naira(r.t.paid), naira(r.t.balance),
    ]),
    totals: ["", `Total · ${rows.length} ${term}${rows.length === 1 ? "" : "s"}`, "",
      naira(rows.reduce((x, r) => x + r.t.previous, 0)),
      naira(rows.reduce((x, r) => x + r.t.due, 0)),
      naira(rows.reduce((x, r) => x + r.t.paid, 0)),
      naira(rows.reduce((x, r) => x + r.t.balance, 0))],
    emptyText: unset ? "Amounts not set yet — set this term’s fee amounts in Settings." : `Nobody paying in ${className} is owing money.`,
    footer: `Way to Success Standard Schools, Ejigbo · ${period} · Real pupils · amounts not set`,
  };
}

function receiptDocument(data: State, receiptNo: string): ReceiptDocument | null {
  const payment = groupPayments(data).find((g) => g.receiptNo === receiptNo);
  const pupil = data.pupils.find((x) => x.id === payment?.pupilId);
  if (!payment || !pupil) return null;
  const t = totals(data, pupil.id, payment.periodId);
  // Balance just after this payment was recorded, corrections included —
  // later payments do not change what this receipt said. Previous balance
  // carried into the term is part of it.
  const lastLineId = Math.max(...payment.lines.map((l) => l.id));
  const paidByThen = data.payments
    .filter((l) => l.pupilId === pupil.id && l.periodId === payment.periodId && l.id <= lastLineId)
    .reduce((x, l) => x + lineNet(data, l), 0);
  const balance = t.grace ? 0 : t.previous + t.due - paidByThen;
  return {
    filename: `Receipt-${payment.receiptNo}.pdf`,
    receiptNo: payment.receiptNo,
    date: prettyDate(payment.date),
    period: periodLabel(data, payment.periodId),
    name: pupil.name,
    className: `${pupil.className} · ${siteFor(pupil.className)}`,
    term: termFor(pupil.className),
    lines: payment.lines.map((line) => {
      const corrections = reversalsFor(data, line.id);
      return {
        name: chargeNameOf(data, line.chargeId),
        amount: naira(line.amount),
        corrections: corrections.map((r) =>
          `Correction withdrawn −${naira(r.amount)} · ${r.reason}${r.note ? ` — ${r.note}` : ""} · ${prettyDate(r.date)} · corrected by ${personLabel(data, r.correctedBy)}`),
        net: corrections.length > 0
          ? `${naira(line.amount)} − ${naira(lineCorrected(data, line))} correction = ${naira(lineNet(data, line))} net`
          : undefined,
      };
    }),
    totalLabel: "Total received",
    total: naira(payment.total),
    correctionTotal: payment.corrected > 0 ? `−${naira(payment.corrected)}` : undefined,
    netTotal: payment.corrected > 0 ? naira(payment.net) : undefined,
    receivedBy: personLabel(data, payment.receivedBy),
    method: payment.method,
    balanceLabel: t.grace ? "On grace — balance"
      : balance < 0 ? "Overpaid after this payment" : "Balance after this payment",
    balance: naira(balance),
    footer: "Real pupils · amounts not set",
  };
}

function PrintView({ data, doc, today, onClose }: {
  data: State; doc: PrintDoc; today: string; onClose: () => void;
}) {
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState("");
  const list = doc.kind === "list" ? listDocument(data, doc.className, doc.list, doc.periodId, today) : null;
  const receipt = doc.kind === "receipt" ? receiptDocument(data, doc.receiptNo) : null;
  const title = list ? list.title : `Receipt ${doc.kind === "receipt" ? doc.receiptNo : ""}`;

  const onDownload = async () => {
    setBusy(true);
    setError("");
    try {
      if (list) await downloadListPdf(list);
      else if (receipt) await downloadReceiptPdf(receipt);
    } catch (e) {
      setError(e instanceof Error ? e.message : "The PDF could not be made. Try again.");
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="print-overlay fixed inset-0 z-40 overflow-y-auto overscroll-contain bg-[#202b42]"
      role="dialog" aria-modal="true" aria-label={title}>
      <div className="no-print sticky top-0 z-10 flex items-center gap-2 bg-[#1a2a4a] px-3 pb-3 pt-safe-offset-3 text-white sm:px-5">
        <button type="button" onClick={onClose}
          className="flex min-h-11 shrink-0 items-center gap-1 rounded-md px-2 font-bold">
          <ChevronLeft size={20} /> Back
        </button>
        <p className="min-w-0 flex-1 truncate text-sm font-semibold text-white/80">{title}</p>
        <button type="button" disabled={busy || (!list && !receipt)} onClick={onDownload}
          className="flex min-h-11 shrink-0 items-center gap-2 rounded-md bg-[#7dd4b0] px-3.5 font-bold text-[#1a2a4a] disabled:opacity-50">
          <Download size={18} /> {busy ? "Making PDF…" : "Download PDF"}
        </button>
      </div>
      <p className="no-print mx-auto max-w-[820px] px-4 py-3 text-center text-xs leading-relaxed text-white/65">
        {doc.kind === "receipt"
          ? "Download the PDF to print or send it."
          : "A4 list. Download the PDF to print or send it."}
      </p>
      {error && (
        <p role="alert" className="no-print mx-auto mb-3 max-w-[820px] px-4 text-center text-sm font-semibold text-[#f3a49a]">
          {error}
        </p>
      )}

      <div className="print-document mx-auto mb-12 w-[min(820px,calc(100%-20px))] bg-white p-5 text-[#1a2a4a] shadow-2xl sm:p-10">
        {list && <ListSheet doc={list} />}
        {receipt && <ReceiptSheet doc={receipt} />}
        {!list && !receipt && (
          <p className="py-16 text-center text-[#52637c]">Preparing the receipt…</p>
        )}
      </div>
    </div>
  );
}

function ListSheet({ doc }: { doc: ListDocument }) {
  const shareTotal = doc.columns.reduce((s, c) => s + c.share, 0);
  const align = (a: string) => (a === "right" ? "text-right" : a === "center" ? "text-center" : "text-left");
  return (
    <div>
      <SchoolHeader />
      <h1 className="mt-6 text-xl font-bold tracking-tight sm:text-2xl">{doc.title}</h1>
      <p className="mt-1 font-semibold text-[#0b6e57]">{doc.subtitle}</p>
      {doc.meta.map((line) => (
        <p key={line} className="money mt-1 text-sm text-[#52637c]">{line}</p>
      ))}
      <table className="mt-5 w-full border-collapse text-xs sm:text-sm">
        <colgroup>
          {doc.columns.map((c) => (
            <col key={c.label} style={{ width: `${(c.share / shareTotal) * 100}%` }} />
          ))}
        </colgroup>
        <thead>
          <tr className="bg-[#1a2a4a] text-white">
            {doc.columns.map((c) => (
              <th key={c.label} scope="col"
                className={`border border-[#1a2a4a] px-1.5 py-2.5 font-bold sm:px-3 ${align(c.align)}`}>
                {c.label}
              </th>
            ))}
          </tr>
        </thead>
        <tbody>
          {doc.rows.map((row, i) => (
            <tr key={i} className={i % 2 ? "bg-[#edf8f4]" : "bg-white"}>
              {row.map((cell, j) => (
                <td key={j}
                  className={`border border-[#c8d9d1] px-1.5 py-2.5 align-top sm:px-3 ${align(doc.columns[j]?.align ?? "left")} ${j > 1 ? "money" : ""} ${j === 1 ? "font-semibold" : ""}`}>
                  {cell}
                </td>
              ))}
            </tr>
          ))}
          {doc.rows.length === 0 && (
            <tr>
              <td colSpan={doc.columns.length}
                className="border border-[#c8d9d1] px-3 py-8 text-center text-[#52637c]">
                {doc.emptyText}
              </td>
            </tr>
          )}
        </tbody>
        {doc.rows.length > 0 && (
          <tfoot>
            <tr className="bg-[#dcefe6] font-bold">
              {doc.totals.map((cell, j) => (
                <td key={j}
                  className={`money border border-[#c8d9d1] px-1.5 py-3 sm:px-3 ${align(doc.columns[j]?.align ?? "left")}`}>
                  {cell}
                </td>
              ))}
            </tr>
          </tfoot>
        )}
      </table>
      <p className="mt-6 text-xs text-[#52637c]">{doc.footer}</p>
    </div>
  );
}

function ReceiptSheet({ doc }: { doc: ReceiptDocument }) {
  const pair = (label: string, value: string, cls = "") => (
    <div className={`min-w-0 ${cls}`}>
      <p className="text-[11px] font-semibold uppercase tracking-[0.07em] text-[#52637c]">{label}</p>
      <p className="money mt-1 font-bold leading-snug sm:text-lg">{value}</p>
    </div>
  );
  return (
    <div>
      <div className="border-2 border-[#1a2a4a] p-5 sm:p-8">
        <SchoolHeader />
        <h1 className="mt-6 text-center text-2xl font-bold tracking-tight">Official Receipt</h1>

        <div className="mt-6 grid grid-cols-2 gap-x-4 gap-y-5">
          {pair("Receipt number", doc.receiptNo)}
          {pair("Date", doc.date, "text-right")}
          {pair(`Received from (${doc.term})`, doc.name)}
          {pair("Class · Site", doc.className, "text-right")}
          {pair("Session · Term", doc.period)}
        </div>

        <table className="mt-6 w-full border-collapse text-sm">
          <thead>
            <tr className="bg-[#1a2a4a] text-white">
              <th scope="col" className="border border-[#1a2a4a] px-3 py-2.5 text-left font-bold">Charge</th>
              <th scope="col" className="w-[34%] border border-[#1a2a4a] px-3 py-2.5 text-right font-bold">Amount</th>
            </tr>
          </thead>
          <tbody>
            {doc.lines.map((line, i) => (
              <tr key={line.name} className={i % 2 ? "bg-[#edf8f4]" : "bg-white"}>
                <td className="border border-[#c8d9d1] px-3 py-3 align-top">
                  <span className="font-semibold">{line.name}</span>
                  {line.corrections.map((correction) => (
                    <span key={correction} className="money mt-1 block text-xs leading-relaxed text-[#8f2a20]">
                      {correction}
                    </span>
                  ))}
                  {line.net && <span className="money mt-1 block text-xs font-bold">{line.net}</span>}
                </td>
                <td className="money border border-[#c8d9d1] px-3 py-3 text-right align-top font-bold">
                  {line.amount}
                </td>
              </tr>
            ))}
          </tbody>
        </table>

        <div className="mt-4 grid gap-1.5">
          <div className="flex items-baseline justify-between gap-3 px-3">
            <span className={doc.netTotal ? "font-semibold" : "text-lg font-bold"}>{doc.totalLabel}</span>
            <span className={`money font-bold ${doc.netTotal ? "" : "text-lg"}`}>{doc.total}</span>
          </div>
          {doc.correctionTotal && (
            <div className="flex items-baseline justify-between gap-3 px-3 text-[#8f2a20]">
              <span className="font-semibold">Correction withdrawn</span>
              <span className="money font-bold">{doc.correctionTotal}</span>
            </div>
          )}
          {doc.netTotal && (
            <div className="flex items-baseline justify-between gap-3 px-3 text-lg font-bold">
              <span>Net received</span>
              <span className="money">{doc.netTotal}</span>
            </div>
          )}
        </div>

        <div className="mt-6 grid grid-cols-2 gap-x-4 gap-y-5 border-t border-[#c8d9d1] pt-5 sm:grid-cols-3">
          {pair("Received by", doc.receivedBy)}
          {pair("Payment method", doc.method)}
          {pair(doc.balanceLabel, doc.balance, "col-span-2 sm:col-span-1 sm:text-right")}
        </div>

        <div className="mt-14 flex flex-wrap items-end justify-between gap-3">
          <div className="w-52">
            <div className="border-t-2 border-[#1a2a4a]" aria-hidden="true" />
            <p className="mt-2 text-xs text-[#52637c]">Signature ({doc.receivedBy})</p>
          </div>
          <p className="text-xs text-[#52637c]">{doc.footer}</p>
        </div>
      </div>
      <div className="mt-5 border-t border-dashed border-[#8fa0b8]" aria-hidden="true" />
    </div>
  );
}

/* ---------- Cash Book ---------- */

function CashBook({ data, view, site, date, setDate, setSheet, openPupil }: {
  data: State; view: Person; site: Site | null; date: string; setDate: (d: string) => void;
  setSheet: (s: Sheet) => void; openPupil: (p: Pupil) => void;
}) {
  const f = dayFigures(data, date);
  const today = localToday();

  return (
    <div>
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div>
          <h1 className="text-2xl font-extrabold tracking-tight">Cash Book</h1>
          <p className="text-sm text-[var(--dim)]">
            {periodLabel(data, data.currentPeriodId)} · {site ?? "All School — both sites"}
          </p>
        </div>
        <TestBadge data={data} periodId={data.currentPeriodId} />
      </div>

      <div className="mt-4 flex items-center gap-2">
        <button type="button" aria-label="Previous day" onClick={() => setDate(shiftDate(date, -1))}
          className="flex h-12 w-12 shrink-0 items-center justify-center rounded-md border border-[var(--border)] bg-[var(--surface)]">
          <ChevronLeft size={20} />
        </button>
        <label className="flex h-12 min-w-0 flex-1 items-center justify-center gap-2 rounded-md border border-[var(--border)] bg-[var(--surface)] px-3">
          <span className="truncate font-bold">{date === today ? `Today · ${prettyDate(date)}` : prettyDate(date)}</span>
          <input aria-label="Cash book date" type="date" value={date}
            onChange={(e) => { if (e.target.value) setDate(e.target.value); }}
            className="w-6 shrink-0 bg-transparent text-transparent outline-none" />
        </label>
        <button type="button" aria-label="Next day" onClick={() => setDate(shiftDate(date, 1))}
          className="flex h-12 w-12 shrink-0 items-center justify-center rounded-md border border-[var(--border)] bg-[var(--surface)]">
          <ChevronRight size={20} />
        </button>
      </div>
      {date !== today && (
        <button type="button" onClick={() => setDate(today)} className="mt-1 min-h-11 px-1 text-sm font-bold text-[var(--accent)]">
          Back to today
        </button>
      )}

      <section aria-label="Day summary" className="mt-4 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {([
          ["Opening balance", signedNaira(f.opening), ""],
          ["Money in", `+${naira(f.inTotal)}`, "text-[var(--paid-text)]"],
          ...(f.correctionTotal > 0
            ? [["Corrections withdrawn", `−${naira(f.correctionTotal)}`, "text-[var(--unpaid-text)]"]] as const
            : []),
          ["Money out", `−${naira(f.outTotal)}`, "text-[var(--part-text)]"],
        ] as const).map(([label, value, cls]) => (
          <div key={label} className="flex items-center justify-between border-b border-[var(--border)] px-4 py-3">
            <span className="text-[var(--dim)]">{label}</span>
            <span className={`money font-bold ${cls}`}>{value}</span>
          </div>
        ))}
        <div className="flex items-center justify-between bg-[var(--navy)] px-4 py-3.5 text-white">
          <span className="font-bold">Closing balance</span>
          <span className="money text-lg font-extrabold">{signedNaira(f.closing)}</span>
        </div>
      </section>
      <p className="mt-2 text-center text-xs text-[var(--dim)]">
        Opening + Money in{f.correctionTotal > 0 ? " − Corrections" : ""} − Money out = Closing.
      </p>

      <div className="mt-7 flex items-center justify-between">
        <h2 className="text-lg font-bold">Money in</h2>
        <button type="button" onClick={() => setSheet({ kind: "payment", date })}
          className="flex min-h-11 items-center gap-1 rounded-md bg-[var(--accent)] px-3.5 text-sm font-bold text-[var(--on-accent)]">
          <Plus size={17} /> Payment
        </button>
      </div>
      {f.moneyIn.length === 0 && f.corrections.length === 0 ? (
        <p className="mt-2 rounded-lg border border-dashed border-[var(--border)] bg-[var(--surface)] px-4 py-6 text-center text-[var(--dim)]">
          No money in on this day.
        </p>
      ) : (
        <div className="mt-2 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
          {f.moneyIn.map((payment) => (
            <PaymentRow key={payment.receiptNo} data={data} payment={payment}
              onClick={() => { const pupil = data.pupils.find((x) => x.id === payment.pupilId); if (pupil) openPupil(pupil); }} />
          ))}
          {f.corrections.map((r) => (
            <ReversalRow key={r.id} data={data} reversal={r}
              onClick={() => {
                const line = data.payments.find((x) => x.id === r.paymentId);
                const pupil = data.pupils.find((x) => x.id === line?.pupilId);
                if (pupil) openPupil(pupil);
              }} />
          ))}
        </div>
      )}
      <p className="mt-2 flex items-start gap-1.5 text-xs text-[var(--dim)]">
        <Lock size={14} className="mt-0.5 shrink-0" />
        Saved payments are permanent. Tap one to open the pupil, then use
        &ldquo;Correct a mistake&rdquo; to log a withdrawal — the original never changes.
      </p>

      <div className="mt-7 flex items-center justify-between">
        <h2 className="text-lg font-bold">Money out</h2>
        {view !== "Proprietor" && (
          <button type="button" onClick={() => setSheet({ kind: "moneyOut", date })}
            className="flex min-h-11 items-center gap-1 rounded-md border border-[var(--border)] bg-[var(--surface)] px-3.5 text-sm font-bold">
            <Plus size={17} /> Money out
          </button>
        )}
      </div>
      {f.out.length === 0 ? (
        <p className="mt-2 rounded-lg border border-dashed border-[var(--border)] bg-[var(--surface)] px-4 py-6 text-center text-[var(--dim)]">
          No money out on this day.
        </p>
      ) : (
        <div className="mt-2 overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
          {f.out.map((m) => (
            <div key={m.id} className="border-b border-[var(--border)] px-4 py-3 last:border-b-0">
              <div className="flex items-center gap-3">
                <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-full bg-[var(--part-bg)] text-[var(--part-text)]">
                  <ArrowUpRight size={19} />
                </span>
                <MoneyOutText data={data} {...m} />
                <span className="money shrink-0 font-bold text-[var(--part-text)]">−{naira(m.amount)}</span>
              </div>
            </div>
          ))}
        </div>
      )}
      <p className="mt-2 flex items-start gap-1.5 text-xs text-[var(--dim)]">
        <Lock size={14} className="mt-0.5 shrink-0" />
        Money out needs no approval and cannot be edited or deleted.
        {view === "Proprietor" ? " Each bursar records his own." : ""}
      </p>
      {view !== "Proprietor" && (
        <p className="mt-3 flex items-start gap-1.5 text-xs text-[var(--dim)]">
          <ShieldCheck size={14} className="mt-0.5 shrink-0" />
          You are viewing as {personLabel(data, view)}: only {site} appears here.
        </p>
      )}
    </div>
  );
}

/* ---------- Settings ---------- */

/**
 * Fee categories for this term, Proprietor only: every category with a clear
 * On/Off switch, plus Add fee category. Off is the removal — there is no
 * delete, so payment history is always protected.
 */
function FeeCategories({ data, view, periodId, readOnly }: {
  data: State; view: Person; periodId: number; readOnly: boolean;
}) {
  const invalidate = useInvalidate();
  const [adding, setAdding] = useState(false);
  const [name, setName] = useState("");
  const [error, setError] = useState("");
  const [saved, setSaved] = useState("");
  const [pending, setPending] = useState<{ id: number; isOn: boolean } | null>(null);
  const categories = categoriesForPeriod(data, periodId);

  const toggle = useMutation({
    mutationFn: (args: { chargeId: number; isOn: boolean }) =>
      api.setFeeCategoryOn({ actingAs: view, ...args }),
    onSuccess: async () => { await invalidate(); setPending(null); },
    onError: (e) => {
      setPending(null);
      setError(e instanceof Error ? e.message : "Could not save. Try again.");
    },
  });
  const add = useMutation({
    mutationFn: (categoryName: string) => api.addFeeCategory({ actingAs: view, name: categoryName }),
    onSuccess: async (r) => {
      setName("");
      setAdding(false);
      setSaved(`${r.name} added and switched On. Set its amount for each level below.`);
      await invalidate();
    },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not save. Try again."),
  });

  const onAdd = () => {
    const categoryName = name.trim();
    if (!categoryName) {
      setError("Write the fee category name, e.g. Lesson Fee.");
      return;
    }
    if (categoryName.toLowerCase() === "previous balance"
      || data.charges.some((c) => c.name.trim().toLowerCase() === categoryName.toLowerCase())) {
      setError(`There is already a fee category called ${categoryName}.`);
      return;
    }
    setError("");
    setSaved("");
    add.mutate(categoryName);
  };

  return (
    <section aria-label="Fee categories" className="mt-7">
      <h2 className="mb-1 text-lg font-bold">
        Fee categories · {periodLabel(data, periodId)}
      </h2>
      <p className="mb-3 text-sm text-[var(--dim)]">
        <strong className="text-[var(--text)]">On</strong> = shows in the portal and counts in
        expected. <strong className="text-[var(--text)]">Off</strong> = hidden, does not count.
        Money already received under an Off category stays in the Cash Book and receipts.
      </p>
      <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {categories.map(({ charge, isOn }) => {
          const shownOn = pending?.id === charge.id ? pending.isOn : isOn;
          return (
            <div key={charge.id}
              className="flex min-h-14 items-center gap-3 border-b border-[var(--border)] px-4 py-2 last:border-b-0">
              <span className={`min-w-0 flex-1 font-bold ${shownOn ? "" : "text-[var(--dim)]"}`}>
                {charge.name}
                {!shownOn && (
                  <span className="block text-xs font-medium">
                    Hidden — not in expected or balances this term
                  </span>
                )}
              </span>
              <span className={`text-sm font-extrabold ${shownOn ? "text-[var(--paid-text)]" : "text-[var(--dim)]"}`}>
                {shownOn ? "On" : "Off"}
              </span>
              <button type="button" role="switch" aria-checked={shownOn}
                aria-label={`${charge.name} ${shownOn ? "On" : "Off"}`}
                disabled={readOnly || toggle.isPending}
                onClick={() => {
                  setError("");
                  setSaved("");
                  setPending({ id: charge.id, isOn: !shownOn });
                  toggle.mutate({ chargeId: charge.id, isOn: !shownOn });
                }}
                className="flex min-h-11 shrink-0 items-center px-1 disabled:opacity-50">
                <span aria-hidden="true"
                  className={`relative h-8 w-14 rounded-full transition-colors ${
                    shownOn ? "bg-[var(--accent)]" : "bg-[var(--border)]"}`}>
                  <span className={`absolute top-1 h-6 w-6 rounded-full bg-white shadow transition-all ${
                    shownOn ? "left-7" : "left-1"}`} />
                </span>
              </button>
            </div>
          );
        })}
        {categories.length === 0 && (
          <p className="px-4 py-6 text-center text-[var(--dim)]">No fee categories in this term yet.</p>
        )}
      </div>

      {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      {saved && (
        <p role="status" className="mt-3 flex items-center gap-1.5 text-sm font-bold text-[var(--paid-text)]">
          <Check size={17} className="shrink-0" /> {saved}
        </p>
      )}

      {readOnly ? (
        <p className="mt-3 flex items-center gap-1.5 text-sm font-semibold text-[var(--dim)]">
          <Lock size={16} className="shrink-0" /> Past term categories cannot be changed.
          Switch the viewing term to the current term to add or toggle.
        </p>
      ) : adding ? (
        <div className="mt-3 rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4">
          <label className="block text-sm font-bold" htmlFor="new-fee-category">
            New fee category name
          </label>
          <input id="new-fee-category" {...FIELDS.addFeeCategory.name}
            value={name} autoFocus placeholder="e.g. Lesson Fee, PTA Levy, Excursion"
            onChange={(e) => { setName(e.target.value); setError(""); }}
            onKeyDown={(e) => { if (e.key === "Enter") onAdd(); }}
            className="mt-2 h-13 min-h-12 w-full rounded-md border border-[var(--border)] bg-[var(--bg)] px-3.5 text-base outline-none" />
          <p className="mt-2 text-sm text-[var(--dim)]">
            It starts switched On with ₦0 at every level — set the amounts below after saving.
          </p>
          <div className="mt-3 flex flex-col gap-2 sm:flex-row">
            <button type="button" onClick={() => { setAdding(false); setName(""); setError(""); }}
              className="min-h-12 flex-1 rounded-md border border-[var(--border)] font-bold">
              Cancel
            </button>
            <button type="button" disabled={add.isPending} onClick={onAdd}
              className="min-h-12 flex-1 rounded-md bg-[var(--accent)] font-bold text-[var(--on-accent)] disabled:opacity-50">
              {add.isPending ? "Saving…" : "Save category"}
            </button>
          </div>
        </div>
      ) : (
        <button type="button" onClick={() => { setAdding(true); setError(""); setSaved(""); }}
          className="mt-3 flex min-h-13 w-full items-center justify-center gap-2 rounded-lg bg-[var(--navy)] px-3 py-3 font-bold text-white">
          <Plus size={19} /> Add fee category
        </button>
      )}
    </section>
  );
}

function SettingsScreen({ data, view, periodId, readOnly, onProceeded }: {
  data: State; view: Person; periodId: number; readOnly: boolean; onProceeded: () => void;
}) {
  const invalidate = useInvalidate();
  const [draft, setDraft] = useState<Record<number, string>>({});
  const [error, setError] = useState("");
  const [saved, setSaved] = useState(false);
  const save = useMutation({
    mutationFn: (charges: { id: number; amount: number }[]) => api.updateLevelCharges({ actingAs: view, charges }),
    onSuccess: () => { setDraft({}); setSaved(true); invalidate(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not save. Try again."),
  });
  // This screen exists for the Proprietor only, so all four levels show.
  const levels: Level[] = [...LEVELS];
  // Only On categories show in the amount cards and count in the level
  // total; an Off category keeps its amounts, ready for when it returns.
  const rowsFor = (level: Level) => data.charges.flatMap((charge) => {
    const row = data.levelCharges.find((x) =>
      x.periodId === periodId && x.level === level && x.chargeId === charge.id);
    return row && row.isOn ? [{ charge, row }] : [];
  });
  const valueFor = (id: number, amount: number) => draft[id] ?? String(amount);
  const dirty = Object.keys(draft).length > 0;

  const onSave = () => {
    const charges = levels.flatMap((level) => rowsFor(level)
      .map(({ row }) => ({ id: row.id, amount: parseAmount(valueFor(row.id, row.amount)) })));
    if (charges.some((c) => !Number.isFinite(c.amount) || c.amount < 0)) {
      setError("Every amount must be a number, 0 or more.");
      return;
    }
    setError("");
    save.mutate(charges);
  };

  return (
    <div>
      <h1 className="text-2xl font-extrabold tracking-tight">Settings</h1>
      <p className="mt-1 text-[var(--dim)]">
        {periodLabel(data, periodId)}{readOnly ? " · past term, read-only" : ""} · Management sets
        the fee categories and charge amounts here, by level, for each term. Fees can increase
        or decrease next term without changing a past term.
      </p>
      <div className="mt-3"><TestBadge data={data} periodId={data.currentPeriodId} /></div>

      <FeeCategories data={data} view={view} periodId={periodId} readOnly={readOnly} />

      <h2 className="mb-1 mt-7 text-lg font-bold">
        Charge amounts by level · {periodLabel(data, periodId)}
      </h2>
      <p className="mb-3 text-sm text-[var(--dim)]">
        Only On categories show here, and the level total counts On categories only.
        Every expected amount and balance uses the pupil&rsquo;s level for this term.
      </p>
      <div className="grid gap-4">
        {levels.map((level) => {
          const rows = rowsFor(level);
          const total = rows.reduce((sum, { row }) => sum + (parseAmount(valueFor(row.id, row.amount)) || 0), 0);
          return (
            <section key={level} aria-label={`${level} charges`}
              className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
              <div className="border-b border-[var(--border)] bg-[var(--surface-alt)] px-4 py-3">
                <h3 className="font-extrabold">{level}</h3>
                <p className="text-xs text-[var(--dim)]">{levelClasses[level]}</p>
              </div>
              {rows.length === 0 && (
                <p className="border-b border-[var(--border)] px-4 py-5 text-center text-sm text-[var(--dim)]">
                  Every fee category is Off, so nothing is expected at this level.
                </p>
              )}
              {rows.map(({ charge, row }) => (
                <label key={row.id} className="flex min-h-14 items-center gap-3 border-b border-[var(--border)] px-4 py-2.5">
                  <span className="min-w-0 flex-1 font-bold">{charge.name}</span>
                  <span className="flex items-center gap-1 rounded-md border border-[var(--border)] bg-[var(--bg)] px-3">
                    <span className="font-bold text-[var(--dim)]">₦</span>
                    <input {...FIELDS.updateLevelCharges.charges.amount} type="number" inputMode="numeric"
                      aria-label={`${level} ${charge.name} amount in naira`}
                      disabled={readOnly}
                      value={valueFor(row.id, row.amount)}
                      onChange={(e) => { setSaved(false); setDraft((d) => ({ ...d, [row.id]: e.target.value })); }}
                      className="money h-12 w-24 bg-transparent text-right text-base font-bold outline-none disabled:opacity-60" />
                  </span>
                </label>
              ))}
              <div className="flex items-center justify-between bg-[var(--navy)] px-4 py-3 text-white">
                <span className="text-sm font-bold">{level} total per {level === "Junior Secondary" || level === "Senior Secondary" ? "student" : "pupil"}</span>
                <span className="money text-lg font-extrabold">{naira(total)}</span>
              </div>
            </section>
          );
        })}
      </div>

      {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      {saved && !dirty && (
        <p role="status" className="mt-3 flex items-center gap-1.5 text-sm font-bold text-[var(--paid-text)]">
          <Check size={17} /> Amounts saved for {periodLabel(data, periodId)}. Balances now use them.
        </p>
      )}
      {readOnly ? (
        <p className="mt-4 flex items-center gap-1.5 text-sm font-semibold text-[var(--dim)]">
          <Lock size={16} /> Past term amounts cannot be changed. Switch the viewing term to
          the current term to edit.
        </p>
      ) : (
        <button type="button" disabled={!dirty || save.isPending} onClick={onSave}
          className="mt-4 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)] disabled:opacity-40">
          {save.isPending ? "Saving…" : "Save amounts"}
        </button>
      )}

      {view === "Proprietor" && !readOnly && (
        <ProceedToNextTerm data={data} view={view} onProceeded={onProceeded} />
      )}

      <BursarNames data={data} view={view} />

      <FinanceAccounts data={data} />

      <h2 className="mb-2 mt-8 text-lg font-bold">Two sites, three money handlers</h2>
      <div className="rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4">
        <p className="flex items-start gap-2.5">
          <ShieldCheck size={20} className="mt-0.5 shrink-0 text-[var(--accent)]" />
          <span>
            <strong>The site follows the class — nobody chooses a site.</strong><br />
            <span className="text-[var(--dim)]">
              Temporary Site is Creche to Primary 1; Permanent Site is Primary 2 to SS3.
              Each bursar deals with and sees only his own site and has no Settings.
              The Proprietor sees everything. Money in, money out — that is all.
              Teachers do not see or touch finance. In the real school portal each account
              will be locked to exactly this.
            </span>
          </span>
        </p>
      </div>

      <h2 className="mb-2 mt-8 text-lg font-bold">Pupils and students</h2>
      <div className="rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4 text-[var(--dim)]">
        <p><strong className="text-[var(--text)]">Live Central Registry roster · {data.pupils.length} pupils and students.</strong></p>
        <p className="mt-2">Read live from the Central Registry — new admissions, name corrections, class changes and archiving appear here automatically. Every charge, payment and grace record is keyed to the pupil&rsquo;s Registry ID. Fee amounts ship at ₦0/unset until management sets the real ones above, so expected never shows fake debt. Saved payments can never be edited or deleted. Old balances from before this portal are not imported yet; that way will be found later.</p>
      </div>
    </div>
  );
}

/**
 * Proceed to next term, Proprietor only, with a clear confirmation summary
 * first. The server refuses if the term has already moved on, so it cannot
 * happen twice by accident.
 */
function ProceedToNextTerm({ data, view, onProceeded }: { data: State; view: Person; onProceeded: () => void }) {
  const invalidate = useInvalidate();
  const [confirming, setConfirming] = useState(false);
  const [error, setError] = useState("");
  const current = periodOf(data, data.currentPeriodId);
  const save = useMutation({
    mutationFn: () => api.proceedToNextTerm({ actingAs: view, fromPeriodId: data.currentPeriodId }),
    onSuccess: () => { onProceeded(); invalidate(); },
    onError: (e) => setError(e instanceof Error ? e.message : "The next term could not be opened. Try again."),
  });
  if (!current) return null;
  const next = nextPeriodOf(current.session, current.term);
  const owing = data.pupils
    .map((pupil) => totals(data, pupil.id, current.id))
    .filter((t) => !t.grace && t.balance > 0);
  const carriedTotal = owing.reduce((sum, t) => sum + t.balance, 0);
  const graceCount = data.pupils
    .filter((pupil) => graceFor(data, pupil.id, current.id)).length;
  return (
    <section aria-label="Session and term" className="mt-8">
      <h2 className="mb-2 text-lg font-bold">Session and term</h2>
      <div className="rounded-lg border border-[var(--border)] bg-[var(--surface)] p-4">
        <p className="font-bold">
          Current: {current.session} · {current.term}
        </p>
        <p className="mt-1 text-sm text-[var(--dim)]">
          Next will be {next.session} · {next.term}. Unpaid balances carry over automatically
          as Previous balance. Old balances from before this portal are not imported yet.
        </p>
        {!confirming ? (
          <button type="button" onClick={() => setConfirming(true)}
            className="mt-4 flex min-h-13 w-full items-center justify-center gap-2 rounded-lg bg-[var(--navy)] px-3 py-3 font-bold text-white">
            <CalendarDays size={18} /> Proceed to next term
          </button>
        ) : (
          <div className="mt-4 rounded-md bg-[var(--bg)] p-4">
            <p className="font-extrabold">Check before it happens</p>
            <ul className="money mt-2 grid gap-1.5 text-sm text-[var(--dim)]">
              <li>• {current.session} {current.term} closes and stays viewable read-only.</li>
              <li>• {next.session} {next.term} opens as the current term.</li>
              <li>• Fee categories, their On/Off switches and amounts by level copy forward, so management can edit them for the new term.</li>
              <li>
                • {naira(carriedTotal)} unpaid from {owing.length} pupils and students carries
                over automatically as Previous balance.
              </li>
              <li>• {graceCount} on grace carry nothing and stay on grace until management removes it.</li>
              <li>• Cash Book money does not move or reset — only the term changes.</li>
            </ul>
            {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
            <div className="mt-4 flex flex-col gap-2 sm:flex-row">
              <button type="button" onClick={() => setConfirming(false)}
                className="min-h-12 flex-1 rounded-md bg-[var(--surface)] font-bold">Cancel</button>
              <button type="button" disabled={save.isPending}
                onClick={() => { setError(""); save.mutate(); }}
                className="min-h-12 flex-1 rounded-md bg-[var(--accent)] px-3 font-bold text-[var(--on-accent)] disabled:opacity-50">
                {save.isPending ? "Proceeding…" : `Yes, proceed to ${next.term}`}
              </button>
            </div>
          </div>
        )}
      </div>
    </section>
  );
}

/** The bursars' real names, editable; empty keeps the role label. */
function BursarNames({ data, view }: { data: State; view: Person }) {
  const invalidate = useInvalidate();
  const [draft, setDraft] = useState<{ temporaryBursar: string; permanentBursar: string } | null>(null);
  const [error, setError] = useState("");
  const [saved, setSaved] = useState(false);
  const names = draft ?? {
    temporaryBursar: data.names.temporaryBursar, permanentBursar: data.names.permanentBursar,
  };
  const save = useMutation({
    mutationFn: () => api.updateNames({ actingAs: view, ...names }),
    onSuccess: () => { setDraft(null); setSaved(true); invalidate(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not save. Try again."),
  });
  const fields = [
    ["temporaryBursar", "Temporary Site Bursar", "Creche to Primary 1"],
    ["permanentBursar", "Permanent Site Bursar", "Primary 2 to SS3"],
  ] as const;
  const shown = fields;
  return (
    <div>
      <h2 className="mb-1 mt-8 text-lg font-bold">Who handles the money</h2>
      <p className="mb-2 text-sm text-[var(--dim)]">
        Write a bursar&rsquo;s name and it replaces his label everywhere. Leave it empty to keep the label.
      </p>
      <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {shown.map(([key, role, classes]) => (
          <label key={key} className="block border-b border-[var(--border)] px-4 py-3.5">
            <span className="block font-bold">{role}</span>
            <span className="block text-xs text-[var(--dim)]">{classes} · sees only his own site</span>
            <input {...FIELDS.updateNames[key]} value={names[key]}
              aria-label={`${role} name`} placeholder={role}
              onChange={(e) => { setSaved(false); setDraft({ ...names, [key]: e.target.value }); }}
              className="mt-2 h-12 w-full rounded-md border border-[var(--border)] bg-[var(--bg)] px-3.5 text-base outline-none" />
          </label>
        ))}
        <div className="px-4 py-3.5">
          <p className="font-bold">Proprietor · {data.names.proprietor}</p>
          <p className="text-xs text-[var(--dim)]">Sees everything · records no money out</p>
        </div>
      </div>
      {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      {saved && !draft && (
        <p role="status" className="mt-3 flex items-center gap-1.5 text-sm font-bold text-[var(--paid-text)]">
          <Check size={17} /> Names saved.
        </p>
      )}
      <button type="button" disabled={!draft || save.isPending}
        onClick={() => { setError(""); save.mutate(); }}
        className="mt-3 min-h-12 w-full rounded-lg bg-[var(--navy)] font-bold text-white disabled:opacity-40">
        {save.isPending ? "Saving…" : "Save names"}
      </button>
    </div>
  );
}


/** Live-only: which staff accounts open finance, and as what. */
function FinanceAccounts({ data }: { data: State }) {
  const invalidate = useInvalidate();
  const [pending, setPending] = useState<string>("");
  const [error, setError] = useState("");
  const save = useMutation({
    mutationFn: (args: { personId: string; role: string }) => api.setRole({ personId: args.personId, role: args.role }),
    onSuccess: async () => { setPending(""); await invalidate(); },
    onError: (e) => { setPending(""); setError(e.message); },
  });
  return (
    <div>
      <h2 className="mb-1 mt-8 text-lg font-bold">Accounts</h2>
      <p className="mb-2 text-sm text-[var(--dim)]">
        Choose the staff account for each finance role. Each bursar is locked to his own site; teachers see nothing.
      </p>
      <div className="overflow-hidden rounded-lg border border-[var(--border)] bg-[var(--surface)]">
        {(data.staff || []).map((person) => (
          <label key={person.id} className="flex min-h-14 items-center gap-3 border-b border-[var(--border)] px-4 py-2 last:border-b-0">
            <span className="min-w-0 flex-1">
              <span className="block truncate font-bold">{person.name}</span>
              {person.designation && <span className="block text-xs text-[var(--dim)]">{person.designation}</span>}
            </span>
            <select aria-label={`Finance role for ${person.name}`} value={person.role || ""} disabled={save.isPending && pending === person.id}
              onChange={(e) => {
                const role = e.target.value;
                setError(""); setPending(person.id);
                save.mutate({ personId: person.id, role });
              }}
              className="h-11 max-w-[190px] rounded-md border border-[var(--border)] bg-[var(--bg)] px-2 text-sm font-bold">
              <option value="">No finance access</option>
              <option value="temporary_bursar">Temporary Bursar</option>
              <option value="permanent_bursar">Permanent Bursar</option>
              <option value="proprietor">Proprietor</option>
            </select>
          </label>
        ))}
      </div>
      {error && <p role="alert" className="mt-3 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
    </div>
  );
}

/* ---------- sheets & forms ---------- */

function SheetShell({ children, onClose }: { children: ReactNode; onClose: () => void }) {
  // On a phone the form takes the whole screen and scrolls by itself, so
  // nothing from the page behind can cover the search field or any control.
  return (
    <div className="no-print fixed inset-0 z-50 sm:flex sm:items-center sm:justify-center" role="dialog" aria-modal="true">
      <button type="button" aria-label="Close" onClick={onClose}
        className="absolute inset-0 hidden bg-[#0d1526]/55 sm:block" />
      <div className="relative h-full w-full overflow-y-auto overscroll-contain bg-[var(--surface)] px-5 pb-safe-offset-6 pt-safe-offset-6 text-[var(--text)] shadow-xl sm:h-auto sm:max-h-[92dvh] sm:max-w-[560px] sm:rounded-lg sm:p-6">
        <button type="button" aria-label="Close form" onClick={onClose}
          className="absolute right-3 top-safe-offset-3 flex h-11 w-11 items-center justify-center rounded-full bg-[var(--bg)] text-[var(--dim)] sm:top-3">
          <X size={20} />
        </button>
        {children}
      </div>
    </div>
  );
}

const inputCls = "h-13 min-h-12 w-full rounded-md border border-[var(--border)] bg-[var(--bg)] px-3.5 text-base outline-none";
const labelCls = "mb-1.5 mt-5 block text-sm font-bold";

function AmountInput({ value, onChange, label, fields }: {
  value: string; onChange: (v: string) => void; label: string; fields: object;
}) {
  return (
    <span className="flex items-center gap-1.5 rounded-md border border-[var(--border)] bg-[var(--bg)] px-3.5">
      <span className="text-lg font-bold text-[var(--dim)]">₦</span>
      <input {...fields} type="number" inputMode="numeric" aria-label={label}
        value={value} onChange={(e) => onChange(e.target.value)} placeholder="0"
        className="money h-14 w-full bg-transparent text-xl font-extrabold outline-none" />
    </span>
  );
}

function PaymentForm({ data, view, initialPupilId, initialDate, onClose, onReceipt }: {
  data: State; view: Person; initialPupilId?: string; initialDate: string; onClose: () => void;
  onReceipt: (receiptNo: string) => void;
}) {
  const invalidate = useInvalidate();
  const [pupilId, setPupilId] = useState<string | undefined>(initialPupilId);
  // Ticked charges, each with its own amount for this one payment.
  const [amounts, setAmounts] = useState<Record<number, string>>(() => {
    const first = categoriesForPeriod(data, data.currentPeriodId).find((c) => c.isOn)?.charge;
    return first ? { [first.id]: "" } : {};
  });
  const [receiverChoice, setReceiverChoice] = useState<Person | null>(null);
  const [method, setMethod] = useState<"Cash" | "Transfer">("Cash");
  const [date, setDate] = useState(initialDate);
  const [error, setError] = useState("");
  const [receipt, setReceipt] = useState<{
    no: string; total: number; lines: { name: string; amount: number }[];
    receivedBy: Person; method: string;
  } | null>(null);
  const pupil = data.pupils.find((x) => x.id === pupilId);
  // The site comes from the class. That site's bursar receives by default;
  // the only other choice is the Proprietor, and only for a direct transfer
  // into his personal account. Cash can never be his — the server refuses
  // it too. The other bursar can never be picked for this pupil.
  const bursar = pupil ? bursarForClass(pupil.className) : null;
  const receivers: Person[] = bursar ? [bursar, "Proprietor"] : [];
  const receivedBy: Person = receiverChoice && receivers.includes(receiverChoice)
    ? receiverChoice : bursar ?? "Proprietor";
  const effectiveMethod: "Cash" | "Transfer" = receivedBy === "Proprietor" ? "Transfer" : method;
  const periodId = data.currentPeriodId;
  const pupilTotals = pupil ? totals(data, pupil.id, periodId) : null;
  // That pupil's On categories for the current term at their level amount,
  // with a separate Previous balance line only when old debt is still owing.
  // Off categories never appear here.
  const options = pupil && pupilTotals
    ? [
        ...(pupilTotals.previousLeft > 0
          ? [{ id: PREVIOUS, name: "Previous balance", amount: pupilTotals.previous }] : []),
        ...chargesFor(data, periodId, pupil.className),
      ]
    : categoriesForPeriod(data, periodId)
        .filter((c) => c.isOn)
        .map(({ charge }) => ({ ...charge, amount: 0 }));
  const ticked = options.filter((c) => c.id in amounts);
  const total = ticked.reduce((sum, c) => sum + (parseAmount(amounts[c.id] ?? "") || 0), 0);

  const save = useMutation({
    mutationFn: (args: {
      pupilId: string; lines: { chargeId: number; amount: number }[];
      date: string; receivedBy: Person; method: "Cash" | "Transfer";
    }) => api.recordPayment(args),
    onSuccess: (r, args) => {
      setReceipt({
        no: r.receiptNo, total: r.total, receivedBy: args.receivedBy, method: args.method,
        lines: args.lines.map((l) => ({
          name: chargeNameOf(data, l.chargeId), amount: l.amount,
        })),
      });
      invalidate();
    },
    onError: (e) => setError(e instanceof Error ? e.message : "Payment could not be saved. Try again."),
  });

  if (receipt) {
    return (
      <div className="py-4 text-center">
        <span className="mx-auto flex h-16 w-16 items-center justify-center rounded-full bg-[var(--paid-bg)] text-[var(--paid-text)]">
          <Check size={32} strokeWidth={2.6} />
        </span>
        <h2 className="mt-4 text-2xl font-extrabold">Payment saved</h2>
        <p className="mt-1 text-[var(--dim)]">
          {pupil?.name} ({pupil?.className}{pupil ? ` · ${siteFor(pupil.className)}` : ""})
        </p>
        <div className="mx-auto mt-5 max-w-[320px] rounded-lg border border-dashed border-[var(--border)] bg-[var(--bg)] p-4 text-left">
          {receipt.lines.map((line) => (
            <div key={line.name} className="flex items-baseline justify-between gap-3 py-1">
              <span className="font-semibold">{line.name}</span>
              <span className="money font-bold">{naira(line.amount)}</span>
            </div>
          ))}
          <div className="mt-2 flex items-baseline justify-between gap-3 border-t border-[var(--border)] pt-2.5">
            <span className="font-extrabold">Total received</span>
            <span className="money text-lg font-extrabold">{naira(receipt.total)}</span>
          </div>
          <p className="mt-2 text-sm text-[var(--dim)]">
            Received by <strong className="text-[var(--text)]">{personLabel(data, receipt.receivedBy)}</strong> · {receipt.method}
          </p>
          <p className="mt-3 text-xs font-bold uppercase tracking-wide text-[var(--dim)]">One receipt number</p>
          <p className="money mt-0.5 text-3xl font-extrabold tracking-tight">{receipt.no}</p>
        </div>
        <p className="mx-auto mt-4 flex max-w-[320px] items-start gap-1.5 text-left text-xs text-[var(--dim)]">
          <Lock size={14} className="mt-0.5 shrink-0" />
          This payment is now permanent. If anything is wrong, correct it with a logged
          withdrawal from the pupil&rsquo;s page.
        </p>
        <button type="button" onClick={() => onReceipt(receipt.no)}
          className="mt-6 flex min-h-14 w-full items-center justify-center gap-2 rounded-lg bg-[var(--navy)] text-lg font-bold text-white">
          <Printer size={20} /> Print receipt
        </button>
        <button type="button" onClick={onClose}
          className="mt-2.5 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">Done</button>
      </div>
    );
  }

  const toggle = (chargeId: number) => {
    setError("");
    setAmounts((current) => {
      if (chargeId in current) {
        const { [chargeId]: _removed, ...rest } = current;
        return rest;
      }
      return { ...current, [chargeId]: "" };
    });
  };

  const onSave = () => {
    if (!pupil) { setError("First pick the pupil or student."); return; }
    if (ticked.length === 0) { setError("Tick at least one charge this payment is for."); return; }
    const lines = ticked.map((c) => ({ chargeId: c.id, amount: parseAmount(amounts[c.id] ?? ""), name: c.name }));
    const bad = lines.find((l) => !Number.isFinite(l.amount) || l.amount <= 0);
    if (bad) { setError(`Enter the ${bad.name} amount, or untick it.`); return; }
    if (!date) { setError("Pick the date."); return; }
    setError("");
    save.mutate({
      pupilId: pupil.id, date, receivedBy, method: effectiveMethod,
      lines: lines.map(({ chargeId, amount }) => ({ chargeId, amount })),
    });
  };

  return (
    <div>
      <h2 className="pr-12 text-2xl font-extrabold tracking-tight">Record Payment</h2>
      <p className="mt-1 text-sm text-[var(--dim)]">{periodLabel(data, periodId)} · current term</p>

      <span className={labelCls}>1. Who paid?</span>
      {pupil ? (
        <div className="flex items-center gap-3 rounded-lg border border-[var(--border)] bg-[var(--bg)] px-4 py-3">
          <span className="min-w-0 flex-1">
            <span className="block truncate font-bold">{pupil.name}</span>
            <span className="money block text-sm text-[var(--dim)]">
              {pupil.className} · {siteFor(pupil.className)} · {levelFor(pupil.className)}
              {pupilTotals?.grace
                ? ` · On grace (${pupilTotals.grace.category})`
                : ` · balance ${naira(Math.max(0, pupilTotals?.balance ?? 0))}`}
              {pupilTotals && pupilTotals.previousLeft > 0
                ? ` · previous ${naira(pupilTotals.previousLeft)} left` : ""}
            </span>
          </span>
          <button type="button" onClick={() => { setPupilId(undefined); setReceiverChoice(null); }}
            className="min-h-11 shrink-0 rounded-md bg-[var(--surface)] px-3 text-sm font-bold text-[var(--accent)]">Change</button>
        </div>
      ) : (
        <PupilSearch data={data} label="Search who paid" periodId={periodId}
          onPick={(x) => { setPupilId(x.id); setReceiverChoice(null); setError(""); }} />
      )}

      <span className={labelCls}>2. What is it for?</span>
      <p className="mb-2 text-sm text-[var(--dim)]">
        Tick every charge this money covers — two or three together is fine. One payment, one receipt.
        {pupil
          ? ` Amounts are ${levelFor(pupil.className)} for ${periodLabel(data, periodId)}.`
          : " Pick the pupil first and their level amounts appear."}
        {pupilTotals?.grace
          ? " This pupil is on grace and removed from expected — only record money actually received."
          : ""}
      </p>
      <div className="grid gap-2">
        {options.length === 0 && (
          <p className="rounded-md border border-dashed border-[var(--border)] px-4 py-6 text-center text-[var(--dim)]">
            Every fee category is switched Off for this term, so there is nothing to record a payment under.
          </p>
        )}
        {options.map((c) => {
          const left = pupil && pupilTotals
            ? c.id === PREVIOUS ? pupilTotals.previousLeft
              : c.amount - chargePaid(data, pupil.id, c.id, periodId)
            : null;
          const selected = c.id in amounts;
          return (
            <div key={c.id}
              className={`rounded-md border px-3 py-1.5 ${
                selected ? "border-[var(--accent)] bg-[var(--paid-bg)]" : "border-[var(--border)] bg-[var(--bg)]"}`}>
              <button type="button" aria-pressed={selected} onClick={() => toggle(c.id)}
                aria-label={`${c.name}${selected ? ", ticked" : ""}`}
                className="flex min-h-12 w-full items-center gap-3 px-1 text-left">
                <span className={`flex h-6 w-6 shrink-0 items-center justify-center rounded-md ${
                  selected ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}>
                  {selected && <Check size={15} strokeWidth={3} />}
                </span>
                <span className="flex-1 font-bold">{c.name}</span>
                <span className="money text-sm text-[var(--dim)]">
                  {left === null ? "by level" : left > 0 ? `${naira(c.amount)} · ${naira(left)} left` : "Done"}
                </span>
              </button>
              {selected && (
                <div className="pb-2 pl-1 pr-1">
                  <span className="flex items-center gap-1.5 rounded-md border border-[var(--border)] bg-[var(--surface)] px-3.5">
                    <span className="text-lg font-bold text-[var(--dim)]">₦</span>
                    <input {...FIELDS.recordPayment.lines.amount} type="number" inputMode="numeric"
                      aria-label={`${c.name} amount in this payment`}
                      value={amounts[c.id] ?? ""} placeholder="0"
                      onChange={(e) => setAmounts((cur) => ({ ...cur, [c.id]: e.target.value }))}
                      className="money h-13 min-h-12 w-full bg-transparent text-xl font-extrabold outline-none" />
                  </span>
                  {left !== null && left > 0 && (
                    <button type="button"
                      onClick={() => setAmounts((cur) => ({ ...cur, [c.id]: String(left) }))}
                      className="money mt-1.5 min-h-11 rounded-full bg-[var(--surface)] px-4 text-sm font-bold text-[var(--accent)]">
                      Full balance · {naira(left)}
                    </button>
                  )}
                </div>
              )}
            </div>
          );
        })}
      </div>

      <div aria-live="polite"
        className="mt-3 flex items-center justify-between rounded-lg bg-[var(--navy)] px-4 py-3.5 text-white">
        <span className="font-bold">
          Total received
          <span className="block text-xs font-medium text-white/60">
            {ticked.length} charge{ticked.length === 1 ? "" : "s"} ticked
          </span>
        </span>
        <span className="money text-2xl font-extrabold">{naira(total)}</span>
      </div>

      <span className={labelCls}>3. Who received the money?</span>
      {pupil && bursar ? (
        <>
          <Choice label="Who received the money" options={receivers} value={receivedBy}
            onChange={(person) => {
              setReceiverChoice(person);
              if (person === "Proprietor") setMethod("Transfer");
            }}
            labelFor={(option) => option === "Proprietor"
              ? "Proprietor (transfer)" : personShort(data, option)} />
          <p className="mt-1.5 text-xs text-[var(--dim)]">
            {pupil.className} is {siteFor(pupil.className)}, so {personLabel(data, bursar)} is
            already chosen. Tap Proprietor only if the parent transferred straight
            into his personal account.
            {view !== "Proprietor" ? " No other site appears here." : ""}
          </p>
        </>
      ) : (
        <p className="rounded-md bg-[var(--bg)] px-3.5 py-3 text-sm text-[var(--dim)]">
          Pick the pupil first — the site and its bursar follow the class automatically.
        </p>
      )}

      <span className={labelCls}>Cash or transfer?</span>
      {receivedBy === "Proprietor" && pupil ? (
        <>
          <p className="flex min-h-13 items-center justify-center gap-1.5 rounded-md border border-[var(--accent)] bg-[var(--paid-bg)] px-2 py-2.5 font-bold text-[var(--paid-text)]">
            <Lock size={16} className="shrink-0" /> Transfer
          </p>
          <p className="mt-1.5 text-xs font-semibold text-[var(--dim)]">
            Cash? Proprietor gives it to the bursar — record under the bursar.
          </p>
        </>
      ) : (
        <Choice label="Cash or transfer" options={["Cash", "Transfer"] as const} value={method} onChange={setMethod} />
      )}

      <label className={labelCls} htmlFor="pay-date">Date</label>
      <input id="pay-date" type="date" value={date} onChange={(e) => setDate(e.target.value)} className={inputCls} />

      {error && <p role="alert" className="mt-4 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      <button type="button" disabled={save.isPending} onClick={onSave}
        className="mt-5 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)] disabled:opacity-50">
        {save.isPending ? "Saving…" : total > 0 ? `Save payment · ${naira(total)}` : "Save payment"}
      </button>
      <p className="mt-2 text-center text-xs text-[var(--dim)]">
        One receipt number is given automatically. Saved payments cannot be edited or deleted.
      </p>
    </div>
  );
}

/** Money out, simple: amount, paid to, purpose, date. Bursars only, no approval. */
function MoneyOutForm({ data, view, initialDate, onClose }: {
  data: State; view: Person; initialDate: string; onClose: () => void;
}) {
  const invalidate = useInvalidate();
  const [amount, setAmount] = useState("");
  const [paidTo, setPaidTo] = useState("");
  const [purpose, setPurpose] = useState("");
  const [date, setDate] = useState(initialDate);
  const [error, setError] = useState("");
  const save = useMutation({
    mutationFn: () => api.recordMoneyOut({
      date, paidTo: paidTo.trim(), purpose: purpose.trim(),
      paidFrom: view, recordedBy: view, amount: parseAmount(amount),
    }),
    onSuccess: () => { invalidate(); onClose(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not save. Try again."),
  });
  if (view === "Proprietor") {
    return (
      <div className="py-6 text-center">
        <h2 className="text-xl font-extrabold">Bursars only</h2>
        <p className="mt-2 text-[var(--dim)]">Each bursar records money out for his own site.</p>
        <button type="button" onClick={onClose}
          className="mt-6 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">Done</button>
      </div>
    );
  }
  const onSave = () => {
    const amt = parseAmount(amount);
    if (!Number.isFinite(amt) || amt <= 0) { setError("Enter the amount."); return; }
    if (!paidTo.trim()) { setError("Write who the money was paid to."); return; }
    if (!purpose.trim()) { setError("Write what the money was for."); return; }
    if (!date) { setError("Pick a date."); return; }
    setError(""); save.mutate();
  };
  return (
    <div>
      <h2 className="pr-12 text-2xl font-extrabold tracking-tight">Record money out</h2>
      <p className="mt-1 text-sm text-[var(--dim)]">{personLabel(data, view)} · no approval needed</p>
      <label className={labelCls} htmlFor="out-amount">Amount</label>
      <div id="out-amount">
        <AmountInput value={amount} onChange={(v) => { setAmount(v); setError(""); }}
          label="Money out amount in naira" fields={FIELDS.recordMoneyOut.amount} />
      </div>
      <label className={labelCls} htmlFor="out-to">Paid to</label>
      <input {...FIELDS.recordMoneyOut.paidTo} id="out-to" value={paidTo} onChange={(e) => setPaidTo(e.target.value)}
        placeholder="e.g. Fuel station, or Proprietor" className={inputCls} />
      <label className={labelCls} htmlFor="out-purpose">Purpose</label>
      <input {...FIELDS.recordMoneyOut.purpose} id="out-purpose" value={purpose} onChange={(e) => setPurpose(e.target.value)}
        placeholder="e.g. Generator fuel, or Personal" className={inputCls} />
      <p className="mt-2 text-xs text-[var(--dim)]">
        Proprietor collecting money for personal stuff? Paid to: Proprietor. Purpose: Personal.
      </p>
      <label className={labelCls} htmlFor="out-date">Date</label>
      <input id="out-date" type="date" value={date} onChange={(e) => setDate(e.target.value)} className={inputCls} />
      {error && <p role="alert" className="mt-4 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      <button type="button" disabled={save.isPending} onClick={onSave}
        className="mt-5 min-h-14 w-full rounded-lg bg-[var(--navy)] text-lg font-bold text-white disabled:opacity-50">
        {save.isPending ? "Saving…" : "Save money out"}
      </button>
      <p className="mt-3 flex items-start gap-1.5 text-xs text-[var(--dim)]">
        <Lock size={14} className="mt-0.5 shrink-0" />
        Permanent record. It cannot be edited or deleted.
      </p>
    </div>
  );
}

function PupilForm({ pupil, view, initialClass, hasPayments, onClose, onDeleted }: {
  pupil?: Pupil; view: Person; initialClass: string; hasPayments: boolean;
  onClose: () => void; onDeleted: () => void;
}) {
  const invalidate = useInvalidate();
  const [name, setName] = useState(pupil?.name ?? "");
  const [className, setClassName] = useState(pupil?.className ?? initialClass);
  const [error, setError] = useState("");
  const [confirming, setConfirming] = useState(false);
  const term = termFor(className);
  const save = useMutation({
    mutationFn: async () => (pupil
      ? await api.updatePupil({ id: pupil.id, name: name.trim(), className })
      : await api.addPupil({ name: name.trim(), className })),
    onSuccess: () => { invalidate(); onClose(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not save. Try again."),
  });
  const remove = useMutation({
    mutationFn: () => api.deletePupil({ id: pupil?.id ?? 0 }),
    onSuccess: () => { invalidate(); onDeleted(); },
    onError: (e) => setError(e instanceof Error ? e.message : "Could not delete. Try again."),
  });
  return (
    <div>
      <h2 className="pr-12 text-2xl font-extrabold tracking-tight">{pupil ? `Edit ${term}` : `Add ${term}`}</h2>
      <label className={labelCls} htmlFor="pupil-name">Full name</label>
      <input {...FIELDS.addPupil.name} id="pupil-name" value={name} onChange={(e) => setName(e.target.value)}
        placeholder="e.g. Test Pupil 99" className={inputCls} />
      <label className={labelCls} htmlFor="pupil-class">Class</label>
      <select id="pupil-class" value={className} onChange={(e) => setClassName(e.target.value)} className={inputCls}>
        {(view === "Proprietor" ? CLASSES
          : siteClasses(view === "Temporary Site Bursar" ? "Temporary Site" : "Permanent Site"))
          .map((c) => <option key={c} value={c}>{c}</option>)}
      </select>
      <p className="mt-1.5 flex items-center gap-1.5 text-xs text-[var(--dim)]">
        <Building2 size={14} /> {siteFor(className)} — the site follows the class automatically.
      </p>
      {error && <p role="alert" className="mt-4 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      <button type="button" disabled={save.isPending}
        onClick={() => { if (!name.trim()) { setError("Write the full name."); return; } setError(""); save.mutate(); }}
        className="mt-5 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)] disabled:opacity-50">
        {save.isPending ? "Saving…" : pupil ? "Save changes" : `Add ${term}`}
      </button>
      {pupil && hasPayments && (
        <p className="mt-4 flex items-start gap-1.5 text-sm text-[var(--dim)]">
          <Lock size={16} className="mt-0.5 shrink-0" />
          This {term} has saved payments, so the record can never be deleted.
          The name and class can still be corrected above.
        </p>
      )}
      {pupil && !hasPayments && !confirming && (
        <button type="button" onClick={() => setConfirming(true)}
          className="mt-3 flex min-h-12 w-full items-center justify-center gap-2 rounded-lg border border-[var(--border)] font-bold text-[var(--unpaid-text)]">
          <Trash2 size={18} /> Delete this {term}
        </button>
      )}
      {pupil && confirming && (
        <div className="mt-3 rounded-lg bg-[var(--unpaid-bg)] p-4">
          <p className="font-semibold text-[var(--unpaid-text)]">Delete {pupil.name}? There are no saved payments on this record.</p>
          <div className="mt-3 flex gap-2">
            <button type="button" onClick={() => setConfirming(false)}
              className="min-h-12 flex-1 rounded-md bg-[var(--surface)] font-bold">Keep</button>
            <button type="button" disabled={remove.isPending} onClick={() => remove.mutate()}
              className="min-h-12 flex-1 rounded-md bg-[#b3352a] font-bold text-white">Yes, delete</button>
          </div>
        </div>
      )}
    </div>
  );
}

function ReversalForm({ data, view, receiptNo, initialDate, onClose }: {
  data: State; view: Person; receiptNo: string; initialDate: string; onClose: () => void;
}) {
  const invalidate = useInvalidate();
  const payment = groupPayments(data).find((g) => g.receiptNo === receiptNo);
  const openLines = (payment?.lines ?? []).filter((l) => lineNet(data, l) > 0);
  const [lineId, setLineId] = useState<number | undefined>(undefined);
  const [amount, setAmount] = useState("");
  const [reason, setReason] = useState<"Error" | "Mistake">("Mistake");
  const [note, setNote] = useState("");
  const [correctorChoice, setCorrectorChoice] = useState<Person | null>(null);
  const [date, setDate] = useState(initialDate);
  const [error, setError] = useState("");
  const [done, setDone] = useState<{ withdrawn: number; original: number; corrected: number; net: number; charge: string } | null>(null);
  const pupil = data.pupils.find((x) => x.id === payment?.pupilId);
  const siteBursar = pupil ? bursarForClass(pupil.className) : "Proprietor";
  const correctors: Person[] = view !== "Proprietor" ? [view]
    : siteBursar === "Proprietor" ? ["Proprietor"] : [siteBursar, "Proprietor"];
  const correctedBy: Person = correctorChoice && correctors.includes(correctorChoice)
    ? correctorChoice
    : correctors.includes(payment?.receivedBy as Person)
      ? payment?.receivedBy as Person : correctors[0] ?? "Proprietor";
  const line = openLines.find((l) => l.id === lineId) ?? openLines[0];
  const chargeName = (l: PaymentLine) => chargeNameOf(data, l.chargeId);

  const save = useMutation({
    mutationFn: (args: {
      paymentId: number; amount: number; date: string;
      reason: "Error" | "Mistake"; note: string; correctedBy: Person;
    }) => api.recordReversal(args),
    onSuccess: (r, args) => {
      if (line) {
        setDone({
          withdrawn: args.amount, original: line.amount,
          corrected: line.amount - r.netRemaining, net: r.netRemaining, charge: chargeName(line),
        });
      }
      invalidate();
    },
    onError: (e) => setError(e instanceof Error ? e.message : "The correction could not be saved. Try again."),
  });

  if (done) {
    return (
      <div className="py-4 text-center">
        <span className="mx-auto flex h-16 w-16 items-center justify-center rounded-full bg-[var(--unpaid-bg)] text-[var(--unpaid-text)]">
          <Undo2 size={30} strokeWidth={2.4} />
        </span>
        <h2 className="mt-4 text-2xl font-extrabold">Correction logged</h2>
        <p className="money mt-2 text-[var(--dim)]">
          {naira(done.withdrawn)} withdrawn from {done.charge} · Receipt {receiptNo}
        </p>
        <p className="money mt-4 rounded-lg bg-[var(--bg)] p-4 text-lg font-extrabold">
          {naira(done.original)} − {naira(done.corrected)} correction = {naira(done.net)} net
        </p>
        <p className="mt-3 text-sm text-[var(--dim)]">
          The original payment stays exactly as saved. This withdrawal is a separate
          record in the pupil&rsquo;s history and the Cash Book.
        </p>
        <button type="button" onClick={onClose}
          className="mt-6 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">Done</button>
      </div>
    );
  }

  if (!payment || !line) {
    return (
      <div className="py-6 text-center">
        <h2 className="text-xl font-extrabold">Nothing left to correct</h2>
        <p className="mt-2 text-[var(--dim)]">This payment has already been fully withdrawn by correction.</p>
        <button type="button" onClick={onClose}
          className="mt-6 min-h-14 w-full rounded-lg bg-[var(--accent)] text-lg font-bold text-[var(--on-accent)]">Done</button>
      </div>
    );
  }

  const net = lineNet(data, line);
  const entered = parseAmount(amount);
  const preview = Number.isFinite(entered) && entered > 0 && entered <= net;

  const onSave = () => {
    if (!Number.isFinite(entered) || entered <= 0) { setError("Enter the amount to withdraw."); return; }
    if (entered > net) {
      setError(`Only ${naira(net)} is left on the ${chargeName(line)} line, so no more than that can be withdrawn.`);
      return;
    }
    if (!date) { setError("Pick the date."); return; }
    setError("");
    save.mutate({ paymentId: line.id, amount: entered, date, reason, note: note.trim(), correctedBy });
  };

  return (
    <div>
      <h2 className="pr-12 text-2xl font-extrabold tracking-tight">Correct a mistake</h2>
      <p className="mt-1 text-[var(--dim)]">
        {pupil?.name} · {pupil?.className} · Receipt {payment.receiptNo}<br />
        {prettyDate(payment.date)} · Received by {personLabel(data, payment.receivedBy)} · {payment.method}
      </p>
      <p className="mt-3 flex items-start gap-2 rounded-lg bg-[var(--bg)] p-3.5 text-sm text-[var(--dim)]">
        <Lock size={17} className="mt-0.5 shrink-0" />
        <span>
          The saved payment will <strong className="text-[var(--text)]">not</strong> be edited or deleted.
          This adds a logged withdrawal beside it — for example, withdraw ₦2,000 from a mistaken
          ₦52,000 and the net becomes ₦50,000, with both records kept for auditing.
        </span>
      </p>

      <span className={labelCls}>{openLines.length > 1 ? "1. Which charge line is wrong?" : "1. The payment line"}</span>
      <div className="grid gap-2">
        {openLines.map((l) => {
          const selected = l.id === line.id;
          return (
            <button key={l.id} type="button" aria-pressed={selected}
              onClick={() => { setLineId(l.id); setError(""); }}
              className={`flex min-h-13 items-center gap-3 rounded-md border px-4 py-2.5 text-left ${
                selected ? "border-[var(--accent)] bg-[var(--paid-bg)]" : "border-[var(--border)] bg-[var(--bg)]"}`}>
              <span className={`flex h-6 w-6 shrink-0 items-center justify-center rounded-full ${
                selected ? "bg-[var(--accent)] text-[var(--on-accent)]" : "border border-[var(--border)] bg-[var(--surface)]"}`}>
                {selected && <Check size={15} strokeWidth={3} />}
              </span>
              <span className="min-w-0 flex-1">
                <span className="block font-bold">{chargeName(l)}</span>
                <span className="money block text-sm text-[var(--dim)]">
                  Saved {naira(l.amount)}
                  {lineCorrected(data, l) > 0 ? ` · already corrected −${naira(lineCorrected(data, l))}` : ""}
                  {" · "}{naira(lineNet(data, l))} left
                </span>
              </span>
            </button>
          );
        })}
      </div>

      <label className={labelCls} htmlFor="reversal-amount">2. Amount to withdraw</label>
      <div id="reversal-amount">
        <AmountInput value={amount} onChange={(v) => { setAmount(v); setError(""); }}
          label="Amount to withdraw in naira" fields={FIELDS.recordReversal.amount} />
      </div>
      <button type="button" onClick={() => setAmount(String(net))}
        className="money mt-2 min-h-11 rounded-full bg-[var(--bg)] px-4 text-sm font-bold text-[var(--accent)]">
        Withdraw the full {naira(net)} left
      </button>
      {preview && (
        <p aria-live="polite" className="money mt-3 rounded-lg bg-[var(--navy)] px-4 py-3.5 font-extrabold text-white">
          {naira(line.amount)} − {naira(lineCorrected(data, line) + entered)} correction = {naira(net - entered)} net
        </p>
      )}

      <span className={labelCls}>3. Reason</span>
      <Choice label="Reason for the correction" options={["Error", "Mistake"] as const}
        value={reason} onChange={setReason} />
      <label className={labelCls} htmlFor="reversal-note">Note (optional)</label>
      <input {...FIELDS.recordReversal.note} id="reversal-note" value={note}
        onChange={(e) => setNote(e.target.value)}
        placeholder="e.g. Wrote 52,000 instead of 50,000" className={inputCls} />

      <span className={labelCls}>Corrected by</span>
      {correctors.length === 1 ? (
        <p className="rounded-md bg-[var(--bg)] px-3.5 py-3 font-bold">{personLabel(data, correctedBy)}</p>
      ) : (
        <Choice label="Corrected by" options={correctors} value={correctedBy}
          onChange={setCorrectorChoice} labelFor={(option) => personShort(data, option)} />
      )}
      <p className="mt-1.5 text-xs text-[var(--dim)]">
        {`The money comes out of the ${personLabel(data, payment.receivedBy)} record, because ${personLabel(data, payment.receivedBy)} received it.`}
      </p>

      <label className={labelCls} htmlFor="reversal-date">Date</label>
      <input id="reversal-date" type="date" value={date} onChange={(e) => setDate(e.target.value)} className={inputCls} />

      {error && <p role="alert" className="mt-4 text-sm font-semibold text-[var(--unpaid-text)]">{error}</p>}
      <button type="button" disabled={save.isPending} onClick={onSave}
        className="mt-5 flex min-h-14 w-full items-center justify-center gap-2 rounded-lg bg-[#b3352a] text-lg font-bold text-white disabled:opacity-50">
        <Undo2 size={20} /> {save.isPending ? "Saving…" : "Log withdrawal"}
      </button>
      <p className="mt-2 text-center text-xs text-[var(--dim)]">The original payment stays untouched.</p>
    </div>
  );
}
