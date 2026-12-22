"use client";

import dynamic from "next/dynamic";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import { MessageCircle, X } from "lucide-react";

const AssistantPanel = dynamic(
  () => import("./StaffAssistantClient").then((module) => module.StaffAssistantClient),
  { ssr: false, loading: () => <div className="assistant-panel-loading" role="status">Getting things ready…</div> },
);

export function FloatingStaffAssistant() {
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const launcherRef = useRef<HTMLButtonElement>(null);
  const panelRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    const previous = document.activeElement as HTMLElement | null;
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
      if (previous?.isConnected) previous.focus();
      else launcherRef.current?.focus();
    };
  }, [open]);

  if (pathname === "/workspace/assistant") return null;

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
        hidden={open}
        aria-label="Open My Assistant"
        aria-haspopup="dialog"
        aria-expanded={open}
        onClick={() => setOpen(true)}
      >
        <span className="assistant-avatar" aria-hidden="true"><span className="assistant-avatar-face"><i /></span></span>
        <span className="assistant-launcher-label">My Assistant</span>
        <MessageCircle className="assistant-launcher-message" size={17} aria-hidden="true" />
      </button>
    </div>
  );
}
