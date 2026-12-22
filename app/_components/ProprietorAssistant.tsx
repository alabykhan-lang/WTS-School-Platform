"use client";

import { ChangeEvent, FormEvent, useEffect, useMemo, useRef, useState } from "react";
import { ModelConfigPanel } from "./ModelConfigPanel";
import { BudgetBar, BudgetPanel, type AccountBudget } from "./BudgetPanel";

type CardDoc = { student: string; classKey: string; term: string; session: string; name?: string };
/** One small mark for the kind of file that rides on a message. */
function attachIcon(kind: "sheet" | "photo" | "file") {
  if (kind === "photo") return <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M4 7h3l1.6-2h6.8L17 7h3v12H4Z"/><circle cx="12" cy="13" r="3.4"/></svg>;
  if (kind === "file") return <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true"><path d="M14 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V8Z"/><path d="M14 3v5h5"/></svg>;
  return <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true"><path d="M4 5h16v14H4Z"/><path d="M4 10h16M9 5v14M15 5v14"/></svg>;
}

type Attachment = { id: string; name: string; kind: "sheet" | "photo" | "file"; text: string; rows: number; preview?: string; uploading?: boolean; failed?: boolean; note?: string };
type Message = { role: "user" | "assistant"; content: string; failed?: boolean; doc?: CardDoc; document?: boolean; files?: Attachment[]; sheet?: string; sheetName?: string; sheetKind?: "sheet" | "photo" | "file" };
type Model = { id: string; label: string; description?: string; url?: string; providerId?: string };
type Thread = { id: string; title: string; messages: Message[]; updatedAt: number };
type Person = { id?: string; full_name?: string };
type SharedModelInfo = { model: string; label?: string; url?: string; has_key?: boolean };
type AssistantConfig = { configured: boolean; models: Model[]; default_model: string; default_url: string; results_url?: string; is_admin: boolean; is_owner?: boolean; shared_model?: SharedModelInfo | null; person?: Person; budget?: AccountBudget | null; budget_summary?: { purse_is_placeholder?: boolean } | null };
type TestState = { state: "idle" | "running" | "pass" | "fail"; message: string };
type Job = { threadId: string; messages: Message[]; started: number; jobId?: string };
type Notice = { notification_id: string; kind: string; title: string; body: string; url: string; class_key?: string | null; created_at: string; read: boolean };
type NoticeDetail = { notification_id: string; kind: string; title: string; body: string; created_at: string; class_label?: string | null; subject?: string | null; session?: string | null; term?: string | null; actor?: string | null; learners: { id: string; name: string; admno?: string | null }[]; changes: { student: string; component: string | null; old: number | null; new: number | null }[] };

/** One in-app page, kept in history so the phone's back button can walk it. */
type ViewState = { type: "chat" | "notices" | "notice" | "settings" | "models" | "usage" | "camera"; id?: string };
const VIEW = "wtsView";

const DEFAULT_URL = "https://api.deepseek.com";
type InstallPromptEvent = Event & { prompt: () => Promise<void>; userChoice?: Promise<{ outcome?: string }> };

/** True when this window is the installed app, not a browser tab. */
function inApp() {
  if (typeof window === "undefined") return false;
  return window.matchMedia("(display-mode: standalone)").matches
    || (navigator as Navigator & { standalone?: boolean }).standalone === true;
}

function hostOf(value: string) {
  try { return new URL(value).host; } catch { return value; }
}
const FALLBACK_MODELS: Model[] = [
  { id: "deepseek-chat", label: "DeepSeek Chat", description: "Everyday school requests" },
  { id: "deepseek-reasoner", label: "DeepSeek Reasoner", description: "Longer reasoning tasks" },
];
/** Save the model the owner picked as the one every account answers with. */
async function shareSchoolModel(input: { model: string; label?: string; url?: string; key?: string; effort?: string }) {
  try {
    const response = await fetch("/api/assistant", {
      method: "POST",
      credentials: "same-origin",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "share_model", model: input.model, label: input.label, provider_url: input.url || "", provider_key: input.key || "", effort: input.effort || "" }),
    });
    return await response.json().catch(() => null) as { ok?: boolean; has_key?: boolean } | null;
  } catch {
    return null;
  }
}
/** Provider errors arrive as raw JSON; keep the one sentence the provider sent. */
function saidText(raw: unknown) {
  const text = String(raw || "").trim();
  if (!text) return "";
  try {
    const raw = JSON.parse(text) as unknown;
    const parsed = (Array.isArray(raw) ? raw[0] : raw) as { error?: { message?: string } | string; message?: string } | undefined;
    const inner = typeof parsed?.error === "string" ? parsed.error : parsed?.error?.message || parsed?.message || "";
    if (inner) return ` ${inner}`;
  } catch { /* not JSON */ }
  return ` ${text.slice(0, 200)}`;
}

const ERRORS: Record<string, string> = {
  ASSISTANT_MODEL_KEY_REJECTED: "The API key was rejected. Check the key in Models.",
  ASSISTANT_MODEL_NOT_FOUND: "The model name was not found. Check the model ID in Models.",
  ASSISTANT_MODEL_UNAVAILABLE: "This key cannot reach that model. Fetch the models the key supports and pick one.",
  ASSISTANT_MODEL_RATE_LIMITED: "The provider is limiting requests. Wait a moment and try again.",
  ASSISTANT_MODEL_BUSY: "The provider is busy right now. Try again in a moment, or pick another model.",
  ASSISTANT_MODEL_TIMEOUT: "The model took too long to answer. Try again.",
  ASSISTANT_MODEL_UNREACHABLE: "The provider could not be reached from the school server.",
  ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED: "Add a model API key in Models.",
  ASSISTANT_MODEL_QUOTA: "This model's credit has run out. Top up that key or switch to another model.",
  ASSISTANT_MODEL_REQUEST_FAILED: "The model could not answer. Check the model settings in Models.",
  ASSISTANT_PROVIDER_URL_INVALID: "The endpoint address is not a valid https chat-completions address.",
  ASSISTANT_ADMIN_REQUIRED: "Model settings are available to the developer account only.",
  ASSISTANT_MODEL_NOT_AVAILABLE: "That model name is too long or invalid.",
  STAFF_SESSION_REQUIRED: "Your sign-in expired. Reload the page and sign in again.",
  STAFF_SESSION_NOT_ACTIVE: "Your sign-in expired. Reload the page and sign in again.",
  PROPRIETOR_ACCESS_REQUIRED: "School Assistant is available to the Proprietor and Vice Principal only.",
  ASSISTANT_BUDGET_EXHAUSTED: "You have used your assistant allowance for this term. Add a purchase or top up from the reserve in Usage.",
  STAFF_SUSPENDED: "This account is suspended. Please contact school management.",
  ACCOUNT_NOT_ACTIVE: "No password is set on this account yet. Use Forgot Password on the sign-in page with your staff email and the school key, then sign in with the new one.",
  ACCOUNT_TEMPORARILY_LOCKED: "This account is locked after failed attempts. It unlocks on its own, or set a new password in Forgot Password.",
};

type Effort = "low" | "medium" | "high";

type Stored = {
  models: Model[];
  defaultModel: string;
  providerKey: string;
  keys: Record<string, string>;
  providerUrl: string;
  providerId: string;
  effort: Effort;
  usagePercent: number;
  perReplyCost: number;
  usageDays: number;
  usageUntil: number;
};

const PROVIDERS = [
  { id: "openminds", label: "OpenMinds", url: "https://openminds.one/v1/responses" },
  { id: "fosta", label: "Fosta", url: "https://codex.fosta.app/v1/responses" },
  { id: "yeta", label: "Yeta", url: "https://platform.yeta.ai/v1" },
  { id: "xingchiapi", label: "Xingchiapi", url: "https://api.xingchiapi.com/v1/responses" },
  { id: "deepseek", label: "DeepSeek", url: "https://api.deepseek.com" },
  { id: "openai", label: "OpenAI", url: "https://api.openai.com/v1" },
  { id: "gemini", label: "Gemini", url: "https://generativelanguage.googleapis.com/v1beta/openai" },
  { id: "other", label: "Other", url: "" },
];

const EFFORTS: { id: Effort; label: string }[] = [
  { id: "low", label: "Low (faster)" },
  { id: "medium", label: "Medium (balanced)" },
  { id: "high", label: "High (deeper)" },
];

function providerOf(url: string) {
  const match = PROVIDERS.find((provider) => provider.url && url.startsWith(provider.url));
  return match ? match.id : "other";
}

function inferProvider(modelId: string, url?: string): { providerId: string; url: string } {
  if (url) {
    const match = PROVIDERS.find((p) => p.url && url.startsWith(p.url));
    if (match) return { providerId: match.id, url };
  }
  const id = modelId.toLowerCase();
  if (id.includes("gemini")) return { providerId: "gemini", url: "https://generativelanguage.googleapis.com/v1beta/openai" };
  if (id.includes("xingchi")) return { providerId: "xingchiapi", url: "https://api.xingchiapi.com/v1/responses" };
  if (id.includes("gpt-6.1") || id.includes("sol")) return { providerId: "openminds", url: "https://openminds.one/v1/responses" };
  if (id.includes("deepseek")) return { providerId: "yeta", url: "https://platform.yeta.ai/v1" };
  return { providerId: "other", url: url || DEFAULT_URL };
}

function sanitiseModels(value: unknown, fallback: Model[]): Model[] {
  const list = Array.isArray(value) ? value : [];
  const clean = list
    .filter((item) => item && typeof item === "object")
    .map((item) => ({
      id: String((item as Model).id || "").trim(),
      label: String((item as Model).label || "").trim(),
      description: String((item as Model).description || ""),
      url: typeof (item as Model).url === "string" ? (item as Model).url : "",
      providerId: typeof (item as Model).providerId === "string" ? (item as Model).providerId : "",
    }))
    .filter((item) => item.id);
  return clean.length ? clean : fallback;
}

/** Keys are kept per provider so switching back to an old provider still works. */
function readKeys(saved: Partial<Stored>) {
  const raw = saved.keys;
  const clean: Record<string, string> = {};
  if (raw && typeof raw === "object") {
    for (const [id, value] of Object.entries(raw)) {
      if (typeof value === "string" && value.trim()) clean[id] = value.trim();
    }
  }
  if (!Object.keys(clean).length && typeof saved.providerKey === "string" && saved.providerKey) {
    clean[saved.providerId || providerOf(saved.providerUrl || "")] = saved.providerKey;
  }
  return clean;
}

function readStored(key: string, config: AssistantConfig): Stored {
  // A fresh account starts with the one model in use, not the whole provider list.
  const seed = config.default_model ? [{ id: config.default_model, label: config.default_model }] : FALLBACK_MODELS.slice(0, 1);
  const fallback: Stored = {
    models: seed,
    defaultModel: config.default_model || FALLBACK_MODELS[0].id,
    providerKey: "",
    keys: {},
    providerUrl: config.default_url || DEFAULT_URL,
    providerId: providerOf(config.default_url || DEFAULT_URL),
    effort: "low",
    usagePercent: 100,
    perReplyCost: 1,
    usageDays: 30,
    usageUntil: 0,
  };
  try {
    const saved = JSON.parse(localStorage.getItem(key) || "null") as Partial<Stored> | null;
    if (!saved) return fallback;
    // Older entries had no route of their own; pin them to the route they were saved under.
    const models = sanitiseModels(saved.models, fallback.models).map((model) => {
      const inferred = inferProvider(model.id, model.url);
      return {
        ...model,
        url: model.url || inferred.url || saved.providerUrl || fallback.providerUrl,
        providerId: model.providerId || inferred.providerId || saved.providerId || fallback.providerId,
      };
    });
    const defaultModel = models.some((model) => model.id === saved.defaultModel) ? String(saved.defaultModel) : models[0].id;
    return {
      models,
      defaultModel,
      providerKey: typeof saved.providerKey === "string" ? saved.providerKey : "",
      keys: readKeys(saved),
      providerUrl: typeof saved.providerUrl === "string" && saved.providerUrl ? saved.providerUrl : fallback.providerUrl,
      providerId: typeof saved.providerId === "string" && PROVIDERS.some((provider) => provider.id === saved.providerId) ? saved.providerId : providerOf(saved.providerUrl || fallback.providerUrl),
      effort: saved.effort === "medium" || saved.effort === "high" ? saved.effort : "low",
      usagePercent: Number.isFinite(saved.usagePercent) ? Math.max(0, Math.min(100, Number(saved.usagePercent))) : 100,
      perReplyCost: Number.isFinite(saved.perReplyCost) ? Math.max(0, Math.min(100, Number(saved.perReplyCost))) : 1,
      usageDays: Number.isFinite(saved.usageDays) ? Math.max(1, Math.min(365, Number(saved.usageDays))) : 30,
      usageUntil: Number.isFinite(saved.usageUntil) ? Number(saved.usageUntil) : 0,
    };
  } catch {
    return fallback;
  }
}

function renderInline(text: string) {
  return text.split(/(\*\*[^*]+\*\*|`[^`]+`)/g).filter(Boolean).map((part, index) => {
    if (part.startsWith("**") && part.endsWith("**") && part.length > 4) return <strong key={index}>{part.slice(2, -2)}</strong>;
    if (part.startsWith("`") && part.endsWith("`") && part.length > 2) return <code key={index}>{part.slice(1, -1)}</code>;
    return <span key={index}>{part}</span>;
  });
}

function splitCells(line: string) {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((cell) => cell.trim());
}

function renderBlocks(content: string) {
  const lines = content.split("\n");
  const blocks: React.ReactNode[] = [];
  let index = 0;
  while (index < lines.length) {
    const line = lines[index];
    if (/^\s*\|/.test(line)) {
      const rows: string[][] = [];
      while (index < lines.length && /^\s*\|/.test(lines[index])) { rows.push(splitCells(lines[index])); index += 1; }
      const body = rows.filter((row) => !row.every((cell) => /^:?-{2,}:?$/.test(cell)));
      const [head, ...rest] = body;
      if (head) {
        blocks.push(<div className="assistantTableWrap" key={`w${index}`}><table className="assistantTable" key={`t${index}`}><thead><tr>{head.map((cell, cellIndex) => <th key={cellIndex}>{renderInline(cell)}</th>)}</tr></thead><tbody>{rest.map((row, rowIndex) => <tr key={rowIndex}>{row.map((cell, cellIndex) => <td key={cellIndex}>{renderInline(cell)}</td>)}</tr>)}</tbody></table></div>);
      }
      continue;
    }
    if (!line.trim() || /^---+$/.test(line.trim())) { index += 1; continue; }
    blocks.push(<p key={`p${index}`}>{renderInline(line)}</p>);
    index += 1;
  }
  return blocks;
}

export function ProprietorAssistant({ build = "dev" }: { build?: string }) {
  const [config, setConfig] = useState<AssistantConfig | null>(null);
  const [loadError, setLoadError] = useState("");
  const [stored, setStoredKey] = useState("");
  const [settings, setSettings] = useState<Stored>({ models: FALLBACK_MODELS, defaultModel: FALLBACK_MODELS[0].id, providerKey: "", providerUrl: DEFAULT_URL, providerId: "yeta", effort: "low", usagePercent: 100, perReplyCost: 1, usageDays: 30, usageUntil: 0, keys: {} });
  const [threads, setThreads] = useState<Thread[]>([]);
  const [activeId, setActiveId] = useState("");
  const [tab, setTab] = useState<"chats" | "models" | "usage">("chats");

  // Android Chrome has both resize and overlay keyboard modes. Keep fixed UI
  // inside the visual viewport in either mode, rather than trusting innerHeight.
  useEffect(() => {
    const viewport = window.visualViewport;
    if (!viewport) return;
    const syncViewport = () => {
      const bottom = Math.max(0, window.innerHeight - (viewport.offsetTop + viewport.height));
      document.documentElement.style.setProperty("--assistant-vv-top", `${Math.max(0, viewport.offsetTop)}px`);
      document.documentElement.style.setProperty("--assistant-vv-bottom", `${bottom}px`);
      document.documentElement.style.setProperty("--assistant-vv-height", `${viewport.height}px`);
    };
    syncViewport();
    viewport.addEventListener("resize", syncViewport);
    viewport.addEventListener("scroll", syncViewport);
    window.addEventListener("resize", syncViewport);
    return () => {
      viewport.removeEventListener("resize", syncViewport);
      viewport.removeEventListener("scroll", syncViewport);
      window.removeEventListener("resize", syncViewport);
    };
  }, []);

  // The Test button is gone from the bar, so `?test=1` is how a tester still
  // gets free turns without touching the balance.
  const [testMode, setTestMode] = useState(() => typeof window !== "undefined" && new URLSearchParams(window.location.search).has("test"));
  const testRef = useRef(false);
  testRef.current = testMode;
  const [drawer, setDrawer] = useState(false);
  const [signingOut, setSigningOut] = useState(false);
  const [signOutError, setSignOutError] = useState("");
  const [draft, setDraft] = useState("");
  const [pending, setPending] = useState<Attachment[]>([]);
  const [attaching, setAttaching] = useState(false);
  /** Reading starts on send, never on attach. */
  const [reading, setReading] = useState(false);
  /** The chosen bytes, kept out of state so a chip stays light. */
  const pendingFiles = useRef(new Map<string, { file: File; forcePhoto: boolean }>());
  const [attachMenu, setAttachMenu] = useState(false);
  const [camera, setCamera] = useState<"starting" | "live" | "error" | null>(null);
  const [cameraError, setCameraError] = useState("");
  const [cameraReady, setCameraReady] = useState(false);

  const fileRef = useRef<HTMLInputElement>(null);
  const cameraRef = useRef<HTMLInputElement>(null);
  const galleryRef = useRef<HTMLInputElement>(null);
  const docRef = useRef<HTMLInputElement>(null);
  const videoRef = useRef<HTMLVideoElement>(null);
  const streamRef = useRef<MediaStream | null>(null);
  const cameraToken = useRef(0);
  const cameraPermission = useRef<PermissionState | "unknown">("unknown");

  const [busy, setBusy] = useState(false);
  const [busyThread, setBusyThread] = useState("");
  const [notify, setNotify] = useState<"off" | "on" | "denied">("off");
  const [notices, setNotices] = useState<Notice[]>([]);
  const [unread, setUnread] = useState(0);
  const [noticeOpen, setNoticeOpen] = useState(false);
  const [pushAsk, setPushAsk] = useState(false);
  const [isApp, setIsApp] = useState(false);
  const [installReady, setInstallReady] = useState(false);
  const installEvent = useRef<InstallPromptEvent | null>(null);
  const [detail, setDetail] = useState<NoticeDetail | null>(null);
  const [detailNote, setDetailNote] = useState("");
  const [noticeView, setNoticeView] = useState<"list" | "settings">("list");
  const [perm, setPerm] = useState<NotificationPermission | "unsupported">("default");
  const [subscribed, setSubscribed] = useState(false);
  const [oldApp, setOldApp] = useState(false);
  const [testState, setTestState] = useState<"idle" | "sending" | "sent" | "fail">("idle");
  const [testNote, setTestNote] = useState("");
  const pushTried = useRef(false);
  const [notice, setNotice] = useState("");
  const [approval, setApproval] = useState<{ token: string; summary: string; reason: string; optional: boolean } | null>(null);
  const [waitNote, setWaitNote] = useState("");
  const [form, setForm] = useState({ id: "", label: "", url: DEFAULT_URL, key: "", provider: "yeta", effort: "low" as Effort });
  const [showKey, setShowKey] = useState(false);
  const [test, setTest] = useState<TestState>({ state: "idle", message: "" });
  const [savedFlash, setSavedFlash] = useState(false);
  const [modelList, setModelList] = useState<string[]>([]);
  const [fetchingModels, setFetchingModels] = useState(false);
  const [probe, setProbe] = useState<Record<string, "testing" | "works" | "failed" | "busy">>({});
  const endRef = useRef<HTMLDivElement | null>(null);
  const draftRef = useRef<HTMLTextAreaElement | null>(null);
  const resumed = useRef(false);
  const [elapsed, setElapsed] = useState(0);
  const baseTitle = useRef("");
  const tabRef = useRef(tab);
  const activeRef = useRef(activeId);
  const notifyRef = useRef(notify);
  tabRef.current = tab; activeRef.current = activeId; notifyRef.current = notify;

  useEffect(() => {
    // A slow database must not leave the gate spinning forever; one retry, then a real message.
    const openWorkspace = async () => {
      for (let attempt = 0; ; attempt += 1) {
        try {
          const preview = new URLSearchParams(window.location.search).get("preview");
          return await fetch(`/api/assistant${preview ? `?preview=${encodeURIComponent(preview)}` : ""}`, { credentials: "same-origin", cache: "no-store", signal: AbortSignal.timeout(35000) });
        } catch {
          if (attempt >= 1) throw new Error("ASSISTANT_UNAVAILABLE");
          await new Promise((ready) => { window.setTimeout(ready, 1200); });
        }
      }
    };
    openWorkspace()
      .then(async (response) => {
        const value = await response.json();
        if (!response.ok || !value?.ok) throw new Error(String(value?.code || "ASSISTANT_UNAVAILABLE"));
        const personId = String(value.person?.id || "signed-in-user");
        setConfig(value as AssistantConfig);
        const settingsKey = `wts-assistant-settings:${personId}`;
        const chatKey = `wts-assistant-chats:${personId}`;
        setStoredKey(settingsKey);
        const loaded = readStored(settingsKey, value as AssistantConfig);
        // A proprietor answers through the model the owner set for the school,
        // so no key is needed on this phone.
        const sharedSchool = (value as AssistantConfig).shared_model;
        if (!value.is_owner && sharedSchool?.has_key && sharedSchool.model) {
          loaded.models = sanitiseModels([{ id: sharedSchool.model, label: sharedSchool.label || sharedSchool.model, description: "Used by every account", url: sharedSchool.url || "", providerId: providerOf(sharedSchool.url || "") }], loaded.models);
          loaded.defaultModel = sharedSchool.model;
          loaded.providerUrl = sharedSchool.url || loaded.providerUrl;
          loaded.providerId = providerOf(loaded.providerUrl);
          loaded.providerKey = "";
        }
        const shared = (value as { usage?: { percent?: number; cost?: number; days?: number; until?: number } }).usage;
        if (shared && typeof shared === "object") {
          if (typeof shared.percent === "number") loaded.usagePercent = shared.percent;
          if (typeof shared.cost === "number") loaded.perReplyCost = shared.cost;
          if (typeof shared.days === "number") loaded.usageDays = shared.days;
          if (typeof shared.until === "number") loaded.usageUntil = shared.until;
        }
        setSettings(loaded);
        // The owner's working model becomes the school's model, so the other
        // account uses it too.
        if (value.is_owner) {
          const activeModel = loaded.models.find((item) => item.id === loaded.defaultModel);
          const activeInferred = inferProvider(loaded.defaultModel, activeModel?.url || loaded.providerUrl);
          const activeProvider = activeModel?.providerId || activeInferred.providerId;
          const activeUrl = activeModel?.url || activeInferred.url;
          const activeKey = loaded.keys?.[activeProvider] || (loaded.providerId === activeProvider ? loaded.providerKey : "") || loaded.providerKey;
          void shareSchoolModel({
            model: loaded.defaultModel,
            label: activeModel?.label || loaded.defaultModel,
            url: activeUrl,
            key: activeKey,
            effort: loaded.effort,
          }).then((res) => {
            if (res?.ok) {
              setConfig((cur) => cur ? { ...cur, shared_model: { model: loaded.defaultModel, label: activeModel?.label || loaded.defaultModel, url: activeUrl, has_key: res.has_key !== false } } : cur);
            }
          });
        }
        try { setTestMode(localStorage.getItem(`wts-assistant-test:${personId}`) === "on"); } catch { setTestMode(false); }
        try {
          const wanted = localStorage.getItem(`wts-assistant-notify:${personId}`);
          setNotify(wanted === "on" && (!("Notification" in window) || Notification.permission === "granted") ? "on" : wanted === "denied" ? "denied" : "off");
        } catch { setNotify("off"); }
        setForm({ id: "", label: "", url: loaded.providerUrl, key: loaded.providerKey, provider: loaded.providerId, effort: loaded.effort });
        let list: Thread[] = [];
        try {
          const raw = JSON.parse(localStorage.getItem(chatKey) || "[]");
          if (Array.isArray(raw)) list = raw.filter((item) => item && typeof item === "object").slice(0, 60);
        } catch { list = []; }
        if (!list.length) list = [{ id: crypto.randomUUID(), title: "New chat", messages: [], updatedAt: Date.now() }];
        setThreads(list);
        const wantedChat = new URLSearchParams(window.location.search).get("chat");
        const backTo = list.find((item) => item.id === wantedChat);
        setActiveId(backTo ? backTo.id : list[0].id);
        if (wantedChat) window.history.replaceState(null, "", window.location.pathname);
        // `?failtest=1` puts the failure banner on the page without waiting for
        // a real failure, so the tester can see the exact wording.
        if (new URLSearchParams(window.location.search).has("failtest")) {
          setNotice(bannerText((value as AssistantConfig).is_owner === true));
        }
      })
      .catch((error) => {
        const code = error instanceof Error ? error.message : "";
        if (code === "STAFF_SUSPENDED") {
          setLoadError(ERRORS[code]);
          return;
        }
        // The signed-out local preview still needs a working screen.
        if (process.env.NODE_ENV !== "production") {
          const mock: AssistantConfig = { configured: true, models: FALLBACK_MODELS, default_model: FALLBACK_MODELS[0].id, default_url: DEFAULT_URL, is_admin: new URLSearchParams(window.location.search).get("preview") !== "proprietor", is_owner: new URLSearchParams(window.location.search).get("preview") !== "proprietor", person: { id: "preview", full_name: "Alabi Preview" } };
          setConfig(mock);
          const loaded = readStored("wts-assistant-settings:preview", mock);
          setSettings(loaded);
          setForm({ id: "", label: "", url: loaded.providerUrl, key: loaded.providerKey, provider: loaded.providerId, effort: loaded.effort });
          const fresh: Thread = { id: crypto.randomUUID(), title: "New chat", messages: [], updatedAt: Date.now() };
          setThreads([fresh]); setActiveId(fresh.id);
          if (new URLSearchParams(window.location.search).has("failtest")) setNotice(bannerText(mock.is_owner === true));
          return;
        }
        setLoadError(code === "PROPRIETOR_ACCESS_REQUIRED"
          ? "ACCESS:This account does not have proprietor or developer access."
          : code === "ASSISTANT_UNAVAILABLE"
            ? "SLOW:The school records are slow right now."
            : "Your session could not be verified. Please sign in to the Chat Assistant.");
      });
  }, []);

  useEffect(() => { if (stored) localStorage.setItem(stored, JSON.stringify(settings)); }, [settings, stored]);
  useEffect(() => {
    if (!config?.person?.id || !threads.length) return;
    localStorage.setItem(`wts-assistant-chats:${config.person.id}`, JSON.stringify(threads));
  }, [threads, config]);
  useEffect(() => { endRef.current?.scrollIntoView({ block: "end" }); }, [activeId, threads]);
  // A visible count, so a slow answer never looks stuck.
  useEffect(() => {
    if (!busy) { setElapsed(0); return; }
    const tick = window.setInterval(() => setElapsed((value) => value + 1), 1000);
    return () => window.clearInterval(tick);
  }, [busy]);
  useEffect(() => { baseTitle.current = baseTitle.current || document.title; }, []);
  // The live picture only exists after the camera view mounts.
  useEffect(() => {
    const video = videoRef.current;
    if (camera !== "live" || !video) return;
    video.srcObject = streamRef.current;
    void video.play().catch(() => {
      if (!streamRef.current) return;
      setCameraError("The preview did not start. Use the phone camera app.");
      setCamera("error");
    });
  }, [camera]);
  useEffect(() => () => streamRef.current?.getTracks().forEach((track) => track.stop()), []);
  // The camera permission is read ahead of the tap, so the Take photo decision
  // below is synchronous: a promise-then click can lose Android's activation.
  useEffect(() => {
    const refresh = () => {
      if (!navigator.permissions?.query) return;
      void navigator.permissions.query({ name: "camera" as PermissionName }).then((status) => {
        cameraPermission.current = status.state;
        status.onchange = () => { cameraPermission.current = status.state; };
      }).catch(() => { /* keep the last state */ });
    };
    refresh();
    const onVisible = () => { if (!document.hidden) refresh(); };
    window.addEventListener("focus", refresh);
    document.addEventListener("visibilitychange", onVisible);
    return () => {
      window.removeEventListener("focus", refresh);
      document.removeEventListener("visibilitychange", onVisible);
    };
  }, []);
  // The page worker shows the "answer ready" notice, also from the background.
  useEffect(() => {
    if (!("serviceWorker" in navigator)) return;
    navigator.serviceWorker.register("/assistant-sw.js").catch(() => { /* notices fall back to the page */ });
  }, []);

  // The push permission is read ahead of the tap, so the settings screen can
  // decide in the same tap whether to ask, or to explain a stuck block.
  useEffect(() => {
    const read = () => {
      setOldApp(inApp() && /;\s*wv\)/i.test(navigator.userAgent));
      refreshPush();
    };
    read();
    const onVisible = () => { if (!document.hidden) read(); };
    window.addEventListener("focus", read);
    document.addEventListener("visibilitychange", onVisible);
    return () => {
      window.removeEventListener("focus", read);
      document.removeEventListener("visibilitychange", onVisible);
    };
  }, []);

  // Notices also live in the app, so nothing is lost when push is off.
  useEffect(() => {
    if (!config?.person?.id) return;
    void loadNotices();
    const timer = window.setInterval(() => { if (!document.hidden) void loadNotices(); }, 60000);
    const onFocus = () => { if (!document.hidden) void loadNotices(); };
    window.addEventListener("focus", onFocus);
    return () => { window.clearInterval(timer); window.removeEventListener("focus", onFocus); };
  }, [config?.person?.id]);

  // The one-time allow prompt, and a silent re-subscribe when already allowed.
  useEffect(() => {
    if (!config?.person?.id || !("Notification" in window) || !("PushManager" in window)) return;
    let saved = "";
    try { saved = localStorage.getItem(`wts-assistant-push:${config.person.id}`) || ""; } catch { /* ignore */ }
    if (Notification.permission === "granted") {
      setNotify("on");
      if (!pushTried.current) { pushTried.current = true; void subscribePush(); }
      return;
    }
    if (saved === "off") return;
    if (Notification.permission === "default" && saved !== "asked") setPushAsk(true);
  }, [config?.person?.id]);

  // The installed app is the delivery surface: inside it the phone notice opens
  // the app, not a browser. Offer the install once Chrome allows it.
  useEffect(() => {
    setIsApp(inApp());
    const onPrompt = (event: Event) => {
      event.preventDefault();
      installEvent.current = event as InstallPromptEvent;
      setInstallReady(true);
    };
    const onInstalled = () => { setIsApp(true); setInstallReady(false); };
    window.addEventListener("beforeinstallprompt", onPrompt);
    window.addEventListener("appinstalled", onInstalled);
    return () => {
      window.removeEventListener("beforeinstallprompt", onPrompt);
      window.removeEventListener("appinstalled", onInstalled);
    };
  }, []);

  // A tapped phone notice lands on its detail straight from the link, even
  // before the list has loaded and even if the list has scrolled past it.
  useEffect(() => {
    const wanted = new URLSearchParams(window.location.search).get("notice");
    if (!wanted) return;
    window.history.replaceState({ ...(window.history.state || {}), __NA: true, [VIEW]: { type: "chat" } }, "", window.location.pathname);
    setNoticeOpen(true);
    void openDetail(wanted, false);
  }, []);

  // Every in-app page keeps a history entry, so the phone's back button walks
  // back through the app the way it walks back through a browser, and only
  // leaves the app when nothing is left behind it.
  useEffect(() => {
    if (!window.history.state?.[VIEW]) {
      try { window.history.replaceState({ ...(window.history.state || {}), __NA: true, [VIEW]: { type: "chat" } }, ""); } catch { /* keep as it is */ }
    }
    const onPop = (event: PopStateEvent) => {
      // A back press always leaves the camera first.
      stopCamera(false);
      const view = (((event.state || {}) as Record<string, unknown>)[VIEW] || null) as ViewState | null;
      setDetail(null);
      if (!view || view.type === "chat") { setNoticeOpen(false); setTab("chats"); return; }
      if (view.type === "notices") { setNoticeView("list"); setNoticeOpen(true); return; }
      if (view.type === "settings") { setNoticeView("settings"); setNoticeOpen(true); return; }
      if (view.type === "notice") { setNoticeView("list"); setNoticeOpen(true); void openDetail(view.id || "", false); return; }
      if (view.type === "models" || view.type === "usage") { setNoticeOpen(false); setTab(view.type); return; }
      setNoticeOpen(false);
    };
    window.addEventListener("popstate", onPop);
    return () => window.removeEventListener("popstate", onPop);
  }, []);
  useEffect(() => { if (!busy && !document.hidden) document.title = baseTitle.current; }, [tab, busy]);
  useEffect(() => {
    // Wait for the saved chats, so the restarted answer lands in a real thread.
    if (!config?.person?.id || !threads.length || resumed.current) return;
    resumed.current = true;
    let job: Job | null = null;
    try { job = JSON.parse(localStorage.getItem(`wts-assistant-job:${config.person.id}`) || "null"); } catch { job = null; }
    if (!job?.threadId || !Array.isArray(job.messages) || !job.messages.length) return;
    const thread = threads.find((item) => item.id === job.threadId);
    if (thread?.messages.slice(-1)[0]?.role !== "user") { try { localStorage.removeItem(`wts-assistant-job:${config.person.id}`); } catch { /* ignore */ } return; }
    // The saved thread can hold more history than the job record, so keep the longer one.
    const messages = thread && thread.messages.length > job.messages.length ? thread.messages : job.messages;
    setActiveId(job.threadId);
    setTab("chats");
    void run(job.threadId, messages, job.jobId, job.started);
    setNotice("Picking up the job you left running…");
  }, [config, threads.length]);
  useEffect(() => {
    const back = () => {
      if (!document.hidden && !busy) document.title = baseTitle.current;
      if (!document.hidden && !busy && config?.person?.id) {
        const key = `wts-assistant-job:${config.person.id}`;
        let job: Job | null = null;
        try { job = JSON.parse(localStorage.getItem(key) || "null"); } catch { job = null; }
        if (job?.threadId && Array.isArray(job.messages) && job.messages.length && job.jobId) {
          const thread = threads.find((item) => item.id === job.threadId);
          if (thread?.messages.slice(-1)[0]?.role === "user") {
            const messages = thread.messages.length > job.messages.length ? thread.messages : job.messages;
            setActiveId(job.threadId);
            setTab("chats");
            void run(job.threadId, messages, job.jobId, job.started);
          }
        }
      }
    };
    document.addEventListener("visibilitychange", back);
    return () => document.removeEventListener("visibilitychange", back);
  }, [busy, config, threads]);

  const activeThread = threads.find((thread) => thread.id === activeId) || threads[0];
  const name = useMemo(() => config?.person?.full_name?.split(" ")[0] || "there", [config]);
  const activeModel = settings.models.find((model) => model.id === settings.defaultModel);

  function viewNow() {
    return (((typeof window === "undefined" ? null : window.history.state) || {}) as Record<string, unknown>)[VIEW] as ViewState | null;
  }

  /** Adds one in-app page to the history, so Back can return here. */
  function pushView(next: ViewState) {
    try { window.history.pushState({ ...(window.history.state || {}), __NA: true, [VIEW]: next }, ""); } catch { /* back still leaves */ }
  }

  /** Steps back one in-app page; false when this is the first page. */
  function dropView() {
    const now = viewNow();
    if (!now || now.type === "chat") return false;
    window.history.back();
    return true;
  }

  function openNotices() {
    setAttachMenu(false);
    setDetail(null); setDetailNote("");
    setNoticeView("list");
    setNoticeOpen(true);
    pushView({ type: "notices" });
    void loadNotices();
  }

  function closeNotices() {
    if (!dropView()) { setNoticeOpen(false); setDetail(null); }
  }

  function openSettings() {
    setNoticeView("settings");
    pushView({ type: "settings" });
  }

  function backToNotices() {
    if (!dropView()) { setNoticeView("list"); setDetail(null); }
  }

  function openTab(next: "chats" | "models" | "usage") {
    setAttachMenu(false);
    setNoticeOpen(false); setDetail(null);
    setTab(next);
    pushView({ type: next === "chats" ? "chat" : next });
  }

  function backToChat() {
    if (!dropView()) setTab("chats");
  }

  async function loadNotices() {
    try {
      const response = await fetch("/api/assistant/notifications", { credentials: "same-origin", cache: "no-store" });
      if (!response.ok) return;
      const value = await response.json() as { ok?: boolean; unread?: number; items?: Notice[] };
      const items = Array.isArray(value?.items) ? value.items : Array.isArray(value) ? value as unknown as Notice[] : null;
      if (items) {
        setNotices(items);
        setUnread(Number(value?.unread ?? items.filter((item) => !item.read).length) || 0);
      }
    } catch { /* the next poll tries again */ }
  }

  async function readNotice(item: Notice) {
    if (item.read) return;
    setNotices((current) => current.map((entry) => entry.notification_id === item.notification_id ? { ...entry, read: true } : entry));
    setUnread((value) => Math.max(0, value - 1));
    void fetch("/api/assistant/notifications", {
      method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "read", notification_id: item.notification_id }),
    }).catch(() => null);
  }

  async function readAll() {
    setNotices((current) => current.map((entry) => ({ ...entry, read: true })));
    setUnread(0);
    void fetch("/api/assistant/notifications", {
      method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "read_all" }),
    }).catch(() => null);
  }

  /** A notice opens its own detail; nothing goes into the composer. */
  async function openDetail(notificationId: string, remember = false) {
    if (remember) pushView({ type: "notice", id: notificationId });
    setDetailNote("");
    setNoticeOpen(true);
    setNoticeView("list");
    try {
      const response = await fetch(`/api/assistant/notifications?id=${encodeURIComponent(notificationId)}`, { credentials: "same-origin", cache: "no-store" });
      const value = await response.json() as { ok?: boolean; code?: string } & Partial<NoticeDetail>;
      if (value?.ok && value.notification_id) {
        setDetail(value as NoticeDetail);
        setNotices((current) => current.map((entry) => entry.notification_id === notificationId ? { ...entry, read: true } : entry));
        setUnread((count) => Math.max(0, count - (notices.find((entry) => entry.notification_id === notificationId)?.read ? 0 : 1)));
        return;
      }
      setDetailNote(value?.code === "ASSISTANT_NOTICE_NOT_FOUND" ? "That notice has gone. The list below is current." : "The detail did not load. Try the notice again.");
    } catch {
      setDetailNote("The detail did not load. Try the notice again.");
    }
  }

  function openNotice(item: Notice) {
    void readNotice(item);
    void openDetail(item.notification_id, true);
  }

  function keyBytes(base64: string) {
    const padded = (base64 + "=".repeat((4 - base64.length % 4) % 4)).replace(/-/g, "+").replace(/_/g, "/");
    const raw = atob(padded);
    return Uint8Array.from([...raw].map((char) => char.charCodeAt(0)));
  }

  function refreshPush() {
    setOldApp(inApp() && /;\s*wv\)/i.test(navigator.userAgent));
    if (!("Notification" in window) || !("PushManager" in window) || !("serviceWorker" in navigator)) { setPerm("unsupported"); return; }
    setPerm(Notification.permission);
    void navigator.serviceWorker.ready
      .then((registration) => registration.pushManager.getSubscription())
      .then((subscription) => setSubscribed(Boolean(subscription)))
      .catch(() => { /* no registration yet */ });
  }

  async function subscribePush() {
    const publicKey = process.env.NEXT_PUBLIC_VAPID_PUBLIC_KEY || "";
    if (!publicKey || !("serviceWorker" in navigator) || !("PushManager" in window)) return false;
    try {
      const registration = await navigator.serviceWorker.ready;
      const subscription = await registration.pushManager.getSubscription()
        || await registration.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: keyBytes(publicKey) });
      await fetch("/api/assistant/notifications", {
        method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "subscribe", subscription: subscription.toJSON(), is_app: inApp() }),
      });
      setSubscribed(true);
      return true;
    } catch { /* the in-app list still works */ return false; }
  }

  /** Turns push on inside the tap itself: the permission prompt must not hide behind a promise. */
  async function turnOnPush() {
    setTestNote("");
    if (!("Notification" in window) || !("PushManager" in window) || !("serviceWorker" in navigator)) {
      setPerm("unsupported");
      return;
    }
    let permission = Notification.permission;
    if (permission === "default") permission = await Notification.requestPermission();
    setPerm(permission);
    if (permission !== "granted") {
      setNotify("denied");
      if (config?.person?.id) localStorage.setItem(`wts-assistant-push:${config.person.id}`, "asked");
      setTestNote(permission === "denied"
        ? "The phone is blocking notices. Follow the steps below, then tap Check again."
        : "The permission prompt was closed. Tap Turn on notifications again.");
      return;
    }
    setNotify("on");
    if (config?.person?.id) {
      localStorage.setItem(`wts-assistant-notify:${config.person.id}`, "on");
      localStorage.setItem(`wts-assistant-push:${config.person.id}`, "on");
    }
    const ok = await subscribePush();
    setTestNote(ok ? "Notifications are on. Send a test to check." : "The permission is on but this device did not register. Try again, or reopen the app.");
  }

  async function turnOffPush() {
    setTestNote("");
    try {
      const registration = await navigator.serviceWorker.ready;
      const subscription = await registration.pushManager.getSubscription();
      if (subscription) {
        await fetch("/api/assistant/notifications", {
          method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
          body: JSON.stringify({ action: "unsubscribe", endpoint: subscription.endpoint }),
        });
        await subscription.unsubscribe().catch(() => null);
      }
    } catch { /* the server prunes a dead one */ }
    setSubscribed(false);
    setNotify("off");
    if (config?.person?.id) localStorage.setItem(`wts-assistant-push:${config.person.id}`, "off");
    setTestNote("Notifications are off on this device. The bell still keeps every notice.");
  }

  async function sendTest() {
    if (testState === "sending") return;
    setTestState("sending");
    setTestNote("");
    try {
      const response = await fetch("/api/assistant/notifications", {
        method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "test" }),
      });
      const value = await response.json() as { ok?: boolean; code?: string; devices?: number; pushed?: boolean };
      if (value?.ok && value.pushed) {
        setTestState("sent");
        setTestNote("Sent. The notice should arrive on this phone within a few seconds, from the app.");
        void loadNotices();
        return;
      }
      setTestState("fail");
      setTestNote(value?.code === "ASSISTANT_NO_DEVICE"
        ? "No device is registered yet — tap Turn on notifications first."
        : "The phone service did not accept the test. Check the phone is online and has the app open once.");
    } catch {
      setTestState("fail");
      setTestNote("The test did not send. Check the connection and try again.");
    }
  }

  async function allowPush() {
    setPushAsk(false);
    if (config?.person?.id) localStorage.setItem(`wts-assistant-push:${config.person.id}`, "asked");
    let permission = Notification.permission;
    if (permission === "default") permission = await Notification.requestPermission();
    if (permission !== "granted") { setNotify("denied"); setNotice("The phone blocked notices. Open the bell to see the steps."); return; }
    setNotify("on");
    if (config?.person?.id) {
      localStorage.setItem(`wts-assistant-notify:${config.person.id}`, "on");
      localStorage.setItem(`wts-assistant-push:${config.person.id}`, "on");
    }
    await subscribePush();
    setNotice("Phone alerts are on.");
  }

  function laterPush() {
    setPushAsk(false);
    if (config?.person?.id) localStorage.setItem(`wts-assistant-push:${config.person.id}`, "off");
  }

  async function installApp() {
    const prompt = installEvent.current;
    setInstallReady(false);
    if (!prompt) { setNotice("Use the browser menu and choose \"Add to Home screen\"."); return; }
    try {
      await prompt.prompt();
      const choice = await prompt.userChoice;
      if (choice?.outcome === "accepted") { setIsApp(true); setNotice("The app is installing. Open it from your home screen."); }
      else setInstallReady(true);
    } catch { setInstallReady(true); setNotice("The install did not start. Use the browser menu instead."); }
  }

  function when(value: string) {
    const then = Date.parse(value);
    if (!Number.isFinite(then)) return "";
    const mins = Math.round((Date.now() - then) / 60000);
    if (mins < 1) return "now";
    if (mins < 60) return `${mins} min ago`;
    if (mins < 1440) return `${Math.round(mins / 60)} h ago`;
    return new Date(then).toLocaleDateString();
  }

  function newChat() {
    const item: Thread = { id: crypto.randomUUID(), title: "New chat", messages: [], updatedAt: Date.now() };
    setThreads((current) => [item, ...current]);
    setActiveId(item.id);
    setApproval(null); setNotice(""); setTab("chats"); setDrawer(false);
    if (viewNow()?.type !== "chat") pushView({ type: "chat" });
  }

  function updateThread(id: string, messages: Message[]) {
    const title = messages[0]?.role === "user" ? messages[0].content.slice(0, 46) : "New chat";
    setThreads((current) => {
      const known = current.some((thread) => thread.id === id);
      const next = known
        ? current.map((thread) => thread.id === id ? { ...thread, messages, title: thread.title === "New chat" ? title : thread.title, updatedAt: Date.now() } : thread)
        : [{ id, title, messages, updatedAt: Date.now() }, ...current];
      return next.sort((a, b) => b.updatedAt - a.updatedAt);
    });
  }

  function removeThread(id: string) {
    setThreads((current) => {
      const gone = current.find((thread) => thread.id === id);
      gone?.messages.forEach((message) => message.files?.forEach((file) => file.preview && URL.revokeObjectURL(file.preview)));
      const next = current.filter((thread) => thread.id !== id);
      if (!next.length) {
        const fresh: Thread = { id: crypto.randomUUID(), title: "New chat", messages: [], updatedAt: Date.now() };
        setActiveId(fresh.id);
        return [fresh];
      }
      if (id === activeId) setActiveId(next[0].id);
      return next;
    });
  }

  function applyModels(next: Model[], defaultModel?: string) {
    setSettings((current) => ({ ...current, models: next, defaultModel: defaultModel && next.some((model) => model.id === defaultModel) ? defaultModel : next[0].id }));
    setSavedFlash(true); window.setTimeout(() => setSavedFlash(false), 1600);
  }

  /** The owner's pick becomes the school's model, so every account answers with it. */
  function publishModel(model: Model, url: string, key: string, effort: Effort) {
    if (!config?.is_owner) return;
    shareSchoolModel({ model: model.id, label: model.label, url, key, effort }).then((value) => {
      if (value?.ok) setConfig((current) => current ? { ...current, shared_model: { model: model.id, label: model.label, url, has_key: value.has_key !== false } } : current);
    });
  }

  function saveModel() {
    const id = form.id.trim() || settings.defaultModel;
    if (!id) { setTest({ state: "fail", message: "Enter the model ID from the provider." }); return; }
    const label = form.label.trim() || id;
    const url = form.url.trim() || DEFAULT_URL;
    const key = form.key.trim();
    const next = [...settings.models.filter((model) => model.id !== id), { id, label, description: "Added by you", url, providerId: form.provider }];
    const stored = key || keyFor(form.provider);
    if (!stored && !config?.configured) { setTest({ state: "fail", message: "Paste the API key for this provider." }); return; }
    setSettings((current) => ({ ...current, models: next, defaultModel: id, providerUrl: url, providerKey: stored, keys: stored ? { ...current.keys, [form.provider]: stored } : current.keys, providerId: form.provider, effort: form.effort }));
    publishModel({ id, label, url, providerId: form.provider }, url, stored, form.effort);
    setSavedFlash(true); window.setTimeout(() => setSavedFlash(false), 1600);
    setTest({ state: "idle", message: "" });
  }

  function addModel(id: string) {
    const url = form.url.trim() || settings.providerUrl || DEFAULT_URL;
    const providerId = form.provider;
    const key = form.key.trim() || keyFor(providerId);
    const next = [...settings.models.filter((model) => model.id !== id), { id, label: id, description: "Added by you", url, providerId }];
    setSettings((current) => ({ ...current, models: next, keys: key ? { ...current.keys, [providerId]: key } : current.keys }));
    setProbe((current) => { const copy = { ...current }; delete copy[id]; return copy; });
  }

  function removeModel(id: string) {
    if (settings.models.length < 2) return;
    const next = settings.models.filter((model) => model.id !== id);
    applyModels(next, settings.defaultModel === id ? next[0].id : settings.defaultModel);
  }

  function printDocument() {
    document.body.classList.add("printDoc");
    const clear = () => { document.body.classList.remove("printDoc"); window.removeEventListener("afterprint", clear); };
    window.addEventListener("afterprint", clear);
    window.print();
    window.setTimeout(clear, 4000);
  }

  /** Prints one answer on its own, without the rest of the chat. */
  function printAnswer(index: number) {
    const article = document.getElementById(`answer-${index}`);
    if (!article) return;
    article.classList.add("printTarget");
    document.body.classList.add("printAnswer");
    const clear = () => {
      article.classList.remove("printTarget");
      document.body.classList.remove("printAnswer");
      window.removeEventListener("afterprint", clear);
    };
    window.addEventListener("afterprint", clear);
    window.print();
    window.setTimeout(clear, 4000);
  }

  async function copyAnswer(text: string) {
    try {
      await navigator.clipboard.writeText(text);
      setNotice("Copied. You can paste it anywhere.");
    } catch { setNotice("Could not copy. Select the text and copy it by hand."); }
  }

  /** The assistant serves the card itself, in the portal's design, and prints it. */
  function openCard(doc?: CardDoc, portal = false) {
    if (!doc?.student) { printDocument(); return; }
    const query = new URLSearchParams({ card: doc.student, class: doc.classKey, term: doc.term || "", session: doc.session || "", print: "1", chat: activeThread?.id || "" });
    const href = portal
      ? `${(config?.results_url || "https://wts-result-system.vercel.app").replace(/\/$/, "")}/portal_core.html?${query}`
      : `/api/assistant?${query}`;
    const win = window.open(href, "_blank");
    if (win) win.opener = null;
    else setNotice("Allow pop-ups to open the report card.");
  }

  /**
   * Saves the card into Downloads. The phone app cannot download a blob URL (its
   * download manager only takes http), so the link is the real endpoint; the app
   * hands that to its download manager, a browser saves it directly.
   */
  async function saveCard(doc?: CardDoc) {
    if (!doc?.student) return;
    const file = cardFile(doc);
    setNotice("Preparing the PDF…");
    try {
      const link = document.createElement("a");
      link.href = file.url;
      link.download = file.name;
      link.rel = "noopener";
      link.style.display = "none";
      document.body.appendChild(link);
      link.click();
      window.setTimeout(() => link.remove(), 30000);
      setNotice(`Saving ${file.name} to Downloads. If nothing arrives, tap Open to print.`);
    } catch {
      setNotice("The card could not be saved. Tap Open to print instead.");
    }
  }

  /** The card as a real file link, so the phone saves it into Downloads itself. */
  function cardFile(doc: CardDoc) {
    const clean = (value: string) => value.replace(/[^a-z0-9]+/gi, "-").replace(/^-|-$/g, "");
    const query = new URLSearchParams({ card: doc.student, class: doc.classKey, term: doc.term || "", session: doc.session || "", format: "pdf" });
    return {
      name: `report-card-${clean(doc.name || doc.student)}-${clean(doc.term || "")}.pdf`,
      url: `/api/assistant?${query}`,
    };
  }

  async function testModel(model: Model) {
    const id = model.id;
    const inferred = inferProvider(model.id, model.url);
    const providerId = model.providerId || inferred.providerId;
    const key = (form.id === id ? form.key.trim() : "") || keyFor(providerId);
    const url = model.url || inferred.url || settings.providerUrl || DEFAULT_URL;
    if (!key) { setTest({ state: "fail", message: "Paste the API key first." }); return; }
    setProbe((current) => ({ ...current, [id]: "testing" }));
    try {
      const response = await fetch("/api/assistant", { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action: "test", model: id, provider_key: key, provider_url: url }) });
      const value = await response.json();
      setProbe((current) => ({ ...current, [id]: value?.ok ? "works" : value?.code === "ASSISTANT_MODEL_BUSY" || value?.code === "ASSISTANT_MODEL_RATE_LIMITED" ? "busy" : "failed" }));
    } catch { setProbe((current) => ({ ...current, [id]: "failed" })); }
  }

  function keyFor(providerId: string) {
    return settings.keys?.[providerId] || (settings.providerId === providerId ? settings.providerKey : "");
  }

  function useModel(model: Model) {
    const inferred = inferProvider(model.id, model.url);
    const providerId = model.providerId || inferred.providerId;
    const url = model.url || inferred.url;
    // No key for that provider means the school server's own key is used.
    const key = keyFor(providerId);
    setSettings((current) => ({ ...current, defaultModel: model.id, providerId, providerUrl: url, providerKey: key }));
    publishModel({ ...model, providerId, url }, url, key, settings.effort);
    setForm((current) => ({ ...current, id: model.id, provider: providerId, url, key: "" }));
    setSavedFlash(true); window.setTimeout(() => setSavedFlash(false), 1600);
  }

  function pushUsage(next: Stored) {
    fetch("/api/assistant", {
      method: "POST",
      credentials: "same-origin",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "usage", usage: { percent: next.usagePercent, cost: next.perReplyCost, days: next.usageDays, until: next.usageUntil } }),
    }).catch(() => null);
  }

  function startAllowance() {
    const days = Math.max(1, Math.min(365, Number(settings.usageDays) || 30));
    const next = { ...settings, usagePercent: 100, usageDays: days, usageUntil: Date.now() + days * 86400000 };
    setSettings(next); pushUsage(next);
    setNotice(`Allowance reset to 100% and set to last ${days} day${days === 1 ? "" : "s"}.`);
  }

  function removeKey() {
    setSettings((current) => ({ ...current, providerKey: "" }));
    setForm((current) => ({ ...current, key: "" }));
    setTest({ state: "pass", message: "The stored key was removed from this device." });
  }

  async function runTest() {
    const id = form.id.trim() || settings.defaultModel;
    const key = form.key.trim() || settings.providerKey;
    const url = form.url.trim() || settings.providerUrl || DEFAULT_URL;
    if (!key) { setTest({ state: "fail", message: "Paste the API key first." }); return; }
    setTest({ state: "running", message: "Testing the connection…" });
    try {
      const response = await fetch("/api/assistant", { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action: "test", model: id, provider_key: key, provider_url: url }) });
      const value = await response.json();
      if (value?.ok) setTest({ state: "pass", message: `Connected in ${value.ms} ms. The key and model work.` });
      else if (value?.code === "ASSISTANT_MODEL_UNAVAILABLE") { setTest({ state: "fail", message: ERRORS[value.code] }); await fetchModels(); }
      else setTest({ state: "fail", message: `${ERRORS[value?.code] || "Connection failed."}${saidText(value?.detail)}` });
    } catch {
      setTest({ state: "fail", message: "The test could not run. Check your connection." });
    }
  }

  async function fetchModels() {
    const key = form.key.trim() || keyFor(form.provider) || settings.providerKey;
    const url = form.url.trim() || settings.providerUrl || DEFAULT_URL;
    if (!key) { setTest({ state: "fail", message: "Paste the API key first." }); return; }
    setFetchingModels(true);
    setTest({ state: "idle", message: "" });
    try {
      const response = await fetch("/api/assistant", { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action: "models", provider_key: key, provider_url: url }) });
      const value = await response.json();
      if (value?.ok && Array.isArray(value.models)) {
        setModelList(value.models);
        if (value.models.length && !value.models.includes(form.id.trim())) setForm((current) => ({ ...current, id: value.models[0] }));
        setTest(value.models.length ? { state: "pass", message: `${value.models.length} model${value.models.length === 1 ? "" : "s"} available to this key. Pick one below.` } : { state: "fail", message: "That key returned no text models." });
      } else {
        setTest({ state: "fail", message: value?.detail ? `${ERRORS[value.code] || "Could not list models."} ${value.detail}` : ERRORS[value?.code] || "Could not list models." });
      }
    } catch {
      setTest({ state: "fail", message: "The model list could not be fetched. Check your connection." });
    } finally { setFetchingModels(false); }
  }

  async function testSaved() {
    if (!settings.providerKey) { setTest({ state: "fail", message: "No key is saved on this device yet. Paste one and press Save model." }); return; }
    setTest({ state: "running", message: "" });
    try {
      const response = await fetch("/api/assistant", { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ action: "test", provider_key: settings.providerKey, provider_url: settings.providerUrl, model: settings.defaultModel }) });
      const value = await response.json();
      if (value?.ok) setTest({ state: "pass", message: `The saved key and address answered in ${value.ms} ms through ${hostOf(settings.providerUrl || DEFAULT_URL)}.` });
      else setTest({ state: "fail", message: `${ERRORS[value?.code] || "The saved setting failed."}${value?.detail ? ` ${String(value.detail).slice(0, 180)}` : ""}` });
    } catch { setTest({ state: "fail", message: "The test could not reach the school server. Check your connection." }); }
  }

  function changeUsage(field: "usagePercent" | "perReplyCost", raw: string) {
    const value = Number(raw);
    setSettings((current) => {
      const next = { ...current, [field]: Number.isFinite(value) ? Math.max(0, Math.min(100, value)) : 0 };
      pushUsage(next);
      return next;
    });
  }

  /** The failure notice, without a Models pointer on an account that has no Models tab. */
  const bannerText = (admin: boolean) =>
    admin ? "The last answer failed. Send it again, or pick another model in Models." : "The last answer failed. Send it again.";

  /** Codes mention Models, which a proprietor account cannot open. */
  const messageFor = (code: string, fallback: string) => {
    const text = ERRORS[code] || fallback;
    return config?.is_owner ? text : text.replace(/ in Models\.?$/, ".");
  };

  async function send(event?: FormEvent, prompt?: string) {
    event?.preventDefault();
    const typed = (prompt || draft).trim();
    if (!typed && !pending.length) return;
    if (busy || reading || !activeThread) return;
    if (!config?.is_owner && settings.usagePercent <= 0) { setNotice("The allowance is empty. Ask the developer to top it up."); openTab("usage"); return; }
    setApproval(null);
    // The files themselves ride on the message, so the model reads the rows
    // while the bubble stays a normal sentence. Nothing was read on attach;
    // the reading starts here, on send.
    const content = typed || (pending.some((item) => item.kind === "photo") ? "Here are the photos." : "Here is the recording sheet.");
    const threadId = activeThread.id;
    const queue = pending.map((item) => pendingFiles.current.get(item.id));
    const files: Attachment[] = pending.map((item) => ({ ...item, uploading: true, failed: false }));
    const message: Message = files.length
      ? { role: "user", content, files }
      : { role: "user", content };
    let updated = [...activeThread.messages, message];
    updateThread(threadId, updated);
    setDraft("");
    setPending([]);
    pendingFiles.current.clear();
    if (draftRef.current) draftRef.current.style.height = "auto";
    let bad = 0;
    let readFiles: Attachment[] = [];
    if (files.length) {
      setReading(true); setAttaching(true);
      // Three pictures at a time: six sent at once over mobile data is what
      // made the phone's connection and the server give out together.
      const read: Attachment[] = new Array(files.length);
      let nextFile = 0;
      const readWorker = async () => {
        while (nextFile < files.length) {
          const index = nextFile++;
          const item = files[index];
          const chosen = queue[index];
          if (!chosen) { read[index] = { ...item, uploading: false, failed: true, note: "The picture was lost when the app was closed. Attach it again." }; continue; }
          try {
            const answer = await readOne(chosen.file, chosen.forcePhoto);
            // An unreadable picture still rides on the message, marked "unread",
            // so the model can say so instead of the file vanishing.
            read[index] = answer.ok === false
              ? { ...item, uploading: false, failed: true, note: answer.detail }
              : { ...item, uploading: false, failed: false, name: answer.name || item.name, kind: answer.kind || item.kind, text: String(answer.text || ""), rows: Number(answer.rows || 0) };
          } catch {
            read[index] = { ...item, uploading: false, failed: true };
          }
        }
      };
      await Promise.all(Array.from({ length: Math.min(3, files.length) }, readWorker));
      readFiles = read;
      bad = read.filter((file) => file.failed).length;
      updated = updated.map((entry) => entry === message ? { ...message, files: read } : entry);
      updateThread(threadId, updated);
      setReading(false); setAttaching(false);
    }
    await run(threadId, updated);
    if (bad) setNotice(`${bad === 1 ? `${readFiles.find((file) => file.failed)?.name || "One file"} could not be read. ${readFiles.find((file) => file.failed)?.note || ""}`.trim() : `${bad} files could not be read.`} The rest was sent.`);
  }

  const MAX_FILES = 10;
  const newId = () => (typeof crypto !== "undefined" && crypto.randomUUID ? crypto.randomUUID() : `f${Date.now()}${Math.random().toString(36).slice(2)}`);

  /** A picture the chosen kind of input can give us. */
  function guessKind(file: File, forcePhoto = false): Attachment["kind"] {
    if (forcePhoto || /^image\//i.test(file.type) || /\.(jpe?g|png|webp|heic|heif|bmp)$/i.test(file.name)) return "photo";
    if (/\.(csv|xlsx?)$/i.test(file.name)) return "sheet";
    return "file";
  }

  function pickFiles(event: ChangeEvent<HTMLInputElement>, forcePhoto = false) {
    const chosen = Array.from(event.target.files || []);
    event.target.value = "";
    setAttachMenu(false);
    stopCamera();
    void addFiles(chosen, forcePhoto);
  }

  /**
   * Attach only: every chip goes into the tray at once, with its own picture.
   * No file is read here, so attaching is instant and the send button stays
   * live; the reading starts on send.
   */
  function addFiles(chosen: File[], forcePhoto = false) {
    if (!chosen.length) return;
    const room = Math.max(0, MAX_FILES - pending.length);
    if (!room) { setNotice(`Ten files at a time. Remove one first.`); return; }
    const files = chosen.slice(0, room);
    if (chosen.length > room) setNotice(`Only ${MAX_FILES} files at a time; ${chosen.length - room} were left out.`);
    const items: Attachment[] = files.map((file) => {
      // A picture input always yields a picture, whatever MIME the Android
      // provider reports. The preview is the original bytes, shown at once.
      const kind = guessKind(file, forcePhoto);
      const id = newId();
      let preview: string | undefined;
      if (kind === "photo") {
        try { preview = URL.createObjectURL(file); } catch { /* icon instead */ }
      }
      pendingFiles.current.set(id, { file, forcePhoto });
      return { id, name: file.name, kind, text: "", rows: 0, preview };
    });
    setPending((current) => [...current, ...items]);
  }

  /** Reads one attached file on the server. Called from send, never from attach. */
  async function readOne(file: File, forcePhoto: boolean): Promise<{ ok: true; name?: string; kind?: Attachment["kind"]; text?: string; rows?: number } | { ok: false; detail: string }> {
    // A phone photo can be 9 MB; resize before the wire, but never lose the
    // chip when the decoder or the shrink fails.
    const prepared = await shrink(file, forcePhoto).catch(() => file);
    const body = new FormData();
    body.append("files", prepared, prepared.name || file.name);
    const send = async () => {
      const response = await fetch("/api/assistant/upload", { method: "POST", credentials: "same-origin", body, signal: AbortSignal.timeout(110000) });
      // A body the host refuses comes back as a web page, not JSON.
      const value = await response.json().catch(() => null) as { ok?: boolean; items?: { ok?: boolean; code?: string; detail?: string; name?: string; kind?: Attachment["kind"]; text?: string; rows?: number }[]; detail?: string } | null;
      return { response, value };
    };
    let attempt: Awaited<ReturnType<typeof send>>;
    try {
      attempt = await send();
    } catch {
      // A dropped connection is not a bad photo: send the one picture once more.
      try {
        attempt = await send();
      } catch {
        return { ok: false, detail: "The connection dropped while the picture was sending. Try again." };
      }
    }
    const { response: firstResponse, value: firstValue } = attempt;
    let response = firstResponse;
    let value = firstValue;
    // A body the host still refuses is sent once more, much smaller: the first
    // shrink can have been skipped when the phone could not decode the photo.
    if (response.status === 413) {
      const smaller = await shrink(file, forcePhoto, 1_200_000).catch(() => null);
      if (smaller && smaller.size < prepared.size) {
        body.set("files", smaller, smaller.name || file.name);
        try { ({ response, value } = await send()); } catch { /* the first answer stands */ }
      }
    }
    if (response.status === 413) return { ok: false, detail: "That picture is too large to send. Take it again." };
    if (response.status === 401 || response.status === 403) return { ok: false, detail: "Your sign-in expired. Reload the page and sign in again." };
    const answer = value?.items?.[0];
    if (!response.ok || !value?.ok || !answer) return { ok: false, detail: value?.detail || "That file could not be read." };
    if (answer.ok === false) return { ok: false, detail: answer.detail || "I could not read any names or marks from that photo. A handwritten sheet cannot be read; type the marks or send the sheet as Excel or CSV." };
    return { ...answer, ok: true };
  }

  function removePending(id: string) {
    pendingFiles.current.delete(id);
    setPending((current) => {
      const gone = current.find((item) => item.id === id);
      if (gone?.preview) URL.revokeObjectURL(gone.preview);
      return current.filter((item) => item.id !== id);
    });
  }

  function stopCamera(drop = true) {
    cameraToken.current += 1;
    streamRef.current?.getTracks().forEach((track) => track.stop());
    streamRef.current = null;
    setCameraReady(false);
    setCamera(null);
    // The camera view was a history entry, so closing it steps that entry off.
    if (drop && viewNow()?.type === "camera") window.history.back();
  }

  /**
   * Take photo opens the page's own camera view, with the stream allowed by
   * Permissions-Policy. A capture input stays as the fallback for a phone that
   * will not grant getUserMedia.
   */
  function openCamera() {
    setAttachMenu(false);
    const native = () => cameraRef.current?.click();
    // Decide from the cached permission, inside the tap. The in-page view would
    // only fail when the site is blocked, so a blocked site goes to the phone
    // camera app directly; prompt, granted, or not yet known opens the view.
    if (!navigator.mediaDevices?.getUserMedia || cameraPermission.current === "denied") { native(); return; }
    setCameraError("");
    setCameraReady(false);
    setCamera("starting");
    pushView({ type: "camera" });
    const token = ++cameraToken.current;
    void startCamera(token);
  }

  async function startCamera(token: number) {
    if (!navigator.mediaDevices?.getUserMedia) {
      setCameraError("This browser has no in-page camera here.");
      setCamera("error");
      return;
    }
    const want = { video: { facingMode: { ideal: "environment" }, width: { ideal: 1920 }, height: { ideal: 1080 } }, audio: false };
    // A blocked or wedged camera must not leave the view on "Starting" forever.
    // The answer still arrives if permission is granted after the message.
    const timer = window.setTimeout(() => {
      if (cameraToken.current !== token || streamRef.current) return;
      setCameraError("The camera is taking too long. Allow it, or use the phone camera app.");
      setCamera("error");
    }, 15000);
    let stream: MediaStream;
    try {
      try {
        stream = await navigator.mediaDevices.getUserMedia(want);
      } catch {
        // A strict device can refuse the ideal size; the plain camera usually
        // still opens, so try once more before falling back.
        stream = await navigator.mediaDevices.getUserMedia({ video: true, audio: false });
      }
      window.clearTimeout(timer);
      // Close or the native fallback may have happened while the prompt was open.
      if (cameraToken.current !== token) { stream.getTracks().forEach((track) => track.stop()); return; }
      streamRef.current = stream;
      setCameraReady(false);
      setCamera("live");
    } catch (error) {
      window.clearTimeout(timer);
      if (cameraToken.current !== token) return;
      const name = error instanceof Error ? error.name : "";
      setCameraError(name === "NotAllowedError"
        ? "Camera access is blocked for this page. Allow it in Chrome, then try again."
        : name === "NotFoundError" ? "No camera was found on this phone." : "The camera did not open here.");
      setCamera("error");
    }
  }

  /** The shutter turns one frame of the live view into a photo chip. */
  function shutter() {
    const video = videoRef.current;
    if (!video || !cameraReady || !video.videoWidth) return;
    const canvas = document.createElement("canvas");
    canvas.width = video.videoWidth;
    canvas.height = video.videoHeight;
    canvas.getContext("2d")?.drawImage(video, 0, 0);
    canvas.toBlob((blob) => {
      if (!blob) { setNotice("That photo did not come out. Try the shutter again."); return; }
      const stamp = new Date().toISOString().replace(/[:.]/g, "-").slice(0, 19);
      const file = new File([blob], `photo-${stamp}.jpg`, { type: "image/jpeg" });
      stopCamera();
      void addFiles([file]);
    }, "image/jpeg", 0.9);
  }

  /** Decode a picture, through the bitmap path or an image element. */
  async function decode(file: File): Promise<ImageBitmap | HTMLImageElement> {
    try { return await createImageBitmap(file); } catch { /* image element next */ }
    const url = URL.createObjectURL(file);
    try {
      const image = await new Promise<HTMLImageElement>((resolve, reject) => {
        const element = new Image();
        element.onload = () => resolve(element);
        element.onerror = () => reject(new Error("decode failed"));
        element.src = url;
      });
      return image;
    } finally {
      URL.revokeObjectURL(url);
    }
  }

  /**
   * Phone photos arrive at 4000px and several megabytes. The host refuses a
   * body over 4.5 MB before the app runs at all, so the picture is made small
   * here — at most 3.4 MB — and never leaves the phone bigger than that.
   */
  async function shrink(file: File, forcePhoto = false, limit = 3_400_000): Promise<File> {
    if (!forcePhoto && !/^image\//i.test(file.type) && !/\.(jpe?g|png|webp|heic|heif|bmp)$/i.test(file.name)) return file;
    const named = /\.[a-z0-9]+$/i.test(file.name) ? file : new File([file], `${file.name || "photo"}.jpg`, { type: "image/jpeg" });
    let source: ImageBitmap | HTMLImageElement | null = null;
    try {
      source = await decode(named);
      const width = source instanceof HTMLImageElement ? source.naturalWidth : source.width;
      const height = source instanceof HTMLImageElement ? source.naturalHeight : source.height;
      if (!width || !height) return named;
      const canvas = document.createElement("canvas");
      const context = canvas.getContext("2d");
      if (!context) return named;
      const name = named.name.replace(/\.[a-z0-9]+$/i, "") + ".jpg";
      let smallest: Blob | null = null;
      // Three sizes, then smaller and softer while the picture is still too
      // heavy for the host. 2200px is the sharpest read a sheet of names needs.
      const sizes = limit < 3_400_000 ? [1600, 1400, 1200, 1000] : [2200, 1800, 1400, 1200];
      for (const size of sizes) {
        const scale = Math.min(1, size / Math.max(width, height));
        canvas.width = Math.max(1, Math.round(width * scale));
        canvas.height = Math.max(1, Math.round(height * scale));
        context.drawImage(source, 0, 0, canvas.width, canvas.height);
        for (const quality of limit < 3_400_000 ? [0.7, 0.55, 0.4] : [0.85, 0.72, 0.6, 0.5]) {
          const blob = await new Promise<Blob | null>((resolve) => canvas.toBlob(resolve, "image/jpeg", quality));
          if (!blob) continue;
          if (!smallest || blob.size < smallest.size) smallest = blob;
          if (blob.size <= limit) return new File([blob], name, { type: "image/jpeg" });
        }
      }
      // Still heavy at the smallest size: send the smallest try rather than the
      // original, and let the server say so if it is still refused.
      if (smallest) return new File([smallest], name, { type: "image/jpeg" });
      return named;
    } catch {
      return named;
    } finally {
      if (source && !(source instanceof HTMLImageElement)) source.close();
    }
  }

  function jobKey() {
    return config?.person?.id ? `wts-assistant-job:${config.person.id}` : "";
  }

  function waitVisibleOr(ms: number) {
    return new Promise<void>((resolve) => {
      let done = false;
      const finish = () => {
        if (done) return;
        done = true;
        window.clearTimeout(timer);
        document.removeEventListener("visibilitychange", onVis);
        resolve();
      };
      const onVis = () => { if (!document.hidden) finish(); };
      const timer = window.setTimeout(finish, ms);
      document.addEventListener("visibilitychange", onVis);
    });
  }

  /** Starts the job on the server and polls for the answer, so minimizing never kills the work. */
  async function run(threadId: string, messages: Message[], existingJobId?: string, startedAt?: number) {
    const key = jobKey();
    const started = startedAt || Date.now();
    // An attached sheet is folded into the message text on the wire, so the
    // model reads the rows and the history stays one string per turn.
    const wire = messages.map((message) => {
      // Older threads stored one sheet; new ones carry a list of files.
      const files = message.files || (message.sheetName ? [{ id: "one", name: message.sheetName, kind: message.sheetKind || "file" as Attachment["kind"], text: message.sheet || "", rows: 0 }] : []);
      if (!files.length) return { role: message.role, content: message.content };
      const blocks = files.map((file) => {
        const head = file.kind === "photo" ? `[Photo attached: "${file.name}"]` : file.kind === "file" ? `[File attached: "${file.name}"]` : `[Recording sheet "${file.name}"]`;
        const body = file.text ? file.kind === "photo" ? `\n[Text read from the photo]\n${file.text}` : `\n${file.text}` : file.failed ? `\n[This one could not be read${file.note ? `: ${file.note.replace(/\.$/, "")}` : ""}]` : "";
        return `${head}${body}`;
      });
      return { role: message.role, content: `${message.content}\n\n${blocks.join("\n\n")}` };
    });
    let jobId = existingJobId || "";
    if (key) localStorage.setItem(key, JSON.stringify({ threadId, messages: wire, started, jobId: jobId || undefined } satisfies Job));
    let settled = false;
    setBusy(true); setBusyThread(threadId); setNotice("");
    const host = hostOf(settings.providerUrl || DEFAULT_URL);

    const deliver = (value: Record<string, unknown>) => {
      const answer = String(value.text || "Done.");
      const doc = value.document && typeof value.document === "object" ? value.document as CardDoc : undefined;
      updateThread(threadId, [...messages, { role: "assistant", content: answer, doc }]);
      const approvalObj = value.approval as { approval_token?: string; summary?: string; reason_optional?: boolean } | undefined;
      if (approvalObj?.approval_token) setApproval({ token: approvalObj.approval_token, summary: approvalObj.summary || "Confirm this change.", reason: "", optional: approvalObj.reason_optional === true });
      // The server charges the proprietor's own answers and returns the new
      // balance, so a developer test never moves it.
      if (value.budget) {
        setConfig((current) => current ? { ...current, budget: value.budget as AccountBudget } : current);
      }
      const charged = value.usage as { percent?: unknown } | undefined;
      if (!config?.is_owner && typeof charged?.percent === "number") {
        setSettings((current) => ({ ...current, usagePercent: Math.max(0, Math.min(100, charged.percent as number)) }));
      }
      settled = true;
      setWaitNote("");
      setNotice("");
      announce(threadId, doc ? `Report card ready${doc.name ? `: ${doc.name}` : ""}` : "Answer ready", answer);
    };

    try {
      if (!jobId) {
        let startValue: Record<string, unknown> | null = null;
        for (let attempt = 0; attempt < 2; attempt += 1) {
          try {
            const response = await fetch("/api/assistant", {
              method: "POST",
              credentials: "same-origin",
              headers: { "Content-Type": "application/json" },
              signal: AbortSignal.timeout(25000),
              body: JSON.stringify({
                async: true,
                thread_id: threadId,
                model: settings.defaultModel,
                messages: wire,
                provider_key: config?.is_admin ? settings.providerKey : "",
                provider_url: config?.is_admin ? settings.providerUrl : "",
                effort: settings.effort,
                test: testRef.current,
              }),
            });
            startValue = await response.json();
            if (!response.ok || !startValue?.ok) {
              const code = String(startValue?.code || "ASSISTANT_REQUEST_FAILED");
              throw new Error(`${messageFor(code, "The request failed.")}${saidText(startValue?.detail)}`);
            }
            break;
          } catch (caught) {
            const isNet = caught instanceof TypeError || (caught instanceof DOMException && caught.name === "TimeoutError");
            if (attempt === 0 && isNet) {
              await waitVisibleOr(1200);
              continue;
            }
            throw caught;
          }
        }
        if (startValue && typeof startValue.text === "string") {
          deliver(startValue);
          return;
        }
        jobId = String(startValue?.job_id || "");
        if (!jobId) throw new Error(messageFor("ASSISTANT_REQUEST_FAILED", "The request failed."));
        if (key) localStorage.setItem(key, JSON.stringify({ threadId, messages: wire, started, jobId } satisfies Job));
      }

      let firstPoll = true;
      // The function itself stops at 120 s; a little more lets its last write land.
      while (Date.now() - started < 135000) {
        await waitVisibleOr(document.hidden ? 8000 : firstPoll ? 900 : 1600);
        firstPoll = false;
        let response: Response;
        try {
          response = await fetch(`/api/assistant?job=${encodeURIComponent(jobId)}`, {
            credentials: "same-origin",
            cache: "no-store",
            signal: AbortSignal.timeout(12000),
          });
        } catch {
          // Minimizing the app or a brief network drop pauses polling cleanly without failing.
          continue;
        }
        const value = await response.json().catch(() => null) as Record<string, unknown> | null;
        if (response.status === 401 || response.status === 403) {
          const code = String(value?.code || "STAFF_SESSION_NOT_ACTIVE");
          throw new Error(ERRORS[code] || "Your sign-in expired. Reload the page and sign in again.");
        }
        if (!response.ok || !value) continue;
        if (value.ok === false) {
          const code = String(value.code || "ASSISTANT_REQUEST_FAILED");
          if (code === "ASSISTANT_JOB_NOT_FOUND") throw new Error("That request expired. Send it again.");
          throw new Error(messageFor(code, "The request failed."));
        }
        if (value.status === "running") {
          if (typeof value.progress === "string" && value.progress) setWaitNote(value.progress);
          // A stopped worker looks running until its heartbeat goes cold; ask the
          // server for the next attempt rather than spinning on a dead job.
          const beat = Date.parse(String(value.heartbeat_at || value.updated_at || ""));
          if (Number(value.attempts || 0) < 3 && Number.isFinite(beat) && Date.now() - beat > 100000) {
            void fetch("/api/assistant/jobs/run", {
              method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" },
              body: JSON.stringify({ job_id: jobId }),
            }).catch(() => null);
          }
          continue;
        }
        if (value.status === "done" || value.status === "error") {
          const payload = (value.result && typeof value.result === "object" ? value.result : {}) as Record<string, unknown>;
          if (!payload.ok) {
            const code = String(payload.code || "ASSISTANT_REQUEST_FAILED");
            throw new Error(`${messageFor(code, "The request failed.")}${saidText(payload.detail)}`);
          }
          deliver(payload);
          return;
        }
      }
      throw new Error(`${host} did not answer in time, so the request was stopped. Try again.`);
    } catch (error) {
      settled = true;
      // "Failed to fetch" is a dropped connection, not an answer; say it in
      // words a proprietor can act on.
      const dropped = error instanceof TypeError
        ? "The connection dropped before the answer came back. Send it again."
        : error instanceof DOMException && error.name === "TimeoutError"
          ? "The answer took too long and was stopped. Send it again."
          : "";
      const failed = dropped || (error instanceof Error && error.message && !error.message.startsWith("ASSISTANT_")
        ? error.message
        : `${messageFor("ASSISTANT_REQUEST_FAILED", "The request failed.")} The server was ${host}.`);
      setNotice(bannerText(config?.is_owner === true));
      updateThread(threadId, [...messages, { role: "assistant", content: failed, failed: true }]);
    } finally {
      if (key && settled) localStorage.removeItem(key);
      setBusy(false); setBusyThread(""); setWaitNote("");
    }
  }

  /** Tells the proprietor outside the page when an answer lands while they are away. */
  function announce(threadId: string, title: string, body: string) {
    const away = document.hidden || tabRef.current !== "chats" || activeRef.current !== threadId;
    if (!away) return;
    document.title = `● ${title} · WTS Assistant`;
    if (notifyRef.current !== "on") return;
    try { navigator.vibrate?.([120, 70, 120]); } catch { /* ignore */ }
    if ("Notification" in window && Notification.permission !== "granted") return;
    const clean = body.replace(/[#*_`>]/g, "").replace(/\s+/g, " ").trim().slice(0, 140);
    show(title, clean, threadId).catch(() => { /* the title and the buzz already told them */ });
  }

  /** A real phone notice, through the page worker first so it also shows when the app is in the background. */
  async function show(title: string, body: string, threadId: string) {
    const options: NotificationOptions = {
      body,
      tag: "wts-assistant",
      icon: "/images/logo.webp",
      data: { url: `/assistant?chat=${threadId}` },
    };
    const ready = "serviceWorker" in navigator
      ? await navigator.serviceWorker.getRegistration("/assistant-sw.js").catch(() => undefined)
      : undefined;
    if (ready) { await ready.showNotification(title, options); return; }
    const note = new Notification(title, options);
    note.onclick = () => { window.focus(); note.close(); };
  }

  async function toggleNotify() {
    if (notify === "on") {
      setNotify("off");
      if (config?.person?.id) localStorage.setItem(`wts-assistant-notify:${config.person.id}`, "off");
      return;
    }
    if (!("Notification" in window)) {
      setNotify("on");
      if (config?.person?.id) localStorage.setItem(`wts-assistant-notify:${config.person.id}`, "on");
      try {
        await show("Alerts are on", "You will be told here when an answer is ready.", activeRef.current || "");
        setNotice("Notifications are on. An answer that lands while you are away now shows a phone notice.");
      } catch {
        setNotice("Alerts are on. This browser has no pop-up notices, so the tab title flags the answer and the phone buzzes.");
      }
      return;
    }
    const permission = Notification.permission === "granted" ? "granted" : await Notification.requestPermission();
    if (permission !== "granted") { setNotify("denied"); setNotice("The browser blocked notifications. Allow them in the site settings."); return; }
    setNotify("on");
    if (config?.person?.id) localStorage.setItem(`wts-assistant-notify:${config.person.id}`, "on");
    try {
      await show("Alerts are on", "You will be told here when an answer is ready.", activeRef.current || "");
      setNotice("Notifications are on. An answer that lands while you are away now shows a phone notice.");
    } catch {
      setNotice("Alerts are on. The tab title flags the answer and the phone buzzes.");
    }
  }

  /** Cancel leaves a plain line in the chat, so nobody wonders what happened. */
  function cancel() {
    if (!approval) return;
    if (activeThread) updateThread(activeThread.id, [...activeThread.messages, { role: "assistant", content: "Change cancelled — nothing was saved. No mark was changed." }]);
    setApproval(null);
  }

  async function confirm() {
    if (!approval || busy || (!approval.optional && approval.reason.trim().length < 3)) return;
    setBusy(true);
    try {
      const response = await fetch("/api/assistant", { method: "POST", credentials: "same-origin", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ approval_token: approval.token, reason: approval.reason.trim() }) });
      const value = await response.json();
      if (!response.ok || !value?.ok) throw new Error(String(value?.code || "CHANGE_FAILED"));
      if (activeThread) {
        const result = (value.completed?.result || {}) as { ok?: boolean; code?: string; error_detail?: string };
        // The server's summary already carries the reason once, so it is not repeated here.
        const line = result.ok
          ? `Done. ${value.completed?.summary || approval.summary}`
          : `Not saved. ${result.code || "unknown error"}${result.error_detail ? ` — ${result.error_detail}` : ""}.`;
        updateThread(activeThread.id, [...activeThread.messages, { role: "assistant", content: line }]);
      }
      setApproval(null);
    } catch { setNotice("The confirmation failed. Refresh the record and try again."); }
    finally { setBusy(false); }
  }

  async function signOut() {
    if (signingOut) return;
    setSigningOut(true);
    setSignOutError("");
    try {
      const response = await fetch("/api/workspace-session", {
        method: "POST",
        credentials: "same-origin",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ action: "logout" }),
        signal: AbortSignal.timeout(20000),
      });
      const result = await response.json();
      if (!response.ok || !result?.ok) throw new Error("SIGN_OUT_FAILED");
      stopCamera();
      // Keep this account's saved chats; only end the signed-in session.
      window.location.replace("/portal/sign-in?return_to=%2Fassistant");
    } catch {
      setSignOutError("Could not sign out. Check your connection and try again.");
      setSigningOut(false);
    }
  }

  if (!config) {
    return <main className="assistantGate">
      <div className="assistantGateCard">
        <img src="/images/logo.webp" alt="" />
        <p className="assistantEyebrow">WAY TO SUCCESS</p>
        <h1>{loadError ? "Access check" : "Opening your workspace"}</h1>
        <p>{(loadError || "Checking your signed-in account…").replace(/^(ACCESS|SLOW):/, "")}</p>
        {loadError.startsWith("SLOW:") && <button type="button" onClick={() => window.location.reload()}>Try again</button>}
        {loadError.startsWith("SLOW:") && <a href="/portal/sign-in?return_to=%2Fassistant">Sign in again instead</a>}
        {!!loadError && !loadError.startsWith("SLOW:") && <a href="/portal/sign-in?return_to=%2Fassistant">Sign in to the Chat Assistant</a>}
        {!!loadError && <button type="button" disabled={signingOut} onClick={() => void signOut()}>{signingOut ? "Signing out…" : "Sign out"}</button>}
        {!!signOutError && <p role="alert">{signOutError}</p>}
      </div>
    </main>;
  }

  const showModels = config.is_owner === true;
  const title = tab === "chats" ? `Good day, ${name}` : tab === "models" && showModels ? "Models" : "Usage";

  const pushStatus: "unsupported" | "old" | "blocked" | "on" | "ready" | "off" =
    oldApp ? "old"
      : perm === "unsupported" ? "unsupported"
        : perm === "denied" ? "blocked"
          : perm === "granted" ? (subscribed ? "on" : "ready")
            : "off";
  const mark = (component: string | null) => !component ? "Mark" : /^ca/i.test(component) ? component.toUpperCase() : component.replace(/^./, (letter) => letter.toUpperCase());

  return <main className="assistantShell">
    <header className="assistantTopbar">
      <button className="assistantMenu" type="button" aria-label="Open chats" onClick={() => setDrawer((open) => !open)}><i/></button>
      <div className="assistantTitles">
        <p className="assistantEyebrow">PRIVATE ASSISTANT</p>
        <h1>{title}</h1>
      </div>
      <div className="assistantTopActions">
        <button type="button" className="assistantSignOut" disabled={signingOut} onClick={() => void signOut()}>{signingOut ? "Signing out…" : "Sign out"}</button>
        <button type="button" className="assistantBell" onClick={openNotices} aria-label={unread ? `Notices, ${unread} unread` : "Notices"}>
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path d="M18 8a6 6 0 1 0-12 0c0 7-3 8-3 8h18s-3-1-3-8"/><path d="M13.7 21a2 2 0 0 1-3.4 0"/></svg>
          {!!unread && <b>{unread > 9 ? "9+" : unread}</b>}
          {pushStatus !== "on" && <i className="assistantBellOff"/>}
        </button>
      </div>
    </header>

    {!!signOutError && <p className="assistantSignOutError" role="alert">{signOutError}</p>}

    {noticeOpen && <div className="assistantNoticeSheet" role="dialog" aria-label="Notices">
      <div className="assistantNoticeHead">
        <h2>{noticeView === "settings" ? "Notifications" : "Notices"}</h2>
        {noticeView === "list" && <>
          <button type="button" className="assistantGhost" onClick={openSettings}>Settings</button>
          {!!unread && <button type="button" className="assistantGhost" onClick={() => void readAll()}>Read all</button>}
        </>}
        <button type="button" className="assistantGhost" onClick={closeNotices}>Close</button>
      </div>
      {noticeView === "settings" && <div className="assistantPushSetup">
        <p className={`assistantPushState ${pushStatus}`}>
          {pushStatus === "on" && "Notifications are on for this device."}
          {pushStatus === "ready" && "Notifications are allowed, but this device is not registered yet."}
          {pushStatus === "off" && "Notifications are off for this device."}
          {pushStatus === "blocked" && "The phone is blocking notifications for the app."}
          {pushStatus === "old" && (isApp ? "Phone alerts are off in this app build. Every notice is still listed below." : "This is an old app build, so notices cannot come from it.")}
          {pushStatus === "unsupported" && (isApp ? "Phone alerts are off inside this app, but every notice is kept and listed below." : "This browser cannot show phone alerts. Every notice is still listed below.")}
        </p>

        {pushStatus === "old" && <ol className="assistantPushSteps">
          <li>Close the app.</li>
          <li>Open the install page below.</li>
          <li>Install version 1.3.6 over the app you have.</li>
          <li>Open the app, and tap the bell for your notices.</li>
        </ol>}
        {pushStatus === "old" && <a className="assistantPushLink" href="/assistant-app">Open the install page</a>}

        {pushStatus === "blocked" && <ol className="assistantPushSteps">
          <li>Open the phone&apos;s <strong>Settings</strong>.</li>
          <li>Go to <strong>Apps → WTS Proprietor Assistant → Notifications</strong>.</li>
          <li>Turn <strong>Allow notifications</strong> on.</li>
          <li>Come back here and tap <strong>Check again</strong>, then <strong>Send test</strong>.</li>
        </ol>}
        {pushStatus === "blocked" && <p className="assistantPushHint">If WTS Proprietor Assistant is not in the app list, the old app is still installed — uninstall it, then install version 1.3.6 from the install page.</p>}

        {pushStatus === "unsupported" && <p className="assistantPushHint">{isApp ? "The bell always lists every notice. Each one opens its own detail." : "On the phone, open the app or Chrome and finish the setup there."}</p>}

        <div className="assistantPushActions">
          {(pushStatus === "off" || pushStatus === "blocked") && <button type="button" className="assistantPrimary" onClick={() => void turnOnPush()}>{pushStatus === "blocked" ? "Try again" : "Turn on notifications"}</button>}
          {pushStatus === "ready" && <button type="button" className="assistantPrimary" onClick={() => void subscribePush()}>Finish setup</button>}
          {pushStatus === "on" && <button type="button" className="assistantPrimary" onClick={() => void sendTest()} disabled={testState === "sending"}>{testState === "sending" ? "Sending…" : "Send test notification"}</button>}
          {(pushStatus === "blocked" || pushStatus === "old" || pushStatus === "ready") && <button type="button" className="assistantGhost" onClick={refreshPush}>Check again</button>}
          {pushStatus === "on" && <button type="button" className="assistantGhost" onClick={() => void turnOffPush()}>Turn off</button>}
          <a className="assistantGhost assistantPushLink" href="/assistant-app">Install page</a>
        </div>
        {!!testNote && <p className={`assistantPushHint ${testState === "fail" ? "bad" : ""}`} role="status">{testNote}</p>}
        {pushStatus === "on" && <p className="assistantPushHint">The test comes from the app and opens this notice. If it does not arrive, check the phone is online and not in battery-saver for the app.</p>}
        <button type="button" className="assistantGhost assistantNoticeBack" onClick={backToNotices}>← All notices</button>
      </div>}
      {noticeView === "list" && <div className="assistantNoticeList">
        {detail ? <>
          <button type="button" className="assistantGhost assistantNoticeBack" onClick={backToNotices}>← All notices</button>
          <article className="assistantNoticeDetail">
            <h3>{detail.title}</h3>
            <p className="assistantNoticeWhen">{detail.actor ? `By ${detail.actor} · ` : ""}{new Date(detail.created_at).toLocaleString()}</p>
            <p className="assistantNoticeWhat">{detail.body}</p>
            <dl>
              {detail.class_label && <><dt>Class</dt><dd>{detail.class_label}</dd></>}
              {detail.subject && <><dt>Subject</dt><dd>{detail.subject}</dd></>}
              {detail.session && <><dt>Session</dt><dd>{detail.term ? `${detail.term} · ${detail.session}` : detail.session}</dd></>}
              {!!detail.learners.length && <><dt>{detail.learners.length === 1 ? "Learner" : "Learners"}</dt>
              <dd>{detail.learners.map((entry) => entry.name).join(", ")}</dd></>}
            </dl>
            {detail.changes.length > 0 && <div className="assistantNoticeChanges">
              <h4>What was recorded</h4>
              <ul>{Object.entries(detail.changes.reduce<Record<string, NoticeDetail["changes"]>>((all, entry) => {
                (all[entry.student] ||= []).push(entry);
                return all;
              }, {})).map(([student, fields]) => <li key={student}>
                <strong>{student}</strong>
                <span> — {fields.map((field) => `${mark(field.component)}: ${field.old === null || field.old === undefined ? "" : `${field.old} → `}${field.new === null || field.new === undefined ? "blank" : field.new}`).join(", ")}</span>
              </li>)}</ul>
            </div>}
          </article>
        </> : <>
          {pushStatus !== "on" && <button type="button" className="assistantNoticeHint" onClick={openSettings}>
            {isApp ? "Phone alerts are off in the app. Every notice is listed here." : pushStatus === "unsupported" ? "This browser cannot show phone alerts. Every notice is listed here." : "Phone alerts are off. Every notice is listed here."}
            <span>Alerts</span>
          </button>}
          {!!detailNote && <p className="assistantNoticeNote">{detailNote}</p>}
          {!notices.length && <p className="assistantMuted">Nothing yet. School changes will appear here. <button type="button" className="assistantGhost" onClick={() => void loadNotices()}>Reload</button></p>}
          {notices.map((item) => <button key={item.notification_id} type="button" className={`assistantNoticeRow${item.read ? "" : " unread"}`} onClick={() => openNotice(item)}>
            <span className="assistantNoticeMeta"><strong>{item.title}</strong><time>{when(item.created_at)}</time></span>
            <span>{item.body}</span>
          </button>)}
        </>}
      </div>}
    </div>}

    {tab === "chats" && !isApp && installReady && <div className="assistantPushAsk" role="region" aria-label="Install the assistant app">
      <p><strong>Install the assistant app</strong> — notices then come from the app and open it, never a browser tab.</p>
      <div><button type="button" className="assistantPrimary" onClick={() => void installApp()}>Install app</button><button type="button" className="assistantGhost" onClick={() => setInstallReady(false)}>Not now</button></div>
    </div>}

    {tab === "chats" && pushAsk && <div className="assistantPushAsk" role="region" aria-label="Phone alerts">
      <p><strong>Get phone alerts</strong> when scores are recorded or a learner changes — even with the app closed.</p>
      <div><button type="button" className="assistantPrimary" onClick={() => void allowPush()}>Allow notifications</button><button type="button" className="assistantGhost" onClick={laterPush}>Not now</button></div>
    </div>}

    {tab === "chats" && <>
      <div className="assistantConversation">
        {!activeThread?.messages.length && <div className="assistantWelcome">
          <img className="assistantOrb" src="/images/logo.webp" alt=""/>
          <h2>Way to Success Standard Schools</h2>
          <p className="assistantLead">Ask me anything about the school.</p>
          <p>Results, learners, classes, fees — I read the live records before I answer, and I can save changes for you.</p>
        </div>}
        {activeThread?.messages.map((message, index) => {
          const doc = message.doc;
          const last = index === activeThread.messages.length - 1;
          return <div key={`${message.role}-${index}`}>
            <article id={`answer-${index}`} className={`assistantMessage ${message.role}${message.doc || message.document ? " printable" : ""}`}>
              {message.role === "assistant" && <div className="assistantAvatar">WTS</div>}
              <div className={`assistantBubble${message.failed ? " failed" : ""}`}>
                {!!(message.files || message.sheetName) && <div className="assistantBubbleFiles">
                  {(message.files || [{ id: "one", name: message.sheetName!, kind: message.sheetKind || "file" as Attachment["kind"], text: "", rows: 0 }]).map((file) => <span key={file.id} className="assistantSheetChip" title={file.name}>
                    <span className="assistantSheetThumb">{attachIcon(file.kind)}{file.preview && <img src={file.preview} alt=""/>}</span><span className="assistantSheetName">{file.name}</span>
                  </span>)}
                </div>}
                {renderBlocks(message.content)}
              </div>
              {message.role === "user" && <div className="assistantWho">You</div>}
            </article>
            {message.role === "assistant" && !message.failed && !busy && <div className="assistantAnswerActions">
              <button type="button" onClick={() => printAnswer(index)}>Print this answer</button>
              <button type="button" onClick={() => void copyAnswer(message.content)}>Copy</button>
            </div>}
            {(message.doc || message.document) && <div className="assistantDocActions">
              {doc?.student
                ? <button type="button" className="assistantDocPrint" onClick={() => saveCard(doc)}>Save report card</button>
                : <button type="button" className="assistantDocPrint" onClick={() => openCard(doc)}>Print the report card</button>}
              {doc?.student && <button type="button" className="assistantDocLink" onClick={() => openCard(doc)}>Open to print</button>}
              {doc?.student && <button type="button" className="assistantDocLink" onClick={() => openCard(doc, true)}>Open in portal</button>}
            </div>}
            {approval && last && message.role === "assistant" && !message.failed && <div className="assistantConfirm">
              <input
                value={approval.reason}
                onChange={(event) => setApproval((current) => current ? { ...current, reason: event.target.value } : current)}
                onKeyDown={(event) => { if (event.key === "Enter") { event.preventDefault(); void confirm(); } }}
                placeholder={approval.optional ? "Reason (optional)" : "Why is this changing? (required)"}
                aria-label="Reason for the change"
                maxLength={140}
              />
              <button type="button" onClick={() => void confirm()} disabled={busy || (!approval.optional && approval.reason.trim().length < 3)}>Confirm</button>
              <button type="button" onClick={cancel} disabled={busy}>Cancel</button>
            </div>}
          </div>;
        })}
        {busy && busyThread === activeThread?.id && <article className="assistantMessage assistant"><div className="assistantAvatar">WTS</div><div className="assistantBubble assistantThinking"><i/><i/><i/><span className="assistantWait">{waitNote || (elapsed < 5 ? "Working" : `Working · ${elapsed}s`)}</span></div></article>}
        {busy && busyThread && busyThread !== activeThread?.id && <p className="assistantMuted assistantElsewhere">Still working in another chat. You can keep reading here.</p>}
        <div ref={endRef}/>
      </div>
      {notice && <div className="assistantNotice" role="status">{notice}</div>}
      <form className="assistantComposer" onSubmit={send}>
        {!!pending.length && <div className="assistantSheetRow">
          {pending.map((item) => <span key={item.id} className={`assistantSheetChip${item.uploading ? " reading" : ""}${item.failed ? " failed" : ""}`} title={item.failed ? `${item.name} — ${item.note || "could not be read"}` : item.name}>
            <span className="assistantSheetThumb">{attachIcon(item.kind)}{item.preview && <img src={item.preview} alt=""/>}</span>
            <span className="assistantSheetName">{item.name}</span>
            {item.uploading ? " · reading…" : item.failed ? " · unread" : item.kind === "sheet" && item.rows ? ` · ${item.rows} rows` : ""}
            <button type="button" className="assistantSheetDrop" onClick={() => removePending(item.id)} aria-label={`Remove ${item.name}`}>×</button>
          </span>)}
        </div>}
        <input ref={fileRef} type="file" accept=".csv,.xlsx,.xls,text/csv" onChange={(event) => void pickFiles(event)} hidden/>
        <input ref={cameraRef} type="file" accept="image/*" capture="environment" onChange={(event) => void pickFiles(event, true)} hidden/>
        <input ref={galleryRef} type="file" accept="image/*" multiple onChange={(event) => void pickFiles(event, true)} hidden/>
        <input ref={docRef} type="file" multiple onChange={(event) => void pickFiles(event)} hidden/>
        <textarea ref={draftRef} value={draft} rows={3} aria-label="Message" placeholder="Message the assistant…"
          onChange={(event) => setDraft(event.target.value)}
          onInput={(event) => { const el = event.currentTarget; el.style.height = "auto"; el.style.height = `${Math.min(el.scrollHeight, 220)}px`; }}
          onKeyDown={(event) => { if (event.key === "Enter" && !event.shiftKey) { event.preventDefault(); void send(); } }}/>
        <div className="assistantComposerFoot">
          <div className="assistantAttachWrap">
            <button type="button" className={`assistantAttach${attaching ? " busy" : ""}`} onClick={() => setAttachMenu((open) => !open)} disabled={busy || reading} aria-label="Attach" aria-haspopup="menu" aria-expanded={attachMenu}>
              <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true"><path d="m21 12-8.5 8.5a5 5 0 0 1-7-7L14 5a3.5 3.5 0 0 1 5 5l-8.5 8.5a2 2 0 0 1-3-3L15 7"/></svg>
            </button>
            {attachMenu && <div className="assistantAttachMenu" role="menu">
              <button type="button" role="menuitem" onClick={openCamera}>Take photo</button>
              <button type="button" role="menuitem" onClick={() => { setAttachMenu(false); galleryRef.current?.click(); }}>Upload from gallery <small>up to 10</small></button>
              <button type="button" role="menuitem" onClick={() => { setAttachMenu(false); docRef.current?.click(); }}>Upload files</button>
              <button type="button" role="menuitem" onClick={() => { setAttachMenu(false); fileRef.current?.click(); }}>Recording sheet</button>
            </div>}
          </div>
          <button type="button" className="assistantUsageLink" onClick={() => openTab("usage")} title="Usage">{`${settings.usagePercent.toFixed(0)}% left`}</button>
          <button className="assistantSend" type="submit" disabled={busy || reading || (!draft.trim() && !pending.length)} aria-label="Send">↑</button>
        </div>
      </form>
    </>}

    {tab === "models" && <div className="assistantPane">
      <div className="assistantPaneBar">
        <button type="button" className="assistantGhost" onClick={backToChat}>← Back to chat</button>
        <button type="button" className="assistantGhost" onClick={() => openTab("usage")}>Usage</button>
      </div>
      {config.is_owner && <div className="assistantCard"><ModelConfigPanel /></div>}
      <div className="assistantCard">
        <h2>Your models</h2>
        <p>{config.is_owner ? "Every answer comes through the model with the green dot. The model you pick is used by every account, including the proprietor's." : "Every answer comes through the model with the green dot."}</p>
        <div className="assistantModelList">
          {settings.models.map((model) => {
            const state = probe[model.id];
            const current = settings.defaultModel === model.id;
            return <div key={model.id} className={`assistantModelRow ${state || ""}${current ? " inuse" : ""}`}>
              <button type="button" className={`assistantModelRadio${current ? " on" : ""}`} aria-label={`Use ${model.label}`} onClick={() => useModel(model)} disabled={current}/>
              <div className="assistantModelBody">
                <b>{model.label}</b>
                <small>{model.id}{state === "works" ? " · answered" : state === "busy" ? " · busy, try again" : state === "failed" ? " · failed" : ""}{config.shared_model?.model === model.id ? " · used by every account" : ""}</small>
              </div>
              {config.is_owner && <button type="button" className="assistantModelTest" onClick={() => testModel(model)} disabled={state === "testing"}>{state === "testing" ? "…" : "Test"}</button>}
              {config.is_owner && settings.models.length > 1 && <button type="button" className="assistantRemove" onClick={() => removeModel(model.id)}>Remove</button>}
            </div>;
          })}
        </div>
        {config.is_owner && config.shared_model && config.shared_model.has_key === false && <p>The model name is saved for every account, but no key is saved yet. Add a key below and pick the model again.</p>}
        {!settings.models.length && <p className="assistantTest fail">No model saved yet. Add one below.</p>}
      </div>

      {config.is_owner && <div className="assistantCard">
        <h2>Add a model</h2>
        <p>The key stays on this device for your account only, and is sent only when you ask something.</p>
        <div className="assistantPair">
          <label><span>Provider</span><select value={form.provider} onChange={(event) => {
            const provider = PROVIDERS.find((item) => item.id === event.target.value);
            setForm((current) => ({ ...current, provider: event.target.value, url: provider?.url || current.url, id: "", key: "" }));
            setModelList([]); setProbe({}); setTest({ state: "idle", message: "" });
          }}>{PROVIDERS.map((provider) => <option key={provider.id} value={provider.id}>{provider.label}</option>)}</select></label>
          <label><span>Model ID</span><input list="assistantModelChoices" placeholder={config?.default_model || "deepseek-v4.1-flash"} value={form.id} onChange={(event) => setForm({ ...form, id: event.target.value })}/><datalist id="assistantModelChoices">{modelList.map((id) => <option key={id} value={id} />)}</datalist></label>
        </div>
        <div className="assistantPair">
          <label><span>Base URL (optional)</span><input type="url" inputMode="url" placeholder={config?.default_url || DEFAULT_URL} value={form.url} onChange={(event) => setForm({ ...form, url: event.target.value })}/></label>
          <label><span>Effort</span><select value={form.effort} onChange={(event) => setForm({ ...form, effort: event.target.value as Effort })}>{EFFORTS.map((item) => <option key={item.id} value={item.id}>{item.label}</option>)}</select></label>
        </div>
        <label><span>API key</span><div className="assistantKeyRow"><input type={showKey ? "text" : "password"} autoComplete="new-password" placeholder={settings.providerKey ? `stored …${settings.providerKey.slice(-4)}` : "sk-…"} value={form.key} onChange={(event) => setForm({ ...form, key: event.target.value })}/><button type="button" onClick={() => setShowKey((shown) => !shown)}>{showKey ? "Hide" : "Show"}</button></div>{settings.providerKey && <em>A key ending {settings.providerKey.slice(-4)} is stored. Leave empty to keep it.</em>}</label>
        <div className="assistantActions">
          <button type="button" className="assistantPrimary" onClick={saveModel}>Save model</button>
          <button type="button" className="assistantGhost" onClick={fetchModels} disabled={fetchingModels}>{fetchingModels ? "Listing…" : "List models"}</button>
          <button type="button" className="assistantGhost" onClick={runTest} disabled={test.state === "running"}>{test.state === "running" ? "Testing…" : "Test route"}</button>
          {settings.providerKey && <button type="button" className="assistantRemove" onClick={removeKey}>Remove key</button>}
        </div>
        {test.state !== "idle" && <div className={`assistantTest ${test.state}`}>{test.message}</div>}
        {savedFlash && <div className="assistantTest pass">Saved. It is now the model in use.</div>}
        {!!modelList.length && <div className="assistantModelList assistantAdd">
          {modelList.filter((id) => !settings.models.some((model) => model.id === id && (model.providerId || settings.providerId) === form.provider)).map((id) => <div key={id} className="assistantModelRow">
            <div className="assistantModelBody"><b>{id}</b><small>{hostOf(form.url || settings.providerUrl || DEFAULT_URL)}</small></div>
            <button type="button" className="assistantModelTest" onClick={() => addModel(id)}>Add</button>
          </div>)}
          {modelList.every((id) => settings.models.some((model) => model.id === id && (model.providerId || settings.providerId) === form.provider)) && <p>Every model this key returned is already in your list.</p>}
        </div>}
      </div>}
    </div>}

    {tab === "usage" && <div className="assistantPane">
      <div className="assistantPaneBar">
        <button type="button" className="assistantGhost" onClick={backToChat}>← Back to chat</button>
        {showModels && <button type="button" className="assistantGhost" onClick={() => openTab("models")}>Models</button>}
      </div>
      <div className="assistantCard">
        <h2>Term token budget</h2>
        <p>{config.is_owner ? "Your own account is exempt from the cap; test turns are not charged. Every other account stops or switches to the cheap model at 100%, by policy below." : "This is your term allowance. Only your own chats use it."}</p>
        <BudgetBar budget={config.budget} purseIsPlaceholder={config.budget_summary?.purse_is_placeholder} />
        <div className="assistantGauge">
          <div className="assistantRing" style={{ ["--usage" as string]: `${settings.usagePercent}%` }}><span>{Math.round(settings.usagePercent)}%</span></div>
          <strong>{settings.usagePercent <= 0 ? "Empty" : "Remaining"}</strong>
          <small>{settings.usagePercent <= 20 && settings.usagePercent > 0 ? "Running low" : "Pay as you go"}</small>
        </div>
        {settings.usagePercent <= 20 && settings.usagePercent > 0 && <p className="assistantLow">Nearly used up. The developer tops this up.</p>}
        {settings.usagePercent <= 0 && <p className="assistantLow">The allowance is empty. Ask the developer to top it up.</p>}
        <p className="assistantBuild">Build {build}</p>
      </div>
      <div className="assistantCard"><BudgetPanel /></div>
      {config.is_owner && <div className="assistantCard">
        <h2>Legacy balance (no longer used for charging)</h2>
        <p>Shared with this account. Developer chats are free; only the proprietor's answers use it.</p>
        <div className="assistantPair">
          <label><span>Balance (%)</span><input type="number" min="0" max="100" step="1" value={settings.usagePercent} onChange={(event) => changeUsage("usagePercent", event.target.value)} /></label>
          <label><span>Cost per answer (%)</span><input type="number" min="0" max="100" step="0.5" value={settings.perReplyCost} onChange={(event) => changeUsage("perReplyCost", event.target.value)} /></label>
        </div>
        <label><span>Lasts for (days)</span><input type="number" min="1" max="365" step="1" value={settings.usageDays} onChange={(event) => setSettings((current) => ({ ...current, usageDays: Math.max(1, Math.min(365, Number(event.target.value) || 1)) }))} /></label>
        <div className="assistantActions"><button type="button" className="assistantPrimary" onClick={startAllowance}>Start fresh at 100%</button><button type="button" className="assistantGhost" onClick={() => { const next = { ...settings, usagePercent: 100 }; setSettings(next); pushUsage(next); }}>Set to 100%</button></div>
      </div>}
    </div>}


    {camera && <div className="assistantCamera" role="dialog" aria-modal="true" aria-label="Take photo">
      {camera === "live"
        ? <video ref={videoRef} autoPlay playsInline muted onLoadedMetadata={() => setCameraReady(true)}/>
        : <div className="assistantCameraFill">
            {camera === "starting"
              ? <p>Starting the camera…</p>
              : <><p>{cameraError || "The camera did not open here."}</p><small>Use the phone camera app below, or pick from the gallery.</small></>}
          </div>}
      <div className="assistantCameraBar">
        {camera === "error" ? <>
          <button type="button" className="assistantPrimary" onClick={() => { stopCamera(); cameraRef.current?.click(); }}>Phone camera app</button>
          <button type="button" className="assistantGhost" onClick={() => { stopCamera(); galleryRef.current?.click(); }}>Gallery</button>
          <button type="button" className="assistantGhost" onClick={() => stopCamera()}>Close</button>
        </> : <>
          <button type="button" className="assistantGhost" onClick={() => stopCamera()}>Close</button>
          <button type="button" className="assistantPrimary" onClick={shutter} disabled={camera !== "live" || !cameraReady}>Take photo</button>
        </>}
      </div>
    </div>}

    {drawer && <button className="assistantScrim" type="button" aria-label="Close menu" onClick={() => setDrawer(false)}/>}
    <aside className={`assistantSidebar ${drawer ? "open" : ""}`}>
      <div className="assistantBrand"><img src="/images/logo.webp" alt=""/><div><strong>Way to Success</strong><span>{config.is_owner ? "Developer workspace" : "Proprietor workspace"}</span></div></div>
      <button className="assistantNew" type="button" onClick={newChat}><svg viewBox="0 0 24 24" width="16" height="16" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg> New chat</button>
      <div className="assistantChatList">
        <p className="assistantListLabel">Your chats</p>
        {threads.map((thread) => <div key={thread.id} className={`assistantChatRow ${thread.id === activeId ? "active" : ""}`}>
          <button type="button" className="assistantChatOpen" onClick={() => { setActiveId(thread.id); setApproval(null); setTab("chats"); setDrawer(false); }}>{thread.id === busyThread && <i className="assistantWorkDot" aria-label="Working"/>}{thread.title || "New chat"}</button>
          <button type="button" className="assistantChatDelete" aria-label="Delete chat" onClick={() => removeThread(thread.id)}>×</button>
        </div>)}
      </div>
      <div className="assistantSidebarFoot">
        <span>Chats are separate for every account.</span>
        <a href="/workspace">Staff Portal</a>
        <button className="assistantSignOut" type="button" disabled={signingOut} onClick={() => void signOut()}>{signingOut ? "Signing out…" : "Sign out"}</button>
        {!!signOutError && <p role="alert">{signOutError}</p>}
      </div>
    </aside>
  </main>;
}
