/**
 * Term token budget for both assistants — model-agnostic.
 *
 * Management enters the amount actually purchased for the term (one
 * purchase or several top-up purchases; any amount). The purse is split
 * by role weight after a management-held reserve, and each account's
 * naira share is converted to a specific token allowance at the current
 * reference model's blended price (input cache-miss / cache-hit / output
 * mix) and the configured FX rate. Enforcement is on estimated naira
 * cost, so changing provider or model never resets or inflates anyone's
 * allowance: a cheaper model simply buys more tokens inside the same
 * share. Every provider attempt (primary and fallback, staff and
 * proprietor assistants) is priced from the editable pricing table;
 * an unknown model is priced at the fallback rate, never silently free.
 *
 * This module is pure state maths. Persistence lives in engine.ts
 * (budget RPCs when the migration is applied, otherwise the existing
 * encrypted model-config storage), and every mutation is audited there
 * and in the state audit log below.
 */

export type BudgetKind = "teacher" | "bursar" | "management";
export type CapPolicy = "stop" | "cheap";

export type PricingRow = {
  provider: string;
  model: string;
  /** Price per 1M input tokens that miss the prompt cache. */
  input_miss: number;
  /** Price per 1M input tokens served from the prompt cache. */
  input_hit: number;
  /** Price per 1M output tokens. */
  output: number;
  currency: "USD" | "NGN";
  /** Optional per-row FX override (NGN per USD); null uses the budget FX. */
  fx: number | null;
  effective_date: string;
  estimate: boolean;
  note: string;
};

export type BudgetConfig = {
  academic_session: string;
  term_label: string;
  fx_ngn_per_usd: number;
  reserve_percent: number;
  weights: Record<BudgetKind, number>;
  cap_policy: CapPolicy;
  cheap_provider: string;
  cheap_model: string;
  /** Reference model for purse -> token conversion; blank = current staff primary. */
  reference_provider: string;
  reference_model: string;
  /** Shown only until the first real purchase is entered. Editable, not fixed. */
  placeholder_purse_ngn: number;
  /** Total role weight assumed until management syncs the real roster. */
  assumed_total_weight: number;
  /** Weekly settlement keeps at least this % of an allowance available. */
  reclaim_floor_percent: number;
  /** Blended-price mix for token conversion (percentages). */
  mix: { input_miss: number; input_hit: number; output: number };
};

export type Purchase = {
  id: string;
  date: string;
  amount_ngn: number;
  note: string;
  by: string;
  at: string;
};

export type RosterEntry = {
  person_id: string;
  name: string;
  staff_number: string;
  designation: string;
  kind: BudgetKind;
  weight_override: number | null;
  source: string;
  updated_at: string;
};

export type UsageEntry = {
  person_id: string;
  name: string;
  input_tokens: number;
  cache_hit_tokens: number;
  output_tokens: number;
  total_tokens: number;
  cost_ngn: number;
  calls: number;
  last_at: string;
  by_model: Record<string, { calls: number; total_tokens: number; cost_ngn: number }>;
};

export type BudgetAudit = {
  at: string;
  by: string;
  action: string;
  detail: Record<string, unknown>;
};

export type TermBudget = {
  purchases: Purchase[];
  roster: Record<string, RosterEntry>;
  usage: Record<string, UsageEntry>;
  /** Per-account allowance adjustment in NGN (top-ups, reallocations, reclaim). */
  adjustments: Record<string, number>;
  pool: { reclaimed_ngn: number; reserve_allocated_ngn: number };
  /** True once management has synced the full account list. */
  roster_synced: boolean;
  settlements: Record<string, { at: string; by: string; reclaimed_ngn: number; accounts: number }>;
};

export type BudgetState = {
  version: 1;
  revision: number;
  config: BudgetConfig;
  pricing: PricingRow[];
  terms: Record<string, TermBudget>;
  audit: BudgetAudit[];
};

export const DEFAULT_BUDGET_CONFIG: BudgetConfig = {
  academic_session: "2026/2027",
  term_label: "2nd Term",
  fx_ngn_per_usd: 1500,
  reserve_percent: 15,
  weights: { teacher: 1, bursar: 1.5, management: 2 },
  cap_policy: "stop",
  cheap_provider: "",
  cheap_model: "",
  reference_provider: "",
  reference_model: "",
  placeholder_purse_ngn: 20000,
  assumed_total_weight: 29,
  reclaim_floor_percent: 25,
  mix: { input_miss: 70, input_hit: 10, output: 20 },
};

const SEED_DATE = "2026-12-22";

/**
 * Seed pricing. DeepSeek rows are the published off-peak rates given by
 * management; the free-relay rows (Fosta / Xingchiapi / OpenMinds) are
 * clearly-labelled estimates so relay use still carries a cost estimate
 * against the purse. All rows are management-editable.
 */
const geminiLite: PricingRow = {
  provider: "gemini", model: "gemini-3.5-flash-lite", input_miss: 0.30, input_hit: 0.03,
  output: 2.50, currency: "USD", fx: null, effective_date: "2026-12-23", estimate: false,
  note: "Gemini 3.5 Flash Lite",
};

export const SEED_PRICING: PricingRow[] = [
  geminiLite,
  { provider: "deepseek", model: "deepseek-v4.1-flash", input_miss: 0.15, input_hit: 0.003, output: 0.6, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: false, note: "DeepSeek V4.1 Flash off-peak" },
  { provider: "deepseek", model: "deepseek-v4-pro", input_miss: 0.66, input_hit: 0.022, output: 1.98, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: false, note: "DeepSeek V4 Pro off-peak" },
  { provider: "deepseek", model: "deepseek-chat", input_miss: 0.15, input_hit: 0.003, output: 0.6, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Priced as V4.1 Flash until edited" },
  { provider: "deepseek", model: "deepseek-reasoner", input_miss: 0.66, input_hit: 0.022, output: 1.98, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Priced as V4 Pro until edited" },
  { provider: "yeta", model: "deepseek-v4.1-flash", input_miss: 0.15, input_hit: 0.003, output: 0.6, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate based on DeepSeek Flash prices" },
  { provider: "vaaya", model: "deepseek/deepseek-v4-flash:free", input_miss: 0.15, input_hit: 0.003, output: 0.6, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate based on DeepSeek Flash prices" },
  { provider: "fosta", model: "gpt-6.2-sol", input_miss: 0.5, input_hit: 0.05, output: 3, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimated cost. Enter the actual price when known." },
  { provider: "xingchiapi", model: "gpt-6.1-sol", input_miss: 0.5, input_hit: 0.05, output: 3, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimated cost. Enter the actual price when known." },
  { provider: "openminds", model: "gpt-6.1-sol", input_miss: 0.5, input_hit: 0.05, output: 3, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimated cost. Enter the actual price when known." },
  { provider: "openai", model: "gpt-5", input_miss: 1.25, input_hit: 0.125, output: 10, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate until edited" },
  { provider: "openai", model: "gpt-5-mini", input_miss: 0.25, input_hit: 0.025, output: 2, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate until edited" },
  { provider: "gemini", model: "gemini-2.5-pro", input_miss: 1.25, input_hit: 0.31, output: 10, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate until edited" },
  { provider: "gemini", model: "gemini-2.5-flash", input_miss: 0.3, input_hit: 0.075, output: 2.5, currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true, note: "Estimate until edited" },
];

/** Unknown provider/model: priced here, never zero. */
export const FALLBACK_PRICING: PricingRow = {
  provider: "*", model: "*", input_miss: 0.5, input_hit: 0.05, output: 3,
  currency: "USD", fx: null, effective_date: SEED_DATE, estimate: true,
  note: "Fallback rate for a model with no pricing row",
};

export function termKeyOf(config: BudgetConfig): string {
  return `${config.academic_session}:${config.term_label}`;
}

function num(value: unknown, fallback: number, min = -Infinity, max = Infinity): number {
  const parsed = Number(value);
  return Number.isFinite(parsed) ? Math.max(min, Math.min(max, parsed)) : fallback;
}

function str(value: unknown, max = 160): string {
  return typeof value === "string" ? value.trim().slice(0, max) : "";
}

const oldPriceNotes = new Map<string, string>([
  ["Relay estimate at DeepSeek Flash rate", "Estimate based on DeepSeek Flash prices"],
  ["Free relay, estimated at DeepSeek Flash rate", "Estimate based on DeepSeek Flash prices"],
  ["Free relay estimate — edit to the real replacement cost", "Estimated cost. Enter the actual price when known."],
]);

export function cleanPricingRow(raw: unknown): PricingRow | null {
  if (!raw || typeof raw !== "object") return null;
  const row = raw as Record<string, unknown>;
  const provider = str(row.provider, 60).toLowerCase();
  const model = str(row.model, 120);
  if (!provider || !model) return null;
  return {
    provider,
    model,
    input_miss: num(row.input_miss, 0, 0, 100000),
    input_hit: num(row.input_hit, 0, 0, 100000),
    output: num(row.output, 0, 0, 100000),
    currency: row.currency === "NGN" ? "NGN" : "USD",
    fx: row.fx === null || row.fx === undefined || row.fx === "" ? null : num(row.fx, 0, 0, 1000000) || null,
    effective_date: /^\d{4}-\d{2}-\d{2}$/.test(str(row.effective_date, 10)) ? str(row.effective_date, 10) : SEED_DATE,
    estimate: row.estimate === true,
    note: oldPriceNotes.get(String(row.note)) ?? str(row.note, 200),
  };
}

export function cleanBudgetConfig(raw: unknown): BudgetConfig {
  const row = raw && typeof raw === "object" ? raw as Record<string, unknown> : {};
  const weights = row.weights && typeof row.weights === "object" ? row.weights as Record<string, unknown> : {};
  const mix = row.mix && typeof row.mix === "object" ? row.mix as Record<string, unknown> : {};
  const d = DEFAULT_BUDGET_CONFIG;
  return {
    academic_session: str(row.academic_session, 40) || d.academic_session,
    term_label: str(row.term_label, 40) || d.term_label,
    fx_ngn_per_usd: num(row.fx_ngn_per_usd, d.fx_ngn_per_usd, 1, 1000000),
    reserve_percent: num(row.reserve_percent, d.reserve_percent, 0, 90),
    weights: {
      teacher: num(weights.teacher, d.weights.teacher, 0.1, 20),
      bursar: num(weights.bursar, d.weights.bursar, 0.1, 20),
      management: num(weights.management, d.weights.management, 0.1, 20),
    },
    cap_policy: row.cap_policy === "cheap" ? "cheap" : "stop",
    cheap_provider: str(row.cheap_provider, 60).toLowerCase(),
    cheap_model: str(row.cheap_model, 120),
    reference_provider: str(row.reference_provider, 60).toLowerCase(),
    reference_model: str(row.reference_model, 120),
    placeholder_purse_ngn: num(row.placeholder_purse_ngn, d.placeholder_purse_ngn, 0, 100000000),
    assumed_total_weight: num(row.assumed_total_weight, d.assumed_total_weight, 1, 10000),
    reclaim_floor_percent: num(row.reclaim_floor_percent, d.reclaim_floor_percent, 0, 100),
    mix: {
      input_miss: num(mix.input_miss, d.mix.input_miss, 0, 100),
      input_hit: num(mix.input_hit, d.mix.input_hit, 0, 100),
      output: num(mix.output, d.mix.output, 0, 100),
    },
  };
}

function emptyTerm(): TermBudget {
  return {
    purchases: [], roster: {}, usage: {}, adjustments: {},
    pool: { reclaimed_ngn: 0, reserve_allocated_ngn: 0 }, settlements: {}, roster_synced: false,
  };
}

export function defaultBudgetState(): BudgetState {
  const config = { ...DEFAULT_BUDGET_CONFIG };
  return {
    version: 1, revision: 0, config,
    pricing: SEED_PRICING.map((row) => ({ ...row })),
    terms: { [termKeyOf(config)]: emptyTerm() },
    audit: [],
  };
}

export function cleanBudgetState(raw: unknown): BudgetState {
  const fallback = defaultBudgetState();
  if (!raw || typeof raw !== "object") return fallback;
  const row = raw as Record<string, unknown>;
  const config = cleanBudgetConfig(row.config);
  const pricing = Array.isArray(row.pricing)
    ? row.pricing.map(cleanPricingRow).filter((item): item is PricingRow => Boolean(item)).slice(0, 200)
    : [];
  // Existing budgets store their own price list. Keep any school-edited rate.
  if (pricing.length && pricing.length < 200 && !pricing.some(item =>
    item.provider === geminiLite.provider && modelKey(item.model) === geminiLite.model)) {
    pricing.push({ ...geminiLite });
  }
  const terms: Record<string, TermBudget> = {};
  const rawTerms = row.terms && typeof row.terms === "object" ? row.terms as Record<string, unknown> : {};
  for (const [key, value] of Object.entries(rawTerms).slice(0, 24)) {
    if (!value || typeof value !== "object") continue;
    const term = value as Record<string, unknown>;
    const clean = emptyTerm();
    clean.purchases = (Array.isArray(term.purchases) ? term.purchases : []).slice(0, 500).map((item) => {
      const p = item as Record<string, unknown>;
      return {
        id: str(p.id, 80) || `purchase-${Math.random().toString(36).slice(2, 10)}`,
        date: /^\d{4}-\d{2}-\d{2}$/.test(str(p.date, 10)) ? str(p.date, 10) : SEED_DATE,
        amount_ngn: num(p.amount_ngn, 0, 0, 100000000),
        note: str(p.note, 200), by: str(p.by, 120), at: str(p.at, 40),
      };
    }).filter((p) => p.amount_ngn > 0);
    const roster = term.roster && typeof term.roster === "object" ? term.roster as Record<string, unknown> : {};
    for (const [id, value2] of Object.entries(roster).slice(0, 500)) {
      if (!value2 || typeof value2 !== "object") continue;
      const r = value2 as Record<string, unknown>;
      clean.roster[id] = {
        person_id: id, name: str(r.name, 120) || "Staff member",
        staff_number: str(r.staff_number, 40), designation: str(r.designation, 120),
        kind: r.kind === "bursar" || r.kind === "management" ? r.kind : "teacher",
        weight_override: r.weight_override === null || r.weight_override === undefined
          ? null : num(r.weight_override, 0, 0.1, 20) || null,
        source: str(r.source, 60), updated_at: str(r.updated_at, 40),
      };
    }
    const usage = term.usage && typeof term.usage === "object" ? term.usage as Record<string, unknown> : {};
    for (const [id, value2] of Object.entries(usage).slice(0, 500)) {
      if (!value2 || typeof value2 !== "object") continue;
      const u = value2 as Record<string, unknown>;
      const byModel: UsageEntry["by_model"] = {};
      const rawBy = u.by_model && typeof u.by_model === "object" ? u.by_model as Record<string, unknown> : {};
      for (const [modelKey, modelValue] of Object.entries(rawBy).slice(0, 100)) {
        const m = modelValue as Record<string, unknown>;
        byModel[modelKey] = {
          calls: num(m?.calls, 0, 0), total_tokens: num(m?.total_tokens, 0, 0),
          cost_ngn: num(m?.cost_ngn, 0, 0),
        };
      }
      clean.usage[id] = {
        person_id: id, name: str(u.name, 120),
        input_tokens: num(u.input_tokens, 0, 0), cache_hit_tokens: num(u.cache_hit_tokens, 0, 0),
        output_tokens: num(u.output_tokens, 0, 0), total_tokens: num(u.total_tokens, 0, 0),
        cost_ngn: num(u.cost_ngn, 0, 0), calls: num(u.calls, 0, 0),
        last_at: str(u.last_at, 40), by_model: byModel,
      };
    }
    const adjustments = term.adjustments && typeof term.adjustments === "object"
      ? term.adjustments as Record<string, unknown> : {};
    for (const [id, value2] of Object.entries(adjustments).slice(0, 500)) {
      clean.adjustments[id] = num(value2, 0, -100000000, 100000000);
    }
    const pool = term.pool && typeof term.pool === "object" ? term.pool as Record<string, unknown> : {};
    clean.pool = {
      reclaimed_ngn: num(pool.reclaimed_ngn, 0, 0),
      reserve_allocated_ngn: num(pool.reserve_allocated_ngn, 0, 0),
    };
    const settlements = term.settlements && typeof term.settlements === "object"
      ? term.settlements as Record<string, unknown> : {};
    for (const [week, value2] of Object.entries(settlements).slice(0, 200)) {
      const s = value2 as Record<string, unknown>;
      clean.settlements[week] = {
        at: str(s?.at, 40), by: str(s?.by, 120),
        reclaimed_ngn: num(s?.reclaimed_ngn, 0, 0), accounts: num(s?.accounts, 0, 0),
      };
    }
    clean.roster_synced = term.roster_synced === true;
    terms[key.slice(0, 100)] = clean;
  }
  const key = termKeyOf(config);
  if (!terms[key]) terms[key] = emptyTerm();
  return {
    version: 1,
    revision: Math.max(0, Math.floor(num(row.revision, 0, 0))),
    config,
    pricing: pricing.length ? pricing : fallback.pricing,
    terms,
    audit: (Array.isArray(row.audit) ? row.audit : []).slice(-300).map((item) => {
      const a = item as Record<string, unknown>;
      return {
        at: str(a?.at, 40), by: str(a?.by, 120), action: str(a?.action, 80),
        detail: a?.detail && typeof a.detail === "object" ? a.detail as Record<string, unknown> : {},
      };
    }),
  };
}

export function currentTerm(state: BudgetState): TermBudget {
  const key = termKeyOf(state.config);
  if (!state.terms[key]) state.terms[key] = emptyTerm();
  return state.terms[key];
}

export function auditBudget(state: BudgetState, by: string, action: string, detail: Record<string, unknown>) {
  state.audit.push({ at: new Date().toISOString(), by: by.slice(0, 120), action, detail });
  if (state.audit.length > 300) state.audit = state.audit.slice(-300);
}

/* ---------------- pricing ---------------- */

function modelKey(value: string): string {
  return value.trim().toLowerCase();
}

/**
 * Exact provider+model first, then the same model under any provider,
 * then a provider-wide row (model "*"), then the fallback rate.
 * A management row with model "*" for a provider prices every model
 * from that provider until a specific row is added.
 */
export function pricingFor(state: BudgetState, provider: string, model: string): PricingRow {
  const p = modelKey(provider || "custom");
  const m = modelKey(model || "");
  const rows = state.pricing;
  return rows.find((row) => row.provider === p && modelKey(row.model) === m)
    || (p === geminiLite.provider && m === geminiLite.model ? geminiLite : null)
    || rows.find((row) => modelKey(row.model) === m && m !== "")
    || rows.find((row) => row.provider === p && row.model === "*")
    || rows.find((row) => row.provider === "*" && row.model === "*")
    || FALLBACK_PRICING;
}

export type TokenCounts = {
  input: number;
  cache_hit: number;
  output: number;
  total: number;
  estimated?: boolean;
};

/** Estimated NGN cost of one provider attempt at its pricing row. */
export function costForUsage(
  state: BudgetState, provider: string, model: string, tokens: TokenCounts,
): { cost_ngn: number; pricing: PricingRow; fallback_pricing: boolean } {
  const pricing = pricingFor(state, provider, model);
  const fx = pricing.currency === "NGN" ? 1 : (pricing.fx || state.config.fx_ngn_per_usd);
  const hit = Math.max(0, Math.min(tokens.cache_hit || 0, tokens.input || 0));
  const miss = Math.max(0, (tokens.input || 0) - hit);
  const cost = ((miss * pricing.input_miss) + (hit * pricing.input_hit)
    + (Math.max(0, tokens.output || 0) * pricing.output)) / 1_000_000 * fx;
  return { cost_ngn: Math.round(cost * 10000) / 10000, pricing, fallback_pricing: pricing === FALLBACK_PRICING };
}

/** Blended NGN price of 1M tokens at the configured mix — purse conversion. */
export function blendedNgnPerMillion(state: BudgetState, pricing: PricingRow): number {
  const { mix } = state.config;
  const total = Math.max(1, mix.input_miss + mix.input_hit + mix.output);
  const fx = pricing.currency === "NGN" ? 1 : (pricing.fx || state.config.fx_ngn_per_usd);
  const perMillion = ((mix.input_miss * pricing.input_miss)
    + (mix.input_hit * pricing.input_hit) + (mix.output * pricing.output)) / total;
  return Math.max(0.0001, perMillion * fx);
}

export function ngnToTokens(state: BudgetState, pricing: PricingRow, amountNgn: number): number {
  return Math.floor(Math.max(0, amountNgn) / blendedNgnPerMillion(state, pricing) * 1_000_000);
}

/* ---------------- allowance maths ---------------- */

export type AccountBudget = {
  person_id: string;
  name: string;
  staff_number: string;
  designation: string;
  kind: BudgetKind;
  weight: number;
  base_ngn: number;
  adjustment_ngn: number;
  allowance_ngn: number;
  used_ngn: number;
  remaining_ngn: number;
  percent_used: number;
  tokens_used: number;
  input_tokens: number;
  cache_hit_tokens: number;
  output_tokens: number;
  calls: number;
  token_allowance: number;
  token_remaining: number;
  warning_80: boolean;
  exhausted: boolean;
};

export type BudgetSummary = {
  term_key: string;
  academic_session: string;
  term_label: string;
  purse_ngn: number;
  purse_is_placeholder: boolean;
  purchases: Purchase[];
  reserve_percent: number;
  reserve_ngn: number;
  distributable_ngn: number;
  total_weight: number;
  roster_synced: boolean;
  account_count: number;
  pool_remaining_ngn: number;
  reclaimed_ngn: number;
  reserve_allocated_ngn: number;
  used_ngn: number;
  reference: { provider: string; model: string; estimate: boolean; blended_ngn_per_million: number };
  token_capacity: number;
  accounts: AccountBudget[];
  warnings_80: AccountBudget[];
};

const round2 = (value: number) => Math.round(value * 100) / 100;

export function weightOf(state: BudgetState, entry: RosterEntry): number {
  return entry.weight_override || state.config.weights[entry.kind] || 1;
}

/**
 * Split the purse. `purseOverride` previews a purchase before it is
 * confirmed. Already-used cost is protected: an allowance never drops
 * below what the account has used, and never below zero, however the
 * purse or roster changes.
 */
export function budgetSummary(
  state: BudgetState,
  reference: { provider: string; model: string },
  purseOverride?: number,
): BudgetSummary {
  const term = currentTerm(state);
  const purchased = term.purchases.reduce((sum, item) => sum + item.amount_ngn, 0);
  const placeholder = purchased <= 0;
  const purse = purseOverride !== undefined
    ? Math.max(0, purseOverride)
    : placeholder ? state.config.placeholder_purse_ngn : purchased;
  const reserve = purse * state.config.reserve_percent / 100;
  const distributable = Math.max(0, purse - reserve);
  const roster = Object.values(term.roster);
  const rosterWeight = roster.reduce((sum, entry) => sum + weightOf(state, entry), 0);
  const totalWeight = term.roster_synced && roster.length
    ? rosterWeight
    : Math.max(rosterWeight, state.config.assumed_total_weight);
  const pricing = pricingFor(state, reference.provider, reference.model);
  const blended = blendedNgnPerMillion(state, pricing);

  const accounts: AccountBudget[] = roster.map((entry) => {
    const weight = weightOf(state, entry);
    const base = totalWeight > 0 ? distributable * weight / totalWeight : 0;
    const adjustment = term.adjustments[entry.person_id] || 0;
    const usage = term.usage[entry.person_id];
    const used = usage?.cost_ngn || 0;
    const allowance = Math.max(used, base + adjustment, 0);
    const remaining = Math.max(0, allowance - used);
    const percent = allowance > 0 ? Math.min(999, used / allowance * 100) : (used > 0 ? 100 : 0);
    const tokenAllowance = ngnToTokens(state, pricing, allowance);
    const tokensUsed = usage?.total_tokens || 0;
    return {
      person_id: entry.person_id, name: entry.name, staff_number: entry.staff_number,
      designation: entry.designation, kind: entry.kind, weight,
      base_ngn: round2(base), adjustment_ngn: round2(adjustment),
      allowance_ngn: round2(allowance), used_ngn: round2(used),
      remaining_ngn: round2(remaining), percent_used: Math.round(percent * 10) / 10,
      tokens_used: tokensUsed, input_tokens: usage?.input_tokens || 0,
      cache_hit_tokens: usage?.cache_hit_tokens || 0, output_tokens: usage?.output_tokens || 0,
      calls: usage?.calls || 0,
      token_allowance: tokenAllowance,
      token_remaining: Math.max(0, tokenAllowance - tokensUsed),
      warning_80: percent >= 80 && percent < 100,
      exhausted: allowance <= 0 || used >= allowance - 0.005,
    };
  }).sort((a, b) => b.percent_used - a.percent_used || a.name.localeCompare(b.name));

  return {
    term_key: termKeyOf(state.config),
    academic_session: state.config.academic_session,
    term_label: state.config.term_label,
    purse_ngn: round2(purse),
    purse_is_placeholder: placeholder && purseOverride === undefined,
    purchases: term.purchases,
    reserve_percent: state.config.reserve_percent,
    reserve_ngn: round2(reserve),
    distributable_ngn: round2(distributable),
    total_weight: Math.round(totalWeight * 100) / 100,
    roster_synced: term.roster_synced,
    account_count: roster.length,
    pool_remaining_ngn: round2(reserve + term.pool.reclaimed_ngn - term.pool.reserve_allocated_ngn),
    reclaimed_ngn: round2(term.pool.reclaimed_ngn),
    reserve_allocated_ngn: round2(term.pool.reserve_allocated_ngn),
    used_ngn: round2(accounts.reduce((sum, row) => sum + row.used_ngn, 0)),
    reference: {
      provider: pricing.provider, model: pricing.model, estimate: pricing.estimate,
      blended_ngn_per_million: round2(blended),
    },
    token_capacity: ngnToTokens(state, pricing, purse),
    accounts,
    warnings_80: accounts.filter((row) => row.warning_80 || row.exhausted),
  };
}

/** One account's view, adding a virtual roster row if not synced yet. */
export function accountBudget(
  state: BudgetState,
  person: { person_id: string; name: string; staff_number?: string; designation?: string; kind: BudgetKind },
  reference: { provider: string; model: string },
): AccountBudget {
  const term = currentTerm(state);
  const existing = findRosterEntry(state, person);
  if (!existing) {
    term.roster[person.person_id] = {
      person_id: person.person_id, name: person.name || "Staff member",
      staff_number: person.staff_number || "", designation: person.designation || "",
      kind: person.kind, weight_override: null, source: "self", updated_at: new Date().toISOString(),
    };
  }
  const summary = budgetSummary(state, reference);
  const row = summary.accounts.find((item) => item.person_id === (existing?.person_id || person.person_id));
  if (row) return row;
  // Roster was empty and the virtual row is the only one: total weight is
  // the assumed school weight, not this account alone.
  const weight = state.config.weights[person.kind] || 1;
  const base = summary.distributable_ngn * weight / Math.max(weight, state.config.assumed_total_weight);
  const pricing = pricingFor(state, reference.provider, reference.model);
  const tokenAllowance = ngnToTokens(state, pricing, base);
  return {
    person_id: person.person_id, name: person.name, staff_number: person.staff_number || "",
    designation: person.designation || "", kind: person.kind, weight,
    base_ngn: round2(base), adjustment_ngn: 0, allowance_ngn: round2(base),
    used_ngn: 0, remaining_ngn: round2(base), percent_used: 0,
    tokens_used: 0, input_tokens: 0, cache_hit_tokens: 0, output_tokens: 0, calls: 0,
    token_allowance: tokenAllowance, token_remaining: tokenAllowance,
    warning_80: false, exhausted: base <= 0,
  };
}

export function findRosterEntry(
  state: BudgetState,
  person: { person_id: string; name?: string; staff_number?: string },
): RosterEntry | null {
  const term = currentTerm(state);
  if (term.roster[person.person_id]) return term.roster[person.person_id];
  const staffNumber = (person.staff_number || "").trim().toLowerCase();
  if (staffNumber) {
    const byNumber = Object.values(term.roster)
      .find((entry) => entry.staff_number.trim().toLowerCase() === staffNumber);
    if (byNumber) return byNumber;
  }
  const name = (person.name || "").trim().toLowerCase().replace(/\s+/g, " ");
  if (name) {
    const byName = Object.values(term.roster)
      .filter((entry) => entry.name.trim().toLowerCase().replace(/\s+/g, " ") === name);
    if (byName.length === 1) return byName[0];
  }
  return null;
}

/** Infer a budget kind from a designation when only the roster list is known. */
export function kindFromDesignation(designation: string): BudgetKind {
  const text = designation.toLowerCase();
  if (/proprietor|vice principal|principal|head teacher|management|director/.test(text)) return "management";
  if (/bursar|accountant|finance|accounts officer/.test(text)) return "bursar";
  return "teacher";
}

/* ---------------- mutations (caller persists + audits) ---------------- */

export function syncRoster(
  state: BudgetState,
  accounts: Array<{ person_id: string; name: string; staff_number?: string; designation?: string; kind?: BudgetKind }>,
  fullRoster = false,
) {
  const term = currentTerm(state);
  if (fullRoster && accounts.length) term.roster_synced = true;
  const now = new Date().toISOString();
  for (const account of accounts) {
    if (!account.person_id) continue;
    const before = term.roster[account.person_id];
    term.roster[account.person_id] = {
      person_id: account.person_id,
      name: account.name || before?.name || "Staff member",
      staff_number: account.staff_number || before?.staff_number || "",
      designation: account.designation || before?.designation || "",
      // An exact kind learned from the account's own session, or a manual
      // management setting, beats designation inference.
      kind: account.kind || (before && before.source !== "roster" ? before.kind : kindFromDesignation(account.designation || before?.designation || "")),
      weight_override: before?.weight_override ?? null,
      source: account.kind ? "session" : (before?.source === "manual" ? "manual" : "roster"),
      updated_at: now,
    };
  }
}

export function chargeBudget(
  state: BudgetState,
  person: { person_id: string; name: string; staff_number?: string; designation?: string; kind: BudgetKind },
  attempts: Array<{ provider: string; model: string; tokens: TokenCounts }>,
): { cost_ngn: number; tokens: number } {
  const term = currentTerm(state);
  const entry = findRosterEntry(state, person);
  const personId = entry?.person_id || person.person_id;
  if (!entry) syncRoster(state, [{ ...person, kind: person.kind }]);
  const usage: UsageEntry = term.usage[personId] || {
    person_id: personId, name: person.name, input_tokens: 0, cache_hit_tokens: 0,
    output_tokens: 0, total_tokens: 0, cost_ngn: 0, calls: 0, last_at: "", by_model: {},
  };
  let cost = 0;
  let tokens = 0;
  for (const attempt of attempts) {
    const priced = costForUsage(state, attempt.provider, attempt.model, attempt.tokens);
    cost += priced.cost_ngn;
    tokens += attempt.tokens.total || 0;
    usage.input_tokens += attempt.tokens.input || 0;
    usage.cache_hit_tokens += attempt.tokens.cache_hit || 0;
    usage.output_tokens += attempt.tokens.output || 0;
    usage.total_tokens += attempt.tokens.total || 0;
    usage.cost_ngn = Math.round((usage.cost_ngn + priced.cost_ngn) * 10000) / 10000;
    usage.calls += 1;
    const key = `${attempt.provider}/${attempt.model}`;
    const byModel = usage.by_model[key] || { calls: 0, total_tokens: 0, cost_ngn: 0 };
    byModel.calls += 1;
    byModel.total_tokens += attempt.tokens.total || 0;
    byModel.cost_ngn = Math.round((byModel.cost_ngn + priced.cost_ngn) * 10000) / 10000;
    usage.by_model[key] = byModel;
  }
  usage.name = person.name || usage.name;
  usage.last_at = new Date().toISOString();
  term.usage[personId] = usage;
  return { cost_ngn: round2(cost), tokens };
}

export function addPurchase(
  state: BudgetState,
  input: { amount_ngn: number; date: string; note: string; by: string },
): Purchase {
  const term = currentTerm(state);
  const purchase: Purchase = {
    id: `purchase-${Date.now().toString(36)}-${Math.random().toString(36).slice(2, 8)}`,
    date: /^\d{4}-\d{2}-\d{2}$/.test(input.date) ? input.date : new Date().toISOString().slice(0, 10),
    amount_ngn: round2(Math.max(0, input.amount_ngn)),
    note: input.note.slice(0, 200), by: input.by.slice(0, 120),
    at: new Date().toISOString(),
  };
  term.purchases.push(purchase);
  return purchase;
}

export function topUpFromReserve(
  state: BudgetState, reference: { provider: string; model: string },
  personId: string, amountNgn: number,
): { ok: true; pool_remaining_ngn: number } | { ok: false; code: string } {
  const summary = budgetSummary(state, reference);
  const amount = round2(amountNgn);
  if (!(amount > 0)) return { ok: false, code: "BUDGET_AMOUNT_INVALID" };
  if (!summary.accounts.some((row) => row.person_id === personId)) return { ok: false, code: "BUDGET_ACCOUNT_NOT_FOUND" };
  if (amount > summary.pool_remaining_ngn) return { ok: false, code: "BUDGET_POOL_INSUFFICIENT" };
  const term = currentTerm(state);
  term.adjustments[personId] = round2((term.adjustments[personId] || 0) + amount);
  term.pool.reserve_allocated_ngn = round2(term.pool.reserve_allocated_ngn + amount);
  return { ok: true, pool_remaining_ngn: round2(summary.pool_remaining_ngn - amount) };
}

/** Move allowance between accounts; the source never drops below its used cost. */
export function reallocate(
  state: BudgetState, reference: { provider: string; model: string },
  fromId: string, toId: string, amountNgn: number,
): { ok: true } | { ok: false; code: string } {
  const amount = round2(amountNgn);
  if (!(amount > 0) || fromId === toId) return { ok: false, code: "BUDGET_AMOUNT_INVALID" };
  const summary = budgetSummary(state, reference);
  const from = summary.accounts.find((row) => row.person_id === fromId);
  const to = summary.accounts.find((row) => row.person_id === toId);
  if (!from || !to) return { ok: false, code: "BUDGET_ACCOUNT_NOT_FOUND" };
  if (amount > from.remaining_ngn) return { ok: false, code: "BUDGET_REALLOCATE_EXCEEDS_REMAINING" };
  const term = currentTerm(state);
  term.adjustments[fromId] = round2((term.adjustments[fromId] || 0) - amount);
  term.adjustments[toId] = round2((term.adjustments[toId] || 0) + amount);
  return { ok: true };
}

/** ISO week key (Africa/Lagos date supplied by caller as YYYY-MM-DD). */
export function weekKeyOf(date: Date): string {
  const lagos = new Date(date.toLocaleString("en-US", { timeZone: "Africa/Lagos" }));
  const day = new Date(Date.UTC(lagos.getFullYear(), lagos.getMonth(), lagos.getDate()));
  const weekday = day.getUTCDay() || 7;
  day.setUTCDate(day.getUTCDate() + 4 - weekday);
  const yearStart = new Date(Date.UTC(day.getUTCFullYear(), 0, 1));
  const week = Math.ceil(((day.getTime() - yearStart.getTime()) / 86400000 + 1) / 7);
  return `${day.getUTCFullYear()}-W${String(week).padStart(2, "0")}`;
}

export type SettlementPreview = {
  week_key: string;
  already_settled: boolean;
  floor_percent: number;
  total_reclaim_ngn: number;
  rows: Array<{ person_id: string; name: string; allowance_ngn: number; used_ngn: number; reclaim_ngn: number; new_allowance_ngn: number }>;
};

/**
 * Weekly settlement: unused allowance above the floor returns to the
 * common pool. Idempotent per ISO week — running it twice in one week
 * reclaims nothing the second time. Displayed allowances only move at
 * settlement, never daily.
 */
export function settlementPreview(
  state: BudgetState, reference: { provider: string; model: string }, weekKey: string,
): SettlementPreview {
  const term = currentTerm(state);
  const summary = budgetSummary(state, reference);
  const floorPercent = state.config.reclaim_floor_percent;
  const rows = summary.accounts.map((row) => {
    const keepRemaining = row.allowance_ngn * floorPercent / 100;
    const reclaim = round2(Math.max(0, row.remaining_ngn - keepRemaining));
    return {
      person_id: row.person_id, name: row.name,
      allowance_ngn: row.allowance_ngn, used_ngn: row.used_ngn,
      reclaim_ngn: reclaim, new_allowance_ngn: round2(row.allowance_ngn - reclaim),
    };
  }).filter((row) => row.reclaim_ngn > 0);
  return {
    week_key: weekKey,
    already_settled: Boolean(term.settlements[weekKey]),
    floor_percent: floorPercent,
    total_reclaim_ngn: round2(rows.reduce((sum, row) => sum + row.reclaim_ngn, 0)),
    rows,
  };
}

export function runSettlement(
  state: BudgetState, reference: { provider: string; model: string },
  weekKey: string, by: string,
): SettlementPreview & { applied: boolean } {
  const preview = settlementPreview(state, reference, weekKey);
  if (preview.already_settled) return { ...preview, applied: false };
  const term = currentTerm(state);
  for (const row of preview.rows) {
    term.adjustments[row.person_id] = round2((term.adjustments[row.person_id] || 0) - row.reclaim_ngn);
  }
  term.pool.reclaimed_ngn = round2(term.pool.reclaimed_ngn + preview.total_reclaim_ngn);
  term.settlements[weekKey] = {
    at: new Date().toISOString(), by: by.slice(0, 120),
    reclaimed_ngn: preview.total_reclaim_ngn, accounts: preview.rows.length,
  };
  return { ...preview, applied: true };
}

export type CapDecision =
  | { action: "allow"; warning_80: boolean }
  | { action: "cheap"; warning_80: true }
  | { action: "stop"; warning_80: true };

export function capDecision(state: BudgetState, account: AccountBudget, exempt: boolean): CapDecision {
  if (exempt || !account.exhausted) {
    return { action: "allow", warning_80: account.percent_used >= 80 };
  }
  return state.config.cap_policy === "cheap"
    ? { action: "cheap", warning_80: true }
    : { action: "stop", warning_80: true };
}

export const BUDGET_EXHAUSTED_MESSAGE =
  "You have used your assistant allowance for this term, so I cannot answer with the model right now. "
  + "Please ask management to top up your allowance from the reserve or add a new purchase.";

export const BUDGET_WARNING_MESSAGE =
  "You have used over 80% of your assistant allowance for this term.";
