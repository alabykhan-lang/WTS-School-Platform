// Source-only contracts: never import or execute the application.
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const source = await readFile(new URL("../app/api/assistant/engine.ts", import.meta.url), "utf8");
const section = (start, end) => {
  const from = source.indexOf(start);
  assert.notEqual(from, -1, `missing ${start}`);
  const until = source.indexOf(end, from + start.length);
  assert.notEqual(until, -1, `missing end ${end}`);
  return source.slice(from, until);
};
const gate = section("export async function assertResultsReportOutput(", "export async function results(");
assert.match(gate, /const identity = await call\("identity.context", \{\}\);/);
assert.match(gate, /if \(identity\?\.ok !== true\) throw new IdentityApiError\(/);
assert.match(gate, /const permissions = Array\.isArray\(identity\.permissions\) \? identity\.permissions : \[\];/);
assert.match(gate, /const management = permissions\.includes\("results.manage"\);/);
assert.match(gate, /const developer = identity\.access_role === "system_owner" \|\| identity\.access_role === "developer";/);
assert.match(gate, /if \(!management && !developer\) throw new IdentityApiError\("RESULT_TEACHER_REPORT_OUTPUT_DENIED", 403\);/);
// Positive exemptions only: teacher write grants, report/export permissions, broad
// reads, institutional role and absent teacher_restricted must never imply output.
assert.doesNotMatch(gate, /current\.context|management_access|authorityIsAdmin|ownerAccount|result_write_enabled|teacher_restricted|report_cards\.|results\.export|display_role|result_user/);
assert.equal((gate.match(/await call\(/g) || []).length, 1);
const report = section("export async function reportCard(", "export type Usage =");
const document = section("export async function cardDocument(", "export async function GET(");
for (const [name, body] of [["reportCard", report], ["cardDocument", document]]) {
  assert.match(body, /const call = await openResults\(current\);\s*await assertResultsReportOutput\(call\);/, `${name} must gate the same minted session`);
  const gateAt = body.indexOf("await assertResultsReportOutput(call);");
  for (const marker of ["withAcademicContext(current", 'call("context.set"', '"read.result_summary"', '"read.students"', '"read.traits"', '"read.remarks"']) {
    const at = body.indexOf(marker);
    if (at !== -1) assert.ok(gateAt < at, `${name} gates before ${marker}`);
  }
  assert.equal((body.match(/await openResults\(current\)/g) || []).length, 1, `${name} cannot switch Results identities after its gate`);
  assert.equal((body.match(/await assertResultsReportOutput\(call\)/g) || []).length, 1);
}
assert.ok(report.indexOf("await assertResultsReportOutput(call);") < report.indexOf("await registry(current"));
assert.ok(document.indexOf("await assertResultsReportOutput(call);") < document.indexOf("const params ="));
// All output modes must remain downstream of the unconditional gate.
for (const marker of ['params.get("format") === "pdf"', "await cardPdf(", "cardPage(data", 'params.get("download")', 'params.get("print")']) {
  assert.ok(document.indexOf(marker) > document.indexOf("await assertResultsReportOutput(call);"), marker);
}
const get = section("export async function GET(", "export async function POST(");
assert.match(get, /catch \(caught\) \{\s*if \(caught instanceof IdentityApiError\) throw caught;\s*const failure = caught instanceof CardProblem/);
assert.match(get, /return resultErrorResponse\(caught\);/);
console.log("PASS: card identity denial escapes the HTML status-200 error fallback (source only)");
console.log("PASS: both reconstruction paths gate before broad reads and every output mode (source only)");
console.log("PASS: fresh Results identity, strict success and management/developer-only exemptions (source only)");
