// Source-only contracts: no application imports, runtime, DOM, APIs or DB.
import assert from 'node:assert/strict';
import { existsSync, readFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
const root = new URL('../', import.meta.url);
const read = path => readFileSync(new URL(path, root), 'utf8');
const baseline = path => execFileSync('git', ['show', `c66dff1:${path}`], { cwd: root, encoding: 'utf8' });
assert.ok(existsSync(new URL('data/class-display.ts', root)), 'display-only class formatter must exist');
const helper = read('data/class-display.ts');
assert.match(helper, /export function classDisplayLabel/);
assert.match(helper, /arts\|science\|business\|general/);
assert.match(helper, /if \(identity === "ss1-general"\) return "SS 1";/, 'unified SS1 uses its presentation label');
assert.match(helper, /if \(identity === "ss1-commercial"\) return "SS 1 Business";/, 'historical commercial key displays Business');
for (const label of ['KG', 'Nursery', 'Primary', 'JSS', 'SS', 'Creche']) assert.ok(helper.includes(`"${label}"`));
assert.doesNotMatch(helper, /fetch\(|localStorage|class_key\s*=/);
const cases = [
  ['app/_components/StaffPortalClient.tsx', [
    ['assignment.class_name || assignment.display_name || assignment.class_key || "Class assignment"', 'classDisplayLabel(assignment.class_key, assignment.class_name || assignment.display_name)'],
    ['{assignment.class_name || assignment.class_key}</small>', '{classDisplayLabel(assignment.class_key, assignment.class_name)}</small>'],
  ]],
  ['app/_components/PortalWorkspaceClient.tsx', [
    ['{overview.class_name || overview.class_key}', '{classDisplayLabel(overview.class_key, overview.class_name)}'],
    ['{overview.class_key}</span>', '{classDisplayLabel(overview.class_key, overview.class_name)}</span>'],
    ['{assignment.class_name || assignment.class_key}', '{classDisplayLabel(assignment.class_key, assignment.class_name)}'],
  ]],
  ['app/_components/TermAnalysis.tsx', [
    ['a.class_name || item.class_key', 'classDisplayLabel(item.class_key, a.class_name)'],
  ]],
];
for (const [path, replacements] of cases) {
  let expected = baseline(path).replace('import Link from "next/link";', 'import Link from "next/link";\nimport { classDisplayLabel } from "../../data/class-display";');
  for (const [before, after] of replacements) {
    assert.ok(expected.includes(before), `${path}: baseline display expression exists`);
    expected = expected.replaceAll(before, after);
  }
  // Full-file equality prohibits auth, request/payload, analysis or other semantic edits.
  assert.equal(read(path), expected, `${path}: only class-label substitutions allowed; original keys/payloads and analysis logic preserved`);
}
console.log('STEP1 platform display source contracts passed (no runtime verification)');
