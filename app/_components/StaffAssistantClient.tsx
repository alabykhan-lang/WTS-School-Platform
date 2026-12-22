"use client";

import Link from "next/link";
import { useEffect, useRef, useState } from "react";
import { ModelConfigPanel } from "./ModelConfigPanel";
import { BudgetBar, BudgetPanel, type AccountBudget } from "./BudgetPanel";
import { useVisualViewport } from "./useVisualViewport";
import { Archive, ArchiveRestore, Ellipsis, FileText, Paperclip, Pencil, Plus, Trash2, X } from "lucide-react";
import * as Menu from "@radix-ui/react-dropdown-menu";
import { useChats } from "./useChats";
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
    STAFF_ASSISTANT_READS_DISABLED: "Management has switched assistant reads off for your account.",
    STAFF_ASSISTANT_DAILY_CAP: "You have reached today's assistant limit. It resets tomorrow.",
    ASSISTANT_BUDGET_EXHAUSTED: "You have used your assistant allowance for this term. Ask management to top it up from the reserve or add a new purchase.",
    ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED: "The school assistant model is not configured yet. Please tell management.",
    ATTACHMENT_TOO_MANY: "Attach no more than 4 files per message.",
    ATTACHMENT_TOO_LARGE: "That attachment is too large. Each file must be 4 MB or less, 8 MB in total.",
    ATTACHMENT_UNSUPPORTED: "That file type is not supported. Attach PNG, JPG, WebP or GIF images, or PDF, DOCX, XLS, XLSX, TXT or CSV files.",
    ATTACHMENT_UNREADABLE: "That file could not be read here. Try a DOCX, TXT or CSV copy, or paste the text.",
  };
  return map[code || ""] || "Something went wrong. Please try again.";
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

function TriSelect({ value, onChange, label }: { value: boolean | null; onChange: (v: boolean | null) => void; label: string }) {
  return (
    <label className="sa-field">
      <span>{label}</span>
      <select value={value === null ? "inherit" : value ? "on" : "off"}
        onChange={(e) => onChange(e.target.value === "inherit" ? null : e.target.value === "on")}>
        <option value="inherit">Inherit</option>
        <option value="on">On</option>
        <option value="off">Off</option>
      </select>
    </label>
  );
}

function OverrideEditor({ title, initial, onSave }: {
  title: string;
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
        <TriSelect label="Assistant" value={draft.enabled} onChange={(v) => setDraft({ ...draft, enabled: v })} />
        <TriSelect label="Reads" value={draft.reads_enabled} onChange={(v) => setDraft({ ...draft, reads_enabled: v })} />
        <TriSelect label="Writes" value={draft.writes_enabled} onChange={(v) => setDraft({ ...draft, writes_enabled: v })} />
        <label className="sa-field">
          <span>Daily cap</span>
          <input type="number" min={0} max={10000} placeholder="Inherit"
            value={draft.daily_cap ?? ""}
            onChange={(e) => setDraft({ ...draft, daily_cap: e.target.value === "" ? null : Number(e.target.value) })} />
        </label>
        <button type="button" className="sa-btn" disabled={saving} onClick={async () => {
          setSaving(true); setSaved(false);
          const proposed = await onSave(draft);
          setSaving(false); setSaved(proposed);
        }}>{saving ? "Saving…" : saved ? "Saved" : "Save"}</button>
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
    if (!trimmed || locked || !active) return;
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
    setBusy(false);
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
          ? `Saved: ${approval.label}. Verified from the policy record.`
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
    const { payload } = await post({ action: "config_read" });
    if (payload.ok) setConfig(payload as Config);
  }

  async function saveConfig(scope: string, key: string, policy: Override | Policy): Promise<boolean> {
    if (locked) return false;
    setBusy(true);
    const { payload } = await post({ action: "config_save", scope, key, policy })
      .catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setBusy(false);
    if (payload.ok && payload.approval) {
      chats.update(chats.activeId, [...messages, {
        role: "assistant",
        content: `Review ${scope}${key ? ` ${key}` : ""}: ${JSON.stringify((payload.approval as Approval).before ?? "inherited / none")} → ${JSON.stringify((payload.approval as Approval).policy || {})}. Nothing changes until you confirm.`,
        approval: payload.approval as Approval,
      }]);
      return false;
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
            <p>{message.content}</p>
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
          <form className="assistant-composer" onSubmit={(event) => { event.preventDefault(); void send(input); }}>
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
              <textarea id="assistant-chat-input" aria-label="Message your assistant" value={input} rows={1} maxLength={4000} placeholder="Write a message…" onChange={(event) => setInput(event.target.value)} onKeyDown={(event) => { if (event.key === "Enter" && !event.shiftKey) { event.preventDefault(); void send(input); } }} />
              <button type="submit" disabled={locked || (!input.trim() && !attachments.length)} aria-label="Send message">Send</button>
            </div>
          </form>
        )}
        <details className="assistant-info">
          <summary aria-label="Assistant information and settings"><span aria-hidden="true">ⓘ</span> About & settings</summary>
          <p>Assistant help for the work available to your account.</p>
          <p>{policy?.writes_enabled ? "Changes require your confirmation." : "Questions and reads are available; changes are off."}</p>
          <BudgetBar budget={context.budget} purseIsPlaceholder={context.purse_is_placeholder} />
          {context.is_management && <button type="button" className="sa-btn sa-btn-ghost" onClick={() => (showConfig ? setShowConfig(false) : void loadConfig())}>{showConfig ? "Hide management settings" : "Management settings"}</button>}
          {showConfig && config && <section className="sa-card sa-config" aria-label="Assistant management settings">
            <BudgetPanel />
            <ModelConfigPanel />
            <h2>Default for all staff</h2>
            <p>New accounts inherit this default. Proposed changes still need confirmation.</p>
            {config.default && <OverrideEditor title="Default for all staff" initial={config.default} onSave={(p) => saveConfig("default", "", { enabled: p.enabled ?? true, reads_enabled: p.reads_enabled ?? true, writes_enabled: p.writes_enabled ?? false, daily_cap: p.daily_cap ?? 30 })} />}
            <h2>Role overrides</h2>{(config.known_roles || []).map((role) => { const existing = (config.roles || []).find((item) => item.role_code === role); return <OverrideEditor key={role} title={role.replaceAll("_", " ")} initial={existing || { enabled: null, reads_enabled: null, writes_enabled: null, daily_cap: null }} onSave={(p) => saveConfig("role", role, p)} />; })}
            <h2>Account overrides</h2>{(config.accounts || []).map((account) => <OverrideEditor key={account.person_id} title={`${account.full_name}${account.staff_number ? ` · ${account.staff_number}` : ""}`} initial={account.override || { enabled: null, reads_enabled: null, writes_enabled: null, daily_cap: null }} onSave={(p) => saveConfig("account", account.person_id, p)} />)}
          </section>}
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
          {policy && !policy.writes_enabled && !context.is_management ? " Writes are off by management default; reads and general questions still work." : " Every change needs your confirmation tap first."}
          {context.is_management ? <> Management: your full <Link href="/assistant">School Assistant</Link> is unchanged.</> : null}
        </p>
        {context.is_management && (
          <button type="button" className="sa-btn sa-btn-ghost" onClick={() => (showConfig ? setShowConfig(false) : void loadConfig())}>
            {showConfig ? "Hide assistant configuration" : "Assistant configuration (management)"}
          </button>
        )}
      </header>

      {showConfig && config && (
        <section className="sa-card sa-config" aria-label="Assistant configuration">
          <BudgetPanel />
          <ModelConfigPanel />
          <h2>Management default</h2>
          <p>Every account, including new accounts, inherits this unless a role or account override below says otherwise. Defaults: reads on, writes off.</p>
          {config.default && (
            <OverrideEditor title="Default for all staff"
              initial={config.default}
              onSave={(p) => saveConfig("default", "", {
                enabled: p.enabled ?? true, reads_enabled: p.reads_enabled ?? true,
                writes_enabled: p.writes_enabled ?? false, daily_cap: p.daily_cap ?? 30,
              })} />
          )}
          <h2>Role overrides</h2>
          {(config.known_roles || []).map((role) => {
            const existing = (config.roles || []).find((r) => r.role_code === role);
            return (
              <OverrideEditor key={role} title={role.replaceAll("_", " ")}
                initial={existing || { enabled: null, reads_enabled: null, writes_enabled: null, daily_cap: null }}
                onSave={(p) => saveConfig("role", role, p)} />
            );
          })}
          <h2>Account overrides</h2>
          {(config.accounts || []).map((account) => (
            <OverrideEditor key={account.person_id}
              title={`${account.full_name}${account.staff_number ? ` · ${account.staff_number}` : ""}${account.designation ? ` · ${account.designation}` : ""}`}
              initial={account.override || { enabled: null, reads_enabled: null, writes_enabled: null, daily_cap: null }}
              onSave={(p) => saveConfig("account", account.person_id, p)} />
          ))}
        </section>
      )}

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
            <p>{message.content}</p>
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
        <form className="sa-composer" onSubmit={(e) => { e.preventDefault(); void send(input); }}>
          <label className="sr-only" htmlFor="sa-input">Message your assistant</label>
          <textarea id="sa-input" value={input} rows={2} maxLength={4000}
            placeholder="Ask anything, or about your classes, scores, finance or exam drafts…"
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={(e) => { if (e.key === "Enter" && !e.shiftKey) { e.preventDefault(); void send(input); } }} />
          <button type="submit" className="sa-btn" disabled={busy || !input.trim()}>Send</button>
        </form>
      )}
    </main>
  );
}
