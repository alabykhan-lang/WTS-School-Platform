import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import vm from "node:vm";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
const source = await read("app/_components/ProprietorAssistant.tsx");
const start = source.indexOf("  async function signOut() {");
assert.ok(start > 0);
const handler = source.slice(start, source.indexOf("\n  if (!config)", start));

async function exercise({ status = true, ok = true, rejects = false, signingOut = false } = {}) {
  const calls = [];
  const context = {
    signingOut,
    setSigningOut: (value) => calls.push(["busy", value]),
    setSignOutError: (value) => calls.push(["error", value]),
    AbortSignal,
    fetch: async (url, options) => {
      calls.push(["request", url, options.method, options.credentials, JSON.parse(options.body)]);
      if (rejects) throw new Error("offline");
      return { ok: status, json: async () => ({ ok }) };
    },
    stopCamera: () => calls.push(["camera", "stopped"]),
    window: { location: { replace: (url) => calls.push(["redirect", url]) } },
  };
  await vm.runInNewContext(`${handler}\nsignOut()`, context);
  return calls;
}

const success = await exercise();
assert.deepEqual(success.find(([kind]) => kind === "request"), [
  "request", "/api/workspace-session", "POST", "same-origin", { action: "logout" },
]);
assert.deepEqual(success.at(-1), ["redirect", "/portal/sign-in?return_to=%2Fassistant"]);
assert.ok(success.some(([kind]) => kind === "camera"));
for (const failure of [{ status: false }, { ok: false }, { rejects: true }]) {
  const calls = await exercise(failure);
  assert.equal(calls.some(([kind]) => kind === "redirect"), false);
  assert.ok(calls.some(([kind, value]) => kind === "error" && /Could not sign out/.test(value)));
  assert.deepEqual(calls.at(-1), ["busy", false]);
}
assert.deepEqual(await exercise({ signingOut: true }), []);
assert.doesNotMatch(handler, /localStorage\.(clear|removeItem)/);
assert.match(source, /className="assistantTopActions">\s*<button[^>]*className="assistantSignOut"/);
assert.match(source, /assistantSidebarFoot[\s\S]*onClick=\{\(\) => void signOut\(\)\}/);

const native = await read("staff-android-app/src/main/java/com/waytosuccess/staffportal/MainActivity.java");
assert.match(native, /FrameLayout content = new FrameLayout\(this\)/);
assert.match(native, /content\.setOnApplyWindowInsetsListener/);
assert.doesNotMatch(native, /web\.setOnApplyWindowInsetsListener/);
assert.match(native, /setDecorFitsSystemWindows\(false\)/);
assert.match(native, /WindowInsets\.Type\.systemBars\(\)[\s\S]*WindowInsets\.Type\.displayCutout\(\)[\s\S]*WindowInsets\.Type\.ime\(\)/);
assert.match(native, /view\.setPadding\(safe\.left, safe\.top, safe\.right, safe\.bottom\)/);
assert.match(native, /return WindowInsets\.CONSUMED/);
assert.match(native, /content\.addView\(web/);
assert.match(await read("staff-android-app/src/main/AndroidManifest.xml"), /windowSoftInputMode="adjustResize"/);
const css = await read("app/workspace.css");
for (const selector of ["wts-global-bottom-nav", "wts-global-portal-nav"]) {
  const block = css.slice(css.indexOf(`.${selector} {`)).split("}")[0];
  assert.match(block, /height: calc\(var\(--wts-bar-h, 46px\) \+ env\(safe-area-inset-bottom, 0px\)\)/);
  assert.match(block, /padding: 0 env\(safe-area-inset-right, 0px\) env\(safe-area-inset-bottom, 0px\)/);
}
console.log("Mobile system-bar clearance and chat sign-out success/failure checks passed");
