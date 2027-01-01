"use client";

import Link from "next/link";
import { useCallback, useEffect, useMemo, useRef, useState } from "react";
import {
  AlertCircle, ArrowLeft, CheckCircle2, Clock, Download, FileText, LayoutGrid, Lock,
  LogOut, RefreshCw, Search, Settings, ShieldCheck, Upload, Users, X,
} from "lucide-react";
import { getModuleLaunchUrl } from "../../data/portal-config";
import { Sheet, SheetHead, StaffAvatar, StaffProfileDialog } from "./StaffProfile";

const CATS = ["CA1", "CA2", "Exam"] as const;
type Cat = (typeof CATS)[number];

type Actor = {
  person_id: string; full_name: string; staff_number: string; photo_url?: string | null; designation: string;
  academic_session: string; term: string; term_status: string;
  is_management: boolean; is_exam_officer: boolean; can_manage: boolean; can_extract: boolean;
  class_teacher_of?: { class_key: string; class_label: string; stage_code?: string }[];
};
type Deadline = { category: string; deadline_at: string | null };
type VersionInfo = {
  version: number; input_method: string; file_name: string | null; submitted_at: string;
  late: boolean; teacher_name: string; text_content?: string | null;
};
type SubmissionInfo = {
  id: string; teacher_name: string; submitted_at: string; submitted_date: string;
  input_method: "text" | "docx" | "pdf"; file_name: string | null; version: number; late: boolean;
  vetting_status: string; vetting_note: string | null; vetted_at?: string | null; vetted_by_name?: string | null;
  unlocked: boolean; text_content: string | null; versions: VersionInfo[];
};
type MeSlot = {
  class_key: string; class_label: string; subject_index: number; subject_name: string;
  category: Cat; categories?: Cat[]; deadline_at: string | null; deadline_reached: boolean; locked: boolean;
  can_submit: boolean; submission: SubmissionInfo | null;
};
type MeData = { ok: boolean; code?: string; actor: Actor; academic_session: string; term: string; deadlines: Deadline[]; subjects: MeSlot[] };
type DashCell = {
  status: string; submitted_at: string; submitted_date: string; teacher_name: string;
  late: boolean; vetting_status: string; vetting_note: string | null; unlocked: boolean; submission_id: string;
  version?: number; input_method?: string; file_name?: string | null;
};
type DashRow = {
  class_key: string; class_label: string; subject_index: number; subject_name: string;
  teacher_name: string | null; class_teacher_name?: string | null; categories?: Cat[];
  unallocated: boolean; cells: Record<Cat, DashCell | null>;
};
type DashData = { ok: boolean; code?: string; actor: Actor; academic_session: string; term: string; deadlines: Deadline[]; rows: DashRow[] };
type GroupStats = { applicable?: boolean; subjects: number; submissions: number; missing: number; pdf: number; late: number };
type Groups = Record<string, { level: string; title: string; CA: GroupStats; Exam: GroupStats }>;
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
type HistoryEntry = { id: number; created_at: string; action: string; actor_name: string; note: string; decision: string; version?: number | null };
type SubmissionDetail = {
  id: string; class_label: string; subject_name: string; category: Cat; teacher_name: string;
  input_method: "text" | "docx" | "pdf"; file_name: string | null; text_content: string | null;
  submitted_at: string; late: boolean; version: number; unlocked: boolean;
  vetting_status: string; vetting_note: string | null; vetted_at: string | null;
  versions: VersionInfo[]; history: HistoryEntry[];
};
type SubmitForm = { slot: MeSlot; method: "text" | "docx" | "pdf"; text: string; file: File | null };
type VetTarget = { row: DashRow; category: Cat; cell: DashCell };
type Receipt = { key: string; category: Cat; version: number; late: boolean; method: string; at: string };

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
function actionLabel(action: string) {
  if (action === "returns") return "Returned for correction";
  if (action === "vetting") return "Approved (vetted)";
  if (action === "unlock") return "Unlocked after deadline";
  if (action === "replacement") return "Replacement uploaded";
  if (action === "upload") return "Uploaded";
  if (action === "deadline_set") return "Deadline set";
  if (action === "downloads") return "Downloaded";
  if (action === "delete") return "Deleted by management";
  return action.replace(/_/g, " ");
}
function errorText(code?: string) {
  const map: Record<string, string> = {
    STAFF_SESSION_REQUIRED: "Your Staff Portal session has ended. Sign in again to continue.",
    FORBIDDEN: "Your account does not have permission for this action.",
    SLOT_LOCKED: "The deadline has been reached. This slot is locked — ask management to unlock it.",
    NOT_ALLOCATED: "You are not allocated to this class and subject.",
    CATEGORY_NOT_REQUIRED: "Creche to Primary 5 classes submit Exam questions only — CA1 and CA2 do not apply.",
    CONTENT_REQUIRED: "Type or paste the questions before submitting.",
    FILE_REQUIRED: "Choose a Word (.docx) or PDF file to upload.",
    INVALID_FILE_TYPE: "Choose a .docx Word file or a .pdf file.",
    FILE_TOO_LARGE: "The file is bigger than 4 MB. Please choose a smaller file.",
    FILE_STORAGE_UNAVAILABLE: "The file could not be stored. Tap Retry — your selection is still here.",
    SUBMIT_FAILED: "The submission could not be saved. Tap Retry — your selection is still here.",
    NOTE_REQUIRED: "Write a note explaining what needs correcting.",
    SUBMISSION_NOT_FOUND: "That submission no longer exists. Refresh the dashboard.",
    INVALID_SUBMISSION: "That submission could not be identified. Refresh the dashboard and try again.",
    INVALID_DATE: "Choose a valid deadline date.",
    EXTRACTION_FAILED: "The collated documents could not be built. Try again.",
    EXAM_SERVICE_UNAVAILABLE: "The Examination Collation service is temporarily unavailable. Try again shortly.",
    NETWORK: "The upload could not reach the school server. Check your connection and tap Retry — your entry is still here.",
    BAD_RESPONSE: "The server sent an unexpected reply. Tap Retry — your entry is still here.",
  };
  return map[code || ""] || "That action could not be completed. Please try again.";
}

async function readJson(url: string, init?: RequestInit) {
  const response = await fetch(url, { ...noStoreFetch, ...init });
  const payload = await response.json().catch(() => ({ ok: false, code: "BAD_RESPONSE" }));
  if (response.status === 401) throw Object.assign(new Error("STAFF_SESSION_REQUIRED"), { code: "STAFF_SESSION_REQUIRED", payload });
  return payload;
}

/** XHR upload so the teacher sees live progress and never leaves the Collation Centre. */
function uploadSubmission(formData: FormData, onProgress: (pct: number) => void, onSaving: () => void) {
  return new Promise<{ status: number; body: { ok?: boolean; code?: string; version?: number; late?: boolean } }>((resolve) => {
    try {
      const xhr = new XMLHttpRequest();
      xhr.open("POST", "/api/exams/submit", true);
      xhr.withCredentials = true;
      xhr.timeout = 120000;
      xhr.setRequestHeader("Accept", "application/json");
      xhr.upload.onprogress = (event) => {
        if (event.lengthComputable && event.total > 0) {
          const pct = Math.min(100, Math.round((event.loaded / event.total) * 100));
          onProgress(pct);
          if (pct >= 100) onSaving();
        }
      };
      xhr.upload.onload = () => { onProgress(100); onSaving(); };
      xhr.onload = () => {
        let body: { ok?: boolean; code?: string; version?: number; late?: boolean } = {};
        try { body = xhr.responseText ? JSON.parse(xhr.responseText) : {}; } catch { body = { ok: false, code: xhr.status === 413 ? "FILE_TOO_LARGE" : "BAD_RESPONSE" }; }
        resolve({ status: xhr.status, body });
      };
      xhr.onerror = () => resolve({ status: 0, body: { ok: false, code: "NETWORK" } });
      xhr.ontimeout = () => resolve({ status: 0, body: { ok: false, code: "NETWORK" } });
      xhr.send(formData);
    } catch {
      resolve({ status: 0, body: { ok: false, code: "NETWORK" } });
    }
  });
}

function slotKey(slot: { class_key: string; subject_index: number; category: string }) {
  return `${slot.class_key}:${slot.subject_index}:${slot.category}`;
}
function draftKey(slot: { class_key: string; subject_index: number; category: string }) {
  return `wts-exam-draft:${slotKey(slot)}`;
}
function categoriesOf(row: DashRow): Cat[] {
  const list = Array.isArray(row.categories) && row.categories.length ? row.categories : CATS;
  return list.filter((cat): cat is Cat => (CATS as readonly string[]).includes(cat));
}
function cellState(row: DashRow, cat: Cat): "na" | "unallocated" | "missing" | "submitted" | "returned" | "vetted" {
  if (!categoriesOf(row).includes(cat)) return "na";
  if (row.unallocated) return "unallocated";
  const cell = row.cells?.[cat] || null;
  if (!cell) return "missing";
  if (cell.vetting_status === "returned" || cell.status === "returned") return "returned";
  return cell.vetting_status === "vetted" ? "vetted" : "submitted";
}
type SectionKey = "primary" | "jss" | "ss";
function sectionOf(classKey: string): SectionKey {
  const key = String(classKey || "").toLowerCase();
  return key.startsWith("jss") ? "jss" : key.startsWith("ss") ? "ss" : "primary";
}
const SECTION_TABS: { key: "all" | SectionKey; label: string }[] = [
  { key: "all", label: "All" },
  { key: "primary", label: "Primary" },
  { key: "jss", label: "JSS" },
  { key: "ss", label: "SS" },
];
function rowIsOutstanding(row: DashRow): boolean {
  if (row.unallocated) return true;
  return categoriesOf(row).some((cat) => {
    const state = cellState(row, cat);
    return state === "missing" || state === "returned";
  });
}
function rowIsSubmitted(row: DashRow): boolean {
  if (row.unallocated) return false;
  return categoriesOf(row).every((cat) => {
    const state = cellState(row, cat);
    return state === "submitted" || state === "vetted";
  });
}

function DashRowCard({ row, canManage, onOpen }: {
  row: DashRow; canManage: boolean; onOpen: (row: DashRow, cat: Cat, cell: DashCell) => void;
}) {
  const cats = categoriesOf(row);
  return (
<div className="ex-dash-row">
      <div className="ex-dash-top">
        <div>
          <strong>{row.subject_name}</strong>
          <span>{row.class_label}{row.class_teacher_name ? ` · Class teacher: ${row.class_teacher_name}` : ""}</span>
        </div>
        <span className={`ex-teacher-cell ${row.unallocated ? "is-unallocated" : ""}`}>{row.unallocated ? "No teacher allocated" : row.teacher_name}</span>
      </div>
      <div className={`ex-cells ${cats.length === 1 ? "is-single" : ""}`}>
        {CATS.filter((cat) => cats.includes(cat)).map((cat) => {
          const cell = row.cells?.[cat] || null;
          const state = cellState(row, cat);
          const cls = state === "unallocated" ? "is-unallocated" : state === "missing" ? "is-missing" : state === "returned" ? "is-returned" : "is-submitted";
          const text = state === "unallocated" ? "—" : state === "missing" ? "Not submitted" : state === "returned" ? "Returned" : state === "vetted" ? "Vetted" : "Submitted";
          const clickable = canManage && Boolean(cell);
          return (
            <button
              key={cat}
              type="button"
              className={`ex-cell ${cls} ${clickable ? "is-clickable" : ""}`}
              disabled={!clickable}
              onClick={() => { if (cell) onOpen(row, cat, cell); }}
              aria-label={`${row.class_label} ${row.subject_name} ${cat}: ${text}${cell ? ` — ${cell.teacher_name}, ${formatShortDate(cell.submitted_date)}` : ""}`}
            >
              <small>{cat}</small>
              <strong>{text}</strong>
              {cell && <em>{cell.teacher_name} · {formatShortDate(cell.submitted_date)}</em>}
              {cell?.late && <span className="ex-badge ex-badge-late" style={{ marginTop: 3 }}>Late</span>}
              {state === "vetted" && <span className="ex-badge ex-badge-vetted" style={{ marginTop: 3 }}>Vetted</span>}
              {cell?.unlocked && state !== "returned" && <span className="ex-badge ex-badge-lock" style={{ marginTop: 3 }}>Unlocked</span>}
              {state === "returned" && canManage && cell?.vetting_note && <span className="ex-cell-note">{cell.vetting_note}</span>}
              {row.unallocated && <em>{cats.length === 1 ? "Exam only" : "No teacher"}</em>}
            </button>
          );
        })}
      </div>
    </div>
  );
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
  const [sectionFilter, setSectionFilter] = useState<"all" | SectionKey>("all");
  const [boardView, setBoardView] = useState<"outstanding" | "submitted">("outstanding");
  const [query, setQuery] = useState("");
  const [openTeachers, setOpenTeachers] = useState<Record<string, boolean>>({});
  const [showAllTeachers, setShowAllTeachers] = useState(false);
  const [showUnallocated, setShowUnallocated] = useState(false);
  const [openClass, setOpenClass] = useState<string | null>(null);
  const [visibleRows, setVisibleRows] = useState(40);

  const [preview, setPreview] = useState<PreviewData | null>(null);
  const [previewLoading, setPreviewLoading] = useState(false);
  const [previewError, setPreviewError] = useState("");
  const [extracting, setExtracting] = useState("");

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
  const [progress, setProgress] = useState(0);
  const [stage, setStage] = useState<"uploading" | "saving">("uploading");
  const [formError, setFormError] = useState("");
  const [recent, setRecent] = useState<Receipt | null>(null);
  const [vet, setVet] = useState<VetTarget | null>(null);
  const [vetNote, setVetNote] = useState("");
  const [vetBusy, setVetBusy] = useState("");
  const [vetError, setVetError] = useState("");
  const [detail, setDetail] = useState<{ loading: boolean; error?: string; submission?: SubmissionDetail } | null>(null);
  const [profileOpen, setProfileOpen] = useState(false);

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

  // Deadlines only for the categories this teacher actually has slots for.
  const myCategories = useMemo(() => {
    const set = new Set<string>();
    for (const slot of me?.subjects || []) for (const cat of (slot.categories || [slot.category])) set.add(cat);
    for (const d of me?.deadlines || []) set.add(d.category);
    return CATS.filter((cat) => set.has(cat));
  }, [me]);
  const examOnly = useMemo(() => {
    const slots = me?.subjects || [];
    return slots.length > 0 && slots.every((slot) => (slot.categories || [slot.category]).length === 1);
  }, [me]);

  const deadlineByCat = useMemo(() => {
    const map = new Map<string, string | null>();
    for (const cat of CATS) {
      const found = (me?.deadlines || []).find((d) => d.category === cat);
      if (found) map.set(cat, found.deadline_at || null);
    }
    return map;
  }, [me]);

  // Keep typed text and the chosen method per slot, so a reload or picker return never loses work.
  useEffect(() => {
    if (!form || submitting) return;
    try { sessionStorage.setItem(draftKey(form.slot), JSON.stringify({ method: form.method, text: form.text })); } catch { /* storage unavailable */ }
  }, [form, submitting]);

  function openSubmit(slot: MeSlot) {
    const existing = slot.submission;
    let draft: { method?: string; text?: string } | null = null;
    try { draft = JSON.parse(sessionStorage.getItem(draftKey(slot)) || "null"); } catch { draft = null; }
    const method = (draft?.method === "docx" || draft?.method === "pdf" || draft?.method === "text") ? draft.method : (existing?.input_method || "text");
    setForm({
      slot,
      method,
      text: typeof draft?.text === "string" ? draft.text : (existing?.input_method === "text" ? existing.text_content || "" : ""),
      file: null,
    });
    setFormError(""); setProgress(0); setStage("uploading");
  }

  function closeForm() {
    if (submitting) return;
    setForm(null); setFormError(""); setProgress(0);
  }

  async function submitForm(keepOpenOnError = false) {
    void keepOpenOnError;
    if (!form || submitting) return;
    const { slot } = form;
    if (form.method === "text" && !form.text.trim()) { setFormError(errorText("CONTENT_REQUIRED")); return; }
    if (form.method !== "text" && !form.file) { setFormError(errorText("FILE_REQUIRED")); return; }
    setSubmitting(true); setProgress(0); setStage("uploading"); setFormError("");
    const fd = new FormData();
    fd.append("class_key", slot.class_key);
    fd.append("subject_index", String(slot.subject_index));
    fd.append("category", slot.category);
    fd.append("input_method", form.method);
    if (form.method === "text") fd.append("text_content", form.text);
    else if (form.file) fd.append("file", form.file, form.file.name);
    const result = await uploadSubmission(fd, (pct) => setProgress(pct), () => setStage("saving"));
    const code = result.body?.code;
    if (result.status === 401 || code === "STAFF_SESSION_REQUIRED") {
      setFormError("Your Staff Portal session has ended. Sign in again in another tab, then tap Retry — your text and file are still here.");
      setSubmitting(false); return;
    }
    if (!result.body?.ok) {
      setFormError(errorText(code || (result.status >= 500 ? "SUBMIT_FAILED" : "BAD_RESPONSE")));
      setSubmitting(false); return;
    }
    const receipt: Receipt = { key: slotKey(slot), category: slot.category, version: Number(result.body.version || 1), late: Boolean(result.body.late), method: form.method, at: new Date().toISOString() };
    try { sessionStorage.removeItem(draftKey(slot)); } catch { /* ignore */ }
    setForm(null); setSubmitting(false); setProgress(0); setRecent(receipt);
    notify(`Submitted ${slot.category} for ${slot.class_label} ${slot.subject_name} (version ${receipt.version}${receipt.late ? " · late" : ""}).`);
    await loadMe();
  }

  async function manageAction(action: string, payload: Record<string, unknown>) {
    const result = await readJson("/api/exams/manage", {
      method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action, payload }),
    }) as { ok: boolean; code?: string };
    return result;
  }

  async function openReview(row: DashRow, category: Cat, cell: DashCell) {
    setVet({ row, category, cell });
    setVetNote(cell.vetting_note || "");
    setVetError("");
    setDetail({ loading: true });
    try {
      const data = await readJson(`/api/exams?view=submission&id=${encodeURIComponent(cell.submission_id)}`) as { ok: boolean; code?: string; submission?: SubmissionDetail };
      if (!data?.ok || !data.submission) throw Object.assign(new Error(data?.code || "FAILED"), { code: data?.code });
      setDetail({ loading: false, submission: data.submission });
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true);
      setDetail({ loading: false, error: errorText(code) });
    }
  }

  async function vetAction(kind: "vetted" | "returned" | "unlock") {
    if (!vet || vetBusy) return;
    setVetError("");
    if (kind === "returned" && !vetNote.trim()) { setVetError("Write the reason explaining what needs correction."); return; }
    setVetBusy(kind);
    try {
      const action = kind === "unlock" ? "unlock" : "vet";
      const payload = kind === "unlock"
        ? { submission_id: vet.cell.submission_id, note: vetNote.trim() }
        : { submission_id: vet.cell.submission_id, decision: kind, note: vetNote.trim() };
      const result = await manageAction(action, payload);
      if (!result?.ok) { setVetError(errorText(result?.code)); return; }
      setVet(null); setVetNote(""); setDetail(null);
      notify(kind === "vetted" ? "Approved (vetted)." : kind === "returned" ? "Rejected and returned to the teacher with your reason." : "Unlocked for replacement.");
      await loadDashboard();
      if (me) await loadMe();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else setVetError(errorText(code));
    } finally { setVetBusy(""); }
  }

  async function deleteSubmission() {
    if (!vet || vetBusy) return;
    setVetError("");
    if (!vetNote.trim()) { setVetError("Write the reason for deleting this submission."); return; }
    const label = `${vet.row.class_label} · ${vet.row.subject_name} — ${vet.category}`;
    if (!window.confirm(`Delete the ${label} submission by ${vet.cell.teacher_name}? This cannot be undone.`)) return;
    setVetBusy("delete");
    try {
      const result = await manageAction("delete", { submission_id: vet.cell.submission_id, note: vetNote.trim() });
      if (!result?.ok) { setVetError(errorText(result?.code)); return; }
      setVet(null); setVetNote(""); setDetail(null);
      notify("Submission deleted.");
      await loadDashboard();
      if (me) await loadMe();
    } catch (error) {
      const code = (error as { code?: string })?.code;
      if (code === "STAFF_SESSION_REQUIRED") setSessionRequired(true); else setVetError(errorText(code));
    } finally { setVetBusy(""); }
  }

  async function downloadExtraction(level?: string, group?: "CA" | "Exam") {
    const key = level && group ? `${level}:${group}` : "zip";
    if (extracting) return;
    setExtracting(key);
    try {
      const query = level && group ? `?level=${encodeURIComponent(level)}&group=${group}` : "";
      const response = await fetch(`/api/exams/extract${query}`, noStoreFetch);
      if (response.status === 401) { setSessionRequired(true); return; }
      if (!response.ok) throw new Error("EXTRACTION_FAILED");
      const blob = await response.blob();
      const disposition = response.headers.get("Content-Disposition") || "";
      const match = /filename="([^"]+)"/.exec(disposition);
      const name = match?.[1] || (level && group ? `WTS-${level}-${group}.docx` : "WTS-Exam-Collation.zip");
      const url = URL.createObjectURL(blob);
      const anchor = document.createElement("a");
      anchor.href = url; anchor.download = name; document.body.appendChild(anchor); anchor.click(); anchor.remove();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
      notify(level && group ? `${name} downloaded.` : "Grouped Word documents downloaded.");
    } catch { notify(errorText("EXTRACTION_FAILED"), true); }
    finally { setExtracting(""); }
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

  /* ── Collation dashboard model (status only; never question contents) ─────────────── */
  const dashModel = useMemo(() => {
    const rows = dash?.rows || [];
    const allocated = rows.filter((r) => !r.unallocated);
    const unallocatedRows = rows.filter((r) => r.unallocated);

    const stats = CATS.map((cat) => {
      const forCat = rows.filter((r) => categoriesOf(r).includes(cat));
      const expected = forCat.filter((r) => !r.unallocated);
      const submitted = expected.filter((r) => cellState(r, cat) !== "missing").length;
      const returned = forCat.filter((r) => cellState(r, cat) === "returned").length;
      const vetted = forCat.filter((r) => cellState(r, cat) === "vetted").length;
      const late = forCat.filter((r) => r.cells?.[cat]?.late).length;
      return {
        cat, applicable: forCat.length > 0, expected: expected.length, submitted,
        missing: expected.length - submitted, returned, vetted, late,
        percent: expected.length ? Math.round((submitted / expected.length) * 100) : 0,
      };
    });

    const classMap = new Map<string, {
      class_key: string; class_label: string; isPrimary: boolean; classTeacherName: string; subjectCount: number;
      cats: { cat: Cat; expected: number; submitted: number; returned: number; missing: number; percent: number }[];
    }>();
    for (const row of rows) {
      const cats = categoriesOf(row);
      if (!classMap.has(row.class_key)) {
        classMap.set(row.class_key, {
          class_key: row.class_key, class_label: row.class_label,
          isPrimary: cats.length === 1 && cats[0] === "Exam",
          classTeacherName: row.class_teacher_name || "", subjectCount: 0, cats: [],
        });
      }
      const entry = classMap.get(row.class_key)!;
      entry.subjectCount += 1;
      if (!entry.classTeacherName && row.class_teacher_name) entry.classTeacherName = row.class_teacher_name;
      for (const cat of cats) {
        let bucket = entry.cats.find((b) => b.cat === cat);
        if (!bucket) { bucket = { cat, expected: 0, submitted: 0, returned: 0, missing: 0, percent: 0 }; entry.cats.push(bucket); }
        if (!row.unallocated) {
          bucket.expected += 1;
          const state = cellState(row, cat);
          if (state !== "missing") bucket.submitted += 1; else bucket.missing += 1;
          if (state === "returned") bucket.returned += 1;
        }
      }
    }
    const classProgress = [...classMap.values()].map((entry) => ({
      ...entry,
      cats: CATS.filter((cat) => entry.cats.some((b) => b.cat === cat)).map((cat) => {
        const b = entry.cats.find((x) => x.cat === cat)!;
        return { ...b, percent: b.expected ? Math.round((b.submitted / b.expected) * 100) : 0 };
      }),
    }));

    const chasingMap = new Map<string, { teacher: string; total: number; returned: number; sections: Record<SectionKey, number>; items: { class_key: string; class_label: string; subject_name: string; category: Cat; returned: boolean; note?: string | null }[] }>();
    for (const row of allocated) {
      const teacher = row.teacher_name || "Unassigned";
      for (const cat of categoriesOf(row)) {
        const state = cellState(row, cat);
        if (state === "missing" || state === "returned") {
          if (!chasingMap.has(teacher)) chasingMap.set(teacher, { teacher, total: 0, returned: 0, sections: { primary: 0, jss: 0, ss: 0 }, items: [] });
          const entry = chasingMap.get(teacher)!;
          entry.items.push({ class_key: row.class_key, class_label: row.class_label, subject_name: row.subject_name, category: cat, returned: state === "returned", note: state === "returned" ? row.cells?.[cat]?.vetting_note || null : null });
          entry.total += 1;
          entry.sections[sectionOf(row.class_key)] += 1;
          if (state === "returned") entry.returned += 1;
        }
      }
    }
    const chasingList = [...chasingMap.values()].sort((a, b) => b.total - a.total || a.teacher.localeCompare(b.teacher));
    const unallocatedItems = unallocatedRows.map((row) => ({ class_label: row.class_label, subject_name: row.subject_name, categories: categoriesOf(row).join(" · ") }));

    const teachers = [...new Set(allocated.map((r) => r.teacher_name || "").filter(Boolean))].sort((a, b) => a.localeCompare(b));
    const classes = [...new Map(rows.map((r) => [r.class_key, r.class_label])).entries()];
    const lateTotal = rows.reduce((sum, r) => sum + categoriesOf(r).filter((c) => r.cells?.[c]?.late).length, 0);
    const returnedTotal = rows.reduce((sum, r) => sum + categoriesOf(r).filter((c) => cellState(r, c) === "returned").length, 0);
    const expectedTotal = stats.reduce((sum, s) => sum + s.expected, 0);
    const submittedTotal = stats.reduce((sum, s) => sum + s.submitted, 0);
    const sectionSummary = ([
      { key: "primary" as const, label: "Primary", note: "Creche–Primary 5" },
      { key: "jss" as const, label: "JSS", note: "JSS 1–3" },
      { key: "ss" as const, label: "SS", note: "SS 1–3" },
    ]).map((sec) => {
      let expected = 0, submitted = 0, outstanding = 0;
      for (const row of rows) {
        if (sectionOf(row.class_key) !== sec.key) continue;
        for (const cat of categoriesOf(row)) {
          if (row.unallocated) { outstanding += 1; continue; }
          expected += 1;
          const state = cellState(row, cat);
          if (state === "missing" || state === "returned") outstanding += 1; else submitted += 1;
        }
      }
      return { ...sec, expected, submitted, outstanding };
    });
    let outstandingSlots = 0, submittedSlots = 0;
    for (const row of rows) {
      for (const cat of categoriesOf(row)) {
        if (row.unallocated) { outstandingSlots += 1; continue; }
        const state = cellState(row, cat);
        if (state === "missing" || state === "returned") outstandingSlots += 1; else submittedSlots += 1;
      }
    }
    return {
      rows, stats, classProgress, chasingList, unallocatedItems, teachers, classes, lateTotal, returnedTotal,
      expectedTotal, submittedTotal, percent: expectedTotal ? Math.round((submittedTotal / expectedTotal) * 100) : 0,
      sectionSummary, outstandingSlots, submittedSlots,
      hasPrimaryOnly: rows.some((r) => categoriesOf(r).length === 1 && categoriesOf(r)[0] === "Exam"),
    };
  }, [dash]);

  const sectionRows = useMemo(() => dashModel.rows.filter((row) =>
    sectionFilter === "all" || sectionOf(row.class_key) === sectionFilter), [dashModel.rows, sectionFilter]);
  const baseRows = useMemo(() => classFilter ? sectionRows.filter((row) => row.class_key === classFilter) : sectionRows, [sectionRows, classFilter]);
  const classMeta = useMemo(() => {
    const map = new Map<string, { label: string; subjects: Set<number>; expected: number; submitted: number; outstanding: number }>();
    for (const row of baseRows) {
      if (!map.has(row.class_key)) map.set(row.class_key, { label: row.class_label, subjects: new Set<number>(), expected: 0, submitted: 0, outstanding: 0 });
      const entry = map.get(row.class_key)!;
      entry.subjects.add(row.subject_index);
      for (const cat of categoriesOf(row)) {
        if (row.unallocated) { entry.outstanding += 1; continue; }
        entry.expected += 1;
        const state = cellState(row, cat);
        if (state === "missing" || state === "returned") entry.outstanding += 1; else entry.submitted += 1;
      }
    }
    return map;
  }, [baseRows]);
  const filteredRows = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) {
      return baseRows.filter((row) => boardView === "outstanding" ? rowIsOutstanding(row) : rowIsSubmitted(row));
    }
    return baseRows.filter((row) => {
      const hay = `${row.class_label} ${row.subject_name} ${row.teacher_name || ""} ${row.class_teacher_name || ""}`.toLowerCase();
      return hay.includes(q);
    });
  }, [baseRows, boardView, query]);
  const classGroups = useMemo(() => {
    const map = new Map<string, DashRow[]>();
    for (const row of filteredRows) {
      if (!map.has(row.class_key)) map.set(row.class_key, []);
      map.get(row.class_key)!.push(row);
    }
    return [...map.entries()];
  }, [filteredRows]);
  useEffect(() => { setVisibleRows(40); }, [query, sectionFilter, boardView, classFilter]);

  const myClasses = actor?.class_teacher_of || [];
  const setupTermOptions = setup?.terms?.length ? setup.terms : (setup ? [{ session: setup.academic_session, term: setup.term, status: actor?.term_status || "open" }] : []);
  const officerIds = new Set((setup?.officers || []).map((o) => o.person_id));
  const staffChoices = (setup?.staff || []).filter((s) => !officerIds.has(s.person_id));
  const previewGroupCount = preview ? Object.keys(preview.warnings.groups || {}).reduce((sum, level) => {
    const g = preview.warnings.groups[level];
    const ca = g.CA.applicable === false ? 0 : (g.CA.subjects ? 1 : 0);
    return sum + ca + (g.Exam.subjects ? 1 : 0);
  }, 0) : 0;
  const activeCats = dashModel.stats.filter((s) => s.applicable);
  const roleLabel = actor?.is_management ? "Management" : actor?.is_exam_officer ? "Exam Officer" : myClasses.length ? "Class teacher" : "Subject teacher";

  if (sessionRequired) {
    return (
      <main className="staffPortalPage schoolSurface examPage">
        <div className="sp-shell">
          <div className="sp-header">
            <div className="sp-header-top"><Link className="sp-brand" href="/workspace"><span className="sp-crest"><img src="/images/logo.webp" alt="" width="48" height="48" /></span><span className="sp-brand-text"><strong>Way to Success</strong><small>STANDARD SCHOOLS</small></span></Link></div>
            <div className="sp-greet"><div className="sp-greet-text"><p>Examination Collation Centre</p><h1>Sign in required</h1></div></div>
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
                <Link className="ex-back" href="/workspace"><ArrowLeft aria-hidden /><span>Staff Portal</span></Link>
                <button className="sp-avatar-btn" type="button" aria-label={`Open ${actor?.full_name || "staff"} profile`} aria-haspopup="dialog" onClick={() => setProfileOpen(true)}>
                  <StaffAvatar name={actor?.full_name} photoUrl={actor?.photo_url} size="md" />
                </button>
              </div>
            </div>
            <div className="sp-greet">
              <div className="sp-greet-text">
                <p>Examination Collation Centre</p>
                <h1>{actor?.full_name || "Staff member"}</h1>
              </div>
            </div>
            <div className="sp-badges">
              <span className="sp-chip sp-chip-role">{actor?.designation || "Staff"}</span>
              {actor && <span className="sp-chip">{actor.academic_session} · {actor.term}</span>}
              {actor && (actor.is_management || actor.is_exam_officer) && <span className="sp-chip">{actor.is_management ? "Management" : "Exam Officer"}</span>}
              {myClasses.map((cls) => <span key={cls.class_key} className="sp-chip">Class teacher · {classLabelOf(cls.class_key, cls.class_label)}</span>)}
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
                    {examOnly ? (
                      <p><strong>Exam questions only.</strong> Creche to Primary 5 class teachers submit the Exam paper for each subject in their class. CA1 and CA2 are handled in class and are never counted against you.</p>
                    ) : (
                      <p>Your allocated subjects, each with CA1, CA2 and Exam (no CA3 slot). Class teachers who are also subject teachers submit only the subjects allocated to them.</p>
                    )}
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadMe()}><RefreshCw size={14} aria-hidden /> Refresh</button>
                </div>
                <div className="ex-card">
                  <p className="ex-section-head" style={{ marginBottom: 8 }}><strong style={{ fontSize: 13, color: "var(--navy)" }}>Category deadlines</strong></p>
                  <div className="ex-deadlines">
                    {myCategories.length === 0 && <span className="ex-muted">No category deadlines apply to your slots yet.</span>}
                    {myCategories.map((cat) => {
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
                  <p className="ex-muted" style={{ marginTop: 8 }}>Replacements are allowed before the category deadline, or when management returns or unlocks a slot. Earlier versions stay in history.</p>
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
                            <p className="ex-muted">{group.slots.length === 1 && group.slots[0]?.category === "Exam" ? "1 slot · Exam only" : `${group.slots.length} slots · ${group.slots.map((s) => s.category).join(", ")}`} · Your allocation</p>
                          </div>
                          <span className="ex-class-pill">{group.slots[0]?.class_label || group.class_key}</span>
                        </div>
                        <div className="ex-slots">
                          {group.slots.map((slot) => {
                            const cat = slot.category;
                            const sub = slot.submission;
                            const status = !sub ? "not submitted" : sub.vetting_status === "returned" ? "returned" : sub.vetting_status === "vetted" ? "vetted" : "submitted";
                            const ds = deadlineState(slot.deadline_at);
                            const key = slotKey(slot);
                            const justSubmitted = recent && recent.key === key;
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
                                    {sub.unlocked && status !== "returned" && <span className="ex-badge ex-badge-lock" style={{ marginLeft: 4 }}><Lock size={10} aria-hidden /> Unlocked by management</span>}
                                    {slot.locked && <span className="ex-badge ex-badge-lock" style={{ marginLeft: 4 }}><Lock size={10} aria-hidden /> Locked</span>}
                                  </>
                                ) : (
                                  <p>{slot.deadline_at ? `Deadline: ${formatDate(slot.deadline_at)} · ${ds.label}` : "No deadline set for this category."}</p>
                                )}
                                {sub && status === "returned" && (
                                  <div className="ex-return-box" role="status">
                                    <strong><AlertCircle size={14} aria-hidden /> Returned for correction</strong>
                                    <p>{sub.vetting_note || "Management asked for a correction on this slot."}</p>
                                    <small>Returned{sub.vetted_at ? ` ${formatDateTime(sub.vetted_at)}` : ""}{sub.vetted_by_name ? ` by ${sub.vetted_by_name}` : ""}. Resubmit before the deadline, or now while the slot stays open for you.</small>
                                  </div>
                                )}
                                {justSubmitted && (
                                  <div className="ex-success-box" role="status">
                                    <CheckCircle2 size={16} aria-hidden />
                                    <div>
                                      <strong>Submitted successfully</strong>
                                      <span>Version {recent.version}{recent.late ? " · late" : ""} · {methodLabel(recent.method)} · {formatDateTime(recent.at)}</span>
                                    </div>
                                  </div>
                                )}
                                <div className="ex-slot-actions">
                                  {sub && sub.input_method !== "text" && (
                                    <a className="ex-btn ex-btn-ghost ex-btn-small" href={`/api/exams/file?id=${sub.id}`}><Download size={14} aria-hidden /> Download</a>
                                  )}
                                  {slot.can_submit ? (
                                    <button type="button" className="ex-btn ex-btn-small" onClick={() => openSubmit(slot)}>
                                      <Upload size={14} aria-hidden /> {sub ? (status === "returned" ? "Resubmit" : "Replace") : "Submit"}
                                    </button>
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
                    <p>Open accountability for every class, subject and category. Every teacher sees who has submitted and who is outstanding — status only. Question contents open for management only.</p>
                  </div>
                  <button type="button" className="ex-btn ex-btn-ghost ex-btn-small" onClick={() => void loadDashboard()}><RefreshCw size={14} aria-hidden /> Refresh</button>
                </div>
                {dashLoading && !dash && <div className="ex-card ex-loading">Loading collation status…</div>}
                {dashError && !dash && <div className="ex-card"><div className="ex-error">{dashError}</div><button type="button" className="ex-btn ex-btn-small" style={{ marginTop: 8 }} onClick={() => void loadDashboard()}>Retry</button></div>}
                {dash && (
                  <>
                    <section className="ex-overview" aria-label="Submission summary">
                      <div className="ex-overview-head">
                        <div>
                          <p className="sp-eyebrow">OVERALL PROGRESS</p>
                          <strong>{dashModel.submittedTotal} of {dashModel.expectedTotal} allocated slots submitted</strong>
                        </div>
                        <span className="ex-overview-pct">{dashModel.percent}%</span>
                      </div>
                      <div className="ex-bar ex-bar-lg" aria-hidden="true"><i style={{ width: `${dashModel.percent}%` }} className={dashModel.percent === 100 ? "is-full" : ""} /></div>
                      <p className="ex-muted">{dashModel.hasPrimaryOnly ? "Creche to Primary 5 counts Exam only; CA1 and CA2 cover JSS 1 to SS 3. " : "All active subject slots for "}{dash.academic_session} · {dash.term}.</p>
                    </section>

                    <div className="ex-section-strip" aria-label="Progress by section">
                      {dashModel.sectionSummary.map((sec) => {
                        const total = sec.submitted + sec.outstanding;
                        const pct = total ? Math.round((sec.submitted / total) * 100) : 0;
                        return (
                          <div key={sec.key} className={`ex-sec-card ${total > 0 && sec.outstanding === 0 ? "is-done" : ""}`}>
                            <span>{sec.label}<em>{sec.note}</em></span>
                            <strong>{sec.submitted}/{total}</strong>
                            <div className="ex-bar" aria-hidden="true"><i style={{ width: `${pct}%` }} className={pct === 100 ? "is-full" : ""} /></div>
                            <small>{total === 0 ? "No slots" : sec.outstanding === 0 ? "All in" : `${sec.outstanding} outstanding`}</small>
                          </div>
                        );
                      })}
                    </div>
                    <p className="ex-meta-line">
                      {dashModel.stats.filter((x) => x.applicable).map((x) => `${x.cat} ${x.submitted}/${x.expected}`).join(" · ")}
                      {" · "}Returned {dashModel.returnedTotal}{" · "}Late {dashModel.lateTotal}{" · "}No teacher {dashModel.unallocatedItems.length}
                    </p>

                    {activeCats.length < 3 && (
                      <p className="ex-rule-note"><AlertCircle size={14} aria-hidden /> Creche to Primary 5 classes submit <strong>Exam questions only</strong> — they have no CA1 or CA2 slot and are never counted outstanding for CA.</p>
                    )}

                    <section className="ex-card" aria-labelledby="ex-class-progress-heading">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 id="ex-class-progress-heading" style={{ fontSize: 15 }}>Progress by class</h2><p>Submitted against expected for every class and subject.</p></div>
                      </div>
                      <div className="ex-class-grid">
                        {dashModel.classProgress.map((cls) => (
                          <article key={cls.class_key} className="ex-class-card">
                            <header>
                              <div>
                                <strong>{cls.class_label}</strong>
                                <span>{cls.isPrimary ? `Exam only${cls.classTeacherName ? ` · ${cls.classTeacherName}` : " · No class teacher recorded"}` : `${cls.subjectCount} subjects`}</span>
                              </div>
                              <span className={`ex-tag ${cls.isPrimary ? "is-mint" : ""}`}>{cls.isPrimary ? "Pupils" : "Students"}</span>
                            </header>
                            {cls.cats.map((bucket) => (
                              <div key={bucket.cat} className="ex-class-row">
                                <span className="ex-class-cat">{bucket.cat}</span>
                                <div className="ex-bar" aria-hidden="true"><i style={{ width: `${bucket.percent}%` }} className={bucket.percent === 100 ? "is-full" : ""} /></div>
                                <b>{bucket.submitted}/{bucket.expected}</b>
                                {bucket.returned > 0 && <em>{bucket.returned} returned</em>}
                              </div>
                            ))}
                          </article>
                        ))}
                      </div>
                    </section>

                    <section className="ex-card" aria-labelledby="ex-chasing-heading">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 id="ex-chasing-heading" style={{ fontSize: 15 }}>Teacher outstanding</h2><p>Missing and returned slots grouped by the teacher responsible — teachers with the most outstanding first.</p></div>
                        <span className="ex-tag is-mint">{dashModel.chasingList.reduce((n, t) => n + t.total, 0)} outstanding</span>
                      </div>
                      {dashModel.chasingList.length === 0 && dashModel.unallocatedItems.length === 0 && (
                        <div className="ex-empty"><CheckCircle2 size={16} aria-hidden /> Everyone allocated has submitted every slot.</div>
                      )}
                      <div className="ex-chasing">
                        {(showAllTeachers ? dashModel.chasingList : dashModel.chasingList.slice(0, 8)).map((entry) => {
                          const open = Boolean(openTeachers[entry.teacher]);
                          const parts = ([["Primary", entry.sections.primary], ["JSS", entry.sections.jss], ["SS", entry.sections.ss]] as const)
                            .filter(([, n]) => n > 0).map(([label, n]) => `${label} ${n}`);
                          return (
                            <div key={entry.teacher} className={`ex-chase-row ${open ? "is-open" : ""}`}>
                              <button type="button" className="ex-chase-compact" aria-expanded={open}
                                onClick={() => setOpenTeachers((current) => ({ ...current, [entry.teacher]: !current[entry.teacher] }))}>
                                <div>
                                  <strong>{entry.teacher}</strong>
                                  <span>{entry.returned ? `${entry.returned} returned · ` : ""}{entry.items.length} outstanding{parts.length ? ` · ${parts.join(" · ")}` : ""}</span>
                                </div>
                                <span className="ex-count-pill" aria-label={`${entry.items.length} outstanding`}>{entry.items.length}</span>
                              </button>
                              {open && (
                                <ul>
                                  {entry.items.map((item, index) => (
                                    <li key={index}>
                                      <span className={`ex-cat-tag is-${item.category.toLowerCase()}`}>{item.category}</span>
                                      <span className="ex-chase-item">{item.class_label} · {item.subject_name}</span>
                                      {item.returned && <em>Returned</em>}
                                    </li>
                                  ))}
                                </ul>
                              )}
                            </div>
                          );
                        })}
                        {dashModel.chasingList.length > 8 && (
                          <button type="button" className="ex-link-btn ex-chase-more" onClick={() => setShowAllTeachers((v) => !v)}>
                            {showAllTeachers ? "Show fewer teachers" : `Show all ${dashModel.chasingList.length} teachers`}
                          </button>
                        )}
                        {dashModel.unallocatedItems.length > 0 && (
                          <div className={`ex-chase-row is-unallocated ${showUnallocated ? "is-open" : ""}`}>
                            <button type="button" className="ex-chase-compact" aria-expanded={showUnallocated} onClick={() => setShowUnallocated((v) => !v)}>
                              <div><strong>No teacher allocated</strong><span>{dashModel.unallocatedItems.length} subject slots need a teacher</span></div>
                              <span className="ex-count-pill is-muted" aria-label={`${dashModel.unallocatedItems.length} unallocated`}>{dashModel.unallocatedItems.length}</span>
                            </button>
                            {showUnallocated && (
                              <ul>
                                {dashModel.unallocatedItems.map((item, index) => (
                                  <li key={index}><span className="ex-cat-tag is-none">{item.categories}</span><span className="ex-chase-item">{item.class_label} · {item.subject_name}</span></li>
                                ))}
                              </ul>
                            )}
                          </div>
                        )}
                      </div>
                    </section>

                    <section className="ex-card" aria-labelledby="ex-status-heading">
                      <div className="ex-section-head" style={{ marginBottom: 8 }}>
                        <div><h2 id="ex-status-heading" style={{ fontSize: 15 }}>Subject status board</h2><p>{canManage ? "Tap any submitted cell to view the question contents and approve, return with a reason, or unlock." : "Who submitted, who is outstanding — status only."}</p></div>
                      </div>
                      <div className="ex-toolbar">
                        <label className="ex-search">
                          <Search size={16} aria-hidden />
                          <input type="search" value={query} onChange={(event) => { setQuery(event.target.value); setOpenClass(null); }} placeholder="Search class, subject or teacher" aria-label="Search class, subject or teacher" />
                        </label>
                        <div className="ex-filter-row ex-section-chips" role="group" aria-label="Filter by section">
                          {SECTION_TABS.map((t) => (
                            <button key={t.key} type="button"
                              className={`ex-chip-btn ${sectionFilter === t.key && !classFilter ? "is-active" : ""}`}
                              aria-pressed={sectionFilter === t.key && !classFilter}
                              onClick={() => { setSectionFilter(t.key); setClassFilter(""); setOpenClass(null); }}>
                              {t.label}
                            </button>
                          ))}
                        </div>
                        <div className="ex-board-toggle" role="group" aria-label="Status view">
                          <button type="button" aria-pressed={boardView === "outstanding"}
                            className={boardView === "outstanding" ? "is-active" : ""}
                            onClick={() => { setBoardView("outstanding"); setOpenClass(null); }}>
                            Outstanding <b>{dashModel.outstandingSlots}</b>
                          </button>
                          <button type="button" aria-pressed={boardView === "submitted"}
                            className={boardView === "submitted" ? "is-active" : ""}
                            onClick={() => { setBoardView("submitted"); setOpenClass(null); }}>
                            Submitted <b>{dashModel.submittedSlots}</b>
                          </button>
                        </div>
                        {myClasses.length > 0 && (
                          <div className="ex-quick-row">
                            {myClasses.map((cls) => (
                              <button key={cls.class_key} type="button" className={`ex-chip-btn ${classFilter === cls.class_key ? "is-active" : ""}`}
                                onClick={() => { setSectionFilter("all"); setClassFilter((current) => current === cls.class_key ? "" : cls.class_key); setOpenClass(null); }}>
                                <Users size={13} aria-hidden /> My class: {classLabelOf(cls.class_key, cls.class_label)}
                              </button>
                            ))}
                          </div>
                        )}
                        <p className="ex-muted">
                          {query.trim()
                            ? `${filteredRows.length} matching subject${filteredRows.length === 1 ? "" : "s"}${sectionFilter !== "all" ? ` in ${SECTION_TABS.find((t) => t.key === sectionFilter)?.label}` : ""}`
                            : `${filteredRows.length} subject${filteredRows.length === 1 ? "" : "s"} · ${boardView === "outstanding" ? "still outstanding" : "submitted"}`}
                        </p>
                      </div>
                      {filteredRows.length === 0 && (
                        <div className="ex-empty">{boardView === "outstanding" && !query.trim() ? "Nothing outstanding here — all allocated slots are in." : "No subject slots match these filters."}</div>
                      )}
                      {query.trim() ? (
                        <div className="ex-dash-list">
                          {filteredRows.slice(0, visibleRows).map((row) => (
                            <DashRowCard key={`${row.class_key}:${row.subject_index}`} row={row} canManage={canManage}
                              onOpen={(r, c, cell) => void openReview(r, c, cell)} />
                          ))}
                          {filteredRows.length > visibleRows && (
                            <button type="button" className="ex-link-btn" onClick={() => setVisibleRows((n) => n + 40)}>
                              Show {Math.min(40, filteredRows.length - visibleRows)} more ({filteredRows.length - visibleRows} remaining)
                            </button>
                          )}
                        </div>
                      ) : (
                        <div className="ex-class-acc">
                          {classGroups.map(([key, groupRows]) => {
                            const meta = classMeta.get(key);
                            const open = openClass === key;
                            const total = (meta?.submitted || 0) + (meta?.outstanding || 0);
                            return (
                              <div key={key} className={`ex-class-acc-item ${open ? "is-open" : ""}`}>
                                <button type="button" className="ex-class-acc-head" aria-expanded={open}
                                  onClick={() => setOpenClass(open ? null : key)}>
                                  <div>
                                    <strong>{meta?.label || groupRows[0].class_label}</strong>
                                    <span>{meta?.subjects.size || 0} subject{(meta?.subjects.size || 0) === 1 ? "" : "s"} · {meta?.submitted || 0}/{total} slots submitted{meta?.outstanding ? ` · ${meta.outstanding} outstanding` : ""}</span>
                                  </div>
                                  <span className={`ex-count-pill ${meta?.outstanding ? "" : "is-muted"}`}>{meta?.outstanding || "✓"}</span>
                                </button>
                                {open && (
                                  <div className="ex-dash-list ex-class-acc-body">
                                    {groupRows.map((row) => (
                                      <DashRowCard key={`${row.class_key}:${row.subject_index}`} row={row} canManage={canManage}
                                        onOpen={(r, c, cell) => void openReview(r, c, cell)} />
                                    ))}
                                  </div>
                                )}
                              </div>
                            );
                          })}
                        </div>
                      )}
                      {canManage && <p className="ex-muted" style={{ marginTop: 10 }}>Management only: tap a submitted cell to view the question contents, then Approve (vet), Reject (return with a reason), Delete, or Unlock after the deadline.</p>}
                    </section>
                  </>
                )}
              </div>
            )}

            {tab === "extract" && canExtract && (
              <div className="ex-stack">
                <div className="ex-section-head">
                  <div>
                    <h2>Extraction — grouped Word documents</h2>
                    <p>Creche, KG 1–2, Nursery 1–2 and Primary 1–5 each have their own Exam document, like secondary. JSS 1–3 and SS 1–3 have CA and Exam. Raw questions under subject headings only. Primary classes have no CA document.</p>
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
                        <div><h2 style={{ fontSize: 16 }}>Grouped Word documents ({previewGroupCount} files)</h2><p>{preview.academic_session} · {preview.term}. Creche to Primary 5: one Exam document per class. JSS 1–SS 3: CA and Exam per class. Raw questions under subject headings only.</p></div>
                      </div>
                      <div className="ex-group-grid">
                        {Object.keys(preview.warnings.groups || {}).map((levelKey) => {
                          const group = preview.warnings.groups[levelKey];
                          const level = group.level || levelKey;
                          const caApplicable = group.CA.applicable !== false;
                          const downloadButton = (catGroup: "CA" | "Exam", stats: GroupStats) => {
                            const busyKey = `${level}:${catGroup}`;
                            return (
                              <span className="ex-group-download" key={catGroup}>
                                <button
                                  type="button"
                                  className="ex-btn ex-btn-ghost ex-btn-small"
                                  disabled={Boolean(extracting)}
                                  aria-label={`Download ${group.title} ${catGroup === "CA" ? "CA" : "Exam"} Word document`}
                                  onClick={() => void downloadExtraction(level, catGroup)}
                                >
                                  <Download size={14} aria-hidden />
                                  {extracting === busyKey ? "Building…" : `Download ${catGroup} (.docx)`}
                                </button>
                                {stats.submissions === 0 && <small>0 submitted — document will show no submissions</small>}
                              </span>
                            );
                          };
                          return (
                            <div key={level} className="ex-group">
                              <details>
                                <summary>{group.title}<span>{group.CA.submissions + group.Exam.submissions} submitted</span></summary>
                                {caApplicable
                                  ? <p><strong>CA (CA1 &amp; CA2):</strong> {group.CA.submissions} submitted · {group.CA.missing} missing · {group.CA.pdf} PDF-only · {group.CA.late} late</p>
                                  : <p><strong>CA:</strong> not applicable — this class submits Exam questions only.</p>}
                                <p><strong>Exam:</strong> {group.Exam.submissions} submitted · {group.Exam.missing} missing · {group.Exam.pdf} PDF-only · {group.Exam.late} late</p>
                              </details>
                              <div className="ex-group-actions">
                                {caApplicable && downloadButton("CA", group.CA)}
                                {downloadButton("Exam", group.Exam)}
                              </div>
                            </div>
                          );
                        })}
                      </div>
                      <div style={{ marginTop: 12 }}>
                        <button type="button" className="ex-btn ex-btn-block" onClick={() => void downloadExtraction()} disabled={Boolean(extracting)}>
                          <Download size={17} aria-hidden /> {extracting === "zip" ? "Building grouped Word documents…" : "Download all grouped Word documents (.zip)"}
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
                        <div><h2 style={{ fontSize: 16 }}>Category deadlines</h2><p>Deadlines end at 23:59 Africa/Lagos on the chosen date. CA1 and CA2 apply to JSS 1 to SS 3; Creche to Primary 5 submit Exam questions only. After a deadline teachers cannot replace; only management can unlock or return.</p></div>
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
                        <div><h2 style={{ fontSize: 16 }}>Audit log</h2><p>Uploads, replacements, approvals, returns with reason, unlocks, deadlines, officer changes and downloads.</p></div>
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
                              <div><strong>{actionLabel(entry.action)}</strong><br />{entry.actor_name}{entry.term ? ` · ${entry.term}` : ""}{entry.category ? ` · ${entry.category}` : ""}{detailText ? ` · ${detailText}` : ""}</div>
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

        {/* ── Submit sheet: sticky footer, internal scroll, locked page, live upload progress ── */}
        <Sheet open={Boolean(form)} onClose={closeForm} busy={submitting} labelledBy="examSubmitTitle">
          {form && (
            <>
              <SheetHead
                id="examSubmitTitle"
                title={`${form.slot.submission ? (form.slot.submission.vetting_status === "returned" ? "Resubmit" : "Replace") : "Submit"} ${form.slot.category} — ${form.slot.subject_name}`}
                subtitle={`${form.slot.class_label} · ${me?.academic_session} · ${me?.term} · ${form.slot.category} only`}
                onClose={closeForm}
                busy={submitting}
              />
              <div className="sp-sheet-body">
                <div className={`ex-deadline ${deadlineState(form.slot.deadline_at).closed && !form.slot.submission?.unlocked && form.slot.submission?.vetting_status !== "returned" ? "is-closed" : ""}`}>
                  <b>{form.slot.category} deadline</b>
                  <strong>{form.slot.deadline_at ? formatDate(form.slot.deadline_at) : "Not set"}</strong>
                  <span>{deadlineState(form.slot.deadline_at).label}{form.slot.deadline_at ? " · 23:59 Africa/Lagos" : ""}</span>
                </div>
                {form.slot.submission?.vetting_status === "returned" && (
                  <div className="ex-return-box" role="status">
                    <strong><AlertCircle size={14} aria-hidden /> Returned by management</strong>
                    <p>{form.slot.submission.vetting_note || "Correction requested."}</p>
                  </div>
                )}
                <div className="ex-field">
                  <label>How are you submitting?</label>
                  <div className="ex-method-row">
                    {(["text", "docx", "pdf"] as const).map((method) => (
                      <button key={method} type="button" className={`ex-method ${form.method === method ? "is-active" : ""}`} disabled={submitting} onClick={() => { setForm({ ...form, method, file: null }); setFormError(""); }}>
                        {method === "text" ? "Type / paste text" : method === "docx" ? "Word (.docx)" : "PDF"}
                      </button>
                    ))}
                  </div>
                </div>
                {form.method === "text" ? (
                  <div className="ex-field">
                    <label htmlFor="examQuestionText">Questions</label>
                    <textarea id="examQuestionText" value={form.text} onChange={(event) => setForm({ ...form, text: event.target.value })} placeholder="Type or paste the questions here." disabled={submitting} />
                  </div>
                ) : (
                  <div className="ex-field">
                    <label htmlFor="examQuestionFile">{form.method === "docx" ? "Upload Word document (.docx)" : "Upload PDF (.pdf)"}</label>
                    <input id="examQuestionFile" type="file" accept={form.method === "docx" ? ".docx" : ".pdf"} disabled={submitting} onChange={(event) => { setForm({ ...form, file: event.target.files?.[0] || null }); setFormError(""); }} />
                    <span className="ex-file-note">One file up to 4 MB. {form.method === "pdf" ? "PDFs are listed in the collation index as “PDF — print separately”." : "Word content merges into the grouped collation document."}</span>
                    {form.file && <span className="ex-file-chosen"><FileText size={13} aria-hidden /> {form.file.name} · {(form.file.size / 1024).toFixed(0)} KB</span>}
                    {form.slot.submission?.file_name && !form.file && <span className="ex-file-note">Current file: {form.slot.submission.file_name}</span>}
                  </div>
                )}
                {form.slot.submission && <p className="ex-muted" style={{ marginTop: 8 }}>Replacing keeps the earlier version in history. You can replace before the deadline, or when management returns or unlocks the slot.</p>}
                {formError && (
                  <div className="ex-error" role="alert">
                    <span>{formError}</span>
                    <button type="button" className="ex-btn ex-btn-small ex-btn-ghost" onClick={() => void submitForm()} disabled={submitting}>Retry</button>
                  </div>
                )}
                {submitting && (
                  <div className="ex-progress" role="status" aria-live="polite">
                    <div className="ex-progress-head">
                      <span>{stage === "saving" ? "Saving your submission…" : progress > 0 ? "Uploading your file…" : "Uploading…"}</span>
                      {progress > 0 && stage !== "saving" ? <strong>{progress}%</strong> : null}
                    </div>
                    <div className="ex-progress-track" aria-hidden="true">
                      {progress > 0
                        ? <i style={{ width: `${progress}%` }} className={stage === "saving" ? "is-saving" : ""} />
                        : <i className="is-indeterminate" />}
                    </div>
                    <small>Stay on this sheet until it finishes. Your text and file stay here if the connection drops.</small>
                  </div>
                )}
              </div>
              <div className="sp-sheet-actions">
                <button type="button" className="sp-btn sp-btn-ghost" onClick={closeForm} disabled={submitting}>Cancel</button>
                <button type="button" className="sp-btn sp-btn-primary ex-submit-main" onClick={() => void submitForm()} disabled={submitting}>
                  {submitting ? (stage === "saving" ? "Saving…" : progress > 0 ? `Uploading… ${progress}%` : "Uploading…") : <><CheckCircle2 size={15} aria-hidden /> {form.slot.submission ? (form.slot.submission.vetting_status === "returned" ? "Resubmit questions" : "Submit replacement") : "Submit questions"}</>}
                </button>
              </div>
            </>
          )}
        </Sheet>

        {/* ── Management review sheet: contents, approve, return with reason, unlock ── */}
        <Sheet open={Boolean(vet)} onClose={() => { if (!vetBusy) { setVet(null); setDetail(null); } }} busy={Boolean(vetBusy)} labelledBy="examVetTitle">
          {vet && (
            <>
              <SheetHead
                id="examVetTitle"
                title={`${vet.row.class_label} · ${vet.row.subject_name} — ${vet.category}`}
                subtitle={`${vet.cell.teacher_name} · submitted ${formatDateTime(vet.cell.submitted_at)}${vet.cell.late ? " · LATE" : ""} · ${vet.cell.status === "returned" ? "Returned" : vet.cell.vetting_status === "vetted" ? "Vetted" : "Submitted"}${vet.cell.version ? ` · v${vet.cell.version}` : ""}`}
                onClose={() => { if (!vetBusy) { setVet(null); setDetail(null); } }}
                busy={Boolean(vetBusy)}
              />
              <div className="sp-sheet-body">
                {vet.cell.vetting_note && vet.cell.vetting_status === "returned" && (
                  <div className="ex-return-box" role="status">
                    <strong><AlertCircle size={14} aria-hidden /> Currently returned</strong>
                    <p>{vet.cell.vetting_note}</p>
                  </div>
                )}
                <section className="ex-content-card" aria-label="Question contents">
                  <div className="ex-content-head">
                    <div><p className="sp-eyebrow">QUESTION CONTENTS</p><span className="ex-muted">Management view only — teachers never see another teacher&apos;s questions.</span></div>
                    {detail?.submission && (detail.submission.input_method === "text"
                      ? null
                      : <a className="ex-btn ex-btn-ghost ex-btn-small" href={`/api/exams/file?id=${vet.cell.submission_id}`}><Download size={14} aria-hidden /> Download {methodLabel(detail.submission.input_method)}</a>)}
                  </div>
                  {detail?.loading && <p className="ex-muted" role="status">Loading question contents…</p>}
                  {detail?.error && (
                    <div className="ex-error" role="alert">
                      <span>{detail.error}</span>
                      <button type="button" className="ex-btn ex-btn-small ex-btn-ghost" onClick={() => vet.cell && void openReview(vet.row, vet.category, vet.cell)}>Retry</button>
                    </div>
                  )}
                  {detail?.submission && (
                    <>
                      {detail.submission.input_method === "text"
                        ? <pre className="ex-content-text">{detail.submission.text_content || "(empty)"}</pre>
                        : (
                          <div className="ex-file-preview">
                            <FileText size={18} aria-hidden />
                            <div><strong>{detail.submission.file_name || `${methodLabel(detail.submission.input_method)} file`}</strong><span>{methodLabel(detail.submission.input_method)} · version {detail.submission.version} · {formatDateTime(detail.submission.submitted_at)}</span></div>
                          </div>
                        )}
                      {detail.submission.versions.length > 1 && (
                        <details className="ex-versions">
                          <summary>Versions ({detail.submission.versions.length})</summary>
                          <ul>
                            {detail.submission.versions.map((version) => (
                              <li key={version.version}>
                                <strong>v{version.version}</strong>
                                <span>{methodLabel(version.input_method)} · {formatDateTime(version.submitted_at)}{version.late ? " · late" : ""}</span>
                                {version.input_method !== "text" && <a href={`/api/exams/file?id=${vet.cell.submission_id}&version=${version.version}`}>Download</a>}
                              </li>
                            ))}
                          </ul>
                        </details>
                      )}
                    </>
                  )}
                </section>
                {detail?.submission && detail.submission.history.filter((h) => ["returns", "vetting", "unlock"].includes(h.action)).length > 0 && (
                  <section className="ex-history" aria-label="Decision history">
                    <p className="sp-eyebrow">DECISION HISTORY</p>
                    <ul>
                      {detail.submission.history.filter((h) => ["returns", "vetting", "unlock"].includes(h.action)).map((entry) => (
                        <li key={entry.id}>
                          <strong>{actionLabel(entry.action)}</strong>
                          <span>{entry.actor_name || "Management"} · {formatDateTime(entry.created_at)}</span>
                          {entry.note && <em>Reason: {entry.note}</em>}
                        </li>
                      ))}
                    </ul>
                  </section>
                )}
                <div className="ex-field">
                  <label htmlFor="examVetNote">Reason / note (required when rejecting or deleting)</label>
                  <textarea id="examVetNote" style={{ minHeight: 100 }} value={vetNote} onChange={(event) => setVetNote(event.target.value)} placeholder="Example: Question 4 repeats Question 2. Correct and resubmit." />
                </div>
                {vetError && <div className="ex-error" role="alert">{vetError}</div>}
              </div>
              <div className="sp-sheet-actions">
                {actor?.is_management && (
                  <button type="button" className="sp-btn sp-btn-danger" disabled={Boolean(vetBusy)} onClick={() => void deleteSubmission()}><AlertCircle size={14} aria-hidden /> {vetBusy === "delete" ? "Deleting…" : "Delete submission"}</button>
                )}
                <button type="button" className="sp-btn sp-btn-ghost" disabled={Boolean(vetBusy)} onClick={() => { setVet(null); setDetail(null); }}>Cancel</button>
                <button type="button" className="sp-btn sp-btn-ghost" disabled={Boolean(vetBusy)} onClick={() => void vetAction("unlock")}><Lock size={14} aria-hidden /> Unlock</button>
                <button type="button" className="sp-btn sp-btn-danger" disabled={Boolean(vetBusy)} onClick={() => void vetAction("returned")}><AlertCircle size={14} aria-hidden /> {vetBusy === "returned" ? "Rejecting…" : "Reject (return with reason)"}</button>
                <button type="button" className="sp-btn sp-btn-primary" disabled={Boolean(vetBusy)} onClick={() => void vetAction("vetted")}><CheckCircle2 size={14} aria-hidden /> {vetBusy === "vetted" ? "Approving…" : "Approve (Vet)"}</button>
              </div>
            </>
          )}
        </Sheet>

        <StaffProfileDialog
          open={profileOpen}
          onClose={() => setProfileOpen(false)}
          name={actor?.full_name}
          designation={actor?.designation}
          staffNumber={actor?.staff_number}
          photoUrl={actor?.photo_url}
          session={actor?.academic_session}
          term={actor?.term}
          roleLabel={roleLabel}
          onSignOut={() => void signOut()}
        />

        {toast && <div className={`ex-toast ${toast.error ? "is-error" : ""}`} role="status">{toast.text}</div>}
      </main>

      <nav className="sp-dock" aria-label="School modules">
        <a className="sp-dock-item" href="/workspace" aria-current="page"><LayoutGrid size={19} aria-hidden /><span>Dashboard</span></a>
        <a className="sp-dock-item" href={getModuleLaunchUrl("centralRegistry")}><Users size={19} aria-hidden /><span>Registry</span></a>
        <a className="sp-dock-item" href={getModuleLaunchUrl("results")}><FileText size={19} aria-hidden /><span>Results</span></a>
      </nav>

    </>
  );
}
