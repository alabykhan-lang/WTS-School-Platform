"use client";

import { useEffect, useRef } from "react";
import type { WorkspaceEntryModule } from "../../data/workspace-return";

/**
 * 3D intro before/after sign-in. JavaScript-driven (requestAnimationFrame),
 * not CSS keyframes: Android WebViews can zero out CSS animation durations,
 * which made the intro invisible inside the school APK. JS animation is immune.
 * ~6s total; tap anywhere to skip.
 */
export function PortalIntro({ module = "staff" }: { module?: WorkspaceEntryModule }) {
  const ref = useRef<HTMLDivElement | null>(null);
  const words = module === "results" ? ["Results", "Portal"] : module === "registry" ? ["Central", "Registry"] : ["Way", "to", "Success"];
  const subtitle = module === "results" ? "Scores · Analytics · Report cards" : module === "registry" ? "Student records · Roster · Registration" : "Standard Schools · Ejigbo";

  useEffect(() => {
    const el = ref.current;
    if (!el) return;
    document.documentElement.classList.add("pintro-lock");

    const badge = el.querySelector<HTMLDivElement>("#pintroBadge");
    const scene = el.querySelector<HTMLDivElement>("#pintroScene");
    const rings = [
      el.querySelector<HTMLDivElement>("#pintroRing1"),
      el.querySelector<HTMLDivElement>("#pintroRing2"),
    ];
    const words = [1, 2, 3].map((n) => el.querySelector<HTMLSpanElement>(`#pintroW${n}`));
    const sub = el.querySelector<HTMLParagraphElement>("#pintroSub");

    const DUR = 5200;
    let started: number | null = null;
    let skipped = false;
    let raf = 0;
    let outTimer = 0;
    let fade: number | undefined;
    let done = false;

    const ease = (t: number) => 1 - Math.pow(1 - t, 3);

    function cleanup() {
      document.documentElement.classList.remove("pintro-lock");
    }

    function finish() {
      if (done) return;
      done = true;
      cancelAnimationFrame(raf);
      window.clearTimeout(outTimer);
      const elNow = ref.current;
      if (!elNow) { cleanup(); return; }
      let o = 1;
      fade = window.setInterval(() => {
        o -= 0.12;
        elNow.style.opacity = String(Math.max(0, o));
        elNow.style.transform = `scale(${1 + (1 - Math.max(0, o)) * 0.18})`;
        if (o <= 0) {
          window.clearInterval(fade);
          elNow.remove();
          cleanup();
        }
      }, 40);
    }

    function frame(now: number) {
      if (started === null) started = now;
      const t = Math.min(Math.max((now - started) / DUR, 0), 1);
      const inT = Math.min(t / 0.5, 1);
      const b = t < 0.5 ? 0 : 0.06 * Math.sin((t - 0.5) * 12.56);
      if (badge) {
        badge.style.opacity = String(Math.min(1, inT * 2.2));
        badge.style.transform =
          `rotateY(${(1 - ease(inT)) * 360}deg) scale(${0.55 + 0.45 * ease(inT)})` +
          (t >= 0.5 ? ` rotateZ(${b * 3}deg) rotateY(${b * 12}deg)` : "");
      }
      if (scene) scene.style.transform = `scale(${0.7 + 0.3 * ease(Math.min(t / 0.7, 1))})`;
      if (rings[0]) {
        rings[0].style.transform = `rotateX(72deg) scale(${0.35 + 0.8 * ease(Math.min(t / 0.45, 1))})`;
        rings[0].style.opacity = String(Math.max(0, 0.85 - t * 0.6));
      }
      if (rings[1]) {
        rings[1].style.transform = `rotateX(72deg) scale(${0.3 + 0.85 * ease(Math.min(Math.max(t - 0.08, 0) / 0.5, 1))})`;
        rings[1].style.opacity = String(Math.max(0, 0.5 - t * 0.4));
      }
      const wl = [1.35 / 5.2, 1.6 / 5.2, 1.85 / 5.2];
      words.forEach((w, i) => {
        if (!w) return;
        const wt = Math.min(Math.max((t - wl[i]) / 0.17, 0), 1);
        const e = 1 - Math.pow(1 - wt, 3);
        w.style.opacity = String(e);
        w.style.transform = `translateY(${(1 - e) * 26}px) rotateX(${(1 - e) * 75}deg)`;
      });
      if (sub) sub.style.opacity = String(Math.min(Math.max((t - 2.5 / 5.2) / 0.19, 0), 1));
      if (now - started < DUR && !done) raf = requestAnimationFrame(frame);
      else finish();
    }

    el.addEventListener("click", finish);
    raf = requestAnimationFrame(frame);
    outTimer = window.setTimeout(finish, DUR + 900);

    return () => {
      done = true;
      cancelAnimationFrame(raf);
      window.clearTimeout(outTimer);
      if (fade) window.clearInterval(fade);
      cleanup();
      el.remove();
    };
  }, []);

  return (
    <div className="portalIntro" id="portalIntro" role="presentation" data-module={module} ref={ref}>
      <style>{`
html.pintro-lock{overflow:hidden}
.portalIntro{position:fixed;inset:0;z-index:99999;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:1.4rem;background:radial-gradient(120% 90% at 50% 20%,#0d2a4d 0%,#071527 55%,#030b16 100%);cursor:pointer;overflow:hidden;perspective:1100px}
.portalIntro__scene{position:relative;width:190px;height:190px;transform-style:preserve-3d;will-change:transform}
.portalIntro__badge{position:absolute;inset:0;border-radius:50%;background:linear-gradient(150deg,#f8fbff,#cfe0f2 60%,#9fbcd8);box-shadow:0 24px 60px rgba(2,12,26,.55),0 0 0 1px rgba(255,255,255,.35) inset;display:flex;align-items:center;justify-content:center;will-change:transform,opacity}
.portalIntro__badge img{width:74%;height:74%;object-fit:contain;border-radius:50%}
.portalIntro__badge svg{width:78%;height:78%;filter:drop-shadow(0 10px 9px rgba(7,21,39,.22))}
.portalIntro__ring{position:absolute;inset:-26px;border-radius:50%;border:2px solid rgba(120,190,255,.5);opacity:.8}
.portalIntro__ring--second{inset:-48px;border-color:rgba(120,190,255,.22);opacity:.5}
.portalIntro__wordmark{display:flex;gap:.45em;font-size:clamp(1.5rem,6vw,2.4rem);font-weight:800;color:#eef6ff}
.portalIntro__word{display:inline-block;opacity:0;will-change:transform,opacity;text-shadow:0 2px 24px rgba(96,180,255,.4)}
.portalIntro__sub{margin:0;color:#8fbede;font-size:.95rem;letter-spacing:.18em;text-transform:uppercase;opacity:0}
.portalIntro__skip{position:absolute;right:18px;bottom:16px;background:rgba(255,255,255,.08);border:1px solid rgba(255,255,255,.25);color:#cfe4f6;padding:.45rem 1.1rem;border-radius:999px;font-size:.85rem;z-index:2}
.portalIntro[data-module="results"] .portalIntro__wordmark,.portalIntro[data-module="registry"] .portalIntro__wordmark{justify-content:center;flex-wrap:wrap;gap:.3em;text-align:center;padding:0 18px}
.portalIntro[data-module="results"] .portalIntro__sub,.portalIntro[data-module="registry"] .portalIntro__sub{padding:0 24px;font-size:clamp(.65rem,2.7vw,.95rem);letter-spacing:.12em;line-height:1.8;text-align:center}
`}</style>
      <div className="portalIntro__scene" id="pintroScene">
        <div className="portalIntro__ring" id="pintroRing1"></div>
        <div className="portalIntro__ring portalIntro__ring--second" id="pintroRing2"></div>
        <div className="portalIntro__badge" id="pintroBadge">
          {module === "results" ? (
            <svg viewBox="0 0 160 160" fill="none" aria-hidden="true">
              <rect x="35" y="15" width="92" height="125" rx="12" fill="#f8fbff" stroke="#507597" strokeWidth="3" />
              <path d="M52 36h57M52 46h34" stroke="#507597" strokeWidth="5" strokeLinecap="round" />
              <path d="M52 116V91h12v25M73 116V78h12v38M94 116V64h12v52" fill="#2b759b" />
              <path d="m49 81 24-15 17 3 22-17" stroke="#168775" strokeWidth="4" strokeLinecap="round" strokeLinejoin="round" />
              <circle cx="122" cy="123" r="24" fill="#168775" stroke="#d5f5eb" strokeWidth="3" />
              <path d="m111 123 8 8 14-17" stroke="white" strokeWidth="5" strokeLinecap="round" strokeLinejoin="round" />
            </svg>
          ) : module === "registry" ? (
            <svg viewBox="0 0 160 160" fill="none" aria-hidden="true">
              <path d="M19 45a9 9 0 0 1 9-9h35l12 13h58a9 9 0 0 1 9 9v68H19Z" fill="#507597" />
              <rect x="39" y="20" width="82" height="104" rx="9" fill="#f8fbff" stroke="#507597" strokeWidth="3" />
              <circle cx="63" cy="48" r="11" fill="#168775" />
              <path d="M47 76c0-18 32-18 32 0" fill="#168775" />
              <path d="M88 43h19M88 54h14M52 91h54M52 103h38" stroke="#507597" strokeWidth="5" strokeLinecap="round" />
              <path d="M15 99a8 8 0 0 1 8-8h114a8 8 0 0 1 8 8l-7 34H22Z" fill="#168775" stroke="#d5f5eb" strokeWidth="3" />
              <path d="M67 111h27" stroke="#d5f5eb" strokeWidth="5" strokeLinecap="round" />
            </svg>
          ) : <img src="/images/logo.webp" alt="" />}
        </div>
      </div>
      <div className="portalIntro__wordmark">
        <span className="portalIntro__word" id="pintroW1">{words[0]}</span>{" "}
        <span className="portalIntro__word" id="pintroW2">{words[1]}</span>{" "}
        {words[2] ? <span className="portalIntro__word" id="pintroW3">{words[2]}</span> : null}
      </div>
      <p className="portalIntro__sub" id="pintroSub">{subtitle}{module !== "staff" ? <><br />Way to Success · Ejigbo</> : null}</p>
      <button className="portalIntro__skip" type="button">Skip</button>
    </div>
  );
}
