// Static contracts only. Never import the application or contact Supabase.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
const source = path => readFileSync(new URL(`../app/${path}`, import.meta.url), "utf8");
const workspace = source("_components/StaffPortalClient.tsx");
const login = source("_components/PortalSignIn.tsx");
for (const page of [login, workspace]) {
  assert.ok(page.includes("useResumptionStatus()"), "both surfaces need fresh calendar data");
  assert.ok(page.includes("<ResumptionStatus"));
}
assert.doesNotMatch(workspace, /summary\?\.academic_context/);
const analysis = source("_components/TermAnalysis.tsx");
assert.doesNotMatch(analysis, /data\??\.current_(session|term)/);
assert.ok(analysis.includes("item.academic_session === status.academic_session && item.term === status.term"));
const route = source("api/resumption-status/route.ts");
assert.ok(route.includes('"school_resumption_status", {},'));
assert.ok(route.includes("Number.isSafeInteger(days)"));
assert.ok(route.includes("{ academic_session, term, days, today, switched }, { headers }"));
assert.ok(route.includes("noStoreHeaders()") && route.includes("status: 503"));
assert.doesNotMatch(route, /workspaceSession|cookies\(|request\.|SERVICE_ROLE/);
const ui = source("_components/ResumptionStatus.tsx");
for (const fragment of ['cache: "no-store"', 'credentials: "omit"', 'visibilitychange', 'pageshow',
  'setTimeout', 'setUTCHours(23, 0, 0, 0)', 'setStatus(null)', 'signal.aborted',
  'status.today', 'Resumption is today — 2nd Term', '!status.switched && status.days > 0',
  '2nd Term begins in ${status.days} ${status.days === 1 ? "day" : "days"}', 'status.academic_session', 'status.term']) {
  assert.ok(ui.includes(fragment), fragment);
}
assert.ok(ui.indexOf('status.today') < ui.indexOf('!status.switched'));
console.log("Portal resumption source contracts passed");
