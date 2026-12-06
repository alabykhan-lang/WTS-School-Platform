import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { NextRequest } from "next/server";
import { middleware } from "../middleware";
import { safeWorkspaceReturnTo, workspaceSignInHref } from "../data/workspace-return";

const origin = "https://wts-school-platform.vercel.app";
for (const value of [null, "", "https://example.invalid/assistant", "//example.invalid/workspace", "javascript:alert(1)", "/assistant-other", "/portal/sign-in"]) {
  assert.equal(safeWorkspaceReturnTo(value, origin), "/workspace", `unsafe or absent return: ${value}`);
}
for (const value of ["/workspace", "/assistant", "/assistant?chat=test-chat&job=test-job", "/api/sso/authorize?client_id=results&state=test"]) {
  assert.equal(safeWorkspaceReturnTo(value, origin), value);
}
assert.equal(workspaceSignInHref("/assistant?chat=test-chat"), "/portal/sign-in?return_to=%2Fassistant%3Fchat%3Dtest-chat");

for (const path of ["/", "/index.html", "/portal"]) {
  for (const signedIn of [false, true]) {
    const request = new NextRequest(`https://portal.waytosuccessschools.com${path}`, {
      headers: { host: "portal.waytosuccessschools.com", ...(signedIn ? { cookie: "wts_school_workspace_session=test" } : {}) },
    });
    const response = middleware(request);
    const target = new URL(response.headers.get("x-middleware-rewrite")!);
    assert.equal(target.pathname, signedIn ? "/workspace" : "/portal/sign-in");
    if (!signedIn) assert.equal(target.searchParams.get("return_to"), "/workspace");
  }
}
for (const path of ["/assistant", "/assistant?chat=test-chat", "/workspace"]) {
  const response = middleware(new NextRequest(`${origin}${path}`, { headers: { host: "wts-school-platform.vercel.app" } }));
  assert.equal(response.headers.get("x-middleware-rewrite"), null, "explicit entry points must not be rewritten");
}

const read = (path: string) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
for (const path of ["app/_components/PortalSignIn.tsx", "app/_components/PortalWorkspaceClient.tsx"]) {
  const source = await read(path);
  assert.match(source, /useState\("\/workspace"\)/);
  assert.match(source, /safeWorkspaceReturnTo\(query\.get\("return_to"\), window\.location\.origin\)/);
  assert.match(source, /window\.location\.assign\(returnTo\)/);
}
for (const path of ["app/portal/account-recovery/page.tsx", "app/portal/register/page.tsx", "app/portal/help/page.tsx"]) {
  const source = await read(path);
  assert.match(source, /safeWorkspaceReturnTo/);
  assert.match(source, /workspaceSignInHref\(returnTo\)/);
}
assert.match(await read("app/assistant/page.tsx"), /return_to=%2Fassistant/);
const staffGradle = await read("staff-android-app/build.gradle");
const chatGradle = await read("android-app/build.gradle");
assert.match(staffGradle, /applicationId "com\.waytosuccess\.staffportal"/);
assert.match(chatGradle, /applicationId "com\.waytosuccess\.proprietorassistant"/);
const staff = await read("staff-android-app/src/main/java/com/waytosuccess/staffportal/MainActivity.java");
const chat = await read("android-app/src/main/java/com/waytosuccess/proprietorassistant/MainActivity.java");
assert.match(staff, /HOME = "https:\/\/wts-school-platform\.vercel\.app\/workspace"/);
assert.match(staff, /if \(isAssistant\(uri\)\)/);
assert.match(chat, /HOME = "https:\/\/" \+ HOST \+ "\/assistant"/);
assert.match(chat, /assistantNavigationTarget/);
assert.match(chat, /appendQueryParameter\("return_to", "\/assistant"\)/);
assert.match(await read("app/staff-app/page.tsx"), /WTS-Staff-Portal-v2\.3\.8\.apk/);
assert.match(await read("app/assistant-app/page.tsx"), /WTS-Proprietor-Assistant-v1\.3\.7\.apk/);
console.log("Staff and assistant entry-routing contract passed");
