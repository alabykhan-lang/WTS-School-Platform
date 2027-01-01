/**
 * Versatile assistant model configuration, shared by the proprietor
 * assistant and the personalised staff assistant.
 *
 * One saved school config carries a primary model and an optional fallback
 * for staff, plus an optional proprietor override (its own primary and
 * fallback). Keys are write-only: nothing in this module ever returns a key
 * to a browser, only a masked hint. Provider calls fail over from primary
 * to fallback on 429 / 5xx / timeout / unreachable, and Responses-style
 * endpoints are always called with stream:true and parsed as SSE, because
 * some providers (OpenMinds) refuse non-streaming Responses calls.
 */

export type ModelStyle = "chat" | "responses";
export type ModelScope = "staff" | "proprietor";

export type ModelSettings = {
  key: string;
  url: string;
  model: string;
  label: string;
  effort?: string;
  provider?: string;
  userAgent?: string;
  /** Fallback tried when this model fails with 429/5xx/timeout. */
  fallback?: ModelSettings | null;
};

export type ModelSlot = {
  provider: string;
  model: string;
  label: string;
  url: string;
  key: string;
  effort: string;
  user_agent: string;
};

export type ModelScopeConfig = { primary: ModelSlot | null; fallback: ModelSlot | null };

export type SchoolModelConfig = {
  staff: ModelScopeConfig;
  proprietor: ModelScopeConfig | null;
  updated_at?: string;
  updated_by?: string;
  /**
   * Term token-budget state (see budget.ts). Server-only: it is stripped
   * from every browser view by publicModelConfig and never carries keys.
   * It rides in this saved config so the budget works through the
   * existing storage (dedicated RPC or encrypted legacy row) before the
   * budget migration is applied.
   */
  budget?: unknown;
};

export type ProviderPreset = {
  id: string;
  label: string;
  url: string;
  style: ModelStyle;
  defaultModel: string;
  models: string[];
  userAgent?: string;
  note: string;
};

const BROWSER_UA =
  "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/130.0 Safari/537.36";

export const PROVIDER_PRESETS: ProviderPreset[] = [
  {
    id: "openminds",
    label: "OpenMinds",
    url: "https://openminds.one/v1/responses",
    style: "responses",
    defaultModel: "gpt-6.1-sol",
    models: ["gpt-6.1-sol", "gpt-6-astra", "gpt-6.3-astra"],
    userAgent: BROWSER_UA,
    note: "Responses API, streaming only. A browser User-Agent is sent, as the gateway requires it.",
  },
  {
    id: "xingchiapi",
    label: "Xingchiapi",
    url: "https://api.xingchiapi.com/v1/responses",
    style: "responses",
    defaultModel: "gpt-6.1-sol",
    models: ["gpt-6.1-sol", "gpt-6.3-astra"],
    userAgent: "Cursor/1.0.0",
    note: "Responses API, streaming.",
  },
  {
    id: "fosta",
    label: "Fosta",
    url: "https://codex.fosta.app/v1/responses",
    style: "responses",
    defaultModel: "gpt-6.2-sol",
    models: ["gpt-6.2-sol", "gpt-6.3-astra", "gpt-6.2-astra", "gpt-6-luna"],
    note: "Responses API, streaming.",
  },
  {
    id: "yeta",
    label: "Yeta",
    url: "https://platform.yeta.ai/v1/chat/completions",
    style: "chat",
    defaultModel: "deepseek-v4.1-flash",
    models: ["deepseek-v4.1-flash", "glm-5.3-flash"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "vaaya",
    label: "Vaaya",
    url: "https://vaaya.ai/api/llm/v1/chat/completions",
    style: "chat",
    defaultModel: "deepseek/deepseek-v4-flash:free",
    models: ["deepseek/deepseek-v4-flash:free"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "openai",
    label: "OpenAI",
    url: "https://api.openai.com/v1/responses",
    style: "responses",
    defaultModel: "gpt-5",
    models: ["gpt-5", "gpt-5-mini"],
    note: "Responses API, streaming.",
  },
  {
    id: "deepseek",
    label: "DeepSeek",
    url: "https://api.deepseek.com/chat/completions",
    style: "chat",
    defaultModel: "deepseek-chat",
    models: ["deepseek-chat", "deepseek-reasoner"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "gemini",
    label: "Gemini",
    url: "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions",
    style: "chat",
    defaultModel: "gemini-3.5-flash-lite",
    models: ["gemini-3.5-flash-lite", "gemini-2.5-pro", "gemini-2.5-flash"],
    note: "Google's OpenAI-compatible bridge.",
  },
  {
    id: "openrouter",
    label: "OpenRouter",
    url: "https://openrouter.ai/api/v1/chat/completions",
    style: "chat",
    defaultModel: "openai/gpt-4.1",
    models: ["openai/gpt-4.1", "anthropic/claude-sonnet-4", "google/gemini-2.5-pro"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "groq",
    label: "Groq",
    url: "https://api.groq.com/openai/v1/chat/completions",
    style: "chat",
    defaultModel: "llama-3.3-70b-versatile",
    models: ["llama-3.3-70b-versatile"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "mistral",
    label: "Mistral",
    url: "https://api.mistral.ai/v1/chat/completions",
    style: "chat",
    defaultModel: "mistral-large-latest",
    models: ["mistral-large-latest"],
    note: "OpenAI-compatible chat completions.",
  },
  {
    id: "custom",
    label: "Custom endpoint",
    url: "",
    style: "chat",
    defaultModel: "",
    models: [],
    note: "Any https OpenAI-compatible endpoint. End the address with /responses for the Responses API, or /chat/completions.",
  },
];

export function presetById(id: unknown): ProviderPreset | null {
  return PROVIDER_PRESETS.find((preset) => preset.id === String(id || "")) || null;
}

export function presetForUrl(url: string): ProviderPreset | null {
  let host = "";
  try { host = new URL(url).hostname; } catch { return null; }
  return PROVIDER_PRESETS.find((preset) => {
    if (!preset.url) return false;
    try { return new URL(preset.url).hostname === host; } catch { return false; }
  }) || null;
}

export function styleOfUrl(url: string): ModelStyle {
  return /\/responses\/?$/.test(url || "") ? "responses" : "chat";
}

/** Hosts whose bare address means the Responses API, not chat completions. */
export const RESPONSES_HOSTS = new Set([
  "api.xingchiapi.com",
  "openminds.one",
  "codex.fosta.app",
  "api.openai.com",
]);

export const PROVIDER_BASES: Record<string, string> = {
  "generativelanguage.googleapis.com": "/v1beta/openai",
  "api.openai.com": "/v1",
  "api.deepseek.com": "/v1",
  "platform.yeta.ai": "/v1",
  "api.xingchiapi.com": "/v1",
  "openminds.one": "/v1",
  "codex.fosta.app": "/v1",
  "vaaya.ai": "/api/llm/v1",
  "openrouter.ai": "/api/v1",
  "api.mistral.ai": "/v1",
  "api.groq.com": "/openai/v1",
};

/** Only https endpoints are accepted; a bare provider address is completed. */
export function normaliseProviderUrl(value: unknown): string {
  const raw = typeof value === "string" ? value.trim() : "";
  if (!raw) return "";
  let parsed: URL;
  try { parsed = new URL(raw); } catch { throw new Error("ASSISTANT_PROVIDER_URL_INVALID"); }
  if (parsed.protocol !== "https:") throw new Error("ASSISTANT_PROVIDER_URL_INVALID");
  const normalised = parsed.toString().replace(/\/+$/, "");
  const path = parsed.pathname.replace(/\/+$/, "");
  if (/\/(chat\/completions|responses)$/.test(path)) return normalised;
  const base = path === "" ? PROVIDER_BASES[parsed.hostname] || "/v1" : "";
  const suffix = RESPONSES_HOSTS.has(parsed.hostname) ? "responses" : "chat/completions";
  if (base) return `${parsed.origin}${base}/${suffix}`;
  return `${normalised}/${suffix}`;
}

export function maskedKey(key: string): string {
  const value = String(key || "").trim();
  if (!value) return "";
  return value.length <= 4 ? "••••" : `••••${value.slice(-4)}`;
}

function cleanSlot(raw: unknown): ModelSlot | null {
  if (!raw || typeof raw !== "object") return null;
  const row = raw as Record<string, unknown>;
  const model = String(row.model || "").trim().slice(0, 120);
  if (!model) return null;
  let url = "";
  try { url = normaliseProviderUrl(row.url); } catch { url = ""; }
  const provider = presetForUrl(url)?.id === "gemini" ? "gemini"
    : String(row.provider || presetForUrl(url)?.id || "custom").slice(0, 40);
  const preset = presetById(provider);
  if (!url && preset?.url) url = preset.url;
  return {
    provider,
    model,
    label: String(row.label || model).trim().slice(0, 120) || model,
    url,
    key: String(row.key || "").trim(),
    effort: ["low", "medium", "high"].includes(String(row.effort || "")) ? String(row.effort) : "",
    user_agent: String(row.user_agent || preset?.userAgent || "").trim().slice(0, 200),
  };
}

function cleanScope(raw: unknown): ModelScopeConfig {
  const row = raw && typeof raw === "object" ? raw as Record<string, unknown> : {};
  return { primary: cleanSlot(row.primary), fallback: cleanSlot(row.fallback) };
}

/**
 * Read a saved config in either shape: the versatile nested shape, or the
 * legacy flat {model,label,url,key,effort} row saved before it existed.
 */
export function parseSchoolModelConfig(raw: Record<string, unknown> | null): SchoolModelConfig | null {
  if (!raw || typeof raw !== "object") return null;
  if (raw.staff || raw.proprietor) {
    const staff = cleanScope(raw.staff);
    const proprietor = raw.proprietor ? cleanScope(raw.proprietor) : null;
    if (!staff.primary && !proprietor?.primary) return null;
    return {
      staff,
      proprietor: proprietor?.primary ? proprietor : null,
      updated_at: typeof raw.updated_at === "string" ? raw.updated_at : undefined,
      updated_by: typeof raw.updated_by === "string" ? raw.updated_by : undefined,
      ...(raw.budget && typeof raw.budget === "object" ? { budget: raw.budget } : {}),
    };
  }
  const primary = cleanSlot(raw);
  if (!primary) return null;
  return {
    staff: { primary, fallback: null },
    proprietor: null,
    updated_at: typeof raw.updated_at === "string" ? raw.updated_at : undefined,
    updated_by: typeof raw.updated_by === "string" ? raw.updated_by : undefined,
  };
}

function slotSettings(slot: ModelSlot | null): ModelSettings | null {
  if (!slot || !slot.model || !slot.key || !slot.url) return null;
  return {
    key: slot.key,
    url: slot.url,
    model: slot.model,
    label: slot.label || slot.model,
    effort: slot.effort || undefined,
    provider: slot.provider,
    userAgent: slot.user_agent || undefined,
  };
}

/**
 * The model chain for one assistant: proprietor override when set, else the
 * staff/school default. Primary carries its fallback for failover.
 */
export function resolveModelChain(
  config: SchoolModelConfig | null,
  scope: ModelScope,
): ModelSettings | null {
  if (!config) return null;
  const chosen = scope === "proprietor" && config.proprietor?.primary
    ? config.proprietor
    : config.staff;
  const primary = slotSettings(chosen.primary)
    // An override saved without a key must not break the proprietor
    // assistant: fall back to the staff chain until a key is added.
    || (chosen !== config.staff ? slotSettings(config.staff.primary) : null);
  if (!primary) return null;
  primary.fallback = slotSettings(chosen.fallback)
    || (chosen !== config.staff ? slotSettings(config.staff.fallback) : null);
  return primary;
}

// Apply the deployment secret only at dispatch, never to the stored settings.
export function portalChain(config: SchoolModelConfig | null, scope: ModelScope, secret?: string): ModelSettings | null {
  const saved = resolveModelChain(config, scope);
  const key = secret?.trim();
  // An explicit admin save takes precedence over the deployment default.
  if (!key || (saved?.url === presetById("gemini")?.url && saved?.model === presetById("gemini")?.defaultModel)) return saved;
  const google = presetById("gemini")!;
  const backup = (scope === "proprietor" ? slotSettings(config?.proprietor?.fallback ?? null) : null)
    ?? slotSettings(config?.staff.fallback ?? null) ?? saved;
  return {
    provider: google.id, url: google.url, model: google.defaultModel,
    label: "Gemini 3.5 Flash-Lite", key,
    fallback: backup?.url === google.url && backup.model === google.defaultModel ? null : backup,
  };
}

function publicSlot(slot: ModelSlot | null) {
  if (!slot) return null;
  return {
    provider: slot.provider,
    model: slot.model,
    label: slot.label,
    url: slot.url,
    effort: slot.effort,
    user_agent: slot.user_agent,
    has_key: Boolean(slot.key),
    key_masked: maskedKey(slot.key),
  };
}

/** Browser-safe view: every key replaced by a masked hint. */
export function publicModelConfig(config: SchoolModelConfig | null) {
  if (!config) return null;
  return {
    staff: { primary: publicSlot(config.staff.primary), fallback: publicSlot(config.staff.fallback) },
    proprietor: config.proprietor
      ? { primary: publicSlot(config.proprietor.primary), fallback: publicSlot(config.proprietor.fallback) }
      : null,
    updated_at: config.updated_at || null,
    updated_by: config.updated_by || null,
  };
}

/**
 * Merge a panel submission into the saved config. A blank key keeps the
 * saved key for that exact slot (write-only keys are never sent back to the
 * browser, so blank must mean "unchanged"); `clear_key: true` removes it,
 * and a null slot removes that slot.
 */
export function mergeModelConfig(
  existing: SchoolModelConfig | null,
  body: Record<string, unknown>,
): SchoolModelConfig {
  const mergeSlot = (raw: unknown, before: ModelSlot | null): ModelSlot | null => {
    if (raw === null) return null;
    if (!raw || typeof raw !== "object") return before;
    const row = raw as Record<string, unknown>;
    if (!String(row.model || "").trim()) return null;
    const slot = cleanSlot(row);
    if (!slot) return null;
    const supplied = String(row.key || row.provider_key || "").trim();
    if (supplied.length > 500) throw new Error("ASSISTANT_PROVIDER_KEY_INVALID");
    slot.key = row.clear_key === true ? "" : supplied || (before?.url === slot.url ? before.key : "");
    return slot;
  };
  const mergeScope = (raw: unknown, before: ModelScopeConfig): ModelScopeConfig => {
    if (!raw || typeof raw !== "object") return before;
    const row = raw as Record<string, unknown>;
    return {
      primary: "primary" in row ? mergeSlot(row.primary, before.primary) : before.primary,
      fallback: "fallback" in row ? mergeSlot(row.fallback, before.fallback) : before.fallback,
    };
  };
  const staff = mergeScope(body.staff, existing?.staff || { primary: null, fallback: null });
  // A primary-only switch must not discard the school's existing backup service.
  if (staff.primary?.provider === "gemini" && !staff.fallback && existing?.staff.primary?.provider === "xingchiapi"
    && !Object.hasOwn(body.staff || {}, "fallback")) staff.fallback = existing.staff.primary;
  let proprietor: ModelScopeConfig | null = existing?.proprietor || null;
  if ("proprietor" in body) {
    proprietor = body.proprietor === null
      ? null
      : mergeScope(body.proprietor, existing?.proprietor || { primary: null, fallback: null });
    if (proprietor && !proprietor.primary) proprietor = null;
  }
  // A model-panel save must never wipe the term budget state.
  return { staff, proprietor, ...(existing?.budget ? { budget: existing.budget } : {}) };
}

/* ------------------------------------------------------------------ */
/* Provider turn parsing (chat JSON + Responses SSE)                   */
/* ------------------------------------------------------------------ */

export type ProviderToolCall = { id: string; name: string; args: string; extra?: Record<string, unknown> };
export type ProviderTurn = { text: string; calls: ProviderToolCall[]; usage: unknown };
export type ProviderFailure = { ok: false; status: number; code: string; detail: string; retryEffort?: boolean; retryResponses?: boolean };

export function serviceMessage(code: string): string {
  switch (code) {
    case "ASSISTANT_MODEL_KEY_REJECTED": return "The answering service rejected the school connection. Please tell management to check the assistant connection.";
    case "ASSISTANT_MODEL_REQUEST_REJECTED": return "The answering service could not accept that request. Please try again.";
    case "ASSISTANT_MODEL_QUOTA": return "The answering service needs more credit. Changing staff allowances will not add credit.";
    case "ASSISTANT_MODEL_TIMEOUT": return "The reply took too long. Please try again.";
    case "ASSISTANT_MODEL_RATE_LIMITED":
    case "ASSISTANT_MODEL_BUSY": return "The answering service is busy. Please try again shortly.";
    case "ASSISTANT_MODEL_NOT_FOUND":
    case "ASSISTANT_MODEL_UNAVAILABLE": return "The selected model is unavailable. Ask the administrator to check the service settings.";
    case "ASSISTANT_MODEL_GATEWAY_NOT_CONFIGURED": return "The school has not connected this service yet.";
    default: return "The service could not answer. Try a shorter question or remove the attachment.";
  }
}

export function providerFailure(status: number, detail: string): ProviderFailure {
  const channelMissing = /no available channel|no channel for model|model not available|not available for/i.test(detail);
  const outOfCredit = status === 402 || (status !== 429 && /balance|credit|pre-consume|insufficient (funds?|balance)|billing|payment required/i.test(detail))
    || ([401, 402, 403].includes(status) && /quota|credit|balance/i.test(detail));
  const badKey = [400,401,403].includes(status) && /api[_ ]?key|invalid key|unauthori[sz]ed|authentication|permission denied|forbidden/i.test(detail);
  const requestRejected = [400,403,422].includes(status) && /content|policy|safety|blocked|prohibited|refus|moderation/i.test(detail);
  const code = outOfCredit
    ? "ASSISTANT_MODEL_QUOTA"
    : channelMissing
      ? "ASSISTANT_MODEL_UNAVAILABLE"
      : requestRejected
        ? "ASSISTANT_MODEL_REQUEST_REJECTED"
        : status === 401 || badKey
          ? "ASSISTANT_MODEL_KEY_REJECTED"
          : status === 403
            ? "ASSISTANT_MODEL_REQUEST_REJECTED"
        : status === 404
          ? "ASSISTANT_MODEL_NOT_FOUND"
          : status === 429
            ? "ASSISTANT_MODEL_RATE_LIMITED"
            : status === 503
              ? "ASSISTANT_MODEL_BUSY"
              : "ASSISTANT_MODEL_REQUEST_FAILED";
  return { ok: false, status, code, detail: serviceMessage(code),
    ...(/effort|reasoning|unknown|unexpected|unsupported/i.test(detail) ? { retryEffort: true } : {}),
    ...(/responses/i.test(detail) ? { retryResponses: true } : {}),
  };
}

/** Fail over only on transient provider trouble, never on a bad key/model. */
export function isFailoverFailure(failure: ProviderFailure): boolean {
  if (failure.code === "ASSISTANT_MODEL_QUOTA") return false;
  if (failure.code === "ASSISTANT_MODEL_KEY_REJECTED") return true;
  return failure.status === 429
    || failure.status >= 500
    || failure.code === "ASSISTANT_MODEL_TIMEOUT"
    || failure.code === "ASSISTANT_MODEL_UNREACHABLE"
    || failure.code === "ASSISTANT_MODEL_RATE_LIMITED"
    || failure.code === "ASSISTANT_MODEL_BUSY";
}

export function readChatTurn(payload: Record<string, unknown>): ProviderTurn {
  const choices = Array.isArray(payload.choices) ? payload.choices : [];
  const message = choices[0] && typeof choices[0] === "object"
    ? (choices[0] as Record<string, unknown>).message as Record<string, unknown> | undefined
    : undefined;
  const calls = Array.isArray(message?.tool_calls) ? message.tool_calls : [];
  return {
    text: typeof message?.content === "string" ? message.content : "",
    calls: calls.map((call) => {
      const item = call as Record<string, unknown>;
      const fn = (item.function || {}) as Record<string, unknown>;
      const extra = item.extra_content && typeof item.extra_content === "object"
        ? item.extra_content as Record<string, unknown> : undefined;
      return {
        id: String(item.id || ""),
        name: String(fn.name || ""),
        args: String(fn.arguments || "{}"),
        ...(extra ? { extra } : {}),
      };
    }),
    usage: payload.usage || null,
  };
}

// Chat streams carry indexed, interleaved function arguments. Do not dispatch
// partial tool calls if a connection ends before the turn is complete.
function parseChatStream(raw: string): { turn: ProviderTurn } | { failure: ProviderFailure } {
  const calls = new Map<number, ProviderToolCall>();
  let text = "", complete = false, usage: unknown = null;
  const invalid = { failure: providerFailure(502, "The answer was interrupted. Please try again.") };
  for (const line of raw.split(/\r?\n/)) {
    if (!line.startsWith("data:")) continue;
    const data = line.slice(5).trim();
    if (data === "[DONE]") { complete = true; break; }
    if (!data) continue;
    try {
      const event = JSON.parse(data);
      if (event.error) return { failure: providerFailure(Number(event.error.code) || 502, String(event.error.message || "")) };
      if (event.usage) usage = event.usage;
      const choice = event.choices?.[0];
      if (!choice) continue;
      if (choice.finish_reason === "length" || choice.finish_reason === "content_filter") return invalid;
      if (choice.finish_reason) complete = true;
      const delta = choice.delta || choice.message || {};
      if (typeof delta.content === "string") text += delta.content;
      for (const [position, item] of (delta.tool_calls || []).entries()) {
        const index = item.index ?? position;
        const call = calls.get(index) || { id: "", name: "", args: "" };
        if (item.id) call.id = item.id;
        call.name += item.function?.name || "";
        call.args += item.function?.arguments || "";
        // Gemini requires the original thought signature on the next turn.
        if (item.extra_content) call.extra = { ...call.extra, ...item.extra_content };
        calls.set(index, call);
      }
    } catch { return invalid; }
  }
  if (!complete || (!text && !calls.size)) return invalid;
  const ordered = [...calls].sort(([a], [b]) => a - b).map(([, call]) => call);
  for (const call of ordered) {
    if (!call.id || !call.name) return invalid;
    call.args ||= "{}";
    try { JSON.parse(call.args); } catch { return invalid; }
  }
  return { turn: { text, calls: ordered, usage } };
}

export function readResponsesPayload(payload: Record<string, unknown>): ProviderTurn {
  const output = Array.isArray(payload.output) ? payload.output as Record<string, unknown>[] : [];
  let text = "";
  const calls: ProviderToolCall[] = [];
  for (const item of output) {
    if (item.type === "message" && Array.isArray(item.content)) {
      for (const part of item.content as Record<string, unknown>[]) {
        if (part.type === "output_text" && typeof part.text === "string") text += part.text;
      }
    }
    if (item.type === "function_call") {
      calls.push({
        id: String(item.call_id || item.id || ""),
        name: String(item.name || ""),
        args: String(item.arguments || "{}"),
      });
    }
  }
  if (!text && typeof payload.output_text === "string") text = payload.output_text;
  return { text, calls, usage: payload.usage || null };
}

/**
 * Parse a Responses SSE stream into one turn. Handles text deltas,
 * function-call argument deltas, completed output items, the final
 * response.completed payload (authoritative when present), and
 * response.failed / error events. A plain JSON body is also accepted, for
 * providers that ignore stream:true.
 */
export function parseResponsesSse(raw: string): { turn: ProviderTurn } | { failure: ProviderFailure } {
  const trimmed = raw.trim();
  if (trimmed.startsWith("{")) {
    try {
      const payload = JSON.parse(trimmed) as Record<string, unknown>;
      const error = payload.error && typeof payload.error === "object"
        ? payload.error as Record<string, unknown> : null;
      if (error) return { failure: providerFailure(502, String(error.message || "Provider error")) };
      return { turn: readResponsesPayload(payload) };
    } catch { /* fall through to SSE parsing */ }
  }

  let text = "";
  let usage: unknown = null;
  let failure: ProviderFailure | null = null;
  const callsByIndex = new Map<number, ProviderToolCall>();
  const callsById = new Map<string, ProviderToolCall>();
  let completed: ProviderTurn | null = null;

  const upsertCall = (index: number, patch: Partial<ProviderToolCall>) => {
    const existing = callsByIndex.get(index) || { id: "", name: "", args: "" };
    const next = { ...existing, ...patch };
    if (patch.args !== undefined && existing.args && patch.args.startsWith(existing.args)) {
      next.args = patch.args;
    }
    callsByIndex.set(index, next);
    if (next.id) callsById.set(next.id, next);
    return next;
  };

  for (const block of raw.split(/\r?\n\r?\n/)) {
    const dataLines = block.split(/\r?\n/)
      .filter((line) => line.startsWith("data:"))
      .map((line) => line.slice(5).trim());
    if (!dataLines.length) continue;
    const data = dataLines.join("\n");
    if (data === "[DONE]") continue;
    let event: Record<string, unknown>;
    try { event = JSON.parse(data) as Record<string, unknown>; } catch { continue; }
    const type = String(event.type || "");
    const index = Number(event.output_index ?? callsByIndex.size);

    if (type === "response.output_text.delta" && typeof event.delta === "string") {
      text += event.delta;
    } else if (type === "response.output_text.done" && typeof event.text === "string" && !text) {
      text = event.text;
    } else if (type === "response.output_item.added" || type === "response.output_item.done") {
      const item = (event.item || {}) as Record<string, unknown>;
      if (item.type === "function_call") {
        upsertCall(index, {
          id: String(item.call_id || item.id || ""),
          name: String(item.name || ""),
          args: String(item.arguments || ""),
        });
      } else if (item.type === "message" && type === "response.output_item.done" && !text) {
        const turn = readResponsesPayload({ output: [item] });
        if (turn.text) text = turn.text;
      }
    } else if (type === "response.function_call_arguments.delta" && typeof event.delta === "string") {
      const existing = callsByIndex.get(index) || { id: String(event.item_id || ""), name: "", args: "" };
      upsertCall(index, { args: existing.args + event.delta });
    } else if (type === "response.function_call_arguments.done" && typeof event.arguments === "string") {
      upsertCall(index, { args: event.arguments });
    } else if (type === "response.completed" || type === "response.incomplete") {
      const response = (event.response || {}) as Record<string, unknown>;
      completed = readResponsesPayload(response);
      usage = response.usage || usage;
    } else if (type === "response.failed" || type === "error") {
      const response = (event.response || {}) as Record<string, unknown>;
      const error = (response.error || event.error || {}) as Record<string, unknown>;
      const message = String(error.message || event.message || "The provider failed the response.");
      const status = /rate|limit|429/i.test(message) ? 429 : 502;
      failure = providerFailure(status, message);
    }
  }

  if (completed && (completed.text || completed.calls.length)) {
    return { turn: { ...completed, usage: completed.usage || usage } };
  }
  const calls = [...callsByIndex.entries()]
    .sort((a, b) => a[0] - b[0])
    .map(([, call]) => ({ ...call, args: call.args || "{}" }))
    .filter((call) => call.name);
  if (text || calls.length) return { turn: { text, calls, usage } };
  if (failure) return { failure };
  return {
    failure: {
      ok: false, status: 502, code: "ASSISTANT_MODEL_INVALID_RESPONSE",
      detail: "The provider returned no message.",
    },
  };
}

export function usageTokens(usage: unknown): { input: number; output: number; total: number } {
  const row = usage && typeof usage === "object" ? usage as Record<string, unknown> : {};
  const input = Number(row.input_tokens ?? row.prompt_tokens ?? 0) || 0;
  const output = Number(row.output_tokens ?? row.completion_tokens ?? 0) || 0;
  const total = Number(row.total_tokens ?? 0) || input + output;
  return { input, output, total };
}

export type DetailedUsageTokens = {
  input: number; cache_hit: number; cache_miss: number;
  output: number; total: number; estimated: boolean;
};

/**
 * Actual tokens from a provider response, including prompt-cache hits
 * where the provider reports them (OpenAI-style cached_tokens details,
 * DeepSeek prompt_cache_hit/miss_tokens, Anthropic cache reads).
 * Cache hits are a subset of input tokens.
 */
export function detailedUsageTokens(usage: unknown): DetailedUsageTokens {
  const row = usage && typeof usage === "object" ? usage as Record<string, unknown> : {};
  const details = (row.input_tokens_details || row.prompt_tokens_details || {}) as Record<string, unknown>;
  const base = usageTokens(usage);
  let cacheHit = Number(
    details.cached_tokens ?? row.prompt_cache_hit_tokens
    ?? row.cache_read_input_tokens ?? row.cached_tokens ?? 0,
  ) || 0;
  const explicitMiss = Number(row.prompt_cache_miss_tokens ?? NaN);
  let input = base.input;
  if (Number.isFinite(explicitMiss) && explicitMiss >= 0 && cacheHit > 0 && input <= cacheHit) {
    input = explicitMiss + cacheHit;
  }
  cacheHit = Math.max(0, Math.min(cacheHit, input));
  return {
    input,
    cache_hit: cacheHit,
    cache_miss: Math.max(0, input - cacheHit),
    output: base.output,
    total: base.total || input + base.output,
    estimated: row.estimated === true,
  };
}

/* ------------------------------------------------------------------ */
/* Provider call with failover                                         */
/* ------------------------------------------------------------------ */

export type ProviderAttempt = {
  settings: ModelSettings;
  ok: boolean;
  status: number;
  code: string;
  ms: number;
  fallback: boolean;
  usage: unknown;
};

export type AskResult =
  | { turn: ProviderTurn; settings: ModelSettings; attempts: ProviderAttempt[] }
  | { failure: ProviderFailure; attempts: ProviderAttempt[] };

type FetchLike = (url: string, init: Record<string, unknown>) => Promise<{
  ok: boolean;
  status: number;
  text: () => Promise<string>;
  headers?: { get: (name: string) => string | null };
}>;

/**
 * Call one model slot. Responses endpoints always stream (stream:true) and
 * the SSE body is folded back into a single turn with its tool calls.
 * `makeBody` receives the style so each assistant keeps its own tool set.
 */
export async function askModelSlot(
  settings: ModelSettings,
  makeBody: (style: ModelStyle, settings: ModelSettings) => Record<string, unknown>,
  budgetMs = 60000,
  fetchFn: FetchLike = fetch as unknown as FetchLike,
): Promise<{ turn: ProviderTurn } | { failure: ProviderFailure }> {
  const style = styleOfUrl(settings.url);
  const preset = presetById(settings.provider) || presetForUrl(settings.url);
  const userAgent = settings.userAgent || preset?.userAgent || "opencode/1.18.0";
  const body: Record<string, unknown> = { ...makeBody(style, settings), model: settings.model };
  if (style === "responses") {
    body.stream = true;
    if (body.store === undefined) body.store = false;
  }
  if (presetForUrl(settings.url)?.id === "gemini" && style === "chat") {
    body.stream ??= true;
    if (body.stream) body.stream_options ??= { include_usage: true };
    delete body.reasoning_effort;
  }
  let text: string;
  let response: Awaited<ReturnType<FetchLike>>;
  try {
    response = await fetchFn(settings.url, {
      method: "POST",
      headers: {
        Authorization: `Bearer ${settings.key}`,
        "Content-Type": "application/json",
        Accept: body.stream ? "text/event-stream" : "application/json",
        "User-Agent": userAgent,
      },
      body: JSON.stringify(body),
      cache: "no-store",
      signal: AbortSignal.timeout(Math.max(6000, budgetMs)),
    });
    text = await response.text();
  } catch (caught) {
    const timedOut = caught instanceof Error
      && (caught.name === "TimeoutError" || caught.name === "AbortError");
    return {
      failure: {
        ok: false,
        status: timedOut ? 504 : 502,
        code: timedOut ? "ASSISTANT_MODEL_TIMEOUT" : "ASSISTANT_MODEL_UNREACHABLE",
        detail: timedOut
          ? "The provider did not answer in time."
          : "The provider could not be reached from the school server.",
      },
    };
  }
  if (!response.ok) {
    let detail = text;
    try {
      const payload = JSON.parse(text) as Record<string, unknown>;
      const record = Array.isArray(payload) ? payload[0] as Record<string, unknown> : payload;
      const provider = record?.error && typeof record.error === "object"
        ? record.error as Record<string, unknown> : null;
      detail = String(provider?.message || record?.message || text);
    } catch { /* keep raw text */ }
    return { failure: providerFailure(response.status, detail.replaceAll(settings.key, "[redacted]").trim() || `Provider replied ${response.status}`) };
  }
  if (style === "responses") return parseResponsesSse(text);
  if (/^data:/m.test(text)) return parseChatStream(text);
  let payload: Record<string, unknown> | null = null;
  try { payload = JSON.parse(text) as Record<string, unknown>; } catch { payload = null; }
  if (!payload) {
    return {
      failure: {
        ok: false, status: 502, code: "ASSISTANT_MODEL_INVALID_RESPONSE",
        detail: "The provider returned no message.",
      },
    };
  }
  if (payload.error) {
    const error = payload.error as Record<string, unknown>;
    return { failure: providerFailure(Number(error.code) || 502, String(error.message || "")) };
  }
  const turn = readChatTurn(payload);
  if (!turn.text && !turn.calls.length) {
    return {
      failure: {
        ok: false, status: 502, code: "ASSISTANT_MODEL_INVALID_RESPONSE",
        detail: "The provider returned no message.",
      },
    };
  }
  return { turn };
}

/**
 * Primary first; on 429/5xx/timeout/unreachable the fallback answers the
 * same turn. Every attempt is reported so the caller can meter and audit
 * both assistants in one shape.
 */
export async function askWithFailover(
  settings: ModelSettings,
  makeBody: (style: ModelStyle, settings: ModelSettings) => Record<string, unknown>,
  budgetMs = 60000,
  fetchFn: FetchLike = fetch as unknown as FetchLike,
): Promise<AskResult> {
  const attempts: ProviderAttempt[] = [];
  const chain = [settings, ...(settings.fallback ? [settings.fallback] : [])];
  let lastFailure: ProviderFailure | null = null;
  for (let index = 0; index < chain.length; index += 1) {
    const slot = chain[index];
    const started = Date.now();
    // Keep some budget for the fallback when the primary hangs.
    const slotBudget = index === 0 && chain.length > 1
      ? Math.max(8000, Math.floor(budgetMs * 0.65))
      : Math.max(6000, budgetMs - attempts.reduce((sum, attempt) => sum + attempt.ms, 0));
    const result = await askModelSlot(slot, makeBody, slotBudget, fetchFn);
    const ms = Date.now() - started;
    if ("turn" in result) {
      // A provider that returns no usage must not meter as silently free:
      // estimate output tokens from the reply length and flag it.
      const usage = result.turn.usage || {
        output_tokens: Math.max(1, Math.ceil((result.turn.text || "").length / 4)),
        estimated: true,
      };
      attempts.push({
        settings: slot, ok: true, status: 200, code: "OK", ms,
        fallback: index > 0, usage,
      });
      return { turn: result.turn, settings: slot, attempts };
    }
    lastFailure = result.failure;
    attempts.push({
      settings: slot, ok: false, status: result.failure.status,
      code: result.failure.code, ms, fallback: index > 0, usage: null,
    });
    if (!isFailoverFailure(result.failure)) break;
  }
  return {
    failure: lastFailure || {
      ok: false, status: 502, code: "ASSISTANT_MODEL_REQUEST_FAILED",
      detail: "The model could not answer.",
    },
    attempts,
  };
}
