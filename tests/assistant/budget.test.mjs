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

const budget = loadTs("../../app/api/assistant/budget.ts");
const mc = loadTs("../../app/api/assistant/model-config.ts");

const REF = { provider: "fosta", model: "gpt-6.2-sol" };

function roster26(state) {
  const accounts = [
    { person_id: "prop", name: "Proprietor", designation: "Proprietor" },
    { person_id: "vp", name: "Vice Principal", designation: "Vice Principal" },
    { person_id: "bur1", name: "Bursar One", designation: "Bursar" },
    { person_id: "bur2", name: "Bursar Two", designation: "Bursar" },
    ...Array.from({ length: 22 }, (_, i) => ({
      person_id: `t${i + 1}`, name: `Teacher ${i + 1}`, designation: "Teacher",
    })),
  ];
  budget.syncRoster(state, accounts, true);
  return accounts;
}

test("pricing: DeepSeek cache hit/miss, unknown model never zero, cache tokens parsed", () => {
  const state = budget.defaultBudgetState();
  const flash = budget.costForUsage(state, "deepseek", "deepseek-v4.1-flash", {
    input: 1_000_000, cache_hit: 200_000, output: 100_000, total: 1_100_000,
  });
  // 800k miss x $0.15 + 200k hit x $0.003 + 100k out x $0.60 = $0.1806 x 1500
  assert.equal(flash.cost_ngn, 270.9);
  assert.equal(flash.pricing.estimate, false);

  const pro = budget.pricingFor(state, "deepseek", "deepseek-v4-pro");
  assert.deepEqual([pro.input_miss, pro.input_hit, pro.output], [0.66, 0.022, 1.98]);

  const unknown = budget.costForUsage(state, "acme", "mystery-9000", {
    input: 100_000, cache_hit: 0, output: 10_000, total: 110_000,
  });
  assert.ok(unknown.cost_ngn > 0, "unknown model is never silently free");
  assert.equal(unknown.fallback_pricing, true);

  // Same model under a relay provider still finds a priced row.
  assert.ok(budget.costForUsage(state, "fosta", "gpt-6.2-sol", {
    input: 1000, cache_hit: 0, output: 1000, total: 2000,
  }).cost_ngn > 0);

  const openaiStyle = mc.detailedUsageTokens({
    input_tokens: 1000, output_tokens: 50, total_tokens: 1050,
    input_tokens_details: { cached_tokens: 400 },
  });
  assert.deepEqual(
    [openaiStyle.input, openaiStyle.cache_hit, openaiStyle.cache_miss, openaiStyle.output],
    [1000, 400, 600, 50],
  );
  const deepseekStyle = mc.detailedUsageTokens({
    prompt_tokens: 1000, completion_tokens: 50,
    prompt_cache_hit_tokens: 700, prompt_cache_miss_tokens: 300,
  });
  assert.deepEqual([deepseekStyle.cache_hit, deepseekStyle.cache_miss], [700, 300]);
});

test("variable purse: 10k / 15k / placeholder 20k allocations by weight + reserve", () => {
  for (const [purse, teacher, bursar, management, reserve] of [
    [10000, 293.1, 439.66, 586.21, 1500],
    [15000, 439.66, 659.48, 879.31, 2250],
    [20000, 586.21, 879.31, 1172.41, 3000],
  ]) {
    const state = budget.defaultBudgetState();
    roster26(state);
    if (purse !== 20000) {
      budget.addPurchase(state, { amount_ngn: purse, date: "2027-01-04", note: "term purchase", by: "Management" });
    }
    const summary = budget.budgetSummary(state, REF);
    assert.equal(summary.purse_ngn, purse);
    assert.equal(summary.purse_is_placeholder, purse === 20000);
    assert.equal(summary.reserve_ngn, reserve);
    assert.equal(summary.total_weight, 29);
    assert.equal(summary.account_count, 26);
    const row = (id) => summary.accounts.find((item) => item.person_id === id);
    assert.equal(row("t1").allowance_ngn, teacher);
    assert.equal(row("bur1").allowance_ngn, bursar);
    assert.equal(row("prop").allowance_ngn, management);
    assert.ok(row("t1").token_allowance > 0, "specific token allowance");
    assert.equal(row("t1").percent_used, 0);
    // Token capacity is the whole purse at the reference blended price.
    assert.ok(summary.token_capacity > row("t1").token_allowance);
  }
});

test("purchases add up and redistribution protects already-used", () => {
  const state = budget.defaultBudgetState();
  roster26(state);
  budget.addPurchase(state, { amount_ngn: 10000, date: "2027-01-04", note: "first", by: "Management" });
  const teacher = { person_id: "t1", name: "Teacher 1", kind: "teacher" };
  // Spend most of the 10k-purse teacher share.
  budget.chargeBudget(state, teacher, [{
    provider: "fosta", model: "gpt-6.2-sol",
    tokens: { input: 150000, cache_hit: 0, output: 25000, total: 175000 },
  }]);
  const before = budget.accountBudget(state, teacher, REF);
  assert.ok(before.used_ngn > 0 && before.percent_used > 50);

  // A second purchase tops the purse up; allowances grow, used is kept.
  budget.addPurchase(state, { amount_ngn: 5000, date: "2027-02-01", note: "top-up purchase", by: "Management" });
  const after = budget.accountBudget(state, teacher, REF);
  assert.equal(after.used_ngn, before.used_ngn);
  assert.ok(after.allowance_ngn > before.allowance_ngn);
  assert.ok(after.token_allowance > before.token_allowance);

  // Shrinking the purse (config change) never makes allowance negative
  // or below what was already used.
  const term = budget.currentTerm(state);
  term.purchases = [{ id: "p", date: "2027-01-04", amount_ngn: 100, note: "", by: "", at: "" }];
  const shrunk = budget.accountBudget(state, teacher, REF);
  assert.equal(shrunk.allowance_ngn, shrunk.used_ngn);
  assert.equal(shrunk.remaining_ngn, 0);
  assert.equal(shrunk.exhausted, true);
});

test("80% warning and 100% cap policies: stop vs cheap, exempt developer", () => {
  const state = budget.defaultBudgetState();
  roster26(state);
  budget.addPurchase(state, { amount_ngn: 10000, date: "2027-01-04", note: "", by: "Management" });
  const teacher = { person_id: "t1", name: "Teacher 1", kind: "teacher" };
  const allowance = budget.accountBudget(state, teacher, REF).allowance_ngn;
  const term = budget.currentTerm(state);
  term.usage.t1 = {
    person_id: "t1", name: "Teacher 1", input_tokens: 0, cache_hit_tokens: 0,
    output_tokens: 0, total_tokens: 123456, cost_ngn: allowance * 0.85,
    calls: 3, last_at: "", by_model: {},
  };
  let view = budget.accountBudget(state, teacher, REF);
  assert.equal(view.warning_80, true);
  assert.equal(budget.capDecision(state, view, false).action, "allow");
  assert.equal(budget.capDecision(state, view, false).warning_80, true);

  term.usage.t1.cost_ngn = allowance;
  view = budget.accountBudget(state, teacher, REF);
  assert.equal(view.exhausted, true);
  assert.equal(budget.capDecision(state, view, false).action, "stop");
  state.config.cap_policy = "cheap";
  assert.equal(budget.capDecision(state, view, false).action, "cheap");
  assert.equal(budget.capDecision(state, view, true).action, "allow", "developer exempt");
});

test("reserve top-up, reallocation and weekly settlement are audited and idempotent", () => {
  const state = budget.defaultBudgetState();
  roster26(state);
  budget.addPurchase(state, { amount_ngn: 10000, date: "2027-01-04", note: "", by: "Management" });

  const topup = budget.topUpFromReserve(state, REF, "t1", 500);
  assert.equal(topup.ok, true);
  assert.equal(topup.pool_remaining_ngn, 1000);
  assert.equal(budget.topUpFromReserve(state, REF, "t1", 5000).ok, false, "pool cannot go negative");

  assert.equal(budget.reallocate(state, REF, "t2", "t3", 100).ok, true);
  assert.equal(budget.reallocate(state, REF, "t2", "t3", 100000).ok, false);

  const preview = budget.settlementPreview(state, REF, "2027-W02");
  assert.ok(preview.total_reclaim_ngn > 0);
  const run = budget.runSettlement(state, REF, "2027-W02", "Management");
  assert.equal(run.applied, true);
  const again = budget.runSettlement(state, REF, "2027-W02", "Management");
  assert.equal(again.applied, false, "same week settlement is idempotent");
  assert.equal(again.already_settled, true);
  const summary = budget.budgetSummary(state, REF);
  assert.ok(summary.pool_remaining_ngn > 1000, "reclaimed allowance returns to the pool");
  // A heavy user at/above the floor keeps what remains.
  const heavy = summary.accounts.find((row) => row.person_id === "t1");
  assert.ok(heavy.allowance_ngn >= heavy.used_ngn);
});

test("model-agnostic: cheaper model buys more tokens in the same naira share", () => {
  const state = budget.defaultBudgetState();
  roster26(state);
  budget.addPurchase(state, { amount_ngn: 15000, date: "2027-01-04", note: "", by: "Management" });
  const teacher = { person_id: "t1", name: "Teacher 1", kind: "teacher" };
  const relay = budget.accountBudget(state, teacher, REF);
  const flash = budget.accountBudget(state, teacher, { provider: "deepseek", model: "deepseek-v4.1-flash" });
  assert.equal(relay.allowance_ngn, flash.allowance_ngn);
  assert.ok(flash.token_allowance > relay.token_allowance * 3);
});

test("budget state survives a model-config save and never reaches the browser view", () => {
  const state = budget.defaultBudgetState();
  roster26(state);
  budget.addPurchase(state, { amount_ngn: 10000, date: "2027-01-04", note: "", by: "Management" });
  const existing = mc.parseSchoolModelConfig({
    staff: { primary: { provider: "fosta", model: "gpt-6.2-sol", url: "https://codex.fosta.app/v1/responses", key: "secret-1234" } },
    budget: state,
  });
  const merged = mc.mergeModelConfig(existing, {
    staff: { primary: { provider: "xingchiapi", model: "gpt-6.1-sol", url: "https://api.xingchiapi.com/v1/responses", key: "" } },
  });
  assert.ok(merged.budget, "budget preserved across model save");
  const pub = JSON.stringify(mc.publicModelConfig(merged));
  assert.ok(!pub.includes("secret-1234"));
  assert.ok(!pub.includes("purchases"), "budget state stripped from public config");
  const cleaned = budget.cleanBudgetState(merged.budget);
  assert.equal(budget.budgetSummary(cleaned, REF).purse_ngn, 10000);
});

test("Gemini Lite prices reach existing budgets once and preserve later edits", () => {
  const model = "gemini-3.5-flash-lite";
  const saved = budget.defaultBudgetState();
  saved.pricing = saved.pricing.filter(row => row.model !== model);
  saved.pricing[0].note = "Free relay estimate — edit to the real replacement cost";
  const state = budget.cleanBudgetState(saved);
  assert.doesNotMatch(state.pricing[0].note, /relay/i);
  const row = budget.pricingFor(state, "gemini", model);
  assert.deepEqual([row.currency, row.input_miss, row.input_hit, row.output, row.estimate], ["USD", 0.30, 0.03, 2.50, false]);
  row.output = 4;
  const loaded = budget.cleanBudgetState(state);
  assert.equal(loaded.pricing.filter(r => r.model === model).length, 1);
  assert.equal(budget.pricingFor(loaded, "gemini", model).output, 4);
});
