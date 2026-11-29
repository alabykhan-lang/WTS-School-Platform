import { NextRequest } from "next/server";
import path from "node:path";
import sharp from "sharp";
import * as XLSX from "xlsx";
import { createWorker, PSM } from "tesseract.js";
import { workspaceSessionFromRequest } from "../../workspace-session/_lib";
import { currentSession, registry } from "../engine";

export const runtime = "nodejs";
export const maxDuration = 120;

/** A recording sheet or a photo of one is small; anything bigger is not. */
const MAX_BYTES = 8 * 1024 * 1024;
const MAX_FILES = 10;
const MAX_ROWS = 500;
const MAX_COLUMNS = 25;
const MAX_TEXT = 60000;

const noStore = { "Cache-Control": "no-store, max-age=0" };

function fail(code: string, status = 400, detail = "") {
  return Response.json({ ok: false, code, detail }, { status, headers: noStore });
}

/** One clean grid from a sheet of cells, so the model sees rows and columns, not a blob. */
function gridText(rows: unknown[][]) {
  const trimmed = rows
    .slice(0, MAX_ROWS)
    .map((row) => (Array.isArray(row) ? row.slice(0, MAX_COLUMNS).map((cell) => String(cell ?? "").replace(/\s+/g, " ").trim()) : []))
    .filter((row) => row.some((cell) => cell !== ""));
  const lines = trimmed.map((row) => row.join(" | "));
  const text = lines.join("\n").slice(0, MAX_TEXT);
  const columns = trimmed.reduce((most, row) => Math.max(most, row.length), 0);
  return { text, rows: trimmed.length, columns };
}

function fromCsv(raw: string) {
  const rows: string[][] = [];
  let cell = "";
  let row: string[] = [];
  let quoted = false;
  for (let index = 0; index < raw.length; index += 1) {
    const char = raw[index];
    if (quoted) {
      if (char === '"' && raw[index + 1] === '"') { cell += '"'; index += 1; }
      else if (char === '"') quoted = false;
      else cell += char;
      continue;
    }
    if (char === '"') { quoted = true; continue; }
    if (char === "," || char === ";" || char === "\t") { row.push(cell); cell = ""; continue; }
    if (char === "\n") { row.push(cell); rows.push(row); row = []; cell = ""; continue; }
    if (char === "\r") continue;
    cell += char;
  }
  if (cell || row.length) { row.push(cell); rows.push(row); }
  return rows;
}

function isImage(name: string, type: string) {
  return /^image\//i.test(type) || /\.(jpe?g|png|webp|heic|heif|bmp)$/i.test(name);
}

function isSheet(name: string, type: string) {
  return /\.(csv|xlsx?)$/i.test(name) || /spreadsheet|officedocument|csv/i.test(type);
}

/** A photo of a sheet still has to become rows, so read the words off it. */
type OcrWord = { text: string; confidence: number; x0: number; x1: number; y0: number; y1: number };

/** Rows are built from vertical position, not from what the reader guessed. */
function wordsIntoRows(words: OcrWord[]) {
  const heights = words.map((word) => Math.max(word.y1 - word.y0, 1)).sort((a, b) => a - b);
  const typical = heights[Math.floor(heights.length / 2)] || 16;
  // Half a line of text. A row must not creep down the page one word at a
  // time, or a whole sheet with tight spacing becomes a single row.
  const band = Math.max(5, typical * 0.55);
  const rows: { words: OcrWord[]; middle: number }[] = [];
  for (const word of [...words].sort((a, b) => (a.y0 + a.y1) - (b.y0 + b.y1) || a.x0 - b.x0)) {
    const middle = (word.y0 + word.y1) / 2;
    const row = rows[rows.length - 1];
    if (row && Math.abs(middle - row.middle) <= band) {
      row.middle = (row.middle * row.words.length + middle) / (row.words.length + 1);
      row.words.push(word);
    } else {
      rows.push({ words: [word], middle });
    }
  }
  return rows.map((row) => row.words.sort((a, b) => a.x0 - b.x0));
}

/**
 * Columns come from the whole page, not from one line, so a narrow gap inside
 * a surname stays part of the name while a score keeps its own column — the
 * name and its marks stay on one row, which is what the marks reader needs.
 * A gap only counts when most rows agree on it, so a stray gap in the heading
 * does not add an empty column under it.
 */
function pageColumns(words: OcrWord[], rows: OcrWord[][]) {
  const heights = words.map((word) => Math.max(word.y1 - word.y0, 1)).sort((a, b) => a - b);
  const typical = heights[Math.floor(heights.length / 2)] || 16;
  const gaps = Math.max(14, typical * 0.9);
  const found: { at: number; row: number }[] = [];
  rows.forEach((row, rowIndex) => {
    for (let index = 1; index < row.length; index += 1) {
      const gap = row[index].x0 - row[index - 1].x1;
      if (gap > gaps) found.push({ at: (row[index].x0 + row[index - 1].x1) / 2, row: rowIndex });
    }
  });
  // Two lines rarely break at the very same pixel, so near edges are one edge.
  const merged: { at: number; rows: Set<number> }[] = [];
  for (const edge of found.sort((a, b) => a.at - b.at)) {
    const last = merged[merged.length - 1];
    if (last && edge.at - last.at <= Math.max(20, typical * 2)) last.rows.add(edge.row);
    else merged.push({ at: edge.at, rows: new Set([edge.row]) });
  }
  const needed = Math.max(2, Math.ceil(rows.length * 0.25));
  return merged.filter((edge) => edge.rows.size >= needed).map((edge) => edge.at);
}

/** One row of words becomes cells; empty cells keep the columns lined up. */
function rowCells(row: OcrWord[], edges: number[]) {
  const cells: string[] = edges.map(() => "");
  for (const word of row) {
    let column = 0;
    while (column < edges.length && (word.x0 + word.x1) / 2 > edges[column]) column += 1;
    const text = word.text.trim();
    if (text) cells[column] = cells[column] ? `${cells[column]} ${text}` : text;
  }
  while (cells.length && !cells[cells.length - 1]) cells.pop();
  return cells.join(" | ");
}

type Line = { words?: { text?: string; confidence?: number; bbox?: { x0?: number; x1?: number; y0?: number; y1?: number } }[] };
type Block = { paragraphs?: { lines?: Line[] }[] };

/**
 * A phone photo of a sheet is rarely straight, upright or even. Every read is
 * made from a prepared copy: turned the right way up, enlarged, greyed and
 * sharpened, with one harder-contrast copy for a faint pencil or a shadow.
 */
async function pageImage(buffer: Buffer, sharpness: number, angle = 0) {
  const meta = await sharp(buffer, { failOn: "none" }).metadata();
  const turned = (meta.orientation || 1) >= 5 ? meta.height || 0 : meta.width || 0;
  // A whole sheet of names needs about 30px per line of text, so a small
  // picture is enlarged even when the phone saved it small.
  const width = Math.min(2600, Math.max(1500, Math.round(turned * 1.4)));
  let image = sharp(buffer, { failOn: "none" })
    .rotate()
    // Level the page: a tilted line is what puts a mark under the wrong name.
    .rotate(angle, { background: "#ffffff" })
    .resize({ width, withoutEnlargement: false, fit: "inside" })
    .greyscale()
    .normalise();
  if (sharpness >= 1) image = image.sharpen().linear(1.35, -28);
  if (sharpness >= 2) image = image.threshold(168);
  return image.png().toBuffer();
}

/** Dark rows with sharp edges between them are what upright text looks like. */
function lineClarity(data: Buffer, width: number, height: number) {
  const counts = new Uint32Array(height);
  let max = 0;
  for (let y = 0; y < height; y += 1) {
    let count = 0;
    for (let x = 0; x < width; x += 1) if (data[y * width + x] < 110) count += 1;
    counts[y] = count;
    if (count > max) max = count;
  }
  if (!max) return 0;
  let steps = 0;
  for (let y = 1; y < height; y += 1) steps += Math.abs(counts[y] - counts[y - 1]);
  return height ? steps / height / max : 0;
}

async function smallPage(buffer: Buffer, angle = 0, width = 800) {
  return sharp(buffer, { failOn: "none" })
    .rotate()
    .resize({ width, fit: "inside" })
    .rotate(angle, { background: "#ffffff" })
    .greyscale()
    .normalise()
    .png()
    .toBuffer();
}

/** How far the page is tilted, from how cleanly its dark rows stack up. */
async function skewOf(buffer: Buffer) {
  const small = await smallPage(buffer, 0, 1000);
  const scoreAt = async (angle: number) => {
    const { data, info } = await sharp(small)
      .rotate(angle, { background: "#ffffff" })
      .greyscale()
      .raw()
      .toBuffer({ resolveWithObject: true });
    let total = 0;
    for (let y = 0; y < info.height; y += 1) {
      let count = 0;
      for (let x = 0; x < info.width; x += 1) if (data[y * info.width + x] < 110) count += 1;
      total += count * count;
    }
    return total / Math.max(info.height, 1);
  };
  let best = 0;
  let bestScore = await scoreAt(0);
  const level = bestScore;
  for (let angle = -6; angle <= 6.01; angle += 0.75) {
    if (!angle) continue;
    const score = await scoreAt(angle);
    if (score > bestScore) { bestScore = score; best = angle; }
  }
  // A second, finer pass around the winner keeps a mark on its own line.
  for (let angle = best - 0.5; angle <= best + 0.51; angle += 0.25) {
    if (Math.abs(angle) < 0.01 || angle === best) continue;
    const score = await scoreAt(angle);
    if (score > bestScore) { bestScore = score; best = angle; }
  }
  // Only a real gain is a tilt worth turning.
  return bestScore > level * 1.015 ? best : 0;
}

/** A phone that saved the picture sideways leaves the lines running down the page. */
async function isSideways(buffer: Buffer) {
  const straight = await smallPage(buffer).catch(() => null);
  const turned = await smallPage(buffer, 90).catch(() => null);
  if (!straight || !turned) return false;
  const [a, b] = await Promise.all([
    sharp(straight).greyscale().raw().toBuffer({ resolveWithObject: true }),
    sharp(turned).greyscale().raw().toBuffer({ resolveWithObject: true }),
  ]);
  return lineClarity(b.data, b.info.width, b.info.height) > lineClarity(a.data, a.info.width, a.info.height) * 1.15;
}

/** Words with their boxes, from one prepared read. */
async function readWords(worker: Awaited<ReturnType<typeof createWorker>>, image: Buffer, psm: PSM) {
  await worker.setParameters({ tessedit_pageseg_mode: psm, preserve_interword_spaces: "1" });
  const { data } = await worker.recognize(image, {}, { blocks: true });
  const blocks = (data as { blocks?: Block[] }).blocks || [];
  const words: OcrWord[] = [];
  for (const block of blocks) {
    for (const paragraph of block.paragraphs || []) {
      for (const line of paragraph.lines || []) {
        for (const word of line.words || []) {
          const text = String(word.text || "").trim();
          const box = word.bbox;
          if (!text || !box) continue;
          const confidence = Number(word.confidence || 0);
          // A smear is ignored, but a faint name still counts when the page
          // around it read well — the page score decides that.
          if (confidence < 12) continue;
          words.push({ text, confidence, x0: Number(box.x0 || 0), x1: Number(box.x1 || 0), y0: Number(box.y0 || 0), y1: Number(box.y1 || 0) });
        }
      }
    }
  }
  const real = words.filter((word) => word.confidence >= 40).length;
  const average = words.length ? words.reduce((sum, word) => sum + word.confidence, 0) / words.length : 0;
  // A few confident lines beat a page of guesses, and a longer clean read
  // beats a shorter one, so both count in the score.
  const score = average * (0.35 + 0.65 * Math.min(1, real / 12)) * (real >= 40 ? 1.02 : 1);
  return { words, score };
}

/** The best of several prepared reads of one page. */
async function bestRead(worker: Awaited<ReturnType<typeof createWorker>>, page: Buffer, angle: number) {
  const prepared = await Promise.all([pageImage(page, 0, angle), pageImage(page, 1, angle), pageImage(page, 2, angle)]).catch(() => []);
  const [plain, strong = plain, hard = plain] = prepared;
  if (!plain) return { words: [] as OcrWord[], score: 0 };
  const attempts: { image: Buffer; psm: PSM }[] = [
    { image: strong, psm: PSM.SINGLE_BLOCK },
    { image: plain, psm: PSM.SINGLE_BLOCK },
    { image: hard, psm: PSM.SPARSE_TEXT },
  ];
  let best: { words: OcrWord[]; score: number } = { words: [], score: 0 };
  for (const attempt of attempts) {
    let read: { words: OcrWord[]; score: number };
    try { read = await readWords(worker, attempt.image, attempt.psm); } catch { continue; }
    if (read.score > best.score) best = read;
    // A clear page does not need the remaining attempts.
    if (best.score >= 70 && best.words.filter((word) => word.confidence >= 40).length >= 10) break;
  }
  return best;
}

async function readPhoto(buffer: Buffer) {
  const worker = await createWorker("eng", 1, {
    // The language data ships with the app, so no download is needed at run time.
    langPath: path.join(process.cwd(), "node_modules/@tesseract.js-data/eng/4.0.0"),
    cachePath: "/tmp",
    logger: () => {},
  });
  try {
    const upright = await sharp(buffer, { failOn: "none" }).rotate().toBuffer().catch(() => buffer);
    // The page as saved is read first. A clear read ends it: guessing sideways
    // from the pixels alone gets a plain landscape sheet wrong, and a sheet
    // read on its side is a page of bars.
    const angle = await skewOf(upright).catch(() => 0);
    let best: { words: OcrWord[]; score: number } = await bestRead(worker, upright, angle);
    // Only a weak upright read is worth re-reading turned, whichever way it is
    // or however it was saved; both turns are offered and the best one wins.
    if (best.score < 70) {
      const turned = await Promise.all([
        sharp(upright).rotate(90, { background: "#ffffff" }).toBuffer(),
        sharp(upright).rotate(270, { background: "#ffffff" }).toBuffer(),
      ]).catch(() => []);
      for (const page of turned) {
        const turnAngle = await skewOf(page).catch(() => 0);
        const read = await bestRead(worker, page, turnAngle);
        if (read.score > best.score) best = read;
      }
    }
    // Upside down still returns words, so a weak page gets one more read the
    // other way up before it is called unreadable.
    if (best.score < 62) {
      const flipped = await sharp(upright).rotate(180, { background: "#ffffff" }).toBuffer().catch(() => null);
      if (flipped) {
        const other = await bestRead(worker, flipped, 0);
        if (other.score > best.score) best = other;
      }
    }

    // Below this the page is a smear; saying so is kinder than printing noise.
    if (!best.words.length || best.score < 58) return "";

    const rows = wordsIntoRows(best.words);
    const edges = pageColumns(best.words, rows);
    const lines = rows.map((row) => rowCells(row, edges)).filter((line) => line.replace(/[^A-Za-z0-9]/g, ""));
    return lines.join("\n").slice(0, MAX_TEXT);
  } finally {
    await worker.terminate().catch(() => {});
  }
}

/** A name as the roster keeps it, for matching only. */
type RosterName = { full: string; surname: string; first: string };

function nameKey(value: string) {
  return value.toLowerCase().replace(/[^a-z ]/g, " ").replace(/\s+/g, " ").trim();
}

function editDistance(a: string, b: string) {
  if (!a || !b) return Math.max(a.length, b.length);
  let previous = Array.from({ length: b.length + 1 }, (_, index) => index);
  for (let i = 1; i <= a.length; i += 1) {
    const current = [i];
    for (let j = 1; j <= b.length; j += 1) {
      current[j] = Math.min(previous[j] + 1, current[j - 1] + 1, previous[j - 1] + (a[i - 1] === b[j - 1] ? 0 : 1));
    }
    previous = current;
  }
  return previous[b.length];
}

/**
 * The roster settles a misread name. Matching is on the surname AND the first
 * name together, and only a clearly better candidate is used, so a wrong
 * learner never takes a line. Marks stay exactly where they were read.
 */
function fixNames(line: string, roster: RosterName[]) {
  const parts = line.split("|");
  const cell = (parts[0] || "").trim();
  const tokens = nameKey(cell).split(" ").filter(Boolean);
  if (tokens.length < 2 || tokens.length > 4) return line;
  const surname = tokens[0];
  const first = tokens[1];
  if (surname.length < 2 || first.length < 2) return line;
  const open = 2 + Math.floor((surname.length + first.length) * 0.34);
  const scored: { name: RosterName; cost: number }[] = [];
  for (const name of roster) {
    const cost = editDistance(surname, name.surname) + editDistance(first, name.first) - (first.startsWith(name.first) || name.first.startsWith(first) ? 0.5 : 0) - (surname === name.surname ? 0.5 : 0);
    if (cost <= open) scored.push({ name, cost });
  }
  if (!scored.length) return `? ${line}`;
  scored.sort((a, b) => a.cost - b.cost);
  const [winner, runnerUp] = scored;
  if (runnerUp && runnerUp.cost - winner.cost < 0.4 && runnerUp.name.full !== winner.name.full) return `? ${line}`;
  parts[0] = parts[0].replace(cell, winner.name.full);
  return parts.join("|");
}

let rosterCache: { at: number; names: RosterName[] } | null = null;

/** The learners' names, read once so a photo line can be checked against them. */
async function learnerNames(request: NextRequest) {
  if (rosterCache && Date.now() - rosterCache.at < 5 * 60 * 1000) return rosterCache.names;
  const answer = await (async () => {
    const current = await currentSession(request);
    return registry(current, "read", "students", {});
  })().catch(() => null);
  const rows = Array.isArray(answer?.students) ? answer.students as Record<string, unknown>[] : [];
  const names: RosterName[] = [];
  for (const row of rows) {
    const full = String(row.name || "").replace(/\s+/g, " ").trim();
    const tokens = nameKey(full).split(" ").filter(Boolean);
    if (!full || tokens.length < 2) continue;
    names.push({ full, surname: tokens[0], first: tokens[1] });
  }
  // An empty answer is not cached, so the next photo tries again.
  if (names.length) rosterCache = { at: Date.now(), names };
  return names;
}

export async function POST(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return fail("STAFF_SESSION_NOT_ACTIVE", 401);
  const form = await request.formData().catch(() => null);
  if (!form) return fail("ASSISTANT_FILE_REQUIRED");
  const files = [...form.getAll("files"), ...form.getAll("file")].filter((entry): entry is File => entry instanceof File).slice(0, MAX_FILES);
  if (!files.length) return fail("ASSISTANT_FILE_REQUIRED");

  // One bad picture must not sink the rest, so each answer stands alone.
  const named = (file: File) => file.name.replace(/[^\w.\- ()]/g, "").slice(0, 90) || "file";
  const takesPhoto = files.some((file) => isImage(named(file), file.type));
  // The roster is read once for the whole batch, and only when it is needed.
  const roster = takesPhoto ? await learnerNames(request).catch(() => [] as RosterName[]) : [];
  const items = await pool(files, 3, async (file) => {
    const name = named(file);
    if (file.size > MAX_BYTES) return { ok: false, code: "ASSISTANT_FILE_TOO_LARGE", detail: "Keep each file under 8 MB.", name };
    const buffer = Buffer.from(await file.arrayBuffer());
    try {
      if (isImage(name, file.type)) {
        let text = "";
        try {
          text = await readPhoto(buffer);
        } catch {
          // A blurred photo is still worth sending; the chip and the name survive.
          text = "";
        }
        // A blank read is the honest answer, and the chip is marked unread so
        // the model asks for a clearer picture instead of guessing.
        if (!text) return { ok: false, code: "ASSISTANT_PHOTO_UNREADABLE", detail: "That photo was too blurred or too dim to read. Take it again in good light with the whole sheet in the frame, or send the sheet as Excel or CSV.", name };
        // A name the roster clearly knows is put right; a line it cannot place
        // is marked so the model asks instead of guessing.
        if (roster.length) text = text.split("\n").map((line) => fixNames(line, roster)).join("\n");
        return { ok: true, kind: "photo", name, text, rows: text.split("\n").length, columns: 0 };
      }
      if (isSheet(name, file.type)) {
        let rows: unknown[][] = [];
        if (/\.xlsx?$/i.test(name) || /spreadsheet|officedocument/i.test(file.type)) {
          const book = XLSX.read(buffer, { type: "buffer", sheetRows: MAX_ROWS + 20 });
          const first = book.SheetNames[0];
          if (!first) return { ok: false, code: "ASSISTANT_FILE_EMPTY", detail: "That sheet is blank.", name };
          rows = XLSX.utils.sheet_to_json(book.Sheets[first], { header: 1, blankrows: false, defval: "" }) as unknown[][];
        } else {
          rows = fromCsv(buffer.toString("utf8"));
        }
        const grid = gridText(rows);
        if (!grid.text || !grid.rows) return { ok: false, code: "ASSISTANT_FILE_EMPTY", detail: "No marks were found in that file.", name };
        return { ok: true, kind: "sheet", name, ...grid, truncated: grid.rows >= MAX_ROWS };
      }
      // Anything else still travels with the message and is named, so the model
      // can tell the proprietor what it holds even without reading it.
      return { ok: true, kind: "file", name, text: "", rows: 0, columns: 0 };
    } catch {
      return { ok: false, code: "ASSISTANT_FILE_UNREADABLE", detail: "That file could not be read. Send it as an Excel or CSV sheet, or a photo.", name };
    }
  });

  return Response.json({ ok: true, items }, { headers: noStore });
}

/** Read a few files at once, not all ten workers together. */
async function pool<T, R>(items: T[], size: number, run: (item: T) => Promise<R>) {
  const results: R[] = new Array(items.length);
  let next = 0;
  const worker = async () => {
    while (next < items.length) {
      const index = next++;
      results[index] = await run(items[index]);
    }
  };
  await Promise.all(Array.from({ length: Math.min(size, items.length) }, worker));
  return results;
}
