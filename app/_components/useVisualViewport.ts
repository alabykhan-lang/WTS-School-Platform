"use client";

import { useEffect } from "react";

// The floating launcher and its lazy-loaded chat both subscribe. Only one
// listener may own the baseline and root styles, even while the chat mounts.
let subscribers = 0;
let disconnect: (() => void) | undefined;

function watchViewport() {
  const root = document.documentElement;
  const vv = window.visualViewport;
  const keyboard = (navigator as Navigator & {
    virtualKeyboard?: EventTarget & { boundingRect?: DOMRectReadOnly };
  }).virtualKeyboard;
  const selector = ".assistantComposer textarea, .assistant-composer textarea, .sa-composer textarea";
  let baseline = window.innerHeight;
  let width = window.innerWidth;
  let frame = 0;
  let timer = 0;
  let estimate = false;
  let measured = false;

  const update = () => {
    frame = 0;
    const input = document.activeElement?.matches(selector) ? document.activeElement : null;
    const layout = window.innerHeight;
    const top = Math.max(0, vv?.offsetTop ?? 0);
    const height = vv?.height ?? layout;
    const rect = keyboard?.boundingRect;
    const overlay = rect?.height ? Math.max(0, rect.y ? layout - rect.y : rect.height) : 0;
    if (width !== window.innerWidth) {
      width = window.innerWidth;
      baseline = layout;
    }
    // A resized layout already lifts fixed elements. Only translate the part
    // still occluded, accounting for Chrome panning to the focused field.
    let lift = Math.max(0, layout - top - height, overlay);
    const resized = baseline - layout > 80 || layout - height > 80 || overlay > 0;
    if (input && resized) measured = true;
    if (!input) baseline = layout;
    // Some Android WebViews expose neither a resize nor keyboard geometry.
    // Estimate only after the opening animation, never after a measured close.
    if (input && estimate && !measured && (vv?.scale ?? 1) === 1) {
      lift = Math.max(lift, Math.min(420, Math.round(layout * 0.44)));
    }
    const open = !!input && (resized || lift > 80);
    const px = (name: string, value: number) => root.style.setProperty(`--assistant-${name}`, `${value}px`);
    px("keyboard-height", open ? lift : 0);
    px("vv-height", Math.max(0, layout - top - lift));
    px("vv-top", top);
    px("vv-left", vv?.offsetLeft ?? 0);
    px("vv-width", vv?.width ?? window.innerWidth);
    const opening = open && !root.hasAttribute("data-assistant-keyboard");
    root.toggleAttribute("data-assistant-keyboard", open);
    if (opening && input) {
      // Scroll inside this chat, never the host portal (Chrome pans it already).
      const list = input.closest(".assistantShell, .assistant-chat-shell, .assistant-simple-page")
        ?.querySelector(".assistantConversation, .assistant-chat-messages");
      if (list) list.scrollTop = list.scrollHeight;
    }
  };
  const schedule = () => { if (!frame) frame = window.requestAnimationFrame(update); };
  const focus = (event?: FocusEvent) => {
    if (event && !(event.target instanceof Element && event.target.matches(selector))) return;
    window.clearTimeout(timer);
    // A pointer press focuses Send before the click. Don't move its target
    // between those events, even in a WebView with no keyboard telemetry.
    if (event?.type === "focusout" && event.relatedTarget instanceof HTMLButtonElement &&
        event.relatedTarget.form === (event.target as HTMLTextAreaElement).form) {
      timer = window.setTimeout(schedule, 160);
      return;
    }
    estimate = measured = false;
    if (event?.type !== "focusout" && document.activeElement?.matches(selector) &&
        /Android/i.test(navigator.userAgent) && navigator.maxTouchPoints > 0) {
      timer = window.setTimeout(() => { estimate = true; schedule(); }, 450);
    }
    schedule();
  };
  focus();
  document.addEventListener("focusin", focus);
  document.addEventListener("focusout", focus);
  vv?.addEventListener("resize", schedule);
  vv?.addEventListener("scroll", schedule);
  keyboard?.addEventListener("geometrychange", schedule);
  window.addEventListener("resize", schedule);
  window.addEventListener("scroll", schedule);
  return () => {
    window.cancelAnimationFrame(frame);
    window.clearTimeout(timer);
    document.removeEventListener("focusin", focus);
    document.removeEventListener("focusout", focus);
    vv?.removeEventListener("resize", schedule);
    vv?.removeEventListener("scroll", schedule);
    keyboard?.removeEventListener("geometrychange", schedule);
    window.removeEventListener("resize", schedule);
    window.removeEventListener("scroll", schedule);
    for (const key of ["keyboard-height", "vv-height", "vv-top", "vv-left", "vv-width"]) {
      root.style.removeProperty(`--assistant-${key}`);
    }
    root.removeAttribute("data-assistant-keyboard");
  };
}

export function useVisualViewport(active = true) {
  useEffect(() => {
    if (!active) return;
    if (++subscribers === 1) disconnect = watchViewport();
    return () => {
      if (--subscribers === 0) {
        disconnect?.();
        disconnect = undefined;
      }
    };
  }, [active]);
}

export default useVisualViewport;
