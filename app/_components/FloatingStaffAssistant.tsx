"use client";

import dynamic from "next/dynamic";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import type { PointerEvent } from "react";
import { MessageCircle, X } from "lucide-react";
import { useVisualViewport } from "./useVisualViewport";

const AssistantPanel = dynamic(
  () => import("./StaffAssistantClient").then((module) => module.StaffAssistantClient),
  { ssr: false, loading: () => <div className="assistant-panel-loading" role="status">Getting things ready…</div> },
);

export function FloatingStaffAssistant() {
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const [authenticated, setAuthenticated] = useState(false);
  const [launcherPosition, setLauncherPosition] = useState<{ x: number; y: number } | null>(null);
  const [leftEdge, setLeftEdge] = useState(false);
  const launcherRef = useRef<HTMLButtonElement>(null);
  const panelRef = useRef<HTMLDivElement>(null);
  const dragRef = useRef<{ pointerId: number; startX: number; startY: number; originX: number; originY: number; moved: boolean } | null>(null);
  const draggedRef = useRef(false);
  useVisualViewport(open);

  useEffect(() => {
    let active = true;
    fetch("/api/workspace", { credentials: "same-origin", headers: { Accept: "application/json" }, cache: "no-store" })
      .then((response) => response.ok ? response.json() : null)
      .then((payload) => { if (active) setAuthenticated(Boolean(payload?.ok)); })
      .catch(() => { if (active) setAuthenticated(false); });
    return () => { active = false; };
  }, [pathname]);

  function verticalBounds(size: number) {
    const safeBottom = document.documentElement.classList.contains("wts-android-webview") ? 48 : 0;
    const dock = document.querySelector(".sp-dock, .wts-module-dock, .wts-global-portal-nav")?.getBoundingClientRect();
    return Math.max(8, Math.min(window.innerHeight - 80 - safeBottom, dock ? dock.top - 16 : window.innerHeight) - size);
  }

  useEffect(() => {
    try {
      const stored = localStorage.getItem("wts-assistant-launcher-position");
      if (stored) {
        const parsed = JSON.parse(stored) as { x?: number; y?: number };
        if (Number.isFinite(parsed.x) && Number.isFinite(parsed.y)) {
          setLeftEdge(parsed.x! <= 8);
          const size = window.matchMedia("(max-width: 640px)").matches ? 58 : 64;
          setLauncherPosition({
            x: Math.max(8, Math.min(window.innerWidth - size - 8, parsed.x!)),
            y: Math.max(8, Math.min(verticalBounds(size), parsed.y!)),
          });
        }
      }
    } catch { /* Ignore unavailable or invalid local storage. */ }
  }, []);

  useEffect(() => {
    if (!launcherPosition) return;
    const resize = () => {
      const size = window.matchMedia("(max-width: 640px)").matches ? 58 : 64;
      setLauncherPosition((current) => current && ({
        x: Math.max(8, Math.min(window.innerWidth - size - 8, current.x)),
        y: Math.max(8, Math.min(verticalBounds(size), current.y)),
      }));
    };
    window.addEventListener("resize", resize);
    return () => window.removeEventListener("resize", resize);
  }, [launcherPosition]);

  function onLauncherPointerDown(event: PointerEvent<HTMLButtonElement>) {
    if (event.button !== 0) return;
    draggedRef.current = false;
    const rect = event.currentTarget.getBoundingClientRect();
    dragRef.current = { pointerId: event.pointerId, startX: event.clientX, startY: event.clientY, originX: rect.left, originY: rect.top, moved: false };
    event.currentTarget.setPointerCapture(event.pointerId);
  }

  function onLauncherPointerMove(event: PointerEvent<HTMLButtonElement>) {
    const drag = dragRef.current;
    if (!drag || drag.pointerId !== event.pointerId) return;
    const dx = event.clientX - drag.startX;
    const dy = event.clientY - drag.startY;
    if (!drag.moved && Math.abs(dx) + Math.abs(dy) > 5) {
      drag.moved = true;
      event.currentTarget.dataset.dragging = "true";
    }
    if (!drag.moved) return;
    const size = event.currentTarget.offsetWidth;
    setLauncherPosition({
      x: Math.max(8, Math.min(window.innerWidth - size - 8, drag.originX + dx)),
      y: Math.max(8, Math.min(verticalBounds(size), drag.originY + dy)),
    });
  }

  function onLauncherPointerUp(event: PointerEvent<HTMLButtonElement>) {
    const drag = dragRef.current;
    if (!drag || drag.pointerId !== event.pointerId) return;
    dragRef.current = null;
    delete event.currentTarget.dataset.dragging;
    if (!drag.moved) return;
    const size = event.currentTarget.offsetWidth;
    const current = launcherPosition || { x: drag.originX, y: drag.originY };
    const next = {
      x: current.x + size / 2 < window.innerWidth / 2 ? 8 : window.innerWidth - size - 8,
      y: Math.max(8, Math.min(verticalBounds(size), current.y)),
    };
    draggedRef.current = true;
    setLeftEdge(next.x === 8);
    setLauncherPosition(next);
    try { localStorage.setItem("wts-assistant-launcher-position", JSON.stringify(next)); } catch { /* Position remains usable for this session. */ }
  }

  useEffect(() => {
    if (!open) return;
    const focusFirst = () => panelRef.current?.querySelector<HTMLElement>(
      'button:not([disabled]), a[href], textarea:not([disabled]), input:not([disabled]), [tabindex]:not([tabindex="-1"])',
    )?.focus();
    const frame = window.requestAnimationFrame(focusFirst);
    function onKeyDown(event: KeyboardEvent) {
      if (event.key === "Escape") {
        event.preventDefault();
        setOpen(false);
      }
      if (event.key !== "Tab" || !panelRef.current) return;
      const items = [...panelRef.current.querySelectorAll<HTMLElement>(
        'button:not([disabled]), a[href], textarea:not([disabled]), input:not([disabled]), [tabindex]:not([tabindex="-1"])',
      )].filter((element) => element.offsetParent !== null);
      if (!items.length) return;
      const first = items[0];
      const last = items[items.length - 1];
      if (event.shiftKey && document.activeElement === first) { event.preventDefault(); last.focus(); }
      else if (!event.shiftKey && document.activeElement === last) { event.preventDefault(); first.focus(); }
    }
    document.addEventListener("keydown", onKeyDown);
    return () => {
      window.cancelAnimationFrame(frame);
      document.removeEventListener("keydown", onKeyDown);
      launcherRef.current?.focus();
    };
  }, [open]);

  if (!authenticated || pathname === "/workspace/assistant") return null;

  return (
    <div className="floating-assistant-root">
      {open && (
        <div className="assistant-panel-backdrop" onClick={() => setOpen(false)}>
          <section
            ref={panelRef}
            className="assistant-panel"
            role="dialog"
            aria-modal="true"
            aria-labelledby="assistant-panel-title"
            onClick={(event) => event.stopPropagation()}
          >
            <div className="assistant-panel-top">
              <span className="assistant-avatar assistant-avatar-small" aria-hidden="true"><span className="assistant-avatar-face"><i /></span></span>
              <div><h2 id="assistant-panel-title">My Assistant</h2><p>Here to help with your school day</p></div>
              <button type="button" className="assistant-close" onClick={() => setOpen(false)} aria-label="Close My Assistant"><X size={21} /></button>
            </div>
            <AssistantPanel mode="panel" onClose={() => setOpen(false)} />
          </section>
        </div>
      )}
      <button
        ref={launcherRef}
        type="button"
        className="floating-assistant-launcher"
        data-edge={leftEdge ? "left" : "right"}
        hidden={open}
        aria-label="Open My Assistant"
        aria-haspopup="dialog"
        aria-expanded={open}
        style={launcherPosition ? { left: `${launcherPosition.x}px`, top: `${launcherPosition.y}px`, right: "auto", bottom: "auto" } : undefined}
        onPointerDown={onLauncherPointerDown}
        onPointerMove={onLauncherPointerMove}
        onPointerUp={onLauncherPointerUp}
        onPointerCancel={onLauncherPointerUp}
        onClick={() => {
          if (draggedRef.current) { draggedRef.current = false; return; }
          setOpen(true);
        }}
      >
        <span className="assistant-avatar" aria-hidden="true"><span className="assistant-avatar-face"><i /></span></span>
        <span className="assistant-launcher-label">My Assistant</span>
        <MessageCircle className="assistant-launcher-message" size={17} aria-hidden="true" />
      </button>
    </div>
  );
}
