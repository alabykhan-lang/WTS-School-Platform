// Source-only: no app imports or runtime execution.
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
const root = new URL('../', import.meta.url);
const source = readFileSync(new URL('app/portal/help/page.tsx', root), 'utf8');
assert.doesNotMatch(source, /active immediately/i);
assert.match(source, /waiting list.*sign in only after management approves/);
assert.match(source, /Management assigns your duties, classes, subjects and authorised module access later/);
assert.match(source, /Account activation does not allocate teaching responsibilities or grant management access/);
assert.match(source, /workspaceSignInHref\(returnTo\)/);
assert.match(source, /\/portal\/register\?\$\{helpQuery\}/);
assert.match(source, /\/portal\/account-recovery\?\$\{helpQuery\}/);
console.log('STEP1 help source contracts passed (no runtime verification)');
