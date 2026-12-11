import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

// Source-only regression check: do not launch the app, browser, or WebView.
const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
const intro = await read("app/_components/PortalIntro.tsx");
assert.match(intro, /export function PortalIntro\([^]*?module\?: WorkspaceEntryModule/,
  "Preserve the optional module prop API for existing callers");
assert.match(intro, /\) \{\s*return null;\s*\}/,
  "Every module, including staff, results and registry, must render no cover");
assert.doesNotMatch(intro, /useEffect|useRef|pintro-lock|requestAnimationFrame|setTimeout|setInterval|AnimatedPortalIntro|<div|<style/,
  "No module may mount decorative markup, animation, timers or scroll locks");

const portal = await read("app/_components/StaffPortalClient.tsx");
assert.match(portal, /if \(checking\) \{\s*return <main[^]*?className="staffPortalLoading"[^]*?\n  \}/,
  "The real workspace loading screen must remain conditional on checking");
assert.doesNotMatch(portal, /<PortalIntro/,
  "The loaded staff dashboard must not mount a decorative intro");

const native = await read("staff-android-app/src/main/java/com/waytosuccess/staffportal/MainActivity.java");
assert.match(native, /setOnExitAnimationListener\(splash -> splash.remove\(\)\)/);
assert.match(native, /onPageCommitVisible\([^]*?dismissLaunchBackground\(view\)/,
  "Native branding must give way when real page pixels appear");
console.log("Staff splash source contract passed (no app/browser runtime).");
