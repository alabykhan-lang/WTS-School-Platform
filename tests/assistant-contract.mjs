import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const route = await readFile(new URL("../app/api/assistant/engine.ts", import.meta.url), "utf8");
const handlers = await readFile(new URL("../app/api/assistant/route.ts", import.meta.url), "utf8");
const worker = await readFile(new URL("../app/api/assistant/jobs/run/route.ts", import.meta.url), "utf8");
const vercel = JSON.parse(await readFile(new URL("../vercel.json", import.meta.url), "utf8"));

// The turn must fit the hosting limit, not a budget the platform never grants.
assert.match(handlers, /export const maxDuration = 120;/);
assert.equal(vercel.functions["app/api/assistant/route.ts"].maxDuration, 120);
assert.match(route, /const MAX_TOOL_CALLS = 14;/);
assert.match(route, /const TOOL_RESULT_CAP = 6000;/);

// The brain is layered, and class work is one call.
for (const heading of ["HOW YOU WORK", "CLASS AND RESULT ANALYSIS", "APPROVAL, PUBLICATION AND CONFIRMATION", "AFTER EVERY WRITE", "LEARNER WORDS", "STYLE"]) {
  assert.ok(route.includes(`\n${heading}\n`), `missing prompt layer: ${heading}`);
}
assert.match(route, /call class_analysis once/);
assert.match(route, /call the write tool straight away/);
assert.match(route, /Always finish with a sentence/);

// One call reads the whole class and does the arithmetic on the server.
assert.match(route, /topStudentsOverall/);
assert.match(route, /bottomStudentsOverall/);
assert.match(route, /studentsWithoutMarkOnBasis/);
assert.match(route, /passMethod:/);
assert.match(route, /rankingMethod:/);
// A half-entered term is analysed on the marks that exist; a named part
// narrows the basis instead of blanking the exam.
assert.match(route, /const BASIS: Record<string, \{ fields: string\[\]; label: string \}>/);
assert.match(route, /basis: \{ type: "string", enum: \["current", "ca", "ca1", "ca2", "ca3", "exam"\]/);
assert.match(route, /const percentOf = /);
assert.match(route, /Leave basis at current/);
// Comparing classes is one call with no class name, not one call per class.
assert.match(route, /async function classAnalysisOne/);
assert.match(route, /mode: "school_compare"/);
assert.match(route, /classAveragePercent/);
assert.match(route, /Which class is most competitive/);
// The reply must not open with a data-dump label.
assert.match(route, /Never open with "Here is what the records returned"/);
// A test turn leaves the proprietor's balance alone, and a subject can be
// broken down on request.
assert.match(route, /const isTestRun = body\.test === true \|\| request\.headers\.get\("x-assistant-test"\) === "1";/);
assert.match(worker, /current\.budgetTest = isTestRun;/);
assert.match(route, /school_assistant_job_enqueue/);
assert.match(route, /\/api\/assistant\/jobs\/run/);
// Breakdown without a subject returns every subject in the one call, so the
// model never loops one subject at a time; a named subject adds the full table.
assert.match(route, /const breakdownOf = /);
assert.match(route, /breakdowns = chosenIndexes\.map/);
assert.match(route, /const componentAverages/);
assert.match(route, /printHint:/);

// Band counts use the portal's own default bands until the school customises
// them, so a breakdown always has real bands.
assert.match(route, /const DEFAULT_GRADE_SCALE/);

// Asking for the whole score list is one call that returns every row, and a
// timed-out list still prints as tables instead of a sentence.
assert.match(route, /list: \{ type: "boolean"/);
assert.match(route, /let scoreSheet: Record<string, unknown>/);
assert.match(route, /function scoreSheetText/);
assert.match(route, /call class_analysis ONCE with list true/);

// A plain "list every score" question is answered by the sheet printer without
// a model round, so it cannot loop or time out.
assert.match(route, /function sheetAsk/);
// "JSS 1" and "jss-1" must reach the stored jss1 class.
assert.match(route, /const compact = slug\.replace/);
assert.match(route, /scoreSheetText\(made\.scoreSheet/);
assert.match(route, /Break a subject down when asked[^\n]*call class_analysis only ONCE/);

// A write asks for a tap, and a tap is verified against the same call.
assert.match(route, /requires_confirmation: true/);
assert.match(route, /approvalToken\(current, \{ tool: name, args: prepared \}\)/);
assert.match(route, /readApproval\(current, token\)/);
assert.match(route, /async function verifyWrite/);
assert.match(route, /read_back: true/);
assert.match(route, /read\.remarks/);

// A turn cannot end silent.
assert.match(route, /const DONE_LABELS/);
assert.match(route, /const fallback = printed/);
assert.match(route, /: facts\.length/);
assert.match(route, /case "class_guardians"/);
assert.match(route, /async function classGuardians/);
assert.match(route, /guardian\.primaryPhone/);

// A remark keeps its text and the live term, however the model names them.
assert.match(route, /payload\.academic = text/);
assert.match(route, /await withAcademicContext\(current, payload\)/);
assert.match(route, /Date\.now\(\) - touched > 150000/);
assert.match(route, /The connected school systems did not finish this request/);

// Every turn carries the real class names and live term.
assert.match(route, /async function classCatalog/);
assert.match(route, /classes: classes.map\(\(row\) => row.label\)/);

// Term token budget: every provider attempt charges the account's
// allowance on the server; a developer test never moves it, the cap is
// checked before each model round, and the client shows the returned bar.
assert.match(route, /async function budgetGate/);
assert.match(route, /recordModelUse\(current, "proprietor", attempts, budgetPerson, !current\.budgetTest\)/);
assert.match(route, /ASSISTANT_BUDGET_EXHAUSTED/);
// A shed job write gets one clean retry instead of failing the turn.
assert.match(route, /async function writeJob/);
assert.match(route, /57014\|statement timeout/);
assert.match(route, /answer\.budget = budget\.account;/);
const ui = await readFile(new URL("../app/_components/ProprietorAssistant.tsx", import.meta.url), "utf8");
const assistantCss = await readFile(new URL("../app/assistant.css", import.meta.url), "utf8");
assert.match(ui, /<BudgetPanel \/>/, "management budget panel shows in Usage");
assert.match(ui, /<BudgetBar budget=\{config\.budget\}/, "own term allowance bar shows");
assert.match(ui, /const charged = value\.usage as/);
assert.doesNotMatch(ui, /current\.usagePercent - current\.perReplyCost/, "the client still counts the answer itself");

// The screen is the cloned chat shell: header, avatars, quiet confirm row, and
// the bottom bar is gone — usage is reached from the balance line.
assert.match(ui, /className="assistantAvatar">WTS</);
assert.match(ui, /className="assistantWho">You</);
assert.match(ui, /placeholder="Message the assistant…"/);
assert.match(ui, /className="assistantConfirm"/);
assert.doesNotMatch(ui, /assistantTabbar/);
assert.match(ui, /className="assistantUsageLink"/);
assert.match(ui, /← Back to chat/);
assert.match(ui, />Models<\/button>/);
assert.match(ui, /className="assistantWelcome"/);
assert.doesNotMatch(ui, /assistantChips|const invite =/, "new chats have no suggested prompts");
assert.match(assistantCss, /--wts-navy: #1a2a4a/);
assert.match(assistantCss, /--wts-green: #7dd4b0/);
assert.match(assistantCss, /--wts-mint: #a8e6cc/);
assert.match(assistantCss, /--wts-paper: #f0f7f4/);
assert.match(assistantCss, /--wts-line: #c8e6d8/);
assert.match(assistantCss, /font-family: "DM Sans"/);
assert.match(assistantCss, /font-family: "Playfair Display"/);
assert.match(assistantCss, /body:has\(\.assistantShell\)[\s\S]*padding-bottom: 0 !important/);
assert.match(assistantCss, /\.assistantSidebar \{[^}]*background: var\(--wts-navy\)/);
assert.match(assistantCss, /\.assistantWelcome \{[^}]*background: #fff/);
assert.doesNotMatch(ui, /assistantApproval/, "the old yellow approval bar is gone");
// The reply layer is prose and bullets, and settles pushback first.
assert.match(route, /async function verifyRow/);
assert.match(route, /matched: found\.matched/);
assert.match(route, /Read back from the record\./);
assert.match(route, /never a table/);
assert.match(route, /settle that point first/);
assert.match(route, /barely started/);

console.log("Assistant contract passed");

// One pass rule everywhere: the portal's total out of 100 against its own pass
// mark, stated in the answer, never an unstated exam-only cut.
assert.match(route, /const didPass = \(total: number\) => total >= passMark;/);
assert.match(route, /passMark,$/m);
assert.match(route, /passRule:/);
assert.match(route, /State it in every answer/);
// Ties share a position and every tied learner is listed.
assert.match(route, /const withTies = /);
assert.match(route, /withTies\(ranked, show\)/);
assert.match(route, /weakestByPercent/);
assert.match(route, /rankedMark/);
assert.match(route, /if five share second place, all five are listed/);
// The examiner's ground truth: the weakest exam marks are exam marks, not totals.
assert.match(route, /When the question is about the exam, quote the exam score itself/);
// The denominator is the whole class, and the learners without a mark are named.
assert.match(route, /passDenominator: students\.length/);
assert.match(route, /const notOnBasis = students/);
assert.match(route, /passRateOfMarked/);
assert.match(route, /say "40 of 64 passed", not "40 of 62"/);
// The grading formula is on the page, not just the pass mark.
assert.match(route, /passRuleLine/);
assert.match(route, /Pass is the total out of 100 \(CA1 \+ CA2 \+ CA3, up to 30, plus the exam, up to 70\)/);
// A school-wide missing-scores answer leads with the learners who have nothing.
assert.match(route, /learnersWithNoExamMarkAtAllCount/);
assert.match(route, /examGapsBySubject/);
assert.match(route, /subjectsWithNoExamAtAll/);
assert.match(route, /classesWithNoExamAtAll/);
assert.match(route, /missingHeadline/);
assert.match(route, /missingGapsText/);
assert.match(route, /studentsWithoutExamMark/);
assert.match(route, /classesNoExamLine/);
assert.match(route, /noExamSubjectsText/);
assert.match(route, /skippedText/);
assert.match(route, /basisLowestMark/);
assert.match(route, /marksRecordedOutOf/);
assert.match(route, /failedNames/);
// The source table carries its own percent column in a fixed order.
assert.match(route, /sourceTableColumns/);
assert.match(route, /"Percent", "Total \/100", "Pass"/);

// A write card names the subject and shows old → new, and needs a typed reason.
assert.match(route, /const shown = \(value: unknown\)/);
assert.match(route, /→ \$\{shown\(payload\[field\]\)\}/);
assert.match(route, /async function approve\(token: string, current: CurrentSession, reason = ""\)/);
assert.match(route, /body\.reason/);
assert.match(route, /payload: \{ \.\.\.payload, reason: reason\.trim\(\)\.slice\(0, 140\) \}/);
assert.match(ui, /placeholder=\{approval\.optional \? "Reason \(optional\)"/);
assert.match(ui, /approval\.reason\.trim\(\)\.length < 3/);
assert.match(ui, /Change cancelled — nothing was saved/);
assert.match(route, /Reason: \$\{reasonShown\}/);

// Archiving goes through students.archive, carries its own reason, and checks
// the record itself instead of asking the proprietor to look.
assert.match(route, /students\.archive, students\.restore/);
assert.match(route, /const archiveReason = /);
assert.match(route, /"Restored" : "Archived"/);
assert.match(route, /reason_optional: true/);
assert.match(route, /function withStandardReason/);
assert.match(route, /Read back from the record/);
assert.doesNotMatch(route, /check the record before relying on it/);
assert.match(ui, /approval\.optional/);

// A recording sheet can be attached, so the claim in the chat is real.
const upload = await readFile(new URL("../app/api/assistant/upload/route.ts", import.meta.url), "utf8");
const photo = await readFile(new URL("../app/api/assistant/photo.ts", import.meta.url), "utf8");
assert.match(upload, /formData\(\)/);
assert.match(upload, /XLSX\.read/);
assert.match(photo, /createWorker/);
// A photo with words on it is read, however low the confidence: handwriting is
// not print confidence, and the old fixed score cut-off threw real pages away.
assert.doesNotMatch(photo, /best\.score < 58/);
assert.match(photo, /if \(best\.words\.length < 3 \|\| letters < 2\) return ""/);
assert.match(photo, /if \(best\.words\.length < 5 && best\.score < 15\) return ""/);
assert.match(photo, /const deadline = Date\.now\(\) \+ 45000/);
// A squeezed, tall typeface reads as bars until the page is widened.
assert.match(photo, /pageImage\(page, sharpness, angle, stretched\)/);
// Every picture is kept in storage, so a poor read can be looked at again.
assert.match(photo, /storage\/v1\/object\/assistant-photos/);
assert.match(upload, /keepPhoto\(buffer, file\.type\)/);
// The host refuses a body over 4.5 MB, so the route's own gate sits under it.
assert.match(upload, /const MAX_BYTES = 4 \* 1024 \* 1024/);
// The picture is sent again once if the connection drops, and failures say why.
assert.match(ui, /The connection dropped while the picture was sending/);
assert.match(ui, /response\.status === 413/);
assert.match(ui, /AbortSignal\.timeout\(110000\)/);
// A picture is made small on the phone before it is sent, under the host limit,
// and a body the host still refuses is retried once as a much smaller copy.
assert.match(ui, /blob\.size <= limit/);
assert.match(ui, /shrink\(file, forcePhoto, 1_200_000\)/);
assert.match(ui, /body\.set\("files", smaller/);
// A photo taken in a dim room is lifted before the read, so its ink holds.
assert.match(photo, /if \(brightness < 60\) page = await sharp\(page\)\.linear\(1\.8, -60\)/);
// Six photos at once is what timed the function out, so three go at a time.
assert.match(ui, /Math\.min\(3, files\.length\) \}, readWorker/);
assert.match(ui, /Take photo/);
assert.match(ui, /Upload from gallery/);
assert.match(ui, /Upload files/);
// Take photo opens the page's own camera; the capture input is the fallback.
assert.match(ui, /getUserMedia/);
assert.match(ui, /onClick=\{openCamera\}/);
assert.match(ui, /function openCamera\(\) \{\s*setAttachMenu\(false\);\s*const native/);
assert.match(ui, /navigator\.permissions\.query/);
assert.match(ui, /cameraPermission = useRef/);
assert.match(ui, /cameraPermission\.current === "denied"/);
assert.match(ui, /window\.addEventListener\("focus", refresh\)/);
assert.match(ui, /if \(!navigator\.mediaDevices\?\.getUserMedia \|\| cameraPermission\.current === "denied"\) \{ native\(\); return; \}/);
assert.match(ui, /cameraRef\.current\?\.click\(\)/);
assert.match(ui, /onLoadedMetadata=\{\(\) => setCameraReady\(true\)\}/);
assert.match(ui, /className="assistantSheetThumb"/);
assert.match(ui, /capture="environment"/);
assert.match(ui, /accept="image\/\*" multiple/);
assert.match(ui, /className="assistantCamera"/);
assert.match(ui, /onClick=\{shutter\}/);
// A picture input always makes a photo, whatever MIME Android reports.
assert.match(ui, /guessKind\(file, forcePhoto\)/);
assert.match(ui, /pickFiles\(event, true\)/);
assert.match(upload, /MAX_FILES = 10/);
assert.match(upload, /form\.getAll\("files"\)/);
// The picture shows at once from the chosen bytes, and the tray holds a list.
assert.match(ui, /URL\.createObjectURL/);
assert.match(ui, /pending\.map\(/);
// Attaching reads nothing: the chip is added whole and the bytes wait in a
// map. The reading starts on send, one file at a time, with a big phone photo
// shrunk here before the wire, so a slow read never blocks the composer.
assert.match(ui, /function addFiles\(chosen: File\[\], forcePhoto = false\) \{/);
assert.match(ui, /pendingFiles\.current\.set\(id, \{ file, forcePhoto \}\)/);
assert.match(ui, /async function readOne\(file: File, forcePhoto: boolean\)/);
assert.match(ui, /body\.append\("files", prepared, prepared\.name \|\| file\.name\)/);
assert.match(ui, /prepared = await shrink/);
assert.match(ui, /createImageBitmap/);
assert.match(ui, /bad = read\.filter\(\(file\) => file\.failed\)\.length/);
assert.match(ui, /: \[0\.85, 0\.72, 0\.6, 0\.5\]\)/);
// The send button only waits for a send already running, never for a read.
assert.match(ui, /disabled=\{busy \|\| reading \|\| \(!draft\.trim\(\) && !pending\.length\)\}/);
// Back walks the in-app history before it leaves the app.
assert.match(ui, /function pushView\(next: ViewState\)/);
assert.match(ui, /window\.addEventListener\("popstate", onPop\)/);
assert.match(ui, /if \(!dropView\(\)\) \{ setNoticeOpen\(false\); setDetail\(null\); \}/);
assert.match(ui, /Build \{build\}/);
assert.match(ui, /type="file"/);
assert.match(ui, /api\/assistant\/upload/);

// The dev placeholders are gone from the live bar, but a test turn still works.
assert.doesNotMatch(ui, />How figures work</);
assert.doesNotMatch(ui, />Notify me</);
assert.match(ui, /\.has\("test"\)/);
assert.match(ui, /config\.is_owner/);
assert.match(route, /is_owner: ownerAccount\(person, current\.context\)/);
assert.match(route, /function ownerAccount\(person: Record<string, unknown>, context: Record<string, unknown>\)/);
assert.match(route, /authorityClassification\(context\) === "system_owner"/);

// Long answers lead with a summary line, and the timeout sentence is plain.
assert.match(route, /On a long answer, put the headline first/);
assert.doesNotMatch(route, /There was more to do than the time allowed/);
assert.match(route, /A connected system did not answer, so a part of this may be missing/);

// Live progress and the published method page answer the speed and trust points.
assert.match(route, /current\.progress\?\.\(progressText/);
assert.match(route, /function progressText/);
assert.match(route, /school_assistant_job_progress/);
assert.match(ui, /setWaitNote\(value\.progress\)/);
const method = await readFile(new URL("../app/assistant/method/page.tsx", import.meta.url), "utf8");
assert.match(method, /pass mark/);
assert.match(method, /share the position/);
// Any answer can be printed or copied on its own.
assert.match(ui, /Print this answer/);
assert.match(ui, /navigator\.clipboard\.writeText/);
assert.match(route, /\/assistant\/method/);

console.log("Assistant correctness contract passed");

// A class row that stores its bare key still reads as a real class name.
assert.match(route, /given && \/\[A-Z\]\| \/\.test\(given\) \? given : classLabel\(key\)/);

// A stored key reads as "JSS 2", never "JSS2".
assert.match(route, /replace\(\/\^\(\[a-z\]\+\)\(\\d\)\/, "\$1 \$2"\)/);

// Notices: the bell, the phone subscription, and a worker that outlives the tab.
const sw = await readFile(new URL("../public/assistant-sw.js", import.meta.url), "utf8");
assert.match(sw, /addEventListener\("push"/);
assert.match(sw, /showNotification/);
assert.equal(vercel.functions["app/api/assistant/jobs/run/route.ts"].maxDuration, 120);
assert.equal(vercel.functions["app/api/assistant/notifications/dispatch/route.ts"].maxDuration, 60);
assert.match(worker, /school_assistant_job_claim/);
assert.match(worker, /school_assistant_job_heartbeat/);
assert.match(worker, /school_assistant_job_claim_tick/);
assert.match(ui, /assistantBell/);
assert.match(ui, /pushManager\.subscribe/);
const dispatch = await readFile(new URL("../app/api/assistant/notifications/dispatch/route.ts", import.meta.url), "utf8");
assert.match(dispatch, /ASSISTANT_TICK_SECRET/);
assert.match(dispatch, /webpush\.sendNotification/);

// A notice opens its own detail, and history reads closed sessions through
// the enrolment rather than today's class.
assert.match(ui, /assistantNoticeDetail/);
assert.match(ui, /notifications\?id=/);
assert.doesNotMatch(ui, /setDraft\(item\.body\)/);
const notifyRoute = await readFile(new URL("../app/api/assistant/notifications/route.ts", import.meta.url), "utf8");
assert.match(notifyRoute, /school_assistant_notification_detail/);
assert.match(route, /history\.\$\{resource\}/);
assert.match(route, /resource === "enrollments"/);
assert.match(route, /closed terms are readable read-only/);

// Gemini 3 signs every function call and refuses a replay that drops the
// signature, so the provider's own fields on a call must survive both ways.
assert.match(route, /item\.extra_content/);
assert.match(route, /extra_content: call\.extra/);
