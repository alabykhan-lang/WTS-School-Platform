import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(`../${path}`, import.meta.url), "utf8");
const sql = await read("supabase/migrations/20261218090000_exam_collation_primary_exam_and_review.sql");
const client = await read("app/_components/ExamCollationClient.tsx");
const extract = await read("app/api/exams/_lib/extract.ts");
const middleware = await read("middleware.ts");
const sheet = await read("app/_components/StaffProfile.tsx");

// Rule 1: Creche to Primary 5 submit Exam questions only; secondary keeps CA1, CA2 and Exam.
assert.match(sql, /create or replace function wts_internal\.exam_collation_categories/);
assert.match(sql, /then array\['CA1','CA2','Exam'\]\s*else array\['Exam'\]/);
assert.match(sql, /cross join lateral unnest\(wts_internal\.exam_collation_categories\(m\.class_key\)\) as cat\(category\)/);
assert.match(sql, /'code', 'CATEGORY_NOT_REQUIRED'/);
assert.match(sql, /and s\.category = any\(wts_internal\.exam_collation_categories\(s\.class_key\)\)/);

// exam_collation_me: every x.<field> read from the slots CTE must actually be selected by it.
// A missing column (e.g. s.vetted_at) raises 42703 at runtime and the API answers 503.
const meStart = sql.indexOf("create or replace function public.exam_collation_me(");
const meEnd = sql.indexOf("create or replace function public.exam_collation_submit(");
assert.ok(meStart > 0 && meEnd > meStart, "exam_collation_me block present");
const meBlock = sql.slice(meStart, meEnd);
const cteBlock = meBlock.slice(meBlock.indexOf("slots as ("), meBlock.indexOf("select coalesce(jsonb_agg"));
const fromTeacherSubjects = new Set(["class_key", "class_label", "class_sort", "subject_index", "subject_name"]);
for (const [, ref] of meBlock.matchAll(/\bx\.([a-z_]+)/g)) {
  if (fromTeacherSubjects.has(ref)) continue;
  assert.ok(new RegExp(`\\.${ref}\\b|as ${ref}\\b|\\b${ref},`).test(cteBlock), `exam_collation_me reads x.${ref} but the slots CTE does not select it`);
}
assert.match(cteBlock, /s\.unlocked, s\.text_content, s\.vetted_at,/, "slots CTE selects vetted_at");

// Rule 2: class teacher sees the class (class_teacher_of) and only submits own secondary subjects.
assert.match(sql, /'class_teacher_of', v_classes/);
assert.match(sql, /'class_teacher_name', b\.class_teacher_name/);
assert.match(sql, /join public\.school_classes cls on cls\.class_key = a\.class_key and coalesce\(cls\.stage_code,''\) <> 'secondary'/);

// Rule 5: dashboard carries per-row categories + vetting status; returns are audited with the reason.
assert.match(sql, /'categories', b\.categories/);
assert.match(sql, /'history', hist/);
assert.match(sql, /coalesce\(a\.detail ->> 'note', ''\)/);

// Client: Primary copy, status-only wording for teachers, management-only contents, reject with reason.
assert.match(client, /Exam questions only\./);
assert.match(client, /Question contents open for management only/);
assert.match(client, /Reject \(return with reason\)/);
assert.match(client, /Approve \(Vet\)/);
assert.match(client, /className="ex-progress"/);
assert.match(client, /Submitted successfully/);

// Rule 3: submit sheet uses the shared sticky-footer sheet, locks the page and guards the back button.
assert.match(sheet, /sp-sheet-actions/);
assert.match(sheet, /body\.style\.position = "fixed"/);
assert.match(sheet, /history\.pushState\(\{ \.\.\.\(history\.state \|\| \{\}\), wtsSheet: true \}/);
assert.match(sheet, /addEventListener\("popstate", handlePop\)/);
assert.match(client, /className="sp-btn sp-btn-primary ex-submit-main"/);

// Rule 6: upload uses XHR progress (no navigation) and errors stay in place with Retry.
assert.match(client, /xhr\.upload\.onprogress/);
assert.match(client, /xhr\.open\("POST", "\/api\/exams\/submit", true\)/);
assert.match(client, />Retry<\/button>/);

// Rule 4: profile picture on the home and exam headers.
const home = await read("app/_components/StaffPortalClient.tsx");
assert.match(home, /<StaffAvatar name=\{fullName\} photoUrl=\{person\.photo_url\}/);
assert.match(home, /<StaffProfileDialog/);
assert.match(client, /<StaffAvatar name=\{actor\?\.full_name\} photoUrl=\{actor\?\.photo_url\}/);

// Extraction: Primary classes are per class like secondary, Exam only, no CA document.
const lib = await read("app/api/exams/_lib.ts");
assert.match(extract, /export function categoriesForClass/);
assert.match(extract, /if \(isPrimaryLevel\(level\) && catGroup === "CA"\) continue;/);
assert.match(lib, /PRIMARY_LEVELS = \["Creche", "KG1", "KG2", "Nursery1", "Nursery2", "Primary1", "Primary2", "Primary3", "Primary4", "Primary5"\]/);
assert.match(lib, /LEVEL_ORDER = \[\.\.\.PRIMARY_LEVELS, "JSS1", "JSS2", "JSS3", "SS1", "SS2", "SS3"\]/);
assert.doesNotMatch(lib, /return "Primary";/);
assert.match(client, /one Exam document per class/);

// /exams is a protected portal route (no public site header or footer on the Vercel host).
assert.match(middleware, /pathname === "\/exams"/);

console.log("exam-collation rules contract: ok");
