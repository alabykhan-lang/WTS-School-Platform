"use client";

import { useEffect, useRef, useState, type ReactNode } from "react";
import { LogOut, X } from "lucide-react";

export function initialsOf(name: string | null | undefined) {
  const parts = String(name || "").trim().split(/\s+/).filter(Boolean);
  if (!parts.length) return "WTS";
  return parts.slice(0, 2).map((part) => part[0]).join("").toUpperCase();
}

/** Staff photograph when one is on file, initials avatar otherwise. */
export function StaffAvatar({ name, photoUrl, size = "md" }: { name?: string | null; photoUrl?: string | null; size?: "sm" | "md" | "lg" }) {
  const [broken, setBroken] = useState(false);
  useEffect(() => { setBroken(false); }, [photoUrl]);
  return (
    <span className={`sp-avatar sp-avatar-${size}`} aria-hidden="true">
      {photoUrl && !broken
        ? <img src={photoUrl} alt="" onError={() => setBroken(true)} />
        : <span className="sp-avatar-initials">{initialsOf(name)}</span>}
    </span>
  );
}

/**
 * One sheet system for the whole Staff Portal: internal scrolling, sticky action footer,
 * locked background page, Android back closes the sheet instead of leaving the page, and
 * sizing follows the visible viewport so the phone keyboard never covers the buttons.
 */
export function Sheet({ open, onClose, busy = false, labelledBy, children }: { open: boolean; onClose: () => void; busy?: boolean; labelledBy?: string; children: ReactNode }) {
  const busyRef = useRef(busy); busyRef.current = busy;
  const onCloseRef = useRef(onClose); onCloseRef.current = onClose;
  const [view, setView] = useState<{ h: number; top: number } | null>(null);
  const [lift, setLift] = useState(0);

  // Visible viewport (shrinks when the phone keyboard opens on iOS as well as Android).
  useEffect(() => {
    if (!open) { setView(null); return; }
    const v = window.visualViewport;
    if (!v) return;
    const update = () => {
      const h = Math.round(v.height);
      const top = Math.round(v.offsetTop);
      setView((prev) => {
        const next = Math.abs(h - window.innerHeight) > 1 || top > 1 ? { h, top } : null;
        return prev === next || (prev && next && prev.h === next.h && prev.top === next.top) ? prev : next;
      });
    };
    update();
    v.addEventListener("resize", update);
    v.addEventListener("scroll", update);
    return () => { v.removeEventListener("resize", update); v.removeEventListener("scroll", update); };
  }, [open]);

  // Lock the page behind the sheet so only the sheet scrolls.
  useEffect(() => {
    if (!open) return;
    const body = document.body;
    const previous = body.style.cssText;
    const y = window.scrollY;
    body.style.position = "fixed";
    body.style.top = `-${y}px`;
    body.style.left = "0";
    body.style.right = "0";
    body.style.width = "100%";
    body.style.overflow = "hidden";
    return () => { body.style.cssText = previous; window.scrollTo(0, y); };
  }, [open]);

  // Android back (and the WebView app's back button) closes the sheet instead of going home.
  useEffect(() => {
    if (!open) return;
    try { history.pushState({ ...(history.state || {}), wtsSheet: true }, ""); } catch { /* history unavailable */ }
    let closedByPop = false;
    const handlePop = () => {
      if (busyRef.current) { try { history.pushState({ ...(history.state || {}), wtsSheet: true }, ""); } catch { /* ignore */ } return; }
      closedByPop = true;
      onCloseRef.current();
    };
    const handleKey = (event: KeyboardEvent) => { if (event.key === "Escape" && !busyRef.current) onCloseRef.current(); };
    window.addEventListener("popstate", handlePop);
    window.addEventListener("keydown", handleKey);
    return () => {
      window.removeEventListener("popstate", handlePop);
      window.removeEventListener("keydown", handleKey);
      // Leave no stray history entry behind when the sheet closes by button.
      if (!closedByPop && history.state && (history.state as { wtsSheet?: boolean }).wtsSheet) {
        try { history.back(); } catch { /* ignore */ }
      }
    };
  }, [open]);

  // Android overlay keyboards (Galaxy A07) may not shrink visualViewport:
  // estimate lift when a field is focused and no resize was measured, so the
  // sheet jumps above the keyboard instead of being covered by it.
  useEffect(() => {
    if (!open) { setLift(0); return; }
    let timer = 0;
    const onFocusIn = (event: FocusEvent) => {
      const target = event.target as HTMLElement | null;
      if (!target?.matches?.("textarea, input:not([type=file]):not([type=checkbox]):not([type=radio])")) return;
      window.clearTimeout(timer);
      timer = window.setTimeout(() => {
        const vv = window.visualViewport;
        const shrunk = vv ? window.innerHeight - vv.height > 80 : false;
        if (!shrunk && /Android/i.test(navigator.userAgent)) {
          setLift(Math.min(420, Math.round(window.innerHeight * 0.44)));
        }
        target.scrollIntoView({ block: "center", behavior: "smooth" });
      }, 350);
    };
    const onFocusOut = () => { window.clearTimeout(timer); timer = window.setTimeout(() => setLift(0), 200); };
    document.addEventListener("focusin", onFocusIn);
    document.addEventListener("focusout", onFocusOut);
    return () => { window.clearTimeout(timer); document.removeEventListener("focusin", onFocusIn); document.removeEventListener("focusout", onFocusOut); };
  }, [open]);

  if (!open) return null;
  const overlayStyle = view
    ? { top: view.top, height: view.h, bottom: "auto" as const }
    : lift > 0
      ? { top: 0, height: Math.max(240, window.innerHeight - lift), bottom: "auto" as const }
      : undefined;
  return (
    <div className="sp-sheet-overlay" role="presentation" style={overlayStyle}
      onClick={(event) => { if (event.target === event.currentTarget && !busyRef.current) onCloseRef.current(); }}>
      <div className="sp-sheet" role="dialog" aria-modal="true" aria-labelledby={labelledBy}>{children}</div>
    </div>
  );
}

export function SheetHead({ id, title, subtitle, onClose, busy = false }: { id?: string; title: string; subtitle?: ReactNode; onClose: () => void; busy?: boolean }) {
  return (
    <div className="sp-sheet-head">
      <div className="sp-sheet-titles">
        <h3 id={id}>{title}</h3>
        {subtitle ? <p>{subtitle}</p> : null}
      </div>
      <button className="sp-sheet-close" type="button" aria-label="Close" onClick={onClose} disabled={busy}><X size={18} aria-hidden /></button>
    </div>
  );
}

/** Staff profile: photograph (or initials), identity facts, and sign out. */
export function StaffProfileDialog({ open, onClose, name, title, designation, staffNumber, photoUrl, session, term, roleLabel, onSignOut }: {
  open: boolean; onClose: () => void; name?: string | null; title?: string | null; designation?: string | null; staffNumber?: string | null;
  photoUrl?: string | null; session?: string | null; term?: string | null; roleLabel?: string | null; onSignOut?: () => void;
}) {
  return (
    <Sheet open={open} onClose={onClose} labelledBy="spProfileTitle">
      <SheetHead id="spProfileTitle" title="My profile" onClose={onClose} />
      <div className="sp-sheet-body sp-profile-body">
        <div className="sp-profile-top">
          <StaffAvatar name={name} photoUrl={photoUrl} size="lg" />
          <div>
            <strong>{title ? `${title} ${name || "Staff member"}` : name || "Staff member"}</strong>
            <span>{designation || "School staff"}</span>
            {roleLabel ? <em>{roleLabel}</em> : null}
          </div>
        </div>
        <dl className="sp-profile-facts">
          {title ? <div><dt>Title</dt><dd>{title}</dd></div> : null}
          <div><dt>Staff number</dt><dd>{staffNumber || "Not assigned"}</dd></div>
          <div><dt>Session</dt><dd>{session ? `${session} · ${term || ""}` : "Not available"}</dd></div>
        </dl>
        <p className="sp-profile-note">Open Central Registry → Staff to add your phone number, WhatsApp number, address, emergency contact and photograph. Contact management to change your name or designation.</p>
      </div>
      <div className="sp-sheet-actions">
        <button type="button" className="sp-btn sp-btn-ghost" onClick={onClose}>Close</button>
        {onSignOut ? <button type="button" className="sp-btn sp-btn-ghost sp-profile-signout" onClick={onSignOut}><LogOut size={15} aria-hidden /> Sign out</button> : null}
      </div>
    </Sheet>
  );
}
