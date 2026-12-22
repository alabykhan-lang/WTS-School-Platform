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
  loaded.paths = Module._nodeModulePaths(new URL("../../app/api/staff-assistant", import.meta.url).pathname);
  loaded._compile(compiled, path);
  return loaded.exports;
}

const att = loadTs("../../app/api/staff-assistant/_attachments.ts");
const input = (name, bytes) => ({ name, size: bytes.length, bytes: new Uint8Array(bytes) });
const text = (name, body) => input(name, Buffer.from(body, "utf8"));
const PNG = Buffer.from([137, 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13]);

function samplePdf(body) {
  const stream = `BT /F1 24 Tf 72 720 Td (${body}) Tj ET`;
  const objects = [
    "<< /Type /Catalog /Pages 2 0 R >>",
    "<< /Type /Pages /Kids [3 0 R] /Count 1 >>",
    "<< /Type /Page /Parent 2 0 R /MediaBox [0 0 612 792] /Contents 4 0 R /Resources << /Font << /F1 5 0 R >> >> >>",
    `<< /Length ${stream.length} >>\nstream\n${stream}\nendstream`,
    "<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica >>",
  ];
  let out = "%PDF-1.4\n";
  const offsets = [];
  objects.forEach((object, index) => {
    offsets.push(out.length);
    out += `${index + 1} 0 obj\n${object}\nendobj\n`;
  });
  const xref = out.length;
  out += "xref\n0 6\n0000000000 65535 f \n";
  for (const offset of offsets) out += `${String(offset).padStart(10, "0")} 00000 n \n`;
  out += `trailer\n<< /Size 6 /Root 1 0 R >>\nstartxref\n${xref}\n%%EOF`;
  return Buffer.from(out, "latin1");
}

test("validation accepts supported types and rejects mismatch, count and size", () => {
  assert.equal(att.validateAttachments([input("photo.png", PNG), text("notes.txt", "hello")]).ok, true);

  const mismatch = att.validateAttachments([text("fake.png", "not an image")]);
  assert.equal(mismatch.ok, false);
  assert.equal(mismatch.code, "ATTACHMENT_UNSUPPORTED");
  assert.match(mismatch.message, /fake\.png/);

  const unsupported = att.validateAttachments([text("photo.heic", "x")]);
  assert.equal(unsupported.code, "ATTACHMENT_UNSUPPORTED");

  const tooMany = att.validateAttachments(Array.from({ length: 5 }, (_, i) => text(`f${i}.txt`, "x")));
  assert.equal(tooMany.code, "ATTACHMENT_TOO_MANY");

  const big = { name: "big.txt", size: 5 * 1024 * 1024, bytes: new Uint8Array([65]) };
  assert.equal(att.validateAttachments([big]).code, "ATTACHMENT_TOO_LARGE");
});

test("prepare extracts txt/csv with truncation and keeps images as data URLs", async () => {
  const long = "a".repeat(25000);
  const result = await att.prepareAttachments([
    input("sheet.png", PNG),
    text("scores.csv", "name,score\nAda,9"),
    text("long.txt", long),
  ]);
  assert.equal(result.ok, true);
  assert.equal(result.prepared[0].kind, "image");
  assert.match(result.prepared[0].dataUrl, /^data:image\/png;base64,/);
  assert.match(result.prepared[1].text, /Ada,9/);
  assert.equal(result.prepared[2].truncated, true);
  assert.match(result.prepared[2].text, /Truncated/);
});

test("legacy .doc gets an honest unsupported message naming the file", async () => {
  const ole = Buffer.from([208, 207, 17, 224, 161, 177, 26, 225, 0, 0]);
  const result = await att.prepareAttachments([input("questions.doc", ole)]);
  assert.equal(result.ok, false);
  assert.equal(result.code, "ATTACHMENT_UNSUPPORTED");
  assert.match(result.message, /questions\.doc/);
  assert.match(result.message, /\.docx/);
});

test("prepare extracts xlsx, docx and pdf text server-side", async (t) => {
  let XLSX;
  try { XLSX = require("xlsx"); } catch { t.skip("xlsx not installed"); return; }
  const workbook = XLSX.utils.book_new();
  XLSX.utils.book_append_sheet(workbook, XLSX.utils.aoa_to_sheet([["Subject", "Score"], ["Commerce", 42]]), "Scores");
  const xlsxBytes = XLSX.write(workbook, { type: "buffer", bookType: "xlsx" });

  const htmlToDocx = require("html-to-docx");
  const docxOutput = await htmlToDocx("<p>Draft CA questions</p>", null, {});
  const docxBytes = Buffer.isBuffer(docxOutput) ? docxOutput : Buffer.from(await docxOutput.arrayBuffer());

  const result = await att.prepareAttachments([
    input("scores.xlsx", xlsxBytes),
    input("draft.docx", docxBytes),
    input("paper.pdf", samplePdf("Hello WTS attachment test")),
  ]);
  assert.equal(result.ok, true, JSON.stringify(result));
  assert.match(result.prepared[0].text, /Commerce,42/);
  assert.match(result.prepared[1].text, /Draft CA questions/);
  assert.match(result.prepared[2].text, /Hello WTS attachment test/);
});

test("model parts: Responses input_image and chat image_url shapes", async () => {
  const result = await att.prepareAttachments([input("photo.jpg", Buffer.from([255, 216, 255, 224, 0, 16])), text("note.txt", "read me")]);
  assert.equal(result.ok, true);

  const responses = att.responsesContentParts("What is this?", result.prepared);
  assert.equal(responses[0].type, "input_text");
  assert.match(responses[0].text, /Attached file: note\.txt/);
  assert.match(responses[0].text, /read me/);
  assert.equal(responses[1].type, "input_image");
  assert.match(responses[1].image_url, /^data:image\/jpeg;base64,/);

  const chat = att.chatContentParts("What is this?", result.prepared);
  assert.equal(chat[0].type, "text");
  assert.equal(chat[1].type, "image_url");
  assert.match(chat[1].image_url.url, /^data:image\/jpeg;base64,/);
});
