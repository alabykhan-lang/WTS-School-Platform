"use client";

import { useEffect, useState } from "react";

/**
 * Term token budget panel (management) + own-account budget bar.
 *
 * Management enters the amount actually purchased — any amount, one
 * purchase or several — previews the per-account token allocation, then
 * confirms. Allowances are role-weighted shares of the purse after the
 * reserve, converted to tokens at the current reference model's blended
 * price, so the same share works whichever model answers.
 */

export type AccountBudget = {
  person_id: string;
  name: string;
  staff_number?: string;
  designation?: string;
  kind: string;
  weight: number;
  allowance_ngn: number;
  used_ngn: number;
  remaining_ngn: number;
  percent_used: number;
  tokens_used: number;
  token_allowance: number;
  token_remaining: number;
  warning_80: boolean;
  exhausted: boolean;
};

type PricingRow = {
  provider: string; model: string; input_miss: number; input_hit: number;
  output: number; currency: string; fx: number | null;
  effective_date: string; estimate: boolean; note: string;
};

type BudgetConfig = {
  academic_session: string; term_label: string; fx_ngn_per_usd: number;
  reserve_percent: number;
  weights: { teacher: number; bursar: number; management: number };
  cap_policy: string; cheap_provider: string; cheap_model: string;
  reference_provider: string; reference_model: string;
  placeholder_purse_ngn: number; assumed_total_weight: number;
  reclaim_floor_percent: number;
  mix: { input_miss: number; input_hit: number; output: number };
};

type Summary = {
  purse_ngn: number; purse_is_placeholder: boolean;
  purchases: Array<{ id: string; date: string; amount_ngn: number; note: string; by: string }>;
  reserve_percent: number; reserve_ngn: number; distributable_ngn: number;
  total_weight: number; roster_synced: boolean; account_count: number;
  pool_remaining_ngn: number; used_ngn: number; token_capacity: number;
  term_label: string; academic_session: string;
  reference: { provider: string; model: string; estimate: boolean; blended_ngn_per_million: number };
  accounts: AccountBudget[];
  warnings_80: AccountBudget[];
};

const ngn = (value: number) => `₦${Number(value || 0).toLocaleString("en-NG", { maximumFractionDigits: 2 })}`;
const tokens = (value: number) => Number(value || 0).toLocaleString("en-NG");

async function post(body: Record<string, unknown>) {
  const response = await fetch("/api/staff-assistant", {
    method: "POST",
    credentials: "same-origin",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  return response.json().catch(() => ({ ok: false, code: "ASSISTANT_REQUEST_FAILED" }));
}

/** Simple own-account bar: tokens, naira and percent, no jargon. */
export function BudgetBar({ budget, purseIsPlaceholder }: {
  budget?: AccountBudget | null;
  purseIsPlaceholder?: boolean | null;
}) {
  if (!budget) return null;
  const percent = Math.min(100, Math.max(0, budget.percent_used));
  return (
    <div aria-label="Your term assistant allowance" style={{ margin: "10px 0" }}>
      <p style={{ margin: "0 0 4px" }}>
        <strong>
          You have {tokens(budget.token_allowance)} tokens this term, {budget.percent_used}% used.
        </strong>{" "}
        {tokens(budget.tokens_used)} tokens used · {ngn(budget.used_ngn)} of {ngn(budget.allowance_ngn)} ·{" "}
        {ngn(budget.remaining_ngn)} left.
        {purseIsPlaceholder ? " Management has not entered this term's purchase yet, so this is a placeholder estimate." : ""}
      </p>
      <div
        role="progressbar" aria-valuenow={Math.round(percent)} aria-valuemin={0} aria-valuemax={100}
        aria-label={`${budget.percent_used}% of term allowance used`}
        style={{ height: 10, borderRadius: 999, background: "rgba(127,127,127,0.25)", overflow: "hidden" }}
      >
        <div style={{
          width: `${percent}%`, height: "100%", borderRadius: 999,
          background: budget.exhausted ? "#c0392b" : budget.warning_80 ? "#d4820a" : "#1e7d4f",
        }} />
      </div>
      {budget.exhausted
        ? <p role="alert" style={{ margin: "4px 0 0" }}>Your term allowance is finished. Ask management for a top-up.</p>
        : budget.warning_80
          ? <p role="alert" style={{ margin: "4px 0 0" }}>You have used over 80% of your term allowance.</p>
          : null}
    </div>
  );
}

function AccountTable({ accounts, onKind }: {
  accounts: AccountBudget[];
  onKind?: (personId: string, kind: string) => void;
}) {
  return (
    <div style={{ overflowX: "auto" }}>
      <table>
        <thead>
          <tr>
            <th>Account</th><th>Role</th><th>Weight</th><th>Token allowance</th>
            <th>Tokens used</th><th>Allowance</th><th>Used</th><th>Left</th><th>% used</th>
          </tr>
        </thead>
        <tbody>
          {accounts.map((row) => (
            <tr key={row.person_id} style={row.exhausted ? { color: "#c0392b" } : row.warning_80 ? { color: "#b96a00" } : undefined}>
              <td>{row.name}{row.staff_number ? ` · ${row.staff_number}` : ""}</td>
              <td>
                {onKind ? (
                  <select aria-label={`Role for ${row.name}`} value={row.kind}
                    onChange={(event) => onKind(row.person_id, event.target.value)}>
                    <option value="teacher">Teacher</option>
                    <option value="bursar">Bursar</option>
                    <option value="management">Management</option>
                  </select>
                ) : row.kind}
              </td>
              <td>{row.weight}</td>
              <td>{tokens(row.token_allowance)}</td>
              <td>{tokens(row.tokens_used)}</td>
              <td>{ngn(row.allowance_ngn)}</td>
              <td>{ngn(row.used_ngn)}</td>
              <td>{ngn(row.remaining_ngn)}</td>
              <td>
                {row.percent_used}%
                <div style={{ height: 6, width: 70, borderRadius: 999, background: "rgba(127,127,127,0.25)", overflow: "hidden" }}>
                  <div style={{
                    width: `${Math.min(100, row.percent_used)}%`, height: "100%",
                    background: row.exhausted ? "#c0392b" : row.warning_80 ? "#d4820a" : "#1e7d4f",
                  }} />
                </div>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

export function BudgetPanel() {
  const [summary, setSummary] = useState<Summary | null>(null);
  const [config, setConfig] = useState<BudgetConfig | null>(null);
  const [pricing, setPricing] = useState<PricingRow[]>([]);
  const [audit, setAudit] = useState<Array<{ at: string; by: string; action: string; detail: Record<string, unknown> }>>([]);
  const [storage, setStorage] = useState("");
  const [note, setNote] = useState("");
  const [busy, setBusy] = useState("");
  const [purchase, setPurchase] = useState({ amount: "", date: new Date().toISOString().slice(0, 10), note: "" });
  const [preview, setPreview] = useState<{ amount: number; summary: Summary } | null>(null);
  const [topup, setTopup] = useState({ person_id: "", amount: "", reason: "" });
  const [move, setMove] = useState({ from: "", to: "", amount: "", reason: "" });
  const [settlement, setSettlement] = useState<Record<string, unknown> | null>(null);

  function apply(value: Record<string, unknown>) {
    if (value.summary) setSummary(value.summary as Summary);
    if (value.config) setConfig(value.config as BudgetConfig);
    if (Array.isArray(value.pricing)) setPricing(value.pricing as PricingRow[]);
    if (Array.isArray(value.audit)) setAudit(value.audit as typeof audit);
    if (typeof value.storage === "string") setStorage(value.storage);
  }

  async function load() {
    const value = await post({ action: "budget_summary" });
    if (value?.ok) apply(value);
    else setNote(`Budget could not be loaded (${value?.code || "unknown error"}).`);
  }

  useEffect(() => { void load(); }, []);

  async function act(kind: string, body: Record<string, unknown>, success: string) {
    setBusy(kind); setNote("");
    try {
      const value = await post(body);
      if (value?.ok) {
        apply(value);
        setNote(success);
        if (kind === "purchase") { setPreview(null); setPurchase({ ...purchase, amount: "", note: "" }); }
        await load();
        return value;
      }
      setNote(value?.message || `That did not save (${value?.code || "unknown error"}). Nothing was changed.`);
      return value;
    } catch {
      setNote("That could not reach the school server. Nothing was changed.");
      return null;
    } finally {
      setBusy("");
    }
  }

  if (!summary || !config) return <p>{note || "Loading term budget…"}</p>;

  const previewAmount = Number(purchase.amount || 0);
  const previewReady = preview && preview.amount === previewAmount && previewAmount > 0;
  const byKind = (rows: AccountBudget[], kind: string) => rows.find((row) => row.kind === kind);

  return (
    <section aria-label="Term token budget">
      <h2>Term token budget</h2>
      <p>
        {summary.academic_session} · {summary.term_label}. Enter the amount actually purchased —
        any amount, and later purchases add to the same term purse. Each account gets a specific
        token allowance from its role-weighted share after the reserve, at the current reference
        model ({summary.reference.provider}/{summary.reference.model}
        {summary.reference.estimate ? ", estimate price" : ""},{" "}
        {ngn(summary.reference.blended_ngn_per_million)} per 1M tokens blended).
        Changing the model does not change anyone&apos;s naira share.
      </p>
      {summary.purse_is_placeholder && (
        <p role="alert">
          No purchase entered yet: the purse below is the editable placeholder
          ({ngn(summary.purse_ngn)}), not money received. Enter the real purchase to replace it.
        </p>
      )}
      <p>
        <strong>Purse {ngn(summary.purse_ngn)}</strong> · token capacity about {tokens(summary.token_capacity)} ·{" "}
        reserve {summary.reserve_percent}% ({ngn(summary.reserve_ngn)}) ·{" "}
        pool left {ngn(summary.pool_remaining_ngn)} · used so far {ngn(summary.used_ngn)} ·{" "}
        {summary.account_count} accounts, total weight {summary.total_weight}
        {summary.roster_synced ? "" : " (roster not synced yet — assumed weight in use)"}
        {storage ? ` · storage: ${storage === "budget_rpc" ? "budget tables" : "existing config storage (migration pending)"}` : ""}
      </p>
      {summary.warnings_80.length > 0 && (
        <p role="alert">
          At or over 80%: {summary.warnings_80.map((row) => `${row.name} (${row.percent_used}%)`).join(", ")}.
        </p>
      )}
      {summary.purchases.length > 0 && (
        <ul>
          {summary.purchases.map((item) => (
            <li key={item.id}>{item.date} — {ngn(item.amount_ngn)}{item.note ? ` · ${item.note}` : ""} · entered by {item.by}</li>
          ))}
        </ul>
      )}

      <h3>Add a purchase / top-up purchase</h3>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit,minmax(160px,1fr))", gap: 10 }}>
        <label><span>Amount purchased (₦)</span>
          <input type="number" min={1} inputMode="numeric" placeholder="10000 or 15000 or any amount"
            value={purchase.amount} style={{ width: "100%" }}
            onChange={(event) => { setPurchase({ ...purchase, amount: event.target.value }); setPreview(null); }} />
        </label>
        <label><span>Date</span>
          <input type="date" value={purchase.date} style={{ width: "100%" }}
            onChange={(event) => setPurchase({ ...purchase, date: event.target.value })} />
        </label>
        <label><span>Note</span>
          <input value={purchase.note} placeholder="e.g. DeepSeek credit, January"
            style={{ width: "100%" }}
            onChange={(event) => setPurchase({ ...purchase, note: event.target.value })} />
        </label>
      </div>
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
        <button type="button" disabled={!previewAmount || busy === "preview"}
          onClick={async () => {
            setBusy("preview"); setNote("");
            const value = await post({ action: "budget_preview", amount_ngn: previewAmount });
            setBusy("");
            if (value?.ok) setPreview({ amount: previewAmount, summary: value.summary as Summary });
            else setNote(`Preview failed (${value?.code || "unknown error"}).`);
          }}>
          {busy === "preview" ? "Previewing…" : "Preview allocation"}
        </button>
        <button type="button" disabled={!previewReady || busy === "purchase"}
          onClick={() => void act("purchase", {
            action: "budget_purchase", amount_ngn: previewAmount,
            date: purchase.date, note: purchase.note,
          }, `Purchase of ${ngn(previewAmount)} added. Allowances recalculated; already-used amounts were protected.`)}>
          Confirm purchase
        </button>
        {!previewReady && previewAmount > 0 && <span style={{ alignSelf: "center", fontSize: 13 }}>Preview first, then confirm.</span>}
      </div>
      {previewReady && preview && (
        <div>
          <p>
            <strong>Preview:</strong> purse becomes {ngn(preview.summary.purse_ngn)} ·{" "}
            token capacity about {tokens(preview.summary.token_capacity)} ·{" "}
            reserve {ngn(preview.summary.reserve_ngn)} · pool {ngn(preview.summary.pool_remaining_ngn)}.
            {byKind(preview.summary.accounts, "teacher") && (
              <> Teacher: {tokens(byKind(preview.summary.accounts, "teacher")?.token_allowance || 0)} tokens
                ({ngn(byKind(preview.summary.accounts, "teacher")?.allowance_ngn || 0)}).</>
            )}
            {byKind(preview.summary.accounts, "bursar") && (
              <> Bursar: {tokens(byKind(preview.summary.accounts, "bursar")?.token_allowance || 0)} tokens
                ({ngn(byKind(preview.summary.accounts, "bursar")?.allowance_ngn || 0)}).</>
            )}
            {byKind(preview.summary.accounts, "management") && (
              <> Management: {tokens(byKind(preview.summary.accounts, "management")?.token_allowance || 0)} tokens
                ({ngn(byKind(preview.summary.accounts, "management")?.allowance_ngn || 0)}).</>
            )}
          </p>
          <AccountTable accounts={preview.summary.accounts} />
        </div>
      )}

      <h3 style={{ marginTop: 18 }}>Every account</h3>
      <AccountTable
        accounts={summary.accounts}
        onKind={(personId, kind) => void act("kind", {
          action: "budget_account_kind", person_id: personId, kind,
        }, "Role updated. Allowances recalculated.")}
      />

      <h3 style={{ marginTop: 18 }}>Top up from reserve / move allowance</h3>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit,minmax(160px,1fr))", gap: 10 }}>
        <label><span>Top up account</span>
          <select value={topup.person_id} style={{ width: "100%" }}
            onChange={(event) => setTopup({ ...topup, person_id: event.target.value })}>
            <option value="">Choose account</option>
            {summary.accounts.map((row) => <option key={row.person_id} value={row.person_id}>{row.name}</option>)}
          </select>
        </label>
        <label><span>Amount (₦, from pool {ngn(summary.pool_remaining_ngn)})</span>
          <input type="number" min={1} value={topup.amount} style={{ width: "100%" }}
            onChange={(event) => setTopup({ ...topup, amount: event.target.value })} />
        </label>
        <label><span>Reason (required)</span>
          <input value={topup.reason} style={{ width: "100%" }}
            onChange={(event) => setTopup({ ...topup, reason: event.target.value })} />
        </label>
      </div>
      <button type="button" style={{ marginTop: 8 }} disabled={busy === "topup"}
        onClick={() => void act("topup", {
          action: "budget_topup", person_id: topup.person_id,
          amount_ngn: Number(topup.amount || 0), reason: topup.reason,
        }, "Top-up saved from the reserve pool.")}>
        Top up from reserve
      </button>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit,minmax(160px,1fr))", gap: 10, marginTop: 12 }}>
        <label><span>Move from</span>
          <select value={move.from} style={{ width: "100%" }} onChange={(event) => setMove({ ...move, from: event.target.value })}>
            <option value="">Choose account</option>
            {summary.accounts.map((row) => <option key={row.person_id} value={row.person_id}>{row.name} ({ngn(row.remaining_ngn)} left)</option>)}
          </select>
        </label>
        <label><span>Move to</span>
          <select value={move.to} style={{ width: "100%" }} onChange={(event) => setMove({ ...move, to: event.target.value })}>
            <option value="">Choose account</option>
            {summary.accounts.map((row) => <option key={row.person_id} value={row.person_id}>{row.name}</option>)}
          </select>
        </label>
        <label><span>Amount (₦)</span>
          <input type="number" min={1} value={move.amount} style={{ width: "100%" }}
            onChange={(event) => setMove({ ...move, amount: event.target.value })} />
        </label>
        <label><span>Reason (required)</span>
          <input value={move.reason} style={{ width: "100%" }}
            onChange={(event) => setMove({ ...move, reason: event.target.value })} />
        </label>
      </div>
      <button type="button" style={{ marginTop: 8 }} disabled={busy === "move"}
        onClick={() => void act("move", {
          action: "budget_reallocate", from_person_id: move.from, person_id: move.to,
          amount_ngn: Number(move.amount || 0), reason: move.reason,
        }, "Allowance moved. Both accounts were audited.")}>
        Move allowance
      </button>

      <h3 style={{ marginTop: 18 }}>Weekly settlement</h3>
      <p style={{ fontSize: 13 }}>
        Unused allowance above the floor ({config.reclaim_floor_percent}% of each allowance kept
        available) returns to the common pool. Running it twice in one week does nothing the
        second time, and displayed allowances only move at settlement.
      </p>
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap" }}>
        <button type="button" disabled={busy === "settle-preview"}
          onClick={async () => {
            const value = await act("settle-preview", { action: "budget_settlement_preview" }, "Settlement preview below. Nothing moved yet.");
            if (value?.settlement) setSettlement(value.settlement as Record<string, unknown>);
          }}>
          Preview this week&apos;s settlement
        </button>
        <button type="button" disabled={busy === "settle-run"}
          onClick={async () => {
            const value = await act("settle-run", { action: "budget_settlement_run" }, "Weekly settlement done. Reclaimed allowance is in the pool.");
            if (value?.settlement) setSettlement(value.settlement as Record<string, unknown>);
          }}>
          Run weekly settlement
        </button>
      </div>
      {settlement && (
        <p>
          Week {String(settlement.week_key)}: {settlement.already_settled ? "already settled. " : ""}
          {ngn(Number(settlement.total_reclaim_ngn || 0))} from{" "}
          {Array.isArray(settlement.rows) ? settlement.rows.length : 0} account(s)
          {settlement.applied ? " returned to the pool." : " would return to the pool."}
        </p>
      )}

      <h3 style={{ marginTop: 18 }}>Budget settings</h3>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit,minmax(160px,1fr))", gap: 10 }}>
        <label><span>Session</span><input value={config.academic_session} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, academic_session: event.target.value })} /></label>
        <label><span>Term</span><input value={config.term_label} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, term_label: event.target.value })} /></label>
        <label><span>FX (₦ per $1)</span><input type="number" min={1} value={config.fx_ngn_per_usd} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, fx_ngn_per_usd: Number(event.target.value) })} /></label>
        <label><span>Reserve %</span><input type="number" min={0} max={90} value={config.reserve_percent} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, reserve_percent: Number(event.target.value) })} /></label>
        <label><span>Teacher weight</span><input type="number" step="0.1" min={0.1} value={config.weights.teacher} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, weights: { ...config.weights, teacher: Number(event.target.value) } })} /></label>
        <label><span>Bursar weight</span><input type="number" step="0.1" min={0.1} value={config.weights.bursar} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, weights: { ...config.weights, bursar: Number(event.target.value) } })} /></label>
        <label><span>Management weight</span><input type="number" step="0.1" min={0.1} value={config.weights.management} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, weights: { ...config.weights, management: Number(event.target.value) } })} /></label>
        <label><span>At 100%</span>
          <select value={config.cap_policy} style={{ width: "100%" }}
            onChange={(event) => setConfig({ ...config, cap_policy: event.target.value })}>
            <option value="stop">Stop with a plain message</option>
            <option value="cheap">Continue on the cheapest configured model</option>
          </select>
        </label>
        <label><span>Cheap provider (optional)</span><input value={config.cheap_provider} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, cheap_provider: event.target.value })} /></label>
        <label><span>Cheap model (optional)</span><input value={config.cheap_model} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, cheap_model: event.target.value })} /></label>
        <label><span>Reference provider (blank = current)</span><input value={config.reference_provider} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, reference_provider: event.target.value })} /></label>
        <label><span>Reference model (blank = current)</span><input value={config.reference_model} style={{ width: "100%" }}
          onChange={(event) => setConfig({ ...config, reference_model: event.target.value })} /></label>
        <label><span>Placeholder purse (₦, before first purchase)</span>
          <input type="number" min={0} value={config.placeholder_purse_ngn} style={{ width: "100%" }}
            onChange={(event) => setConfig({ ...config, placeholder_purse_ngn: Number(event.target.value) })} /></label>
        <label><span>Settlement floor % kept</span>
          <input type="number" min={0} max={100} value={config.reclaim_floor_percent} style={{ width: "100%" }}
            onChange={(event) => setConfig({ ...config, reclaim_floor_percent: Number(event.target.value) })} /></label>
      </div>

      <h3 style={{ marginTop: 18 }}>Model prices (per 1M tokens)</h3>
      <p style={{ fontSize: 13 }}>
        Input cache-miss / cache-hit / output. Estimate rows price the free relays so their use
        still counts against the purse. A model with no row is priced at the fallback rate,
        never free. Use model “*” for a whole provider.
      </p>
      <div style={{ overflowX: "auto" }}>
        <table>
          <thead>
            <tr><th>Provider</th><th>Model</th><th>Miss</th><th>Hit</th><th>Output</th>
              <th>Currency</th><th>FX</th><th>From</th><th>Estimate</th><th>Note</th><th /></tr>
          </thead>
          <tbody>
            {pricing.map((row, index) => {
              const set = (patch: Partial<PricingRow>) =>
                setPricing(pricing.map((item, i) => (i === index ? { ...item, ...patch } : item)));
              return (
                <tr key={index}>
                  <td><input value={row.provider} style={{ width: 100 }} onChange={(e) => set({ provider: e.target.value })} /></td>
                  <td><input value={row.model} style={{ width: 170 }} onChange={(e) => set({ model: e.target.value })} /></td>
                  <td><input type="number" step="0.001" min={0} value={row.input_miss} style={{ width: 80 }} onChange={(e) => set({ input_miss: Number(e.target.value) })} /></td>
                  <td><input type="number" step="0.001" min={0} value={row.input_hit} style={{ width: 80 }} onChange={(e) => set({ input_hit: Number(e.target.value) })} /></td>
                  <td><input type="number" step="0.001" min={0} value={row.output} style={{ width: 80 }} onChange={(e) => set({ output: Number(e.target.value) })} /></td>
                  <td>
                    <select value={row.currency} onChange={(e) => set({ currency: e.target.value })}>
                      <option value="USD">USD</option><option value="NGN">NGN</option>
                    </select>
                  </td>
                  <td><input type="number" min={0} value={row.fx ?? ""} placeholder="budget FX" style={{ width: 90 }}
                    onChange={(e) => set({ fx: e.target.value === "" ? null : Number(e.target.value) })} /></td>
                  <td><input type="date" value={row.effective_date} onChange={(e) => set({ effective_date: e.target.value })} /></td>
                  <td><input type="checkbox" checked={row.estimate} onChange={(e) => set({ estimate: e.target.checked })} /></td>
                  <td><input value={row.note} style={{ width: 180 }} onChange={(e) => set({ note: e.target.value })} /></td>
                  <td><button type="button" onClick={() => setPricing(pricing.filter((_, i) => i !== index))}>Remove</button></td>
                </tr>
              );
            })}
          </tbody>
        </table>
      </div>
      <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
        <button type="button" onClick={() => setPricing([...pricing, {
          provider: "custom", model: "", input_miss: 0.5, input_hit: 0.05, output: 3,
          currency: "USD", fx: null, effective_date: new Date().toISOString().slice(0, 10),
          estimate: true, note: "",
        }])}>
          Add price row
        </button>
        <button type="button" disabled={busy === "config"}
          onClick={() => void act("config", {
            action: "budget_config_save", config, pricing,
          }, "Budget settings and prices saved. Allowances recalculated.")}>
          {busy === "config" ? "Saving…" : "Save budget settings and prices"}
        </button>
      </div>

      {audit.length > 0 && (
        <>
          <h3 style={{ marginTop: 18 }}>Recent budget changes</h3>
          <ul style={{ fontSize: 13 }}>
            {audit.slice(0, 20).map((item, index) => (
              <li key={index}>
                {item.at ? new Date(item.at).toLocaleString() : ""} · {item.action} · by {item.by}
                {item.detail?.amount_ngn ? ` · ${ngn(Number(item.detail.amount_ngn))}` : ""}
                {item.detail?.reason ? ` · ${String(item.detail.reason)}` : ""}
              </li>
            ))}
          </ul>
        </>
      )}
      {note && <p role="status" style={{ marginTop: 10 }}>{note}</p>}
    </section>
  );
}
