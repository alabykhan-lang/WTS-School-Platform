// Source-only: no app imports or runtime execution.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { execFileSync } from 'node:child_process';
const root = new URL('../', import.meta.url);
const source = readFileSync(new URL('app/portal/help/page.tsx', root), 'utf8');
assert.match(source, /active immediately/i);
assert.match(source, /Management assigns your duties, classes, subjects and authorised module access later/);
assert.match(source, /Account activation does not allocate teaching responsibilities or grant management access/);
assert.doesNotMatch(source, /Pending Management Approval|Management approval is required before access|Wait for management approval/);
const baseline = execFileSync('git', ['show', 'c66dff1:app/portal/help/page.tsx'], { cwd: root, encoding: 'utf8' });
const expected = baseline
  .replace('Use New Staff Registration. Management approval is required before access is available.', 'Use New Staff Registration. After successful registration, your staff account is active immediately and you can sign in.')
  .replace('Registration received · Pending Management Approval', 'Signed in but no duties yet?')
  .replace('Wait for management approval. Pending registrations cannot open school modules.', 'Management assigns your duties, classes, subjects and authorised module access later. Account activation does not allocate teaching responsibilities or grant management access.');
assert.equal(source, expected, 'Only registration-help copy changes; routing and auth untouched');
console.log('STEP1 help source contracts passed (no runtime verification)');
