// Run with bun tests/staff-registration-contract.mjs. No Registry traffic.
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import { POST } from "../app/api/staff-registration/route.ts";
import { portalOrigins } from "../data/portal-config.ts";

const page = readFileSync(new URL("../app/portal/register/page.tsx", import.meta.url), "utf8");
assert.deepEqual([...page.matchAll(/<(?:input|select) name="([^"]+)"/g)].map(match => match[1]),
  ["title", "fullName", "email", "password", "confirmPassword"]);
assert.match(page, /TITLES = \["Miss", "Mrs", "Mr"\]/);
assert.doesNotMatch(page, /<textarea|type="file"|sign in right away|activated immediately/i);
assert.match(page, /form\.password !== form\.confirmPassword[\s\S]*?return;[\s\S]*?await fetch/);
assert.match(page, /waiting list/);
assert.match(page, /cannot sign in until management approves/);

const password = " "+"!".repeat(5)+" ";
const valid = { title: "Mrs", fullName: "Staff Test", email: "staff@example.invalid", password, confirmPassword: password };
const pending = { ok: true, code: "STAFF_REGISTRATION_PENDING", status: "pending" };
const duplicate = { ok: false, code: "STAFF_REGISTRATION_ALREADY_ON_FILE" };
const submit = body => POST(new Request("http://localhost/api/staff-registration", {
  method: "POST", body: JSON.stringify(body), headers: { "Content-Type": "application/json" },
}));
const original = globalThis.fetch;
const calls = [];
let upstream;
try {
  globalThis.fetch = async (url, options) => {
    calls.push({ url: String(url), method: options.method, body: JSON.parse(options.body) });
    return upstream;
  };
  for (const invalid of [null, [], { ...valid, title: "" }, { ...valid, title: "Dr" }, { ...valid, fullName: " " }, { ...valid, email: "bad" },
    { ...valid, password: "a".repeat(6), confirmPassword: "a".repeat(6) },
    { ...valid, confirmPassword: undefined }, { ...valid, confirmPassword: password.trim() }]) {
    assert.equal((await submit(invalid)).status, 400);
  }
  assert.equal(calls.length, 0);
  upstream = Response.json({ ...pending, privateField: true }, { status: 202 });
  const response = await submit({ ...valid, fullName: " Staff Test ", email: " STAFF@example.invalid ",
    status: "approved", role: "admin", phone: "ignored", photo: "ignored" });
  assert.deepEqual(calls, [{ url: new URL("/api/staff-registration", portalOrigins.centralRegistry).href,
    method: "POST", body: valid }]);
  assert.equal(response.status, 202);
  assert.match(response.headers.get("cache-control"), /no-store/);
  assert.deepEqual(await response.json(), pending);
  upstream = Response.json({ ...duplicate, details: "hidden" }, { status: 409 });
  const conflict = await submit(valid);
  assert.equal(conflict.status, 409);
  assert.deepEqual(await conflict.json(), duplicate);
  for (const invalid of [{ ...pending, status: "approved" }, { ...pending, code: "OTHER" }, { ...pending, ok: false }, null]) {
    upstream = Response.json(invalid);
    assert.equal((await submit(valid)).status, 502);
  }
} finally {
  globalThis.fetch = original;
}
console.log("Staff waiting-list contract passed");
