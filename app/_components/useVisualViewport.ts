"use client";

import { useEffect } from "react";

export function useVisualViewport(active = true) {
  useEffect(() => {
    if (!active || typeof window === "undefined") return;
    const root = document.documentElement;
    let frame = 0;
    const update = () => {
      frame = 0;
      const vv = window.visualViewport;
      if (!vv) return;
      root.style.setProperty("--assistant-vv-height", `${vv.height}px`);
      root.style.setProperty("--assistant-vv-top", `${vv.offsetTop}px`);
      root.style.setProperty("--assistant-vv-left", `${vv.offsetLeft}px`);
      root.style.setProperty("--assistant-vv-width", `${vv.width}px`);
      root.toggleAttribute("data-assistant-keyboard", window.innerHeight - vv.height - vv.offsetTop > 80);
    };
    const schedule = () => { if (!frame) frame = window.requestAnimationFrame(update); };
    const vv = window.visualViewport;
    update();
    vv?.addEventListener("resize", schedule);
    vv?.addEventListener("scroll", schedule);
    window.addEventListener("resize", schedule);
    return () => {
      if (frame) window.cancelAnimationFrame(frame);
      vv?.removeEventListener("resize", schedule);
      vv?.removeEventListener("scroll", schedule);
      window.removeEventListener("resize", schedule);
      ["--assistant-vv-height", "--assistant-vv-top", "--assistant-vv-left", "--assistant-vv-width"].forEach((name) => root.style.removeProperty(name));
      root.removeAttribute("data-assistant-keyboard");
    };
  }, [active]);
}

export default useVisualViewport;
