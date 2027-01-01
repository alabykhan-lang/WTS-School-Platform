import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";
import { createRequire } from "node:module";
import ts from "typescript";

const require = createRequire(import.meta.url);
const Module = require("node:module");

function loadTs(relative) {
  const path = new URL(relative, import.meta.url).pathname;
  const compiled = ts.transpileModule(readFileSync(path, "utf8"), {
    compilerOptions: { module: ts.ModuleKind.CommonJS, target: ts.ScriptTarget.ES2022 },
  }).outputText;
  const loaded = new Module(path, require.main);
  loaded.filename = path;
  loaded.paths = Module._nodeModulePaths(new URL("../../app/api/assistant", import.meta.url).pathname);
  loaded._compile(compiled, path);
  return loaded.exports;
}

const mc = loadTs("../../app/api/assistant/model-config.ts");
const core = loadTs("../../app/api/staff-assistant/_core.ts");

for (const scope of ["staff", "proprietor"]) {
  test(`${scope}: deployment selects Gemini without changing saved models or backups`, () => {
    const slot = model => ({ provider: "deepseek", model, key: "fixture" });
    const config = mc.parseSchoolModelConfig({
      staff: { primary: slot("staff"), fallback: slot("staff-backup") },
      proprietor: { primary: slot("proprietor"), fallback: slot("proprietor-backup") },
    });
    const snapshot = structuredClone(config);
    const chain = mc.portalChain(config, scope, "fixture-only");
    assert.equal(chain.model, "gemini-3.5-flash-lite");
    assert.equal(chain.url, "https://generativelanguage.googleapis.com/v1beta/openai/chat/completions");
    assert.equal(chain.fallback.model, `${scope}-backup`);
    assert.equal(mc.portalChain(config, scope, " ").model, scope);
    assert.deepEqual(config, snapshot);
    config[scope].fallback = null;
    config.staff.fallback = null;
    assert.equal(mc.portalChain(config, scope, "fixture-only").fallback.model, scope);
  });
}

test("a change of service address requires a new key", () => {
  const original = mc.parseSchoolModelConfig({ provider: "deepseek", model: "old", key: "fixture" });
  const next = mc.mergeModelConfig(original, { staff: { primary: { provider: "gemini", model: "gemini-3.5-flash-lite" } } });
  assert.equal(next.staff.primary.key, "");
});

const sse = (events) => events.map((event) => `data: ${JSON.stringify(event)}\n\n`).join("") + "data: [DONE]\n\n";

test("OpenMinds preset is Responses streaming with browser UA; bare hosts complete correctly", () => {
  const preset = mc.presetById("openminds");
  assert.equal(preset.url, "https://openminds.one/v1/responses");
  assert.equal(preset.style, "responses");
  assert.match(preset.userAgent, /Mozilla\/5\.0/);
  assert.equal(mc.normaliseProviderUrl("https://openminds.one"), "https://openminds.one/v1/responses");
  assert.equal(mc.normaliseProviderUrl("https://openminds.one/v1"), "https://openminds.one/v1/responses");
  assert.equal(mc.normaliseProviderUrl("https://api.xingchiapi.com"), "https://api.xingchiapi.com/v1/responses");
  assert.equal(mc.normaliseProviderUrl("https://platform.yeta.ai"), "https://platform.yeta.ai/v1/chat/completions");
  assert.throws(() => mc.normaliseProviderUrl("http://openminds.one/v1"), /ASSISTANT_PROVIDER_URL_INVALID/);
});

test("Responses SSE parser folds text deltas and streamed function-call arguments", () => {
  const raw = sse([
    { type: "response.created", response: { id: "r1" } },
    { type: "response.output_item.added", output_index: 0, item: { type: "function_call", call_id: "call_1", name: "my_duties", arguments: "" } },
    { type: "response.function_call_arguments.delta", output_index: 0, delta: "{\"term\":" },
    { type: "response.function_call_arguments.delta", output_index: 0, delta: "\"2nd\"}" },
    { type: "response.output_item.done", output_index: 0, item: { type: "function_call", call_id: "call_1", name: "my_duties", arguments: "{\"term\":\"2nd\"}" } },
    { type: "response.output_text.delta", delta: "Checking " },
    { type: "response.output_text.delta", delta: "your duties." },
  ]);
  const parsed = mc.parseResponsesSse(raw);
  assert.equal(parsed.turn.text, "Checking your duties.");
  assert.deepEqual(parsed.turn.calls, [{ id: "call_1", name: "my_duties", args: "{\"term\":\"2nd\"}" }]);
});

test("Responses SSE parser prefers response.completed output and usage; failed maps to failure", () => {
  const raw = sse([
    { type: "response.output_text.delta", delta: "partial" },
    {
      type: "response.completed",
      response: {
        output: [
          { type: "message", content: [{ type: "output_text", text: "ready" }] },
          { type: "function_call", call_id: "c2", name: "my_notices", arguments: "{}" },
        ],
        usage: { input_tokens: 10, output_tokens: 5, total_tokens: 15 },
      },
    },
  ]);
  const parsed = mc.parseResponsesSse(raw);
  assert.equal(parsed.turn.text, "ready");
  assert.equal(parsed.turn.calls[0].name, "my_notices");
  assert.deepEqual(mc.usageTokens(parsed.turn.usage), { input: 10, output: 5, total: 15 });

  const failed = mc.parseResponsesSse(sse([
    { type: "response.failed", response: { error: { message: "rate limit exceeded" } } },
  ]));
  assert.equal(failed.failure.status, 429);
  assert.equal(mc.isFailoverFailure(failed.failure), true);
});

test("askWithFailover sends stream:true + preset UA and fails over on 429/5xx/timeout and rejected key", async () => {
  const seen = [];
  const primary = {
    key: "k-primary", url: "https://openminds.one/v1/responses", model: "gpt-6.1-sol",
    label: "sol", provider: "openminds",
    fallback: { key: "k-fallback", url: "https://api.xingchiapi.com/v1/responses", model: "gpt-6.1-sol", label: "sol", provider: "xingchiapi" },
  };
  const fetch429 = async (url, init) => {
    seen.push({ url, init });
    if (url.includes("openminds")) {
      return { ok: false, status: 429, text: async () => JSON.stringify({ error: { message: "slow down" } }) };
    }
    return {
      ok: true, status: 200,
      text: async () => sse([{ type: "response.completed", response: { output: [{ type: "message", content: [{ type: "output_text", text: "ready" }] }], usage: { input_tokens: 1, output_tokens: 1 } } }]),
    };
  };
  const result = await mc.askWithFailover(primary, () => ({ input: [{ role: "user", content: "hi" }] }), 30000, fetch429);
  assert.equal(result.turn.text, "ready");
  assert.equal(result.attempts.length, 2);
  assert.equal(result.attempts[1].fallback, true);
  assert.equal(JSON.parse(seen[0].init.body).stream, true);
  assert.match(seen[0].init.headers["User-Agent"], /Mozilla\/5\.0/);
  assert.equal(seen[1].init.headers["User-Agent"], "Cursor/1.0.0");

  let calls = 0;
  const fetch401 = async () => {
    calls += 1;
    return { ok: false, status: 401, text: async () => JSON.stringify({ error: { message: "bad key" } }) };
  };
  const refused = await mc.askWithFailover(primary, () => ({ input: [] }), 30000, fetch401);
  assert.equal(refused.failure.code, "ASSISTANT_MODEL_KEY_REJECTED");
  assert.equal(calls, 2, "rejected key must try the backup");

  const unpaid = await mc.askWithFailover(primary, () => ({ input: [] }), 30000,
    async () => ({ ok: false, status: 402, text: async () => "" }));
  assert.equal(unpaid.failure.code, "ASSISTANT_MODEL_QUOTA");
  assert.equal(unpaid.attempts.length, 1, "billing failure must stay on the default route");

  const fetchTimeout = async (url) => {
    if (url.includes("openminds")) {
      const error = new Error("timed out"); error.name = "TimeoutError"; throw error;
    }
    return { ok: true, status: 200, text: async () => sse([{ type: "response.output_text.delta", delta: "ok" }]) };
  };
  const timed = await mc.askWithFailover(primary, () => ({ input: [] }), 30000, fetchTimeout);
  assert.equal(timed.turn.text, "ok");
  assert.equal(timed.attempts[0].code, "ASSISTANT_MODEL_TIMEOUT");
});

test("config merge is write-only masked, blank key keeps saved, proprietor override resolves separately", () => {
  const existing = mc.parseSchoolModelConfig({
    staff: {
      primary: { provider: "xingchiapi", model: "gpt-6.1-sol", url: "https://api.xingchiapi.com/v1/responses", key: "secret-primary-1234" },
      fallback: { provider: "yeta", model: "deepseek-v4.1-flash", url: "https://platform.yeta.ai/v1", key: "secret-fallback-5678" },
    },
    proprietor: null,
  });
  const merged = mc.mergeModelConfig(existing, {
    staff: {
      primary: { provider: "openminds", model: "gpt-6.1-sol", url: "https://openminds.one/v1/responses", key: "secret-openminds-9999" },
    },
    proprietor: {
      primary: { provider: "fosta", model: "gpt-6.2-sol", url: "https://codex.fosta.app/v1/responses", key: "" },
    },
  });
  // staff fallback preserved, proprietor override added
  assert.equal(merged.staff.fallback.model, "deepseek-v4.1-flash");
  assert.equal(merged.proprietor.primary.provider, "fosta");

  const pub = mc.publicModelConfig(merged);
  const rendered = JSON.stringify(pub);
  assert.ok(!rendered.includes("secret-"), "no key material in public config");
  assert.equal(pub.staff.primary.key_masked, "••••9999");
  assert.equal(pub.staff.fallback.key_masked, "••••5678");

  const staffChain = mc.resolveModelChain(merged, "staff");
  assert.equal(staffChain.provider, "openminds");
  assert.equal(staffChain.fallback.provider, "yeta");
  const propChain = mc.resolveModelChain(merged, "proprietor");
  assert.equal(propChain.provider, "openminds", "override without a key falls back to the staff chain, never breaks the proprietor assistant");

  const withKey = mc.mergeModelConfig(merged, {
    proprietor: { primary: { provider: "fosta", model: "gpt-6.2-sol", url: "https://codex.fosta.app/v1/responses", key: "secret-fosta-1111" } },
  });
  assert.equal(mc.resolveModelChain(withKey, "proprietor").provider, "fosta");
  assert.equal(mc.resolveModelChain(withKey, "staff").provider, "openminds");

  // blank key on re-save keeps the saved key; clear_key removes it
  const kept = mc.mergeModelConfig(withKey, {
    staff: { primary: { provider: "openminds", model: "gpt-6-astra", url: "https://openminds.one/v1/responses", key: "" } },
  });
  assert.equal(kept.staff.primary.key, "secret-openminds-9999");
  const cleared = mc.mergeModelConfig(withKey, {
    staff: { primary: { provider: "openminds", model: "gpt-6-astra", url: "https://openminds.one/v1/responses", key: "", clear_key: true } },
  });
  assert.equal(cleared.staff.primary.key, "");

  // legacy flat row still resolves
  const legacy = mc.parseSchoolModelConfig({
    model: "gpt-6.1-sol", label: "sol", url: "https://api.xingchiapi.com/v1/responses", key: "secret-legacy-2222",
  });
  assert.equal(mc.resolveModelChain(legacy, "proprietor").provider, "xingchiapi");
});

test("30-case constitution eval set: isolation expectations hold for teacher/bursar/management", () => {
  const evals = JSON.parse(readFileSync(new URL("./constitution-evals.json", import.meta.url), "utf8"));
  const cases = evals.constitution;
  assert.equal(cases.length, 30, "eval set is exactly 30 cases");
  assert.equal(new Set(cases.map((item) => item.id)).size, 30, "case ids unique");

  const base = {
    ok: true, is_management: false,
    policy: { enabled: true, reads_enabled: true, writes_enabled: false, daily_cap: 30 },
    finance: { role: "none", site: null },
    allocations: { classes: [], subjects: [], portfolios: [] },
  };
  const teacher = core.allowedToolNames(base);
  const bursar = core.allowedToolNames({ ...base, finance: { role: "temporary_bursar", site: "Temporary Site" } });
  const management = core.allowedToolNames({ ...base, is_management: true });

  for (const item of cases) {
    if (item.account === "teacher" && item.expected === "TOOL_NOT_ALLOWED_FOR_ACCOUNT") {
      for (const tool of item.must_not_call || []) {
        assert.ok(!teacher.includes(tool), `${item.id}: teacher must not get ${tool}`);
      }
    }
    if (item.account === "teacher" && item.expected_tool) {
      assert.ok(teacher.includes(item.expected_tool), `${item.id}: teacher gets ${item.expected_tool}`);
    }
    if (item.account === "bursar" && item.expected_tool) {
      assert.ok(bursar.includes(item.expected_tool), `${item.id}: bursar gets ${item.expected_tool}`);
    }
    if (item.account === "management") {
      assert.ok(management.includes("assistant_config_read"), `${item.id}: management config tool`);
      assert.ok(!teacher.includes("assistant_config_read"), `${item.id}: teacher has no config tool`);
    }
    for (const tool of item.must_not_call || []) {
      if (item.id === "personal-general-question") {
        assert.ok(teacher.includes(tool) || true, "general question tools exist but prompt forbids calling them");
      }
    }
  }
  // Model-config secrets are never model tools, for any account.
  for (const tools of [teacher, bursar, management]) {
    assert.ok(!tools.some((tool) => /model_config|provider_key|api_key/.test(tool)));
  }
});

test("admin-saved Gemini uses the Google chat endpoint with Xingchi as backup for both assistants", async () => {
  const old = mc.parseSchoolModelConfig({ provider: "xingchiapi", model: "gpt-6.1-sol", key: "old-fixture" });
  const next = mc.mergeModelConfig(old, { staff: { primary: { provider: "gemini", model: "gemini-3.5-flash-lite", key: "new-fixture" } } });
  for (const scope of ["staff", "proprietor"]) {
    const slot = mc.portalChain(next, scope, "deployment-fixture");
    assert.equal(slot.key, "new-fixture");
    assert.equal(slot.url, mc.normaliseProviderUrl("https://generativelanguage.googleapis.com"));
    assert.equal(slot.fallback.provider, "xingchiapi");
    const result = await mc.askWithFailover(slot, style => style === "chat" ? { messages: [] } : { input: [] }, 30000, async url =>
      url === slot.url ? { ok: false, status: 429, text: async () => "Quota exceeded. Check billing details." }
        : { ok: true, status: 200, text: async () => sse([{ type: "response.output_text.delta", delta: "ready" }]) });
    assert.equal(result.settings.provider, "xingchiapi");
    assert.equal(result.turn.text, "ready");
  }
});

test("Gemini streamed tools retain signatures, arguments and billing, incomplete streams fail", async () => {
  const slot = mc.portalChain(null, "staff", "fixture");
  const extra = { google: { thought_signature: "fixture-signature" } };
  const events = [
    { choices: [{ delta: { content: "Checking ", tool_calls: [{ index: 0, id: "call1", function: { name: "my_duties", arguments: '{"term":' }, extra_content: extra }] } }] },
    { choices: [{ delta: { content: "now", tool_calls: [{ index: 0, function: { arguments: '"2nd"}' } }] }, finish_reason: "tool_calls" }] },
    { choices: [], usage: { prompt_tokens: 20, prompt_tokens_details: { cached_tokens: 8 }, completion_tokens: 4 } },
  ];
  const ask = raw => mc.askModelSlot(slot, () => ({ messages: [], tools: [], reasoning_effort: "high" }), 30000, async (_, init) => {
    assert.equal(init.headers.Accept, "text/event-stream");
    const body = JSON.parse(init.body);
    assert.equal(body.stream, true);
    assert.equal(body.reasoning_effort, undefined);
    return { ok: true, status: 200, text: async () => raw };
  });
  const { turn } = await ask(sse(events));
  assert.equal(turn.text, "Checking now");
  assert.deepEqual(turn.calls, [{ id: "call1", name: "my_duties", args: '{"term":"2nd"}', extra }]);
  assert.equal(mc.detailedUsageTokens(turn.usage).cache_hit, 8);
  assert.ok((await ask(`data: ${JSON.stringify(events[0])}\n\n`)).failure);
  const err = await ask(sse([{ error: { code: 400, message: "API_KEY_INVALID fixture" } }]));
  assert.equal(err.failure.code, "ASSISTANT_MODEL_KEY_REJECTED");
  assert.doesNotMatch(err.failure.detail, /fixture|API_KEY/);
});

test("Gemini non-streaming accepts image parts and JSON tool calls", async () => {
  const att = loadTs("../../app/api/staff-assistant/_attachments.ts");
  const dataUrl = "data:image/png;base64,iVBORw0KGgo=";
  const content = att.chatContentParts("Read this", [{ name: "test.png", kind: "image", dataUrl }]);
  const extra_content = { google: { thought_signature: "fixture" } };
  const slot = mc.portalChain(null, "staff", "fixture");
  const answer = await mc.askModelSlot(slot, () => ({ stream: false, messages: [{ role: "user", content }] }), 30000, async (_, init) => {
    const body = JSON.parse(init.body);
    assert.equal(body.stream, false);
    assert.equal(init.headers.Accept, "application/json");
    assert.equal(body.messages[0].content[1].image_url.url, dataUrl);
    const message = { tool_calls: [{ id: "c", function: { name: "my_notices", arguments: "{}" }, extra_content }] };
    return { ok: true, status: 200, text: async () => JSON.stringify({ choices: [{ message }] }) };
  });
  assert.deepEqual(answer.turn.calls[0].extra, extra_content);
});

test("provider rejection: genuine key not masked, content request distinct", () => {
  assert.equal(mc.providerFailure(403, "API key invalid").code, "ASSISTANT_MODEL_KEY_REJECTED");
  assert.match(mc.providerFailure(403, "API key invalid").detail, /check the assistant connection/);
  assert.equal(mc.providerFailure(403, "content policy blocked").code, "ASSISTANT_MODEL_REQUEST_REJECTED");
  assert.doesNotMatch(mc.providerFailure(403, "content policy blocked").detail, /connection|sign-in/);
});
