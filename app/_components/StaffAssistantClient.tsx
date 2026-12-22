"use client";

import Link from "next/link";
import { useEffect, useRef, useState } from "react";

type Policy = { enabled: boolean; reads_enabled: boolean; writes_enabled: boolean; daily_cap: number };
type Override = { enabled: boolean | null; reads_enabled: boolean | null; writes_enabled: boolean | null; daily_cap: number | null };
type Context = {
  ok: boolean;
  code?: string;
  person?: { full_name?: string; staff_number?: string | null; designation?: string };
  is_management?: boolean;
  roles?: string[];
  policy?: Policy;
  usage?: { used_today: number; daily_cap: number };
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
type Approval = { token: string; label: string; status: string };
type Message = { role: "user" | "assistant"; content: string; approval?: Approval; done?: string };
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
  my_teaching_compass: "My Teaching Compass",
  my_notices: "My notices",
  my_scores_summary: "My scores summary",
  my_finance_summary: "My site finance summary",
  compass_set_progress: "Teaching Compass progress (confirm first)",
};

const STARTERS = [
  "What are my allocations this term?",
  "Show my Teaching Compass subjects and progress",
  "Any new notices for me?",
  "Summarise my scores for my subjects",
];

function friendly(code?: string) {
  const map: Record<string, string> = {
    STAFF_SESSION_REQUIRED: "Your Staff Portal session has ended. Sign in again.",
    STAFF_SESSION_NOT_ACTIVE: "Your Staff Portal session has ended. Sign in again.",
    STAFF_ASSISTANT_NOT_READY: "Your personal assistant is being set up by management. Please try again later.",
    STAFF_ASSISTANT_DISABLED: "Management has switched the staff assistant off for your account.",
    STAFF_ASSISTANT_READS_DISABLED: "Management has switched assistant reads off for your account.",
    STAFF_ASSISTANT_DAILY_CAP: "You have reached today's assistant limit. It resets tomorrow.",
    ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED: "The school assistant model is not configured yet. Please tell management.",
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
  onSave: (policy: Override) => Promise<void>;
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
          await onSave(draft);
          setSaving(false); setSaved(true);
        }}>{saving ? "Saving…" : saved ? "Saved" : "Save"}</button>
      </div>
    </div>
  );
}

export function StaffAssistantClient() {
  const [context, setContext] = useState<Context | null>(null);
  const [error, setError] = useState("");
  const [messages, setMessages] = useState<Message[]>([]);
  const [input, setInput] = useState("");
  const [busy, setBusy] = useState(false);
  const [config, setConfig] = useState<Config | null>(null);
  const [showConfig, setShowConfig] = useState(false);
  const endRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    fetch("/api/staff-assistant", { credentials: "same-origin", cache: "no-store" })
      .then(async (r) => {
        const payload = await r.json().catch(() => ({ ok: false }));
        if (!r.ok || !payload.ok) setError(friendly(payload.code));
        else setContext(payload);
      })
      .catch(() => setError(friendly()));
  }, []);

  useEffect(() => { endRef.current?.scrollIntoView({ behavior: "smooth" }); }, [messages, busy]);

  async function send(text: string) {
    const trimmed = text.trim();
    if (!trimmed || busy) return;
    const next: Message[] = [...messages, { role: "user", content: trimmed }];
    setMessages(next);
    setInput("");
    setBusy(true);
    const { payload } = await post({
      messages: next.map((m) => ({ role: m.role, content: m.content })),
    }).catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setBusy(false);
    if (payload.usage && context) {
      setContext({ ...context, usage: payload.usage as Context["usage"] });
    }
    setMessages([...next, {
      role: "assistant",
      content: payload.ok ? String(payload.text || "") : friendly(String(payload.code || "")),
      approval: payload.ok && payload.approval ? (payload.approval as Approval) : undefined,
    }]);
  }

  async function confirm(index: number, approval: Approval) {
    setBusy(true);
    const { payload } = await post({ approval_token: approval.token })
      .catch(() => ({ payload: { ok: false } as Record<string, unknown> }));
    setBusy(false);
    setMessages((current) => current.map((m, i) => i === index
      ? { ...m, approval: undefined, done: payload.ok ? `Saved: ${approval.label} is now ${approval.status.replace("_", " ")}.` : "That could not be saved. Please try again from Teaching Compass." }
      : m));
  }

  async function loadConfig() {
    setShowConfig(true);
    if (config) return;
    const { payload } = await post({ action: "config_read" });
    if (payload.ok) setConfig(payload as Config);
  }

  async function saveConfig(scope: string, key: string, policy: Override | Policy) {
    await post({ action: "config_save", scope, key, policy });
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
  if (!context) {
    return <main className="sa-page"><div className="sa-card"><p>Loading your assistant…</p></div></main>;
  }

  const person = context.person || {};
  const policy = context.policy;
  const disabled = !context.is_management && policy && (!policy.enabled || !policy.reads_enabled);
  const subjects = context.allocations?.subjects || [];
  const classes = context.allocations?.classes || [];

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
          {context.usage && <span className="sa-chip">{context.usage.used_today}/{context.usage.daily_cap} today</span>}
        </div>
        <p className="sa-scope">
          This assistant only sees your own account: {(context.tools || []).map((t) => TOOL_LABELS[t] || t).join(" · ") || "nothing right now"}.
          {policy && !policy.writes_enabled && !context.is_management ? " Writes are off by management default." : ""}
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

      <section className="sa-chat" aria-label="Assistant chat">
        {messages.length === 0 && (
          <div className="sa-starters">
            <p>Ask about your own classes, subjects, notices{context.finance?.site ? ", site finance" : ""} or scores.</p>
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
                <span>{message.approval.label} → {message.approval.status.replace("_", " ")}</span>
                <div>
                  <button type="button" className="sa-btn" disabled={busy}
                    onClick={() => void confirm(index, message.approval as Approval)}>Confirm and save</button>
                  <button type="button" className="sa-btn sa-btn-ghost" disabled={busy}
                    onClick={() => setMessages((current) => current.map((m, i) => i === index ? { ...m, approval: undefined, done: "Cancelled. Nothing was saved." } : m))}>Cancel</button>
                </div>
              </div>
            )}
            {message.done && <p className="sa-done">{message.done}</p>}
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
            placeholder="Ask about your classes, subjects, notices or scores…"
            onChange={(e) => setInput(e.target.value)}
            onKeyDown={(e) => { if (e.key === "Enter" && !e.shiftKey) { e.preventDefault(); void send(input); } }} />
          <button type="submit" className="sa-btn" disabled={busy || !input.trim()}>Send</button>
        </form>
      )}
    </main>
  );
}
