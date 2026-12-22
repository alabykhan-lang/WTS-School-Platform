"use client";

import { useEffect, useRef, useState } from "react";

type Line = { role: "user" | "assistant"; content: string; failed?: boolean };
type Topic<M> = { id: string; title: string; archived: boolean; messages: M[]; revision?: string };
function blank<M>(): Topic<M> {
  return { id: crypto.randomUUID(), title: "New chat", archived: false, messages: [] };
}

async function request(surface: string, payload: Record<string, unknown>) {
  const body = JSON.stringify({ surface, ...payload });
  const response = await fetch("/api/assistant-topics", {
    method: "POST", credentials: "same-origin", cache: "no-store",
    headers: { "Content-Type": "application/json" }, body, keepalive: body.length < 16000,
  });
  const data = await response.json();
  if (!response.ok || !data.ok) throw new Error(String(response.status));
  return data;
}

export function useChats<M extends Line>(surface: "staff" | "management", enabled: boolean, person?: string) {
  const [threads, render] = useState<Topic<M>[]>([]);
  const current = useRef<Topic<M>[]>([]);
  const active = useRef("");
  const [activeId, activate] = useState("");
  const [error, setError] = useState("");
  const [saving, setSaving] = useState(0);
  const owner = useRef("");
  const revisions = useRef(new Map<string, string>());
  const queue = useRef(Promise.resolve());
  const selectionKey = () => `assistant-active:${surface}:${owner.current}`;

  function display(list: Topic<M>[], id: string) {
    let selected = list.find(t => !t.archived && t.id === id) || list.find(t => !t.archived);
    if (!selected) { selected = blank<M>(); list = [selected, ...list]; }
    render(current.current = list);
    activate(active.current = selected.id);
    try { sessionStorage.setItem(selectionKey(), selected.id); } catch { /* private browsing */ }
  }

  // Serialize updates so a late prompt write cannot overwrite the reply or
  // recreate a deleted thread. The database rejects stale cross-device edits.
  function persist(t: Topic<M>, remove = false) {
    setSaving(n => n + 1);
    const account = owner.current;
    const versions = revisions.current;
    queue.current = queue.current.then(async () => {
      const revision = versions.get(t.id);
      if (remove && !revision) return;
      const result = await request(surface, {
        action: remove ? "delete" : "save", owner: account, id: t.id, revision,
        topic: remove ? undefined : { title: t.title, archived: t.archived,
          messages: t.messages.map(({role, content, failed}) => ({role, content, failed})) },
      });
      if (remove) versions.delete(t.id); else versions.set(t.id, result.revision);
    }).catch(() => setError("Chat changes may not be saved. Copy any new text before reloading."))
      .finally(() => setSaving(n => n - 1));
    return queue.current;
  }

  useEffect(() => {
    if (!enabled) return;
    let cancelled = false;
    async function load() {
      const data = await request(surface, { action: "list" });
      if (cancelled) return;
      if (!data.owner || (person && person !== data.person)) throw new Error("Account changed");
      owner.current = data.owner;
      const list: Topic<M>[] = data.threads;
      revisions.current = new Map(list.map(t => [t.id, t.revision!]));
      let preferred = "";
      try { preferred = sessionStorage.getItem(selectionKey()) || ""; } catch { /* optional */ }
      if (surface === "management" && person) {
        const url = new URL(location.href);
        if (url.searchParams.has("chat")) {
          preferred = url.searchParams.get("chat") || preferred;
          url.searchParams.delete("chat"); history.replaceState(history.state, "", url);
        }
        // Migrate only this verified profile's old device history, text only.
        const key = `wts-assistant-chats:${person}`;
        try {
          const old = JSON.parse(localStorage.getItem(key) || "[]");
          if (Array.isArray(old) && old.length) {
            const imported: Topic<M>[] = [];
            for (const t of old) {
              if (!t?.id || !Array.isArray(t.messages) || revisions.current.has(t.id)) continue;
              const messages = t.messages.map(({role, content, failed}: M) => ({role, content, failed}));
              imported.push({id: t.id, title: t.title || "New chat", archived: false, messages});
            }
            list.push(...imported);
            for (const t of [...imported].reverse()) void persist(t);
            void queue.current.then(() => {
              if (imported.every(t => revisions.current.has(t.id))) localStorage.removeItem(key);
            }).catch(() => {});
          }
        } catch { /* leave unreadable legacy data untouched */ }
      }
      display(list, preferred);
    }
    void load().catch(() => { if (!cancelled) setError("Could not load your chats. Check your access and reload."); });
    return () => { cancelled = true; };
  }, [enabled, surface, person]);

  function edit(id: string, change: (t: Topic<M>) => Topic<M> | null) {
    const original = current.current.find(t => t.id === id);
    if (!original) return;
    const next = change(original);
    const others = current.current.filter(t => t.id !== id);
    display(next ? [next, ...others] : others, active.current);
    void persist(next || original, !next);
  }
  return {
    threads, activeId, ready: enabled && !!activeId, saving: saving > 0, error,
    select: (id: string) => display(current.current, id),
    create() {
      const t = blank<M>();
      display([t, ...current.current.filter(x => x.messages.length || x.title !== "New chat" || x.archived || revisions.current.has(x.id))], t.id);
      void persist(t);
    },
    rename: (id: string, title: string) => { if (title.trim()) edit(id, t => ({...t, title: title.trim().slice(0, 100)})); },
    archive: (id: string) => edit(id, t => ({...t, archived: !t.archived})),
    remove: (id: string) => edit(id, () => null),
    update: (id: string, messages: M[]) => edit(id, t => ({ ...t, messages,
      title: !t.messages.length && t.title === "New chat" ? messages[0]?.content.trim().slice(0, 46) || t.title : t.title,
    })),
  };
}
