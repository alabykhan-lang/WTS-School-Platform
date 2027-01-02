"use client";

import Link from "next/link";
import { useEffect, useRef, useState } from "react";
import { ModelConfigPanel } from "./ModelConfigPanel";
import { BudgetBar, BudgetPanel, type AccountBudget } from "./BudgetPanel";
import { useVisualViewport } from "./useVisualViewport";
import { Archive, ArchiveRestore, Ellipsis, FileText, Paperclip, Pencil, Plus, Trash2, X } from "lucide-react";
import * as Menu from "@radix-ui/react-dropdown-menu";
import { useChats } from "./useChats";
import { AssistantMarkdown } from "./AssistantMarkdown";
import { isCoarsePointer, shouldSendOnEnter, submittedByButton } from "./composerKeys";
import styles from "./StaffChats.module.css";

type Policy = { enabled: boolean; reads_enabled: boolean; writes_enabled: boolean; daily_cap: number };
type Override = { enabled: boolean | null; reads_enabled: boolean | null; writes_enabled: boolean | null; daily_cap: number | null };
type Context = {
  ok: boolean;
  code?: string;
  person?: { person_id?: string; full_name?: string; staff_number?: string | null; designation?: string };
  is_management?: boolean;
  roles?: string[];
  policy?: Policy;
  usage?: { used_today: number; daily_cap: number };
  budget?: AccountBudget | null;
  purse_is_placeholder?: boolean | null;
  allocations?: {
    classes?: Array<{ class_key: string; responsibility?: string }>;
    subjects?: Array<{ class_key: string; subject_name?: string }>;
    portfolios?: string[];
  };
  finance?: { role?: string; site?: string | null };
  academic_session?: string | null;
  term?: string | null;
  tools?: string[];
};
type Approval = { token: string; label: string; summary?: string; status?: string; oldStatus?: string; kind?: string; scope?: string; key?: string; before?: unknown; policy?: Record<string, unknown> };
type ReportDocument = { student: string; classKey: string; term: string; session: string; name: string };
type ExamDraft = {
  id: string; slot_label: string; title: string; category: string;
  status: string; version: number; total_marks: number; question_count: number;
  content_hash: string; submission_version?: number | null; last_error?: string | null;
  questions?: Array<{ prompt: string; marks: number; compassWeek: number; topic: string; answer: string }>;
  answer_key?: string; submitted_text?: string; instructions?: string;
};
type Attachment = { id: string; file: File; url: string; isImage: boolean };
type Message = { role: "user" | "assistant"; content: string; approval?: Approval; document?: ReportDocument; attachments?: Attachment[] };
type Config = {
  ok: boolean;
  default?: Policy;
  roles?: Array<{ role_code: string } & Override>;
  known_roles?: string[];
  accounts?: Array<{ person_id: string; full_name: string; staff_number?: string; designation?: string; override: Override | null }>;
};

const TOOL_LABELS: Record<string, string> = {
  my_profile: "My profile",
  my_allocations: "My allocations",
  my_duties: "My duties and entry status",
  my_exam_slots: "My exam slots",
  my_compass_pdf: "Download my Compass PDF",
  my_finance_detail: "My scoped finance detail",
  my_teaching_compass: "My Teaching Compass",
  my_notices: "My notices",
  my_scores_summary: "My scores summary",
  my_finance_summary: "My site finance summary",
  portal_results_read: "Results Portal (my access)",
  portal_results_history: "Past terms and sessions",
  portal_class_analysis: "Class analysis",
  portal_registry_read: "Central Registry (my scope)",
  portal_attendance_read: "Attendance (my grant)",
  portal_notification_read: "Notifications (my grant)",
  report_card: "Report cards (if permitted)",
  exam_dashboard: "Exam collation dashboard",
  exam_submission_detail: "Exam submission detail",
  exam_draft_list: "My exam drafts",
  exam_draft_read: "Read my exam draft",
  exam_setup: "Exam collation setup (management)",
  assistant_config_read: "Assistant policy (management)",
  compass_set_progress: "Teaching Compass progress (confirm first)",
  mark_my_notice_read: "Mark my notice read (confirm first)",
  portal_results_write: "Results entry (confirm first)",
  portal_registry_write: "Registry changes (confirm first)",
  portal_attendance_write: "Attendance changes (confirm first)",
  portal_notification_write: "Notification sends (confirm first)",
  exam_manage: "Exam collation management (confirm first)",
  exam_draft_save: "Save exam/CA draft (confirm first)",
  finance_record_payment: "Record payment (confirm first)",
  finance_record_reversal: "Record reversal (confirm first)",
  finance_record_money_out: "Record money out (confirm first)",
  finance_admin: "Finance settings (confirm first)",
  assistant_config_save: "Assistant policy change (confirm first)",
};

const STARTERS = [
  "What duties and score-entry slots are open for me this term?",
  "Which exam collation slots are assigned to me?",
  "Show my Teaching Compass subjects and progress",
  "Any new notices for me?",
  "Summarise my scores for my subjects",
  "Help me draft a CA for one of my subjects from its Teaching Compass weeks",
];

function friendly(code?: string) {
  const map: Record<string, string> = {
    STAFF_SESSION_REQUIRED: "Your Staff Portal session has ended. Sign in again.",
    STAFF_SESSION_NOT_ACTIVE: "Your Staff Portal session has ended. Sign in again.",
    STAFF_ASSISTANT_NOT_READY: "Your personal assistant is being set up by management. Please try again later.",
    STAFF_ASSISTANT_DISABLED: "Management has switched the staff assistant off for your account.",
    STAFF_ASSISTANT_READS_DISABLED: "Management has turned off access to records for your account.",
    STAFF_ASSISTANT_DAILY_CAP: "You have reached today's assistant limit. It resets tomorrow.",
    ASSISTANT_BUDGET_EXHAUSTED: "You have used your assistant allowance for this term. Ask management to top it up from the reserve or add a new purchase.",
    ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED: "The school has not connected the assistant yet. Please tell management.",
    ASSISTANT_MODEL_QUOTA: "The service that answers questions needs more credit. Please tell management. This is separate from your daily limit.",
    ASSISTANT_MODEL_RATE_LIMITED: "Too many questions at once. Please wait a minute and try again.",
    ASSISTANT_MODEL_KEY_REJECTED: "The answering service rejected the school connection. Please tell management to check the assistant connection.",
    ASSISTANT_MODEL_REQUEST_REJECTED: "The answering service could not accept that request. Please try again.",
    ASSISTANT_MODEL_TIMEOUT: "The answer took too long. Try asking one shorter question.",
    ASSISTANT_MODEL_UNREACHABLE: "The school could not reach the answering service. Please try again later.",
    ASSISTANT_MODEL_BUSY: "The answering service is busy. Please try again shortly.",
    ASSISTANT_MODEL_NOT_FOUND: "The school’s chosen service is unavailable. Please tell management.",
    ASSISTANT_MODEL_UNAVAILABLE: "The school’s chosen service is unavailable. Please tell management.",
    ASSISTANT_MODEL_REQUEST_FAILED: "The service could not answer this request. Try a shorter question or remove attachments.",
    ASSISTANT_MODEL_INVALID_RESPONSE: "No readable answer came back. Please try again.",
    STAFF_ASSISTANT_TOOL_LIMIT: "I couldn’t finish all the checks. Ask about one item at a time.",
    STAFF_ASSISTANT_CONFIG_INVALID: "Check the daily limit. Enter a whole number from 0 to 10,000.",
    IDENTITY_SERVICE_UNAVAILABLE: "The portal is temporarily unavailable. Please try again shortly.",
    ATTACHMENT_TOO_MANY: "Attach no more than 4 files per message.",
    ATTACHMENT_TOO_LARGE: "That attachment is too large. Each file must be 4 MB or less, 8 MB in total.",
    ATTACHMENT_UNSUPPORTED: "That file type is not supported. Attach PNG, JPG, WebP or GIF images, or PDF, DOCX, XLS, XLSX, TXT or CSV files.",
    ATTACHMENT_UNREADABLE: "That file could not be read here. Try a DOCX, TXT or CSV copy, or paste the text.",
  };
  return map[code || ""] || "The assistant couldn’t finish this request. Check your connection and try again.";
}

async function post(body: Record<string, unknown>) {
  const response = await fetch("/api/staff-assistant", {
    method: "POST",
    credentials: "same-origin",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  return { status: response.status, payload: await response.json().catch(() => ({ ok: false })) };
}

const ATTACHMENT_EXTENSIONS = ["png", "jpg", "jpeg", "webp", "gif", "pdf", "doc", "docx", "xls", "xlsx", "txt", "csv"];
const IMAGE_EXTENSIONS = ["png", "jpg", "jpeg", "webp", "gif"];

function fileExtension(name: string) {
  const parts = name.toLowerCase().split(".");
  return parts.length > 1 ? parts[parts.length - 1] : "";
}

function fileSizeLabel(bytes: number) {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${Math.round(bytes / 1024)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}

/** Phone photos are often 3-8 MB: shrink big images so they fit the limits. */
async function compressImage(file: File): Promise<File> {
  if (file.type === "image/gif" || file.size <= 1536 * 1024) return file;
  try {
    const bitmap = await createImageBitmap(file);
    const scale = Math.min(1, 1600 / Math.max(bitmap.width, bitmap.height));
    if (scale === 1 && file.size <= 4 * 1024 * 1024) { bitmap.close(); return file; }
    const canvas = document.createElement("canvas");
    canvas.width = Math.max(1, Math.round(bitmap.width * scale));
    canvas.height = Math.max(1, Math.round(bitmap.height * scale));
    const context = canvas.getContext("2d");
    if (!context) { bitmap.close(); return file; }
    context.fillStyle = "#ffffff";
    context.fillRect(0, 0, canvas.width, canvas.height);
    context.drawImage(bitmap, 0, 0, canvas.width, canvas.height);
    bitmap.close();
    const blob = await new Promise<Blob | null>((resolve) => canvas.toBlob(resolve, "image/jpeg", 0.82));
    if (!blob || blob.size >= file.size) return file;
    const name = file.name.replace(/\.[^.]+$/, "") + ".jpg";
    return new File([blob], name, { type: "image/jpeg" });
  } catch {
    return file;
  }
}

function TriSelect({ school, value, onChange, label }: { school: boolean; value: boolean | null; onChange: (v: boolean | null) => void; label: string }) {
  return (
    <label className="sa-field">
      <span>{label}</span>
      <select value={value === null ? "inherit" : value ? "on" : "off"}
        onChange={(e) => onChange(e.target.value === "inherit" ? null : e.target.value === "on")}>
        {!school && <option value="inherit">Use usual setting</option>}
        <option value="on">On</option>
        <option value="off">Off</option>
      </select>
    </label>
  );
}

function OverrideEditor({ school = false, title, initial, onSave }: {
  title: string;
  school?: boolean;
  initial: Override;
  onSave: (policy: Override) => Promise<boolean>;
}) {
  const [draft, setDraft] = useState<Override>(initial);
  const [saving, setSaving] = useState(false);
  const [saved, setSaved] = useState(false);
  return (
    <div className="sa-config-row">
      <strong>{title}</strong>
      <div className="sa-config-fields">
        <TriSelect school={school} label="Assistant" value={draft.enabled} onChange={(v) => setDraft({ ...draft, enabled: v })} />
        <TriSelect school={school} label="View records" value={draft.reads_enabled} onChange={(v) => setDraft({ ...draft, reads_enabled: v })} />
        <TriSelect school={school} label="Make changes after confirmation" value={draft.writes_enabled} onChange={(v) => setDraft({ ...draft, writes_enabled: v })} />
        <label className="sa-field">
          <span>Questions per day</span>
          <input type="number" min={0} max={10000} placeholder={school ? "Required" : "Use usual limit"}
            value={draft.daily_cap ?? ""}
            onChange={(e) => setDraft({ ...draft, daily_cap: e.target.value === "" ? null : Number(e.target.value) })} />
        </label>
        <button type="button" className="sa-btn" disabled={saving || (school && draft.daily_cap === null)} onClick={async () => {
          setSaving(true); setSaved(false);
          const proposed = await onSave(draft);
          setSaving(false); setSaved(proposed);
        }}>{saving ? "Preparing…" : saved ? "Review in chat" : "Review changes"}</button>
      </div>
    </div>
  );
}

export function StaffAssistantClient({
  mode = "page",
  initialContext,
  onClose,
}: {
  mode?: "page" | "panel";
  initialContext?: Context;
  onClose?: () => void;
}) {
  const [context, setContext] = useState<Context | null>(initialContext || null);
  const [error, setError] = useState("");
  const chats = useChats<Message>("staff", !!context, context?.person?.person_id);
  const active = chats.threads.find((thread) => thread.id === chats.activeId);
  const messages = active?.messages ?? [];
  const [input, setInput] = useState("");
  const [busy, setBusy] = useState(false);
  const sendingRef = useRef(false);
  const [section, setSection] = useState("");
  const [target, setTarget] = useState("");
  const [configError, setConfigError] = useState("");
  const [config, setConfig] = useState<Config | null>(null);
  const [drafts, setDrafts] = useState<ExamDraft[]>([]);
  const [openDraft, setOpenDraft] = useState<ExamDraft | null>(null);
  const [draftBusy, setDraftBusy] = useState("");
  const [showConfig, setShowConfig] = useState(false);
  const [attachments, setAttachments] = useState<Attachment[]>([]);
  const [attachmentError, setAttachmentError] = useState("");
  const [preparing, setPreparing] = useState(false);
  const locked = busy || preparing || !!draftBusy;
  function changeChat(action: () => void) {
    if (locked) return;
    if ((input.trim() || attachments.length) && !window.confirm("Discard your unsent message and switch chats?")) return;
    attachments.forEach(({ url }) => URL.revokeObjectURL(url));
    setAttachments([]);
    setAttachmentError("");
    setInput("");
    action();
  }
  const fileInputRef = useRef<HTMLInputElement>(null);
  const endRef = useRef<HTMLDivElement>(null);
  useVisualViewport(true);

  useEffect(() => {
    fetch("/api/staff-assistant", { credentials: "same-origin", cache: "no-store" })
      .then(async (r) => {
        const payload = await r.json().catch(() => ({ ok: false }));
        if (!r.ok || !payload.ok) setError(friendly(payload.code));
        else setContext(payload);
      })
      .catch(() => setError(friendly()));
  }, []);

  useEffect(() => {
    const list = endRef.current?.parentElement;
    list?.scrollTo({ top: list.scrollHeight, behavior: "smooth" });
  }, [messages, busy]);

  async function loadDrafts() {
    const { payload } = await post({ action: "exam_drafts_list" }).catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    if (payload.ok && Array.isArray(payload.drafts)) setDrafts(payload.drafts as ExamDraft[]);
  }

  useEffect(() => { if (context && mode === "page") void loadDrafts(); }, [context?.person?.full_name, mode]);

  async function pickFiles(picked: File[]) {
    if (!picked.length) return;
    if (picked.length + attachments.length > 4) {
      setAttachmentError("Attach no more than 4 files per message.");
      return;
    }
    const prepared: Attachment[] = [];
    for (const original of picked) {
      const ext = fileExtension(original.name);
      if (!ATTACHMENT_EXTENSIONS.includes(ext)) {
        setAttachmentError(`${original.name} is not supported. Attach PNG, JPG, WebP or GIF images, or PDF, DOCX, XLS, XLSX, TXT or CSV files.`);
        prepared.forEach((a) => URL.revokeObjectURL(a.url));
        return;
      }
      if (ext === "doc") {
        setAttachmentError(`${original.name} is in the old Word .doc format, which cannot be read here. Save it as .docx and attach it again.`);
        prepared.forEach((a) => URL.revokeObjectURL(a.url));
        return;
      }
      const file = IMAGE_EXTENSIONS.includes(ext) ? await compressImage(original) : original;
      if (file.size > 4 * 1024 * 1024) {
        setAttachmentError(`${original.name} is larger than the 4 MB per-file limit. Attach a smaller copy.`);
        prepared.forEach((a) => URL.revokeObjectURL(a.url));
        return;
      }
      prepared.push({
        id: `${Date.now()}-${Math.random().toString(36).slice(2, 8)}`,
        file,
        url: URL.createObjectURL(file),
        isImage: IMAGE_EXTENSIONS.includes(fileExtension(file.name)),
      });
    }
    const total = [...attachments, ...prepared].reduce((sum, a) => sum + a.file.size, 0);
    if (total > 8 * 1024 * 1024) {
      prepared.forEach((a) => URL.revokeObjectURL(a.url));
      setAttachmentError("Attachments must total no more than 8 MB. Remove a file or attach a smaller copy.");
      return;
    }
    setAttachmentError("");
    setAttachments((current) => [...current, ...prepared]);
  }

  function removeAttachment(id: string) {
    setAttachments((current) => {
      const target = current.find((a) => a.id === id);
      if (target) URL.revokeObjectURL(target.url);
      return current.filter((a) => a.id !== id);
    });
  }

  async function send(text: string) {
    const trimmed = text.trim() || (attachments.length ? "Please look at the attached file(s)." : "");
    if (!trimmed || locked || !active || sendingRef.current) return;
    sendingRef.current = true;
    try {
    const currentAttachments = attachments;
    const next: Message[] = [...messages, { role: "user", content: trimmed, attachments: currentAttachments }];
    chats.update(chats.activeId, next);
    setInput(""); setAttachments([]); setAttachmentError("");
    setBusy(true);
    // Older messages travel as text; name their attachments so the model
    // keeps context. Only this turn carries the actual files.
    const history = next.map((m) => ({
      role: m.role,
      content: m.attachments?.length
        ? `${m.content}\n[Attached: ${m.attachments.map((a) => a.file.name).join(", ")}]`
        : m.content,
    }));
    let payload: Record<string, unknown>;
    try {
      if (currentAttachments.length) {
        const form = new FormData();
        form.set("payload", JSON.stringify({ messages: history }));
        currentAttachments.forEach(({ file }) => form.append("files", file));
        const response = await fetch("/api/staff-assistant", { method: "POST", credentials: "same-origin", body: form });
        payload = await response.json().catch(() => ({ ok: false }));
      } else payload = (await post({ messages: history })).payload;
    } catch { payload = { ok: false }; }
    if (context && (payload.usage || payload.budget)) {
      setContext({
        ...context,
        ...(payload.usage ? { usage: payload.usage as Context["usage"] } : {}),
        ...(payload.budget ? { budget: payload.budget as AccountBudget } : {}),
      });
    }
    chats.update(chats.activeId, [...next, {
      role: "assistant",
      content: payload.ok
        ? String(payload.text || "")
        : String(payload.message || "") || friendly(String(payload.code || "")),
      approval: payload.ok && payload.approval ? (payload.approval as Approval) : undefined,
      document: payload.ok && payload.document ? (payload.document as ReportDocument) : undefined,
    }]);
    } finally { setBusy(false); sendingRef.current = false; }
  }

  // Save the outcome as text; approval tokens do not survive a reload.
  function finishApproval(index: number, outcome: string) {
    chats.update(chats.activeId, messages.map((message, i) => i === index
      ? { ...message, approval: undefined, content: `${message.content}\n\n${outcome}` }
      : message));
  }

  async function confirm(index: number, approval: Approval) {
    setBusy(true);
    const { payload } = await post({ approval_token: approval.token })
      .catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    if (payload.ok && approval.scope) {
      const refreshed = await post({ action: "config_read" }).catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
      if (refreshed.payload.ok) setConfig(refreshed.payload as Config);
      if (approval.scope === "default" && payload.read_back) {
        const next = payload.read_back as Policy;
        setContext((value) => value ? { ...value, policy: next } : value);
      }
    }
    if (payload.ok) void loadDrafts();
    setBusy(false);
    finishApproval(index, payload.ok
        ? approval.scope
          ? `Saved: ${approval.label}. Settings checked.`
          : approval.kind === "exam_draft_save"
            ? "Draft saved. Review it in My exam drafts below, approve it yourself, then submit it yourself — nothing has been submitted yet."
            : `Saved and verified: ${approval.summary || approval.label}`
        : `That could not be saved or verified. ${String(payload.code || "Please review the current setting and try again.")}`);
  }

  async function viewDraft(draft: ExamDraft) {
    setDraftBusy(draft.id);
    const { payload } = await post({ action: "exam_draft_read", draftId: draft.id })
      .catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setDraftBusy("");
    if (payload.ok && payload.draft) setOpenDraft(payload.draft as ExamDraft);
  }

  async function approveDraft(draft: ExamDraft) {
    setDraftBusy(draft.id);
    const { payload } = await post({
      action: "exam_draft_approve", draftId: draft.id, contentHash: draft.content_hash,
    }).catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setDraftBusy("");
    chats.update(chats.activeId, [...messages, {
      role: "assistant",
      content: payload.ok
        ? `Approved by you: "${draft.title}". It is still not submitted — tap Submit in My exam drafts when you are ready.`
        : `That draft could not be approved (${String(payload.code || "please review it again")}). Nothing was submitted.`,
    }]);
    void loadDrafts();
    if (payload.ok) void viewDraft(draft);
  }

  async function submitDraft(draft: ExamDraft) {
    setDraftBusy(draft.id);
    const { payload } = await post({
      action: "exam_draft_submit", draftId: draft.id,
      idempotencyKey: `${draft.id}:${draft.content_hash}`,
    }).catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setDraftBusy("");
    chats.update(chats.activeId, [...messages, {
      role: "assistant",
      content: payload.ok
        ? payload.already_submitted
          ? `"${draft.title}" was already submitted to Examination Collation — no second copy was created.`
          : `Submitted by you to Examination Collation: "${draft.title}" (version ${String(payload.submission_version || 1)}${payload.late ? ", marked late" : ""}). The answer key stayed with your draft.`
        : `Submission was refused (${String(payload.code || "try again")}). Your approved draft is unchanged.`,
    }]);
    void loadDrafts();
  }

  async function loadConfig() {
    setShowConfig(true);
    if (config) return;
    setConfigError("");
    const { payload } = await post({ action: "config_read" }).catch(() => ({ payload: { ok: false } }));
    if (!payload.ok) setConfigError("Settings couldn’t load. Close and reopen them to try again.");
    if (payload.ok) setConfig(payload as Config);
  }

  async function saveConfig(scope: string, key: string, policy: Override | Policy): Promise<boolean> {
    if (locked) return false;
    setBusy(true);
    const { payload } = await post({ action: "config_save", scope, key, policy })
      .catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setBusy(false);
    if (payload.ok && payload.approval) {
      setShowConfig(false);
      const approval = payload.approval as Approval;
      const account = config?.accounts?.find((a) => a.person_id === key);
      const label = scope === "default" ? "All staff" : scope === "role" ? key.replaceAll("_", " ") : [account?.full_name, account?.staff_number].filter(Boolean).join(" · ") || "Selected staff member";
      const describe = (value: unknown) => value == null ? "usual setting" : typeof value === "boolean" ? (value ? "on" : "off") : String(value);
      const before = approval.before as Partial<Override> | null;
      const fields = { enabled: "Assistant", reads_enabled: "View records", writes_enabled: "Make changes after confirmation", daily_cap: "Questions per day" };
      const summary = (Object.keys(fields) as (keyof Override)[]).map((field) =>
        `${fields[field]}: ${describe(before?.[field])} → ${describe(approval.policy?.[field])}`).join(" · ");
      chats.update(chats.activeId, [...messages, {
        role: "assistant", content: `Review settings for ${label}. Nothing changes until you confirm.`,
        approval: { ...approval, label, summary },
      }]);
      return true;
    }
    chats.update(chats.activeId, [...messages, { role: "assistant", content: friendly(String(payload.code || "")) }]);
    return false;
  }

  if (error) {
    return (
      <main className="sa-page">
        <div className="sa-card">
          <h1>My Assistant</h1>
          <p role="alert">{error}</p>
          <p><Link href="/workspace">Back to Staff Portal</Link> · <Link href="/portal/sign-in?return_to=%2Fworkspace%2Fassistant">Sign in</Link></p>
        </div>
      </main>
    );
  }
  if (!context || !chats.ready || !active) {
    return <main className="sa-page"><div className="sa-card">{chats.error ? <p role="alert">{chats.error}</p> : <p role="status">Loading your assistant…</p>}</div></main>;
  }

  const person = context.person || {};
  const policy = context.policy;
  const disabled = !context.is_management && policy && (!policy.enabled || !policy.reads_enabled);
  const subjects = context.allocations?.subjects || [];
  const classes = context.allocations?.classes || [];

  const options = section === "role"
    ? (config?.known_roles || []).map((role) => ({ id: role, name: role.replaceAll("_", " "), policy: config?.roles?.find((row) => row.role_code === role) }))
    : (config?.accounts || []).map((a) => ({ id: a.person_id, name: [a.full_name, a.staff_number, a.designation].filter(Boolean).join(" · "), policy: a.override }));
  const selected = options.find((option) => option.id === target);
  const managementSettings = context.is_management && showConfig && (
    <section className="sa-card sa-config" aria-label="Assistant management settings">
      {!config ? <p role="status">{configError || "Loading settings…"}</p> : <>
        <p>Choose what to manage. Changes to access need your confirmation in chat.</p>
        {Object.entries({ default: "All staff", role: "Staff by role", account: "One staff member", budget: "Spending and allowances", connection: "Answering service" }).map(([id, name]) => (
          <div key={id}>
            <button type="button" className="sa-section" aria-expanded={section === id} onClick={() => { setSection(section === id ? "" : id); setTarget(""); }}>
              {name}<span aria-hidden="true">{section === id ? "−" : "+"}</span>
            </button>
            {section === id && <div className="sa-section-body">
              {id === "default" && config.default && <OverrideEditor school title="Usual settings for current and new staff" initial={config.default} onSave={(p) => saveConfig("default", "", p)} />}
              {(id === "role" || id === "account") && <>
                <p>Choose “Use usual setting” or leave the limit blank to follow the wider rules.</p>
                <label className="sa-field">{id === "role" ? "Role" : "Staff member"}
                  <select value={target} onChange={(event) => setTarget(event.target.value)}>
                    <option value="">Choose…</option>
                    {options.map((option) => <option key={option.id} value={option.id}>{option.name}</option>)}
                  </select>
                </label>
                {selected && <OverrideEditor key={target} title={selected.name} initial={selected.policy || { enabled: null, reads_enabled: null, writes_enabled: null, daily_cap: null }} onSave={(p) => saveConfig(id, target, p)} />}
              </>}
              {id === "budget" && <BudgetPanel />}
              {id === "connection" && <><p>If answers stop because credit has run out, check the balance with the service provider. Changing staff allowances does not buy credit.</p><details><summary>Technical setup</summary><ModelConfigPanel /></details></>}
            </div>}
          </div>
        ))}
      </>}
    </section>
  );

  if (mode === "panel" || mode === "page") {
    const archived = chats.threads.filter((thread) => thread.archived);
    return (
      <div className={mode === "panel" ? "assistant-chat-shell" : "assistant-simple-page"}>
        {mode === "page" && <header className="assistant-page-brand"><span className="assistant-avatar assistant-avatar-small" aria-hidden="true"><span className="assistant-avatar-face"><i /></span></span><span>My Assistant</span></header>}
        <div className={styles.toolbar} role="group" aria-label="Chats">
          <button type="button" disabled={locked} onClick={() => changeChat(chats.create)}><Plus size={16} aria-hidden />New chat</button>
          <select aria-label="Chat history" disabled={locked} value={active.id} title={active.title}
            onChange={(event) => {
              const id = event.currentTarget.value;
              changeChat(() => chats.select(id));
            }}>
            {chats.threads.filter((thread) => !thread.archived).map((thread) => (
              <option key={thread.id} value={thread.id}>{thread.title}</option>
            ))}
          </select>
          <Menu.Root>
            <Menu.Trigger disabled={locked} aria-label="Chat options" title="Chat options"><Ellipsis size={20} aria-hidden /></Menu.Trigger>
            <Menu.Portal>
              <Menu.Content className={styles.menu} align="end" sideOffset={4} collisionPadding={8}>
                <Menu.Item onSelect={() => {
                  const title = window.prompt("Rename chat", active.title)?.trim();
                  if (title && title !== active.title) chats.rename(active.id, title);
                }}><Pencil size={16} aria-hidden />Rename chat</Menu.Item>
                <Menu.Item onSelect={() => changeChat(() => chats.archive(active.id))}><Archive size={16} aria-hidden />Archive chat</Menu.Item>
                <Menu.Item onSelect={() => {
                  if (window.confirm(`Permanently delete “${active.title}” and its messages?`)) {
                    changeChat(() => chats.remove(active.id));
                  }
                }}><Trash2 size={16} aria-hidden />Delete chat</Menu.Item>
                {archived.length > 0 && <Menu.Label className={styles.label}>Archived chats</Menu.Label>}
                {archived.map((thread) => (
                  <Menu.Item key={thread.id} onSelect={() => changeChat(() => chats.archive(thread.id))}>
                    <ArchiveRestore size={16} aria-hidden />Restore “{thread.title}”
                  </Menu.Item>
                ))}
              </Menu.Content>
            </Menu.Portal>
          </Menu.Root>
        </div>
        {chats.error && <p className="assistant-inline-error" role="alert">{chats.error}</p>}
        {!messages.length && (
          <div className={`assistant-welcome ${styles.welcome}`}>
            <p className="assistant-greeting">Hello {person.full_name?.trim().split(/\s+/)[0] || "there"}, what can I do for you?</p>
            <p className="assistant-welcome-note">Pick a topic or ask me anything.</p>
            <div className="assistant-suggestions">
              {[
                "What duties and score-entry slots are open for me?",
                "Which exam slots are assigned to me?",
                "Help me with my Teaching Compass",
                "Any new notices for me?",
              ].map((starter) => <button key={starter} type="button" disabled={locked || Boolean(disabled)} onClick={() => void send(starter)}>{starter}</button>)}
            </div>
          </div>
        )}
        <div className="assistant-chat-messages" aria-live="polite">
          {messages.map((message, index) => <div key={index} className={`sa-msg sa-msg-${message.role}`}>
            {message.attachments && message.attachments.length > 0 && (
              <div className="assistant-message-attachments">
                {message.attachments.map((a) => a.isImage
                  ? <img key={a.id} src={a.url} alt={a.file.name} />
                  : <span key={a.id} className="assistant-attachment-chip"><FileText size={15} aria-hidden /><span>{a.file.name}</span></span>)}
              </div>
            )}
            <AssistantMarkdown content={message.content} />
            {message.approval && <div className="sa-approval"><strong>Confirm before saving</strong><span>{message.approval.summary || message.approval.label}</span><div>
              <button type="button" className="sa-btn" disabled={busy} onClick={() => void confirm(index, message.approval as Approval)}>Confirm and save</button>
              <button type="button" className="sa-btn sa-btn-ghost" disabled={busy} onClick={() => finishApproval(index, "Cancelled. Nothing was saved.")}>Cancel</button>
            </div></div>}
            {message.document && <p className="sa-done"><a className="sa-btn" href={`/api/staff-assistant?card=${encodeURIComponent(message.document.student)}&class=${encodeURIComponent(message.document.classKey)}&term=${encodeURIComponent(message.document.term)}&session=${encodeURIComponent(message.document.session)}&format=pdf`}>Download report card — {message.document.name}</a></p>}
          </div>)}
          {busy && <p className="sa-busy" role="status">Working<span className="assistant-typing" aria-label="…"><i /><i /><i /></span></p>}
          <div ref={endRef} />
        </div>
        {error && <p className="assistant-inline-error" role="alert">{error}</p>}
        {disabled ? <p className="assistant-inline-error" role="alert">{friendly(policy && !policy.enabled ? "STAFF_ASSISTANT_DISABLED" : "STAFF_ASSISTANT_READS_DISABLED")}</p> : (
          <form className="assistant-composer" onSubmit={(event) => { event.preventDefault(); if (submittedByButton(event)) void send(input); }}>
            {attachments.length > 0 && (
              <div className="assistant-attachment-chips">
                {attachments.map((a) => (
                  <span className="assistant-attachment-chip" key={a.id}>
                    {a.isImage ? <img src={a.url} alt="" /> : <FileText size={16} aria-hidden />}
                    <span>{a.file.name}</span>
                    <small>{fileSizeLabel(a.file.size)}</small>
                    <button type="button" aria-label={`Remove ${a.file.name}`} onClick={() => removeAttachment(a.id)}><X size={14} aria-hidden /></button>
                  </span>
                ))}
              </div>
            )}
            {attachmentError && <p className="assistant-inline-error" role="alert">{attachmentError}</p>}
            <div className="assistant-composer-row">
              <input ref={fileInputRef} hidden type="file" multiple accept="image/png,image/jpeg,image/webp,image/gif,.pdf,.doc,.docx,.xls,.xlsx,.txt,.csv" aria-label="Attach images or files" onChange={(event) => {
                const files = [...(event.target.files || [])];
                event.currentTarget.value = "";
                setPreparing(true);
                void pickFiles(files).finally(() => setPreparing(false));
              }} />
              <button type="button" disabled={locked} className="assistant-attach-button" aria-label="Attach images or files" onClick={() => fileInputRef.current?.click()}><Paperclip size={18} /></button>
              <textarea id="assistant-chat-input" aria-label="Message your assistant" value={input} rows={1} maxLength={4000} placeholder="Write a message…" onChange={(event) => setInput(event.target.value)} onKeyDown={(event) => { if (shouldSendOnEnter({ key: event.key, shiftKey: event.shiftKey, isComposing: event.nativeEvent.isComposing, keyCode: event.keyCode, coarsePointer: isCoarsePointer() })) { event.preventDefault(); void send(input); } }} />
              <button type="submit" disabled={locked || (!input.trim() && !attachments.length)} aria-label="Send message">Send</button>
            </div>
          </form>
        )}
        <details className="assistant-info">
          <summary aria-label="Assistant information and settings"><span aria-hidden="true">ⓘ</span> About & settings</summary>
          <p>Assistant help for the work available to your account.</p>
          <p>{policy?.writes_enabled ? "Changes require your confirmation." : "You can ask questions and view records. Changes are off."}</p>
          <BudgetBar budget={context.budget} purseIsPlaceholder={context.purse_is_placeholder} />
          {context.is_management && <button type="button" className="sa-btn sa-btn-ghost" onClick={() => (showConfig ? setShowConfig(false) : void loadConfig())}>{showConfig ? "Hide management settings" : "Management settings"}</button>}
          {managementSettings}
        </details>
        {mode === "page" && <p className="assistant-back-link"><Link href="/workspace">Back to Staff Portal</Link></p>}
      </div>
    );
  }

  return (
    <main className="sa-page">
      <header className="sa-head">
        <Link href="/workspace" className="sa-back">← Staff Portal</Link>
        <h1>My Assistant</h1>
        <p className="sa-sub">
          {person.full_name}{person.designation ? ` · ${person.designation}` : ""}
          {context.academic_session ? ` · ${context.academic_session}` : ""}{context.term ? ` · ${context.term}` : ""}
        </p>
        <div className="sa-chips">
          {classes.map((c) => <span key={`c-${c.class_key}`} className="sa-chip">{c.class_key}{c.responsibility ? ` (${c.responsibility.replaceAll("_", " ")})` : ""}</span>)}
          {subjects.slice(0, 8).map((s) => <span key={`s-${s.class_key}-${s.subject_name}`} className="sa-chip">{s.subject_name} · {s.class_key}</span>)}
          {context.finance?.site && <span className="sa-chip">{context.finance.site} bursar</span>}

        </div>
        <p className="sa-scope">
          This assistant only sees your own account: {(context.tools || []).map((t) => TOOL_LABELS[t] || t).join(" · ") || "nothing right now"}.
          {policy && !policy.writes_enabled && !context.is_management ? " You can ask questions and view records, but cannot make changes." : " Every change needs your confirmation tap first."}
          {context.is_management ? <> Management: your full <Link href="/assistant">School Assistant</Link> is unchanged.</> : null}
        </p>
        {context.is_management && (
          <button type="button" className="sa-btn sa-btn-ghost" onClick={() => (showConfig ? setShowConfig(false) : void loadConfig())}>
            {showConfig ? "Hide management settings" : "Management settings"}
          </button>
        )}
      </header>

      {managementSettings}

      {drafts.length > 0 && (
        <section className="sa-card" aria-label="My exam drafts">
          <h2>My exam drafts</h2>
          <p className="sa-sub">Drafts are private to you. Only you can approve a draft, and only you can submit it. The answer key never enters the submitted paper.</p>
          {drafts.map((draft) => (
            <div key={draft.id} className="sa-config-row">
              <strong>{draft.title}</strong>
              <span className="sa-sub">
                {draft.slot_label} · {draft.question_count} questions · {draft.total_marks} marks · v{draft.version} · {draft.status}
                {draft.status === "submitted" && draft.submission_version ? ` (collation version ${draft.submission_version})` : ""}
                {draft.last_error ? ` · last error: ${draft.last_error}` : ""}
              </span>
              <div>
                <button type="button" className="sa-btn sa-btn-ghost" disabled={draftBusy === draft.id}
                  onClick={() => void viewDraft(draft)}>Review</button>
                {draft.status === "draft" && (
                  <button type="button" className="sa-btn" disabled={draftBusy === draft.id}
                    onClick={() => void approveDraft(draft)}>Approve (my decision)</button>
                )}
                {draft.status === "approved" && (
                  <button type="button" className="sa-btn" disabled={draftBusy === draft.id}
                    onClick={() => void submitDraft(draft)}>Submit to collation</button>
                )}
              </div>
              {openDraft?.id === draft.id && (
                <div>
                  {openDraft.instructions ? <p>{openDraft.instructions}</p> : null}
                  <ol>
                    {(openDraft.questions || []).map((q, i) => (
                      <li key={i}>{q.prompt} ({q.marks} marks) — Compass Week {q.compassWeek}: {q.topic}</li>
                    ))}
                  </ol>
                  <details>
                    <summary>Answer key (private, not submitted)</summary>
                    <pre>{openDraft.answer_key}</pre>
                  </details>
                </div>
              )}
            </div>
          ))}
        </section>
      )}

      <section className="sa-chat" aria-label="Assistant chat">
        {messages.length === 0 && (
          <div className="sa-starters">
            <p>Ask anything — general questions, or your own classes, subjects, notices{context.finance?.site ? ", site finance" : ""}, scores, attendance or exam drafts. I can only use what your account itself may use.</p>
            {STARTERS.map((starter) => (
              <button key={starter} type="button" className="sa-starter" disabled={Boolean(disabled)}
                onClick={() => void send(starter)}>{starter}</button>
            ))}
          </div>
        )}
        {messages.map((message, index) => (
          <div key={index} className={`sa-msg sa-msg-${message.role}`}>
            <AssistantMarkdown content={message.content} />
            {message.approval && (
              <div className="sa-approval">
                <strong>Confirm before saving</strong>
                <span>{message.approval.summary || message.approval.label}</span>
                <div>
                  <button type="button" className="sa-btn" disabled={busy}
                    onClick={() => void confirm(index, message.approval as Approval)}>Confirm and save</button>
                  <button type="button" className="sa-btn sa-btn-ghost" disabled={busy}
                    onClick={() => finishApproval(index, "Cancelled. Nothing was saved.")}>Cancel</button>
                </div>
              </div>
            )}
            {message.document && (
              <p className="sa-done">
                <a className="sa-btn" href={`/api/staff-assistant?card=${encodeURIComponent(message.document.student)}&class=${encodeURIComponent(message.document.classKey)}&term=${encodeURIComponent(message.document.term)}&session=${encodeURIComponent(message.document.session)}&format=pdf`}>
                  Download report card — {message.document.name}
                </a>
              </p>
            )}
          </div>
        ))}
        {busy && <p className="sa-busy" role="status">Working…</p>}
        <div ref={endRef} />
      </section>

      {disabled ? (
        <p className="sa-card" role="alert">{friendly(policy && !policy.enabled ? "STAFF_ASSISTANT_DISABLED" : "STAFF_ASSISTANT_READS_DISABLED")}</p>
      ) : (
        <form className="sa-composer" onSubmit={(e) => { e.preventDefault(); if (submittedByButton(e)) void send(input); }}>
          <label className="sr-only" htmlFor="sa-input">Message your assistant</label>
          <textarea id="sa-input" value={input} rows={2} maxLength={4000}
            placeholder="Ask anything, or about your classes, scores, finance or exam drafts…"
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={(e) => { if (shouldSendOnEnter({ key: e.key, shiftKey: e.shiftKey, isComposing: e.nativeEvent.isComposing, keyCode: e.keyCode, coarsePointer: isCoarsePointer() })) { e.preventDefault(); void send(input); } }} />
          <button type="submit" className="sa-btn" disabled={busy || !input.trim()}>Send</button>
        </form>
      )}
    </main>
  );
}
