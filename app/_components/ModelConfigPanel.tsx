"use client";

import { useEffect, useState } from "react";

/**
 * Management model panel, shared by the proprietor assistant Models tab and
 * the staff assistant management settings.
 *
 * Presets (OpenMinds, Xingchiapi, Fosta, Yeta, …) or a custom endpoint;
 * model list fetched from the provider; connection test; primary +
 * fallback with automatic failover on 429/5xx/timeout; an optional
 * proprietor override separate from the staff default. Keys are
 * write-only: the server returns masked hints only, a blank key field
 * keeps the saved key, and nothing here stores a key on the device.
 */

type Preset = {
  id: string; label: string; url: string; style: string;
  defaultModel: string; models: string[]; userAgent?: string; note: string;
};
type Slot = {
  provider: string; model: string; label: string; url: string;
  effort: string; user_agent: string; has_key: boolean; key_masked: string;
} | null;
type ScopeConfig = { primary: Slot; fallback: Slot };
type PanelConfig = {
  staff: ScopeConfig;
  proprietor: ScopeConfig | null;
  updated_at?: string | null;
  updated_by?: string | null;
} | null;
type Draft = {
  provider: string; model: string; label: string; url: string;
  key: string; effort: string; user_agent: string; clear_key?: boolean;
};
type UsageSummary = {
  days?: number;
  rows?: Array<{
    scope: string; provider: string; model: string; calls: number;
    failures: number; fallbacks: number; total_tokens: number;
  }>;
} | null;

const emptyDraft = (): Draft => ({
  provider: "openminds", model: "", label: "", url: "", key: "", effort: "", user_agent: "",
});

function draftOf(slot: Slot): Draft {
  if (!slot) return emptyDraft();
  return {
    provider: slot.provider || "custom",
    model: slot.model || "",
    label: slot.label || "",
    url: slot.url || "",
    key: "",
    effort: slot.effort || "",
    user_agent: slot.user_agent || "",
  };
}

async function post(body: Record<string, unknown>) {
  const response = await fetch("/api/assistant", {
    method: "POST",
    credentials: "same-origin",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify(body),
  });
  return response.json().catch(() => ({ ok: false, code: "ASSISTANT_REQUEST_FAILED" }));
}

function SlotEditor({
  title, hint, draft, saved, presets, editable, onChange, onTest, onList, testing, listing, models,
}: {
  title: string;
  hint: string;
  draft: Draft;
  saved: Slot;
  presets: Preset[];
  editable: boolean;
  onChange: (draft: Draft) => void;
  onTest: () => void;
  onList: () => void;
  testing: boolean;
  listing: boolean;
  models: string[];
}) {
  const preset = presets.find((item) => item.id === draft.provider);
  const choices = [...new Set([...(preset?.models || []), ...models])];
  const set = (patch: Partial<Draft>) => onChange({ ...draft, ...patch });
  return (
    <fieldset disabled={!editable} style={{ border: "1px solid var(--sa-border, #d8e2dc)", borderRadius: 12, padding: 12, margin: "10px 0" }}>
      <legend style={{ fontWeight: 700, padding: "0 6px" }}>{title}</legend>
      <p style={{ margin: "2px 0 10px", fontSize: 13, opacity: 0.8 }}>{hint}</p>
      <div style={{ display: "grid", gridTemplateColumns: "repeat(auto-fit,minmax(180px,1fr))", gap: 10 }}>
        <label>
          <span>Provider preset</span>
          <select
            value={draft.provider}
            onChange={(event) => {
              const next = presets.find((item) => item.id === event.target.value);
              set({
                provider: event.target.value,
                url: next?.url || draft.url,
                model: draft.model && next?.models.includes(draft.model) ? draft.model : next?.defaultModel || draft.model,
                user_agent: next?.userAgent || "",
              });
            }}
            style={{ width: "100%" }}
          >
            {presets.map((item) => <option key={item.id} value={item.id}>{item.label}</option>)}
          </select>
        </label>
        <label>
          <span>Model ID</span>
          <input
            list={`model-choices-${title.replace(/\W+/g, "-")}`}
            value={draft.model}
            placeholder={preset?.defaultModel || "model id"}
            onChange={(event) => set({ model: event.target.value })}
            style={{ width: "100%" }}
          />
          <datalist id={`model-choices-${title.replace(/\W+/g, "-")}`}>
            {choices.map((id) => <option key={id} value={id} />)}
          </datalist>
        </label>
        <label>
          <span>Label</span>
          <input value={draft.label} placeholder={draft.model || "Shown in the panel"}
            onChange={(event) => set({ label: event.target.value })} style={{ width: "100%" }} />
        </label>
        <label>
          <span>Effort</span>
          <select value={draft.effort} onChange={(event) => set({ effort: event.target.value })} style={{ width: "100%" }}>
            <option value="">Provider default</option>
            <option value="low">Low (faster)</option>
            <option value="medium">Medium</option>
            <option value="high">High (deeper)</option>
          </select>
        </label>
      </div>
      <label style={{ display: "block", marginTop: 10 }}>
        <span>Endpoint URL</span>
        <input type="url" inputMode="url" value={draft.url}
          placeholder="https://provider.example/v1/responses"
          onChange={(event) => set({ url: event.target.value })} style={{ width: "100%" }} />
      </label>
      {preset?.note && <p style={{ fontSize: 12, opacity: 0.75, margin: "6px 0 0" }}>{preset.note}</p>}
      <label style={{ display: "block", marginTop: 10 }}>
        <span>API key (write-only)</span>
        <input type="password" autoComplete="new-password" value={draft.key}
          placeholder={saved?.has_key ? `saved ${saved.key_masked} — leave blank to keep` : "Paste the provider key"}
          onChange={(event) => set({ key: event.target.value, clear_key: false })} style={{ width: "100%" }} />
      </label>
      {saved?.has_key && (
        <label style={{ display: "flex", gap: 8, alignItems: "center", marginTop: 6, fontSize: 13 }}>
          <input type="checkbox" checked={Boolean(draft.clear_key)}
            onChange={(event) => set({ clear_key: event.target.checked, key: "" })} />
          Remove the saved key ({saved.key_masked}) on save
        </label>
      )}
      <details style={{ marginTop: 8 }}>
        <summary style={{ fontSize: 13, cursor: "pointer" }}>Advanced</summary>
        <label style={{ display: "block", marginTop: 8 }}>
          <span>User-Agent header</span>
          <input value={draft.user_agent} placeholder="Preset default"
            onChange={(event) => set({ user_agent: event.target.value })} style={{ width: "100%" }} />
        </label>
      </details>
      {editable && (
        <div style={{ display: "flex", gap: 8, flexWrap: "wrap", marginTop: 10 }}>
          <button type="button" onClick={onTest} disabled={testing}>{testing ? "Testing…" : "Test connection"}</button>
          <button type="button" onClick={onList} disabled={listing}>{listing ? "Listing…" : "List models from provider"}</button>
          {models.length > 0 && <span style={{ fontSize: 13, alignSelf: "center" }}>{models.length} models returned — pick in Model ID.</span>}
        </div>
      )}
    </fieldset>
  );
}

export function ModelConfigPanel() {
  const [config, setConfig] = useState<PanelConfig>(null);
  const [presets, setPresets] = useState<Preset[]>([]);
  const [usage, setUsage] = useState<UsageSummary>(null);
  const [isAdmin, setIsAdmin] = useState(false);
  const [loaded, setLoaded] = useState(false);
  const [error, setError] = useState("");
  const [note, setNote] = useState("");
  const [saving, setSaving] = useState(false);
  const [staffPrimary, setStaffPrimary] = useState<Draft>(emptyDraft());
  const [staffFallback, setStaffFallback] = useState<Draft>(emptyDraft());
  const [useFallback, setUseFallback] = useState(false);
  const [propPrimary, setPropPrimary] = useState<Draft>(emptyDraft());
  const [propFallback, setPropFallback] = useState<Draft>(emptyDraft());
  const [useOverride, setUseOverride] = useState(false);
  const [usePropFallback, setUsePropFallback] = useState(false);
  const [busy, setBusy] = useState<Record<string, string>>({});
  const [modelLists, setModelLists] = useState<Record<string, string[]>>({});

  function apply(next: PanelConfig) {
    setConfig(next);
    setStaffPrimary(draftOf(next?.staff.primary || null));
    setStaffFallback(draftOf(next?.staff.fallback || null));
    setUseFallback(Boolean(next?.staff.fallback));
    setPropPrimary(draftOf(next?.proprietor?.primary || null));
    setPropFallback(draftOf(next?.proprietor?.fallback || null));
    setUseOverride(Boolean(next?.proprietor?.primary));
    setUsePropFallback(Boolean(next?.proprietor?.fallback));
  }

  useEffect(() => {
    let alive = true;
    post({ action: "model_config_read" })
      .then((value) => {
        if (!alive) return;
        if (!value?.ok) {
          setError(value?.code === "PROPRIETOR_ACCESS_REQUIRED"
            ? "Model settings open from the Proprietor / developer account."
            : "Model settings could not be loaded.");
        } else {
          setPresets(Array.isArray(value.presets) ? value.presets : []);
          setUsage(value.usage_summary || null);
          setIsAdmin(value.is_admin === true);
          apply(value.config || null);
        }
        setLoaded(true);
      })
      .catch(() => { if (alive) { setError("Model settings could not be loaded."); setLoaded(true); } });
    return () => { alive = false; };
  }, []);

  async function slotAction(kind: "test" | "list", scope: string, slot: string, draft: Draft) {
    const id = `${scope}-${slot}`;
    setBusy((current) => ({ ...current, [id]: kind }));
    setNote("");
    try {
      const value = await post({
        action: kind === "test" ? "model_config_test" : "model_config_models",
        scope, slot,
        settings: { ...draft, key: draft.key || undefined },
      });
      if (kind === "list") {
        if (value?.ok && Array.isArray(value.models)) {
          setModelLists((current) => ({ ...current, [id]: value.models }));
          setNote(`${value.models.length} models available to this key.`);
        } else {
          setNote(`Model list failed: ${value?.detail || value?.code || "unknown error"}`);
        }
      } else if (value?.ok) {
        setNote(`Connected: ${value.model} answered in ${value.ms} ms (${value.style}).`);
      } else {
        setNote(`Test failed: ${value?.detail || value?.code || "unknown error"}`);
      }
    } catch {
      setNote("The test could not reach the school server.");
    } finally {
      setBusy((current) => ({ ...current, [id]: "" }));
    }
  }

  async function save() {
    setSaving(true);
    setNote("");
    try {
      const value = await post({
        action: "model_config_save",
        staff: {
          primary: staffPrimary,
          fallback: useFallback ? staffFallback : null,
        },
        proprietor: useOverride
          ? { primary: propPrimary, fallback: usePropFallback ? propFallback : null }
          : null,
      });
      if (value?.ok) {
        apply(value.config || null);
        setNote("Saved. Both assistants now use this configuration; keys stay on the server, masked here.");
      } else {
        setNote(`Save failed: ${value?.detail || value?.code || "unknown error"}`);
      }
    } catch {
      setNote("Save could not reach the school server.");
    } finally {
      setSaving(false);
    }
  }

  if (!loaded) return <p>Loading model settings…</p>;
  if (error) return <p role="alert">{error}</p>;

  return (
    <section aria-label="Assistant model configuration">
      <h2>Assistant models</h2>
      <p>
        One configuration for both assistants. The fallback answers automatically when the
        primary is rate-limited, busy (5xx) or times out. Keys are write-only and masked;
        a blank key keeps the saved one.
        {!isAdmin && " You can view this; only the developer account can change it."}
      </p>
      {config?.updated_at && (
        <p style={{ fontSize: 13, opacity: 0.8 }}>
          Last saved {new Date(config.updated_at).toLocaleString()}
          {config.updated_by ? ` by ${config.updated_by}` : ""}.
        </p>
      )}

      <h3>Staff assistant (school default)</h3>
      <SlotEditor
        title="Staff primary"
        hint="Answers every staff account, and the proprietor too unless an override is set below."
        draft={staffPrimary} saved={config?.staff.primary || null} presets={presets}
        editable={isAdmin} onChange={setStaffPrimary}
        onTest={() => void slotAction("test", "staff", "primary", staffPrimary)}
        onList={() => void slotAction("list", "staff", "primary", staffPrimary)}
        testing={busy["staff-primary"] === "test"} listing={busy["staff-primary"] === "list"}
        models={modelLists["staff-primary"] || []}
      />
      <label style={{ display: "flex", gap: 8, alignItems: "center" }}>
        <input type="checkbox" checked={useFallback} disabled={!isAdmin}
          onChange={(event) => setUseFallback(event.target.checked)} />
        Use a fallback model for staff
      </label>
      {useFallback && (
        <SlotEditor
          title="Staff fallback"
          hint="Tried automatically on 429, 5xx, timeout or unreachable."
          draft={staffFallback} saved={config?.staff.fallback || null} presets={presets}
          editable={isAdmin} onChange={setStaffFallback}
          onTest={() => void slotAction("test", "staff", "fallback", staffFallback)}
          onList={() => void slotAction("list", "staff", "fallback", staffFallback)}
          testing={busy["staff-fallback"] === "test"} listing={busy["staff-fallback"] === "list"}
          models={modelLists["staff-fallback"] || []}
        />
      )}

      <h3 style={{ marginTop: 18 }}>Proprietor assistant override</h3>
      <label style={{ display: "flex", gap: 8, alignItems: "center" }}>
        <input type="checkbox" checked={useOverride} disabled={!isAdmin}
          onChange={(event) => setUseOverride(event.target.checked)} />
        Give the proprietor assistant its own model (otherwise it uses the staff default)
      </label>
      {useOverride && (
        <>
          <SlotEditor
            title="Proprietor primary"
            hint="Answers the proprietor / Vice Principal assistant only."
            draft={propPrimary} saved={config?.proprietor?.primary || null} presets={presets}
            editable={isAdmin} onChange={setPropPrimary}
            onTest={() => void slotAction("test", "proprietor", "primary", propPrimary)}
            onList={() => void slotAction("list", "proprietor", "primary", propPrimary)}
            testing={busy["proprietor-primary"] === "test"} listing={busy["proprietor-primary"] === "list"}
            models={modelLists["proprietor-primary"] || []}
          />
          <label style={{ display: "flex", gap: 8, alignItems: "center" }}>
            <input type="checkbox" checked={usePropFallback} disabled={!isAdmin}
              onChange={(event) => setUsePropFallback(event.target.checked)} />
            Use a fallback model for the proprietor assistant
          </label>
          {usePropFallback && (
            <SlotEditor
              title="Proprietor fallback"
              hint="Tried automatically on 429, 5xx, timeout or unreachable."
              draft={propFallback} saved={config?.proprietor?.fallback || null} presets={presets}
              editable={isAdmin} onChange={setPropFallback}
              onTest={() => void slotAction("test", "proprietor", "fallback", propFallback)}
              onList={() => void slotAction("list", "proprietor", "fallback", propFallback)}
              testing={busy["proprietor-fallback"] === "test"} listing={busy["proprietor-fallback"] === "list"}
              models={modelLists["proprietor-fallback"] || []}
            />
          )}
        </>
      )}

      {isAdmin && (
        <div style={{ marginTop: 14 }}>
          <button type="button" onClick={() => void save()} disabled={saving}>
            {saving ? "Saving…" : "Save model configuration"}
          </button>
        </div>
      )}
      {note && <p role="status" style={{ marginTop: 10 }}>{note}</p>}

      <h3 style={{ marginTop: 18 }}>Model usage (both assistants)</h3>
      {usage?.rows?.length ? (
        <div style={{ overflowX: "auto" }}>
          <table>
            <thead>
              <tr><th>Assistant</th><th>Provider</th><th>Model</th><th>Calls</th><th>Failures</th><th>Fallbacks</th><th>Tokens</th></tr>
            </thead>
            <tbody>
              {usage.rows.map((row, index) => (
                <tr key={index}>
                  <td>{row.scope}</td><td>{row.provider}</td><td>{row.model}</td>
                  <td>{row.calls}</td><td>{row.failures}</td><td>{row.fallbacks}</td><td>{row.total_tokens}</td>
                </tr>
              ))}
            </tbody>
          </table>
          <p style={{ fontSize: 12, opacity: 0.75 }}>Last {usage.days || 7} days. Every provider attempt is also written to the assistant audit trail.</p>
        </div>
      ) : (
        <p style={{ fontSize: 13, opacity: 0.8 }}>
          Every provider attempt (primary and fallback, both assistants) is metered and written
          to the assistant audit trail. The summary table appears once the model-usage migration
          is applied to the database.
        </p>
      )}
    </section>
  );
}
