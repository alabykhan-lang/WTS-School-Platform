
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";
import { createRequire } from "node:module";
import ts from "typescript";

const require = createRequire(import.meta.url);
const Module = require("node:module");
function loadTs(rel) {
  const path = new URL(rel, import.meta.url).pathname;
  const compiled = ts.transpileModule(readFileSync(path, "utf8"), {
    compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 },
  }).outputText;
  const loaded = new Module(path, require.main);
  loaded.filename = path;
  loaded.paths = Module._nodeModulePaths(new URL(".", import.meta.url).pathname);
  loaded._compile(compiled, path);
  return loaded.exports;
}
const { examSetupGate, examSetupQuestion } = loadTs("../../app/api/staff-assistant/_core.ts");
const { shouldSendOnEnter } = loadTs("../../app/_components/composerKeys.ts");

test("shift/touch enter never sends; desktop enter sends once", () => {
  assert.equal(shouldSendOnEnter({ key: "Enter" }), true);
  assert.equal(shouldSendOnEnter({ key: "Enter", shiftKey: true }), false);
  assert.equal(shouldSendOnEnter({ key: "Enter", shiftHeld: true }), false);
  // Android/Gboard: Shift is one-shot capitalisation, Enter arrives bare.
  assert.equal(shouldSendOnEnter({ key: "Enter", coarsePointer: true }), false);
  assert.equal(shouldSendOnEnter({ key: "Enter", isComposing: true }), false);
  assert.equal(shouldSendOnEnter({ key: "Enter", keyCode: 229 }), false);
  assert.equal(shouldSendOnEnter({ key: "a" }), false);
});

test("exam setup gate asks pattern before drafting", () => {
  const q = examSetupGate([{ role: "user", content: "I want to set exam questions" }]);
  assert.ok(q && q.includes("objectives only, theory only, or mixed"));
  assert.ok(q.includes("use defaults"));
  const q2 = examSetupGate([
    { role: "user", content: "I want to set exam questions" },
    { role: "assistant", content: "Which class and subject?" },
    { role: "user", content: "Commerce SS1" },
  ]);
  assert.ok(q2, "bare class/subject still gated");
});

test("gate releases on defaults, choices, or full specs", () => {
  const setup = examSetupQuestion();
  assert.equal(examSetupGate([
    { role: "user", content: "set exam questions" },
    { role: "assistant", content: setup },
    { role: "user", content: "SS1 Commerce CA1, use defaults" },
  ]), null);
  assert.equal(examSetupGate([
    { role: "user", content: "set exam questions" },
    { role: "assistant", content: setup },
    { role: "user", content: "Mixed: 20 objectives + 5 theory, 70 marks, weeks 1-6, medium with one tricky, practical, 2 hours" },
  ]), null);
  assert.equal(examSetupGate([
    { role: "user", content: "Draft SS2 Financial Accounting exam: theory only, 6 questions, 70 marks, weeks 1-10 topics, easy medium difficult tricky mix, practical reasoning, 2 hours" },
  ]), null);
});

test("gate ignores non-drafting and later chat", () => {
  assert.equal(examSetupGate([{ role: "user", content: "Which exam slots are assigned to me?" }]), null);
  assert.equal(examSetupGate([{ role: "user", content: "Hello" }]), null);
  assert.equal(examSetupGate([
    { role: "user", content: "set exam questions" },
    { role: "assistant", content: examSetupQuestion() },
    { role: "user", content: "use defaults" },
    { role: "assistant", content: "Here is the draft..." },
    { role: "user", content: "Thank you" },
  ]), null);
});
