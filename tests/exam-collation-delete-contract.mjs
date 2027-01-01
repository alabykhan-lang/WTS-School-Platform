import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
const sql = await read("supabase/migrations/20270101120000_exam_collation_manage_delete.sql");
const route = await read("app/api/exams/manage/route.ts");
const client = await read("app/_components/ExamCollationClient.tsx");
const extract = await read("app/api/exams/_lib/extract.ts");

// Migration: recreates the manage RPC with all existing actions plus management-only delete.
const fnStart = sql.indexOf("create or replace function public.exam_collation_manage(");
assert.ok(fnStart > 0, "exam_collation_manage defined");
const fn = sql.slice(fnStart);
for (const action of ["set_deadline", "vet", "unlock", "grant_officer", "revoke_officer", "delete"]) {
  assert.ok(fn.includes(`'${action}'`), `action ${action} present`);
}
assert.match(fn, /if act = 'delete' then/);
const delBlock = fn.slice(fn.indexOf("if act = 'delete' then"), fn.indexOf("if act in ('vet','unlock') then"));
assert.match(delBlock, /coalesce\(\(actor ->> 'is_management'\)::boolean, false\) is not true/);
assert.match(delBlock, /'code', 'FORBIDDEN'/);
assert.doesNotMatch(delBlock, /is_exam_officer/);
assert.match(delBlock, /'code', 'INVALID_SUBMISSION'/);
assert.match(delBlock, /'code', 'NOTE_REQUIRED'/);
assert.match(delBlock, /'code', 'SUBMISSION_NOT_FOUND'/);
assert.match(delBlock, /for update/);
assert.match(delBlock, /from public\.exam_collation_submission_versions v/);
// Audit row is written before the delete and never carries question text.
assert.match(delBlock, /wts_internal\.exam_collation_log\(actor, 'delete'/);
assert.ok(delBlock.indexOf("exam_collation_log(actor, 'delete'") < delBlock.indexOf("delete from public.exam_collation_submissions"), "audit logged before delete");
assert.match(delBlock, /'teacher_name'/);
assert.match(delBlock, /'subject_name'/);
assert.match(delBlock, /'class_label'/);
assert.match(delBlock, /'vetting_status'/);
assert.match(delBlock, /'version', v_sub\.version/);
assert.match(delBlock, /'file_paths', v_paths/);
assert.doesNotMatch(delBlock.replace(/--[^\n]*/g, ""), /text_content/, "audit detail never includes text_content");
assert.match(delBlock, /delete from public\.exam_collation_submissions where id = v_id/);
assert.match(sql, /grant execute on function public\.exam_collation_manage\(uuid, text, text, jsonb\) to anon, authenticated, service_role;/);
assert.doesNotMatch(sql, /create policy[^;]*storage\.objects[^;]*delete/i, "no anon storage delete policy");

// Route: best-effort storage cleanup after a successful delete, never fails the response.
assert.match(route, /storage_cleanup/);
assert.match(route, /method: "DELETE"/);
assert.match(route, /encodeURI\(path\)/);
assert.match(route, /object\/\$\{BUCKET\}\/\$\{encodeURI\(path\)\}/);
assert.match(route, /attempted: paths\.length, removed/);
assert.match(route, /catch \{ \/\* best-effort/);

// Client: delete button only for management, reason required, confirm, reload.
assert.match(client, /\{actor\?\.is_management && \(/);
assert.match(client, /Delete submission/);
assert.match(client, /Write the reason for deleting this submission\./);
assert.match(client, /window\.confirm\(/);
assert.match(client, /This cannot be undone\./);
assert.match(client, /manageAction\("delete", \{ submission_id: vet\.cell\.submission_id, note: vetNote\.trim\(\) \}\)/);
assert.match(client, /notify\("Submission deleted\."\)/);
assert.match(client, /if \(action === "delete"\) return "Deleted by management";/);
assert.match(client, /SUBMISSION_NOT_FOUND:/);
assert.match(client, /NOTE_REQUIRED:/);


// Raw questions only in Word docs: no summary/index/status/teacher/time/version.
for (const banned of ["Summary:", "Index of subjects", "No teacher allocated", "Not submitted", "Teacher:", "Submitted:", "Version "]) {
  assert.ok(!extract.includes(banned), );
}
assert.match(extract, /No questions submitted yet\./);
assert.match(client, /Reject \(return with reason\)/);
assert.match(client, /vetAction\("returned"\)/);
console.log("exam-collation delete contract: ok");
