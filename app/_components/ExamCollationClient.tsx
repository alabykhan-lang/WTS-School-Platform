"use client";

import Link from "next/link";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  AlertCircle, ArrowLeft, CheckCircle2, Clock, Download, FileText, LayoutGrid, Lock,
  LogOut, RefreshCw, Settings, ShieldCheck, Upload, Users, X,
} from "lucide-react";
import { getModuleLaunchUrl } from "../../data/portal-config";

const CATS = ["CA1", "CA2", "Exam"] as const;
type Cat = (typeof CATS)[number];

type Actor = {
  person_id: string; full_name: string; staff_number: string; designation: string;
  academic_session: string; term: string; term_status: string;
  is_management: boolean; is_exam_officer: boolean; can_manage: boolean; can_extract: boolean;
};
type Deadline = { category: string; deadline_at: string | null };
type VersionInfo = {
  version: number; input_method: string; file_name: string | null; submitted_at: string;
  late: boolean; teacher_name: string; text_content?: string | null;
};
type SubmissionInfo = {
  id: string; teacher_name: string; submitted_at: string; submitted_date: string;
  input_method: "text" | "docx" | "pdf"; file_name: string | null; version: number; late: boolean;
  vetting_status: string; vetting_note: string | null; unlocked: boolean;
  text_content: string | null; versions: VersionInfo[];
};
type MeSlot = {
  class_key: string; class_label: string; subject_index: number; subject_name: string;
  category: Cat; deadline_at: string | null; deadline_reached: boolean; locked: boolean;
  can_submit: boolean; submission: SubmissionInfo | null;
};
type MeData = { ok: boolean; code?: string; actor: Actor; academic_session: string; term: string; deadlines: Deadline[]; subjects: MeSlot[] };
type DashCell = {
  status: string; submitted_at: string; submitted_date: string; teacher_name: string;
  late: boolean; vetting_status: string; vetting_note: string | null; unlocked: boolean; submission_id: string;
};
type DashRow = {
  class_key: string; class_label: string; subject_index: number; subject_name: string;
  teacher_name: string | null; unallocated: boolean; cells: Record<Cat, DashCell | null>;
};
type DashData = { ok: boolean; code?: string; actor: Actor; academic_session: string; term: string; deadlines: Deadline[]; rows: DashRow[] };
type Groups = Record<string, { level: string; title: string; CA: Stats; Exam: Stats }>;
type Stats = { subjects: number; submissions: number; missing: number; pdf: number; late: number };
type PreviewData = {
  ok: boolean; code?: string; academic_session: string; term: string;
  warnings: {
    missingCount: number; allocatedMissingCount: number; unallocatedCount: number; pdfCount: number; lateCount: number;
    missing: { class_label: string; subject_name: string; category: string; teacher_name?: string }[];
    unallocated: { class_label: string; subject_name: string }[];
    pdfOnly: { class_label: string; subject_name: string; category: string; teacher_name?: string; file_name?: string | null }[];
    late: { class_label: string; subject_name: string; category: string; teacher_name?: string; submitted_at?: string }[];
    chasing: { teacher: string; count: number; items: { class_label: string; subject_name: string; category: string }[] }[];
    groups: Groups;
  };
};
type SetupData = {
  ok: boolean; code?: string; actor: Actor; academic_session: string; term: string;
  terms: { session: string; term: string; status: string }[];
  deadlines: { session: string; term: string; category: string; deadline_at: string }[];
  officers: { person_id: string; full_name: string; staff_number: string; designation: string }[];
  staff: { person_id: string; staff_id: string; full_name: string; staff_number: string; designation: string }[];
  audit: { id: number; created_at: string; actor_name: string; action: string; term: string | null; category: string | null; detail: Record<string, unknown> }[];
};
type SubmitForm = { slot: MeSlot; method: "text" | "docx" | "pdf"; text: string; file: File | null };
type VetTarget = { row: DashRow; category: Cat; cell: DashCell };

const CLASS_LABELS: Record<string, string> = {
  creche: "Creche", kg1: "KG 1", kg2: "KG 2", nursery1: "Nursery 1", nursery2: "Nursery 2",
  primary1: "Primary 1", primary2: "Primary 2", primary3: "Primary 3", primary4: "Primary 4", primary5: "Primary 5",
  jss1: "JSS 1", jss2: "JSS 2", jss3: "JSS 3",
  "ss1-general": "SS 1", "ss2-science": "SS 2 Science", "ss2-arts": "SS 2 Arts", "ss2-business": "SS 2 Business",
  "ss3-science": "SS 3 Science", "ss3-arts": "SS 3 Arts", "ss3-business": "SS 3 Business",
};
function classLabelOf(classKey: string, fallback?: string) {
  return CLASS_LABELS[String(classKey || "").toLowerCase()] || fallback || classKey || "Class";
}

const noStoreFetch = { credentials: "same-origin" as const, cache: "no-store" as const };

function formatDate(iso: string | null | undefined) {
  if (!iso) return "";
  try { return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Lagos", day: "numeric", month: "long", year: "numeric" }).format(new Date(iso)); } catch { return ""; }
}
function formatShortDate(value: string | null | undefined) {
  if (!value) return "";
  if (/^\d{4}-\d{2}-\d{2}$/.test(value)) {
    try { return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Lagos", day: "numeric", month: "short", year: "numeric" }).format(new Date(`${value}T12:00:00+01:00`)); } catch { return value; }
  }
  return formatDate(value);
}
function formatDateTime(iso: string | null | undefined) {
  if (!iso) return "";
  try { return new Intl.DateTimeFormat("en-GB", { timeZone: "Africa/Lagos", day: "numeric", month: "short", year: "numeric", hour: "2-digit", minute: "2-digit" }).format(new Date(iso)); } catch { return ""; }
}
function lagosDateInput(iso: string | null | undefined) {
  if (!iso) return "";
  try { return new Intl.DateTimeFormat("en-CA", { timeZone: "Africa/Lagos", year: "numeric", month: "2-digit", day: "2-digit" }).format(new Date(iso)); } catch { return ""; }
}
function deadlineState(deadlineAt: string | null) {
  if (!deadlineAt) return { label: "No deadline set", detail: "Submission remains open", closed: false, urgent: false };
  const ts = new Date(deadlineAt).getTime();
  const diff = ts - Date.now();
  if (diff <= 0) return { label: "Deadline closed", detail: formatDate(deadlineAt), closed: true, urgent: true };
  const hours = Math.ceil(diff / 3600000);
  if (hours <= 48) return { label: `Closes in ${hours} ${hours === 1 ? "hour" : "hours"}`, detail: `${formatDate(deadlineAt)} · 23:59 Lagos`, closed: false, urgent: true };
  const days = Math.ceil(diff / 86400000);
  return { label: `Closes in ${days} days`, detail: `${formatDate(deadlineAt)} · 23:59 Lagos`, closed: false, urgent: false };
}
function methodLabel(method: string) {
  if (method === "docx") return "Word (.docx)";
  if (method === "pdf") return "PDF";
  return "Typed text";
}
function errorText(code?: string) {
  const map: Record<string, string> = {
    STAFF_SESSION_REQUIRED: "Your Staff Portal session has ended. Sign in again to continue.",
    FORBIDDEN: "Your account does not have permission for this action.",
    SLOT_LOCKED: "The deadline has been reached. This slot is locked — ask management to unlock it.",
    NOT_ALLOCATED: "You are not allocated to this class and subject.",
    CONTENT_REQUIRED: "Type or paste the questions before submitting.",
    FILE_REQUIRED: "Choose a Word (.docx) or PDF file to upload.",
    INVALID_FILE_TYPE: "Choose a .docx Word file or a .pdf file.",
    FILE_TOO_LARGE: "The file is bigger than 4 MB. Please choose a smaller file.",
    FILE_STORAGE_UNAVAILABLE: "The file could not be stored. Try again shortly.",
    NOTE_REQUIRED: "Write a note explaining what needs correcting.",
    INVALID_DATE: "Choose a valid deadline date.",
    EXTRACTION_FAILED: "The collated documents could not be built. Try again.",
    EXAM_SERVICE_UNAVAILABLE: "The Examination Collation service is temporarily unavailable. Try again shortly.",
  };
  return map[code || ""] || "That action could not be completed. Please try again.";
}

async function readJson(url: string, init?: RequestInit) {
  const response = await fetch(url, { ...noStoreFetch, ...init });
  const payload = await response.json().catch(() => ({ ok: false, code: "BAD_RESPONSE" }));
  if (response.status === 401) throw Object.assign(new Error("STAFF_SESSION_REQUIRED"), { code: "STAFF_SESSION_REQUIRED", payload });
  return payload;
}

export function ExamCollationClient() {
  const [tab, setTab] = useState<"me" | "dashboard" | "extract" | "settings">("me");
  const [actor, setActor] = useState<Actor | null>(null);
  const [me, setMe] = useState<MeData | null>(null);
  const [meLoading, setMeLoading] = useState(true);
  const [meError, setMeError] = useState("");
  const [sessionRequired, setSessionRequired] = useState(false);
  const [toast, setToast] = useState<{ text: string; error?: boolean } | null>(null);
  const toastTimer = useRef<ReturnType<typeof setTimeout> | null>(null);

  const [dash, setDash] = useState<DashData | null>(null);
  const [dashLoading, setDashLoading] = useState(false);
  const [dashError, setDashError] = useState("");
  const [classFilter, setClassFilter] = useState("");
  const [statusFilter, setStatusFilter] = useState("all");

  const [preview, setPreview] = useState<PreviewData | null>(null);
  const [previewLoading, setPreviewLoading] = useState(false);
  const [previewError, setPreviewError] = useState("");
  const [extracting, setExtracting] = useState(false);

  const [setup, setSetup] = useState<SetupData | null>(null);
  const [setupLoading, setSetupLoading] = useState(false);
  const [setupError, setSetupError] = useState("");
  const [setupTerm, setSetupTerm] = useState("");
  const [deadlineEdits, setDeadlineEdits] = useState<Record<string, string>>({});
  const [officerSelect, setOfficerSelect] = useState("");
  const [savingDeadline, setSavingDeadline] = useState("");
  const [savingOfficer, setSavingOfficer] = useState("");

  const [form, setForm] = useState<SubmitForm | null>(null);
  const [submitting, setSubmitting] = useState(false);
  const [formError, setFormError] = useState("");
  const [vet, setVet] = useState<VetTarget | null>(null);
  const [vetNote, setVetNote] = useState("");
  const [vetBusy, setVetBusy] = useState("");
  const [vetError, setVetError] = useState("");

  const notify = useCallback((text: string, error = false) => {
    setToast({ text, error });
    if (toastTimer.current) clearTimeout(toastTimer.current);
    toastTimer.current = setTimeout(() => setToast(null), 4200);
  }, []);
  useEffect(() => () => { if (toastTimer.current) clearTimeout(toastTimer.current); }, []);

  const loadMe = useCallback(async () => {
    setMeLoading(true); setMeError("");
    try {
      const data = await readJson("/api/exams?view=me") as MeData;
      if (!data?.ok) throw Object.assign(new Error(data?.code || "FAILED"), { code: data?.code });
      setMe({ ...data, subjects: (data.subjects || []).map((slot) => ({ ...slot, class_label: classLabelOf(slot.class_key, slot.class_label) })) }); setActor(data.actor);
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true);
      else setMeError(errorText(code));
    } finally { setMeLoading(false); }
  }, []);

  useEffect(() => { void loadMe(); }, [loadMe]);

  const loadDashboard = useCallback(async () => {
    setDashLoading(true); setDashError("");
    try {
      const data = await readJson("/api/exams?view=dashboard") as DashData;
      if (!data?.ok) throw Object.assign(new Error(data?.code || "FAILED"), { code: data?.code });
      setDash({ ...data, rows: (data.rows || []).map((row) => ({ ...row, class_label: classLabelOf(row.class_key, row.class_label) })) }); setActor(data.actor);
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true);
      else setDashError(errorText(code));
    } finally { setDashLoading(false); }
  }, []);

  const loadPreview = useCallback(async () => {
    setPreviewLoading(true); setPreviewError("");
    try {
      const data = await readJson("/api/exams?view=extraction-preview") as PreviewData;
      if (!data?.ok) throw Object.assign(new Error(data?.code || "FAILED"), { code: data?.code });
      setPreview(data);
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true);
      else setPreviewError(errorText(code));
    } finally { setPreviewLoading(false); }
  }, []);

  const loadSetup = useCallback(async () => {
    setSetupLoading(true); setSetupError("");
    try {
      const data = await readJson("/api/exams?view=setup") as SetupData;
      if (!data?.ok) throw Object.assign(new Error(data?.code || "FAILED"), { code: data?.code });
      setSetup(data); setActor(data.actor);
      setSetupTerm((current) => current || data.term);
      setDeadlineEdits((current) => {
        if (Object.keys(current).length) return current;
        const edits: Record<string, string> = {};
        for (const term of data.terms || []) {
          for (const category of CATS) {
            const row = (data.deadlines || []).find((d) => d.session === term.session && d.term === term.term && d.category === category);
            edits[`${term.term}|${category}`] = row ? lagosDateInput(row.deadline_at) : "";
          }
        }
        return edits;
      });
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true);
      else setSetupError(errorText(code));
    } finally { setSetupLoading(false); }
  }, []);

  useEffect(() => {
    if (tab === "dashboard" && !dash && !dashLoading) void loadDashboard();
  }, [tab, dash, dashLoading, loadDashboard]);
  useEffect(() => {
    if (tab === "extract" && actor?.can_extract && !preview && !previewLoading) void loadPreview();
  }, [tab, actor, preview, previewLoading, loadPreview]);
  useEffect(() => {
    if (tab === "settings" && actor?.can_manage && !setup && !setupLoading) void loadSetup();
  }, [tab, actor, setup, setupLoading, loadSetup]);

  const canManage = Boolean(actor?.can_manage);
  const canExtract = Boolean(actor?.can_extract);

  async function signOut() {
    await fetch("/api/workspace-session", {
      method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "logout" }),
    }).catch(() => {});
    window.location.assign("/portal/sign-in?return_to=%2Fexams");
  }

  const subjectGroups = useMemo(() => {
    const groups = new Map<string, { class_key: string; class_label: string; subject_index: number; subject_name: string; slots: MeSlot[] }>();
    for (const slot of me?.subjects || []) {
      const key = `${slot.class_key}:${slot.subject_index}`;
      if (!groups.has(key)) groups.set(key, { class_key: slot.class_key, class_label: slot.class_label, subject_index: slot.subject_index, subject_name: slot.subject_name, slots: [] });
      groups.get(key)!.slots.push(slot);
    }
    return [...groups.values()];
  }, [me]);

  const deadlineByCat = useMemo(() => {
    const map = new Map<string, string | null>();
    for (const cat of CATS) {
      const found = (me?.deadlines || []).find((d) => d.category === cat);
      map.set(cat, found?.deadline_at || null);
    }
    return map;
  }, [me]);

  function openSubmit(slot: MeSlot) {
    const existing = slot.submission;
    setForm({
      slot,
      method: existing?.input_method || "text",
      text: existing?.input_method === "text" ? existing.text_content || "" : "",
      file: null,
    });
    setFormError("");
  }

  async function submitForm() {
    if (!form || submitting) return;
    setSubmitting(true); setFormError("");
    try {
      const fd = new FormData();
      fd.append("class_key", form.slot.class_key);
      fd.append("subject_index", String(form.slot.subject_index));
      fd.append("category", form.slot.category);
      fd.append("input_method", form.method);
      if (form.method === "text") fd.append("text_content", form.text);
      else if (form.file) fd.append("file", form.file);
      const result = await readJson("/api/exams/submit", { method: "POST", body: fd }) as { ok: boolean; code?: string; version?: number; late?: boolean };
      if (!result?.ok) { setFormError(errorText(result?.code)); return; }
      setForm(null);
      notify(`Submitted ${form.slot.category} for ${form.slot.class_label} ${form.slot.subject_name} (version ${result.version}${result.late ? " · late" : ""}).`);
      await loadMe();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else setFormError(errorText(code));
    } finally { setSubmitting(false); }
  }

  async function manageAction(action: string, payload: Record<string, unknown>) {
    const result = await readJson("/api/exams/manage", {
      method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action, payload }),
    }) as { ok: boolean; code?: string };
    return result;
  }

  async function vetAction(kind: "vetted" | "returned" | "unlock") {
    if (!vet || vetBusy) return;
    setVetError("");
    if (kind === "returned" && !vetNote.trim()) { setVetError("Write a note explaining what needs correction."); return; }
    setVetBusy(kind);
    try {
      const action = kind === "unlock" ? "unlock" : "vet";
      const payload = kind === "unlock"
        ? { submission_id: vet.cell.submission_id, note: vetNote.trim() }
        : { submission_id: vet.cell.submission_id, decision: kind, note: vetNote.trim() };
      const result = await manageAction(action, payload);
      if (!result?.ok) { setVetError(errorText(result?.code)); return; }
      setVet(null); setVetNote("");
      notify(kind === "vetted" ? "Marked vetted." : kind === "returned" ? "Returned for correction." : "Unlocked for replacement.");
      await loadDashboard();
      if (me) await loadMe();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else setVetError(errorText(code));
    } finally { setVetBusy(""); }
  }

  async function downloadExtraction() {
    if (extracting) return;
    setExtracting(true);
    try {
      const response = await fetch("/api/exams/extract", noStoreFetch);
      if (response.status === 401) { setSessionRequired(true); return; }
      if (!response.ok) throw new Error("EXTRACTION_FAILED");
      const blob = await response.blob();
      const disposition = response.headers.get("Content-Disposition") || "";
      const match = /filename="([^"]+)"/.exec(disposition);
      const name = match?.[1] || "WTS-Exam-Collation.zip";
      const url = URL.createObjectURL(blob);
      const anchor = document.createElement("a");
      anchor.href = url; anchor.download = name; document.body.appendChild(anchor); anchor.click(); anchor.remove();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
      notify("Grouped Word documents downloaded.");
    } catch { notify(errorText("EXTRACTION_FAILED"), true); }
    finally { setExtracting(false); }
  }

  async function saveDeadline(category: Cat) {
    if (!setup || savingDeadline) return;
    const key = `${setupTerm}|${category}`;
    const date = deadlineEdits[key] || "";
    if (!date) { notify("Choose a deadline date first.", true); return; }
    setSavingDeadline(category);
    try {
      const result = await manageAction("set_deadline", { category, term_name: setupTerm, deadline_date: date });
      if (!result?.ok) { notify(errorText(result?.code), true); return; }
      notify(`${category} deadline saved for ${setupTerm}.`);
      await loadSetup();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else notify(errorText(code), true);
    } finally { setSavingDeadline(""); }
  }

  async function toggleOfficer(personId: string, makeOfficer: boolean) {
    if (!personId || savingOfficer) return;
    setSavingOfficer(personId);
    try {
      const result = await manageAction(makeOfficer ? "grant_officer" : "revoke_officer", { person_id: personId });
      if (!result?.ok) { notify(errorText(result?.code), true); return; }
      notify(makeOfficer ? "Exam officer access granted." : "Exam officer access removed.");
      if (makeOfficer) setOfficerSelect("");
      await loadSetup();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else notify(errorText(code), true);
    } finally { setSavingOfficer(""); }
  }

  const dashSummary = useMemo(() => {
    const rows = dash?.rows || [];
    const allocated = rows.filter((r) => !r.unallocated);
    const stats = CATS.map((cat) => {
      const submitted = rows.filter((r) => Boolean(r.cells[cat]?.status)).length;
      const missing = allocated.filter((r) => !r.cells[cat]?.status).length;
      const late = rows.filter((r) => r.cells[cat]?.late).length;
      const returned = rows.filter((r) => r.cells[cat]?.status === "returned").length;
      return { cat, submitted, missing, late, returned, expected: allocated.length };
    });
    const chasing = new Map<string, string[]>();
    for (const row of allocated) {
      for (const cat of CATS) {
        const cell = row.cells[cat];
        if (!cell || cell.status === "returned") {
          const teacher = row.teacher_name || "Unassigned";
          if (!chasing.has(teacher)) chasing.set(teacher, []);
          chasing.get(teacher)!.push(`${cat} · ${row.class_label} ${row.subject_name}${cell?.status === "returned" ? " (returned)" : ""}`);
        }
      }
    }
    const lateTotal = rows.reduce((sum, r) => sum + CATS.filter((c) => r.cells[c]?.late).length, 0);
    const unallocated = rows.filter((r) => r.unallocated);
    const classes = [...new Map(rows.map((r) => [r.class_key, r.class_label])).entries()];
    const chasingList = [...chasing.entries()].map(([teacher, items]) => ({ teacher, items })).sort((a, b) => b.items.length - a.items.length);
    return { rows, allocated, stats, chasingList, lateTotal, unallocated, classes };
  }, [dash]);

  const filteredRows = useMemo(() => {
    let rows = dashSummary.rows;
    if (classFilter) rows = rows.filter((r) => r.class_key === classFilter);
    if (statusFilter === "outstanding") rows = rows.filter((r) => !r.unallocated && CATS.some((cat) => !r.cells[cat] || r.cells[cat]?.status === "returned"));
    else if (statusFilter === "unallocated") rows = rows.filter((r) => r.unallocated);
    else if (statusFilter === "complete") rows = rows.filter((r) => !r.unallocated && CATS.every((cat) => Boolean(r.cells[cat]?.status)));
    return rows;
  }, [dashSummary.rows, classFilter, statusFilter]);

  const setupTermOptions = setup?.terms?.length ? setup.terms : (setup ? [{ session: setup.academic_session, term: setup.term, status: actor?.term_status || "open" }] : []);
  const officerIds = new Set((setup?.officers || []).map((o) => o.person_id));
  const staffChoices = (setup?.staff || []).filter((s) => !officerIds.has(s.person_id));
  const selectedPreviewGroupCount = preview ? Object.keys(preview.warnings.groups || {}).reduce((sum, level) => {
    const g = preview.warnings.groups[level]; return sum + (g.CA.subjects ? 2 : 0) + (g.Exam.subjects ? 2 : 0);
  }, 0) : 0;

  if (sessionRequired) {
    return (
      <main className="staffPortalPage schoolSurface examPage">
        <div className="sp-shell">
          <div className="sp-header">
            <div className="sp-header-top"><Link className="sp-brand" href="/workspace"><span className="sp-crest"><img src="/images/logo.webp" alt="" width="48" height="48" /></span><span className="sp-brand-text"><strong>Way to Success</strong><small>STANDARD SCHOOLS</small></span></Link></div>
            <div className="sp-greet"><p>Examination Collation Centre</p><h1>Sign in required</h1></div>
          </div>
          <section className="ex-card" style={{ marginTop: 12 }}>
            <p className="ex-muted">Your Staff Portal session has ended. Sign in again to open the Examination Collation Centre.</p>
            <div style={{ marginTop: 12 }}><Link className="ex-btn" href="/portal/sign-in?return_to=%2Fexams">Sign in</Link></div>
          </section>
        </div>
      </main>
    );
  }

  return (
    <>
      <main id="main-content" className="staffPortalPage schoolSurface examPage">
        <div className="sp-shell">
          <header className="sp-header">
            <div className="sp-header-top">
              <Link className="sp-brand" href="/workspace" aria-label="Way to Success Standard Schools Staff Portal">
                <span className="sp-crest"><img src="/images/logo.webp" alt="" width="48" height="48" /></span>
                <span className="sp-brand-text"><strong>Way to Success</strong><small>STANDARD SCHOOLS</small></span>
              </Link>
              <div className="exam-header-actions">
                <Link className="ex-back" href="/workspace"><ArrowLeft aria-hidden /> Staff Portal</Link>
                <button className="sp-icon-btn" type="button" aria-label="Sign out" title="Sign out" onClick={() => void signOut()}><LogOut size={18} aria-hidden /></button>
              </div>
            </div>
            <div className="sp-greet">
              <p>Examination Collation Centre</p>
              <h1>{actor?.full_name || "Staff member"}</h1>
            </div>
            <div className="sp-badges">
              <span className="sp-chip sp-chip-role">{actor?.designation || "Staff"}</span>
              {actor && <span className="sp-chip">{actor.academic_session} · {actor.term}</span>}
              {actor && (actor.is_management || actor.is_exam_officer) && <span className="sp-chip">{actor.is_management ? "Management" : "Exam Officer"}</span>}
            </div>
          </header>

          <nav className="ex-tabs" role="tablist" aria-label="Examination Collation sections">
            <button type="button" role="tab" aria-selected={tab === "me"} className={`ex-tab ${tab === "me" ? "is-active" : ""}`} onClick={() => setTab("me")}><FileText aria-hidden /> My Subjects</button>
            <button type="button" role="tab" aria-selected={tab === "dashboard"} className={`ex-tab ${tab === "dashboard" ? "is-active" : ""}`} onClick={() => setTab("dashboard")}><LayoutGrid aria-hidden /> Collation Dashboard</button>
            {canExtract && <button type="button" role="tab" aria-selected={tab === "extract"} className={`ex-tab ${tab === "extract" ? "is-active" : ""}`} onClick={() => setTab("extract")}><Download aria-hidden /> Extraction</button>}
            {canManage && <button type="button" role="tab" aria-selected={tab === "settings"} className={`ex-tab ${tab === "settings" ? "is-active" : ""}`} onClick={() => setTab("settings")}><Settings aria-hidden /> Settings</button>}
          </nav>

          <div className="sp-panel ex-panel" role="tabpanel">
            {tab === "me" && (
              <div className="ex-stack">
                <div className="ex-section-head">
                  <div>
                    <h2>My examination slots</h2>
                    <p>Primary class teachers see all subjects of their class (shared when two teachers are allocated); secondary subject teachers see their allocated subjects. Each subject has CA1, CA2 and Exam — CA3 has no slot.</p>
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadMe()}><RefreshCw size={14} aria-hidden /> Refresh</button>
                </div>
                <div className="ex-card">
                  <p className="ex-section-head" style={{ marginBottom: 8 }}><strong style={{ fontSize: 13, color: "var(--navy)" }}>Category deadlines</strong></p>
                  <div className="ex-deadlines">
                    {CATS.map((cat) => {
                      const state = deadlineState(deadlineByCat.get(cat) || null);
                      return (
                        <div key={cat} className={`ex-deadline ${state.closed ? "is-closed" : ""}`}>
                          <b>{cat} deadline</b>
                          <strong>{deadlineByCat.get(cat) ? formatDate(deadlineByCat.get(cat) || null) : "Not set"}</strong>
                          <span>{state.label}{deadlineByCat.get(cat) ? " · 23:59 Lagos" : ""}</span>
                        </div>
                      );
                    })}
                  </div>
                  <p className="ex-muted" style={{ marginTop: 8 }}>Replacements are allowed only before the category deadline (or when management unlocks/returns a slot). Earlier versions stay in history.</p>
                </div>
                {meLoading && !me && <div className="ex-card ex-loading">Loading your allocated subjects…</div>}
                {meError && !me && (
                  <div className="ex-card"><div className="ex-error">{meError}</div><button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} onClick={() => void loadMe()}>Retry</button></div>
                )}
                {me && subjectGroups.length === 0 && (
                  <div className="ex-card"><div className="ex-empty">No subject allocations are recorded for you in {me.academic_session} · {me.term}. Ask management to allocate your class/subjects.</div></div>
                )}
                {subjectGroups.length > 0 && (
                  <div className="ex-subject-grid">
                    {subjectGroups.map((group) => (
                      <article key={`${group.class_key}:${group.subject_index}`} className="ex-subject-card">
                        <div className="ex-subject-head">
                          <div>
                            <h3>{group.subject_name}</h3>
                            <p className="ex-muted">3 category slots · Your allocation</p>
                          </div>
                          <span className="ex-class-pill">{group.slots[0]?.class_label || group.class_key}</span>
                        </div>
                        <div className="ex-slots">
                          {CATS.map((cat) => {
                            const slot = group.slots.find((s) => s.category === cat);
                            if (!slot) return null;
                            const sub = slot.submission;
                            const status = !sub ? "not submitted" : sub.vetting_status === "returned" ? "returned" : sub.vetting_status === "vetted" ? "vetted" : "submitted";
                            const ds = deadlineState(slot.deadline_at);
                            return (
                              <section key={cat} className="ex-slot" aria-label={`${group.subject_name} ${cat}`}>
                                <div className="ex-slot-head">
                                  <strong>{cat}</strong>
                                  <span className={`ex-badge ${status === "not submitted" ? "ex-badge-missing" : status === "returned" ? "ex-badge-returned" : status === "vetted" ? "ex-badge-vetted" : "ex-badge-submitted"}`}>
                                    {status === "not submitted" ? "Not submitted" : status === "returned" ? "Returned" : status === "vetted" ? "Vetted" : "Submitted"}
                                  </span>
                                </div>
                                {sub ? (
                                  <>
                                    <p><strong>Version {sub.version}</strong> · {methodLabel(sub.input_method)} · {formatDateTime(sub.submitted_at)}</p>
                                    <p>{sub.teacher_name} · {me?.academic_session} · {me?.term} · {group.class_label} · {cat}</p>
                                    {sub.file_name && <p>{sub.file_name}</p>}
                                    {sub.late && <span className="ex-badge ex-badge-late">Late submission</span>}
                                    {sub.unlocked && <span className="ex-badge ex-badge-lock" style={{ marginLeft: 4 }}><Lock size={10} aria-hidden /> Unlocked by management</span>}
                                    {slot.locked && <span className="ex-badge ex-badge-lock" style={{ marginLeft: 4 }}><Lock size={10} aria-hidden /> Locked</span>}
                                    {sub.vetting_note && <p><strong>Management note:</strong> {sub.vetting_note}</p>}
                                  </>
                                ) : (
                                  <p>{slot.deadline_at ? `Deadline: ${formatDate(slot.deadline_at)} · ${ds.label}` : "No deadline set for this category."}</p>
                                )}
                                <div className="ex-slot-actions">
                                  {sub && sub.input_method !== "text" && (
                                    <a className="ex-btn ex-btn-ghost ex-btn-small" href={`/api/exams/file?id=${sub.id}`}><Download size={14} aria-hidden /> Download</a>
                                  )}
                                  {slot.can_submit ? (
                                    <button type="button" className="ex-btn ex-btn-small" onClick={() => openSubmit(slot)}><Upload size={14} aria-hidden /> {sub ? "Replace" : "Submit"}</button>
                                  ) : (
                                    <span className="ex-muted"><Lock size={11} aria-hidden /> Locked — deadline reached. Ask management to unlock.</span>
                                  )}
                                </div>
                                {sub && sub.versions?.length > 0 && (
                                  <details className="ex-versions">
                                    <summary>Version history ({sub.versions.length})</summary>
                                    <ul>
                                      {sub.versions.map((version) => (
                                        <li key={version.version}>
                                          <strong>v{version.version}</strong>
                                          <span>{methodLabel(version.input_method)} · {formatDateTime(version.submitted_at)}</span>
                                          {version.file_name && <span>{version.file_name}</span>}
                                          {version.input_method === "text" && version.text_content && (
                                            <details style={{ width: "100%" }}><summary>Show text</summary><div className="ex-version-text">{version.text_content}</div></details>
                                          )}
                                        </li>
                                      ))}
                                    </ul>
                                  </details>
                                )}
                              </section>
                            );
                          })}
                        </div>
                      </article>
                    ))}
                  </div>
                )}
              </div>
            )}

            {tab === "dashboard" && (
              <div className="ex-stack">
                <div className="ex-section-head">
                  <div>
                    <h2>Collation Dashboard</h2>
                    <p>Open accountability — who has submitted and who has not. Primary subjects are counted under the class teacher(s); secondary subjects under the subject teacher. Status only; question contents are not shown here.</p>
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadDashboard()}><RefreshCw size={14} aria-hidden /> Refresh</button>
                </div>
                {dashLoading && !dash && <div className="ex-card ex-loading">Loading collation status…</div>}
                {dashError && !dash && <div className="ex-card"><div className="ex-error">{dashError}</div><button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} onClick={() => void loadDashboard()}>Retry</button></div>}
                {dash && (
                  <>
                    <div className="ex-summary-grid">
                      {dashSummary.stats.map((stat) => (
                        <div key={stat.cat} className="ex-stat">
                          <span>{stat.cat}</span>
                          <strong>{stat.submitted}/{stat.expected}</strong>
                          <small>Submitted · {stat.missing} not submitted{stat.returned ? ` · ${stat.returned} returned` : ""}</small>
                        </div>
                      ))}
                      <div className={`ex-stat ${dashSummary.lateTotal ? "is-alert" : ""}`}><span>Late submissions</span><strong>{dashSummary.lateTotal}</strong><small>Flagged after deadline</small></div>
                      <div className={`ex-stat ${dashSummary.unallocated.length ? "is-alert" : ""}`}><span>No teacher allocated</span><strong>{dashSummary.unallocated.length}</strong><small>Subject slots (not counted against a teacher)</small></div>
                    </div>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 6 }}>
                        <div><h2 style={{ fontSize: 15 }}>Chasing list — teacher → outstanding</h2><p>Missing and returned slots, grouped by allocated teacher.</p></div>
                      </div>
                      {dashSummary.chasingList.length === 0 ? (
                        <div className="ex-empty">Everyone allocated has submitted every slot.</div>
                      ) : (
                        <div className="ex-chasing">
                          {dashSummary.chasingList.map((entry) => (
                            <div key={entry.teacher} className="ex-chase-teacher">
                              <h4>{entry.teacher}<span>{entry.items.length} outstanding</span></h4>
                              <ul>{entry.items.slice(0, 12).map((item, index) => <li key={index}>{item}</li>)}{entry.items.length > 12 && <li>and {entry.items.length - 12} more…</li>}</ul>
                            </div>
                          ))}
                        </div>
                      )}
                    </div>
                    <div className="ex-filters">
                      <select aria-label="Filter by class" value={classFilter} onChange={(event) => setClassFilter(event.target.value)}>
                        <option value="">All classes</option>
                        {dashSummary.classes.map(([key, label]) => <option key={key} value={key}>{label}</option>)}
                      </select>
                      <select aria-label="Filter by status" value={statusFilter} onChange={(event) => setStatusFilter(event.target.value)}>
                        <option value="all">All statuses</option>
                        <option value="outstanding">Outstanding only</option>
                        <option value="complete">Fully submitted</option>
                        <option value="unallocated">No teacher allocated</option>
                      </select>
                    </div>
                    <div className="ex-dash-list">
                      {filteredRows.length === 0 && <div className="ex-empty">No subjects match this filter.</div>}
                      {filteredRows.map((row) => (
                        <div key={`${row.class_key}:${row.subject_index}`} className="ex-dash-row">
                          <div className="ex-dash-top">
                            <div>
                              <strong>{row.subject_name}</strong>
                              <span>{row.class_label}</span>
                            </div>
                            <span className={`ex-teacher-cell ${row.unallocated ? "is-unallocated" : ""}`}>{row.unallocated ? "No teacher allocated" : row.teacher_name}</span>
                          </div>
                          <div className="ex-cells">
                            {CATS.map((cat) => {
                              const cell = row.cells[cat];
                              const cls = row.unallocated
                                ? "is-unallocated"
                                : !cell ? "is-missing"
                                : cell.status === "returned" ? "is-returned" : "is-submitted";
                              const text = row.unallocated ? "—" : !cell ? "Not submitted" : cell.status === "returned" ? "Returned" : cell.vetting_status === "vetted" ? "Vetted" : "Submitted";
                              const clickable = canManage && Boolean(cell);
                              return (
                                <button
                                  key={cat}
                                  type="button"
                                  className={`ex-cell ${cls} ${clickable ? "is-clickable" : ""}`}
                                  disabled={!clickable}
                                  onClick={() => { if (cell) { setVet({ row, category: cat, cell }); setVetNote(cell.vetting_note || ""); setVetError(""); } }}
                                  aria-label={`${row.class_label} ${row.subject_name} ${cat}: ${text}${cell ? ` — ${cell.teacher_name}, ${formatShortDate(cell.submitted_date)}` : ""}`}
                                >
                                  <small>{cat}</small>
                                  <strong>{text}</strong>
                                  {cell && <em>{cell.teacher_name} · {formatShortDate(cell.submitted_date)}</em>}
                                  {cell?.late && <span className="ex-badge ex-badge-late" style={{ marginTop: 3 }}>Late</span>}
                                  {cell?.vetting_status === "vetted" && <span className="ex-badge ex-badge-vetted" style={{ marginTop: 3 }}>Vetted</span>}
                                  {cell?.unlocked && <span className="ex-badge ex-badge-lock" style={{ marginTop: 3 }}>Unlocked</span>}
                                  {cell?.vetting_status === "returned" && cell.vetting_note && <span className="ex-cell-note">{cell.vetting_note}</span>}
                                </button>
                              );
                            })}
                          </div>
                        </div>
                      ))}
                    </div>
                    {canManage && <p className="ex-muted">Tap any submitted cell to mark Vetted, Return for correction with a note, or Unlock after deadline.</p>}
                  </>
                )}
              </div>
            )}

            {tab === "extract" && canExtract && (
              <div className="ex-stack">
                <div className="ex-section-head">
                  <div>
                    <h2>Extraction — grouped Word documents</h2>
                    <p>One click creates Word documents by level and category: Primary CA, Primary Exam, JSS1 CA/Exam, JSS2, JSS3, SS1, SS2, SS3. Cover page, index of subjects + teachers, and each subject in its own section.</p>
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadPreview()}><RefreshCw size={14} aria-hidden /> Refresh warnings</button>
                </div>
                <div className="ex-card">
                  <p className="ex-muted">Typed text and Word (.docx) content merge into the grouped documents. PDF submissions are never dropped: the index marks them <strong>PDF — print separately</strong>.</p>
                </div>
                {previewLoading && !preview && <div className="ex-card ex-loading">Preparing warning list…</div>}
                {previewError && !preview && <div className="ex-card"><div className="ex-error">{previewError}</div><button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} onClick={() => void loadPreview()}>Retry</button></div>}
                {preview && (
                  <>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 style={{ fontSize: 16 }}>Warning list before extraction</h2><p>Check these before building the collated documents.</p></div>
                      </div>
                      <div className="ex-warn-grid">
                        <div className={`ex-warn ${preview.warnings.allocatedMissingCount ? "" : "is-ok"}`}>
                          <h4>Missing submissions <span>{preview.warnings.allocatedMissingCount}</span></h4>
                          {preview.warnings.missing.length ? (
                            <ul>
                              {preview.warnings.missing.map((item, index) => (
                                <li key={index}>{item.class_label} · {item.subject_name} · {item.category} — {item.teacher_name || "No teacher allocated"}</li>
                              ))}
                              {preview.warnings.allocatedMissingCount > preview.warnings.missing.length && <li>and {preview.warnings.allocatedMissingCount - preview.warnings.missing.length} more…</li>}
                            </ul>
                          ) : <p className="ex-muted">None for allocated subjects.</p>}
                        </div>
                        <div className={`ex-warn ${preview.warnings.unallocatedCount ? "" : "is-ok"}`}>
                          <h4>No teacher allocated <span>{preview.warnings.unallocatedCount}</span></h4>
                          {preview.warnings.unallocated.length ? (
                            <ul>{preview.warnings.unallocated.map((item, index) => <li key={index}>{item.class_label} · {item.subject_name}</li>)}</ul>
                          ) : <p className="ex-muted">Every subject has a teacher.</p>}
                        </div>
                        <div className={`ex-warn ${preview.warnings.pdfCount ? "" : "is-ok"}`}>
                          <h4>PDF-only — print separately <span>{preview.warnings.pdfCount}</span></h4>
                          {preview.warnings.pdfOnly.length ? (
                            <ul>{preview.warnings.pdfOnly.map((item, index) => <li key={index}>{item.class_label} · {item.subject_name} · {item.category} — {item.teacher_name} ({item.file_name || "PDF"})</li>)}</ul>
                          ) : <p className="ex-muted">No PDF-only submissions.</p>}
                        </div>
                        <div className={`ex-warn ${preview.warnings.lateCount ? "" : "is-ok"}`}>
                          <h4>Late submissions <span>{preview.warnings.lateCount}</span></h4>
                          {preview.warnings.late.length ? (
                            <ul>{preview.warnings.late.map((item, index) => <li key={index}>{item.class_label} · {item.subject_name} · {item.category} — {item.teacher_name} · {formatDateTime(item.submitted_at)}</li>)}</ul>
                          ) : <p className="ex-muted">No late submissions.</p>}
                        </div>
                      </div>
                    </div>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 style={{ fontSize: 16 }}>Grouped Word documents ({selectedPreviewGroupCount} files)</h2><p>{preview.academic_session} · {preview.term}. Each document contains its own cover, index and subject sections.</p></div>
                      </div>
                      <div className="ex-group-grid">
                        {Object.keys(preview.warnings.groups || {}).map((level) => {
                          const group = preview.warnings.groups[level];
                          return (
                            <details key={level} className="ex-group">
                              <summary>{group.title}<span>{group.CA.submissions + group.Exam.submissions} submitted</span></summary>
                              <p><strong>CA (CA1 &amp; CA2):</strong> {group.CA.submissions} submitted · {group.CA.missing} missing · {group.CA.pdf} PDF-only · {group.CA.late} late</p>
                              <p><strong>Exam:</strong> {group.Exam.submissions} submitted · {group.Exam.missing} missing · {group.Exam.pdf} PDF-only · {group.Exam.late} late</p>
                            </details>
                          );
                        })}
                      </div>
                      <div style={{ marginTop: 12 }}>
                        <button type="button" className="ex-btn ex-btn-block" onClick={() => void downloadExtraction()} disabled={extracting}>
                          <Download size={17} aria-hidden /> {extracting ? "Building grouped Word documents…" : "Download grouped Word documents (.zip)"}
                        </button>
                        <p className="ex-muted" style={{ marginTop: 8 }}>The warning list above stays visible before you download. Files are private and streamed after server-side permission checks; every download is recorded in the audit log.</p>
                      </div>
                    </div>
                  </>
                )}
              </div>
            )}

            {tab === "settings" && canManage && (
              <div className="ex-stack">
                <div className="ex-section-head">
                  <div>
                    <h2>Collation settings</h2>
                    <p>Set deadlines for any term, manage exam officers/admins, and review the audit log.</p>
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadSetup()}><RefreshCw size={14} aria-hidden /> Refresh</button>
                </div>
                {setupLoading && !setup && <div className="ex-card ex-loading">Loading settings…</div>}
                {setupError && !setup && <div className="ex-card"><div className="ex-error">{setupError}</div><button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} onClick={() => void loadSetup()}>Retry</button></div>}
                {setup && (
                  <>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 style={{ fontSize: 16 }}>Category deadlines</h2><p>Deadlines end at 23:59 Africa/Lagos on the chosen date. After the deadline teachers cannot replace; only management can unlock or return.</p></div>
                      </div>
                      <div className="ex-field">
                        <label htmlFor="examSetupTerm">Term</label>
                        <select id="examSetupTerm" value={setupTerm} onChange={(event) => setSetupTerm(event.target.value)}>
                          {setupTermOptions.map((term) => <option key={`${term.session}|${term.term}`} value={term.term}>{term.session} · {term.term}{term.status ? ` (${term.status})` : ""}</option>)}
                        </select>
                      </div>
                      <div style={{ marginTop: 8 }}>
                        {CATS.map((cat) => {
                          const key = `${setupTerm}|${cat}`;
                          const existing = (setup.deadlines || []).find((d) => d.session === setup.academic_session && d.term === setupTerm && d.category === cat);
                          return (
                            <div key={cat} className="ex-deadline-row">
                              <b>{cat}</b>
                              <input type="date" aria-label={`${cat} deadline for ${setupTerm}`} value={deadlineEdits[key] || ""} onChange={(event) => setDeadlineEdits((current) => ({ ...current, [key]: event.target.value }))} />
                              <button type="button" className="ex-btn ex-btn-small" disabled={savingDeadline === cat} onClick={() => void saveDeadline(cat)}>{savingDeadline === cat ? "Saving…" : existing ? "Update" : "Set"}</button>
                              {existing && <span style={{ gridColumn: "2 / -1" }}>Saved: {formatDate(existing.deadline_at)} · 23:59 Lagos</span>}
                            </div>
                          );
                        })}
                      </div>
                    </div>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 style={{ fontSize: 16 }}>Exam officers / admins</h2><p>Proprietor and Vice Principal always have extraction and management access. Add another staff account as exam officer/admin here.</p></div>
                      </div>
                      <div className="ex-field">
                        <label htmlFor="examOfficerSelect">Add staff account</label>
                        <select id="examOfficerSelect" value={officerSelect} onChange={(event) => setOfficerSelect(event.target.value)}>
                          <option value="">Select a staff member…</option>
                          {staffChoices.map((person) => <option key={person.person_id} value={person.person_id}>{person.full_name}{person.staff_number ? ` · ${person.staff_number}` : ""}{person.designation ? ` — ${person.designation}` : ""}</option>)}
                        </select>
                      </div>
                      <button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} disabled={!officerSelect || Boolean(savingOfficer)} onClick={() => void toggleOfficer(officerSelect, true)}><ShieldCheck size={14} aria-hidden /> Make exam officer</button>
                      <div className="ex-officers">
                        {(setup.officers || []).map((officer) => (
                          <span key={officer.person_id} className="ex-officer-chip">{officer.full_name}<button type="button" aria-label={`Remove ${officer.full_name} as exam officer`} disabled={Boolean(savingOfficer)} onClick={() => void toggleOfficer(officer.person_id, false)}>×</button></span>
                        ))}
                        {(setup.officers || []).length === 0 && <span className="ex-muted">No additional exam officers yet.</span>}
                      </div>
                    </div>
                    <div className="ex-card">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 style={{ fontSize: 16 }}>Audit log</h2><p>Uploads, replacements, vetting, returns, deadlines, officer changes and downloads.</p></div>
                      </div>
                      <div className="ex-audit-list">
                        {(setup.audit || []).length === 0 && <p className="ex-muted">No audit entries yet.</p>}
                        {(setup.audit || []).map((entry) => {
                          const detail = entry.detail || {};
                          const detailText = typeof detail.note === "string" && detail.note ? detail.note
                            : typeof detail.file_name === "string" && detail.file_name ? `${detail.file_name}${detail.version ? ` · v${detail.version}` : ""}`
                            : typeof detail.deadline_date === "string" ? `Deadline ${detail.deadline_date}`
                            : typeof detail.kind === "string" ? String(detail.kind)
                            : Object.keys(detail).length ? JSON.stringify(detail).slice(0, 100) : "";
                          return (
                            <div key={entry.id} className="ex-audit-row">
                              <div><strong>{entry.action.replace(/_/g, " ")}</strong><br />{entry.actor_name}{entry.term ? ` · ${entry.term}` : ""}{entry.category ? ` · ${entry.category}` : ""}{detailText ? ` · ${detailText}` : ""}</div>
                              <span>{formatDateTime(entry.created_at)}</span>
                            </div>
                          );
                        })}
                      </div>
                    </div>
                  </>
                )}
              </div>
            )}
          </div>

          <footer className="sp-foot">
            <span>{actor?.full_name || "Staff member"} · {actor?.designation || "Staff"}</span>
            <button className="sp-btn sp-btn-ghost" type="button" onClick={() => void signOut()}><LogOut size={15} aria-hidden /> Sign out</button>
          </footer>
        </div>
      </main>

      <nav className="sp-dock" aria-label="School modules">
        <a className="sp-dock-item" href="/workspace" aria-current="page"><LayoutGrid size={19} aria-hidden /><span>Dashboard</span></a>
        <a className="sp-dock-item" href={getModuleLaunchUrl("centralRegistry")}><Users size={19} aria-hidden /><span>Registry</span></a>
        <a className="sp-dock-item" href={getModuleLaunchUrl("results")}><FileText size={19} aria-hidden /><span>Results</span></a>
      </nav>

      {form && (
        <div className="ex-modal-overlay" role="presentation" onClick={(event) => { if (event.target === event.currentTarget && !submitting) setForm(null); }}>
          <div className="ex-modal" role="dialog" aria-modal="true" aria-labelledby="examSubmitTitle">
            <div className="ex-modal-head">
              <div>
                <h3 id="examSubmitTitle">{form.slot.submission ? "Replace" : "Submit"} {form.slot.category} — {form.slot.subject_name}</h3>
                <p>{form.slot.class_label} · {me?.academic_session} · {me?.term} · CA1, CA2 and Exam only (no CA3 slot)</p>
              </div>
              <button className="ex-close" type="button" aria-label="Close" onClick={() => setForm(null)} disabled={submitting}><X size={18} aria-hidden /></button>
            </div>
            <div className={`ex-deadline ${deadlineState(form.slot.deadline_at).closed && !form.slot.submission?.unlocked && form.slot.submission?.vetting_status !== "returned" ? "is-closed" : ""}`}>
              <b>{form.slot.category} deadline</b>
              <strong>{form.slot.deadline_at ? formatDate(form.slot.deadline_at) : "Not set"}</strong>
              <span>{deadlineState(form.slot.deadline_at).label}{form.slot.deadline_at ? " · 23:59 Africa/Lagos" : ""}</span>
            </div>
            <div className="ex-field">
              <label>How are you submitting?</label>
              <div className="ex-method-row">
                {(["text", "docx", "pdf"] as const).map((method) => (
                  <button key={method} type="button" className={`ex-method ${form.method === method ? "is-active" : ""}`} onClick={() => { setForm({ ...form, method, file: null }); setFormError(""); }}>
                    {method === "text" ? "Type / paste text" : method === "docx" ? "Word (.docx)" : "PDF"}
                  </button>
                ))}
              </div>
            </div>
            {form.method === "text" ? (
              <div className="ex-field">
                <label htmlFor="examQuestionText">Questions</label>
                <textarea id="examQuestionText" value={form.text} onChange={(event) => setForm({ ...form, text: event.target.value })} placeholder="Type or paste the questions here." />
              </div>
            ) : (
              <div className="ex-field">
                <label htmlFor="examQuestionFile">{form.method === "docx" ? "Upload Word document (.docx)" : "Upload PDF (.pdf)"}</label>
                <input id="examQuestionFile" type="file" accept={form.method === "docx" ? ".docx" : ".pdf"} onChange={(event) => setForm({ ...form, file: event.target.files?.[0] || null })} />
                <span className="ex-file-note">One file up to 4 MB. {form.method === "pdf" ? "PDFs are listed in the collation index as “PDF — print separately”." : "Word content merges into the grouped collation document."}</span>
                {form.slot.submission?.file_name && <span className="ex-file-note">Current file: {form.slot.submission.file_name}</span>}
              </div>
            )}
            {form.slot.submission && <p className="ex-muted" style={{ marginTop: 8 }}>Replacing keeps the earlier version in history. You can replace only before the deadline, or when management unlocks the slot.</p>}
            {formError && <div className="ex-error">{formError}</div>}
            <div className="ex-modal-actions">
              <button type="button" className="ex-btn ex-btn-ghost" onClick={() => setForm(null)} disabled={submitting}>Cancel</button>
              <button type="button" className="ex-btn" onClick={() => void submitForm()} disabled={submitting}>
                {submitting ? "Submitting…" : <><CheckCircle2 size={15} aria-hidden /> {form.slot.submission ? "Submit replacement" : "Submit questions"}</>}
              </button>
            </div>
          </div>
        </div>
      )}

      {vet && (
        <div className="ex-modal-overlay" role="presentation" onClick={(event) => { if (event.target === event.currentTarget && !vetBusy) setVet(null); }}>
          <div className="ex-modal" role="dialog" aria-modal="true" aria-labelledby="examVetTitle">
            <div className="ex-modal-head">
              <div>
                <h3 id="examVetTitle">{vet.row.class_label} · {vet.row.subject_name} — {vet.category}</h3>
                <p>{vet.cell.teacher_name} · submitted {formatDateTime(vet.cell.submitted_at)}{vet.cell.late ? " · LATE" : ""} · {vet.cell.status === "returned" ? "Returned" : vet.cell.vetting_status === "vetted" ? "Vetted" : "Submitted"}</p>
              </div>
              <button className="ex-close" type="button" aria-label="Close" onClick={() => setVet(null)} disabled={Boolean(vetBusy)}><X size={18} aria-hidden /></button>
            </div>
            {vet.cell.vetting_note && <p className="ex-muted" style={{ marginBottom: 8 }}>Current note: {vet.cell.vetting_note}</p>}
            <div className="ex-field">
              <label htmlFor="examVetNote">Note (required when returning for correction)</label>
              <textarea id="examVetNote" style={{ minHeight: 100 }} value={vetNote} onChange={(event) => setVetNote(event.target.value)} placeholder="Example: Question 4 repeats Question 2. Correct and resubmit." />
            </div>
            {vetError && <div className="ex-error">{vetError}</div>}
            <div className="ex-modal-actions">
              <button type="button" className="ex-btn ex-btn-small" disabled={Boolean(vetBusy)} onClick={() => void vetAction("vetted")}><CheckCircle2 size={14} aria-hidden /> Mark Vetted</button>
              <button type="button" className="ex-btn ex-btn-small ex-btn-danger" disabled={Boolean(vetBusy)} onClick={() => void vetAction("returned")}><AlertCircle size={14} aria-hidden /> Return for correction</button>
              <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" disabled={Boolean(vetBusy)} onClick={() => void vetAction("unlock")}><Lock size={14} aria-hidden /> Unlock after deadline</button>
              <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" disabled={Boolean(vetBusy)} onClick={() => setVet(null)}>Cancel</button>
            </div>
          </div>
        </div>
      )}

      {toast && <div className={`ex-toast ${toast.error ? "is-error" : ""}`} role="status">{toast.text}</div>}
    </>
  );
}
