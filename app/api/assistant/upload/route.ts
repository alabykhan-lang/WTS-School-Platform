import { NextRequest } from "next/server";
import path from "node:path";
import * as XLSX from "xlsx";
import { createWorker, PSM } from "tesseract.js";
import { workspaceSessionFromRequest } from "../../workspace-session/_lib";

export const runtime = "nodejs";
export const maxDuration = 60;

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
  const rows: OcrWord[][] = [];
  for (const word of [...words].sort((a, b) => (a.y0 + a.y1) - (b.y0 + b.y1) || a.x0 - b.x0)) {
    const middle = (word.y0 + word.y1) / 2;
    const height = Math.max(word.y1 - word.y0, 1);
    const row = rows.find((candidate) => {
      const top = Math.min(...candidate.map((item) => item.y0));
      const bottom = Math.max(...candidate.map((item) => item.y1));
      return middle >= top - height * 0.4 && middle <= bottom + height * 0.4;
    });
    if (row) row.push(word);
    else rows.push([word]);
  }
  return rows.map((row) => row.sort((a, b) => a.x0 - b.x0));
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

async function readPhoto(buffer: Buffer) {
  const worker = await createWorker("eng", 1, {
    // The language data ships with the app, so no download is needed at run time.
    langPath: path.join(process.cwd(), "node_modules/@tesseract.js-data/eng/4.0.0"),
    cachePath: "/tmp",
    logger: () => {},
  });
  type Line = { words?: { text?: string; confidence?: number; bbox?: { x0?: number; x1?: number; y0?: number; y1?: number } }[] };
  type Block = { paragraphs?: { lines?: Line[] }[] };
  try {
    // A photographed sheet is one block of rows, not a page of prose, and the
    // spaces between the words are kept so the columns survive at all.
    await worker.setParameters({
      tessedit_pageseg_mode: PSM.SINGLE_BLOCK,
      preserve_interword_spaces: "1",
    });
    const { data } = await worker.recognize(buffer, {}, { blocks: true });
    const blocks = (data as { blocks?: Block[] }).blocks || [];
    const words: OcrWord[] = [];
    for (const block of blocks) {
      for (const paragraph of block.paragraphs || []) {
        for (const line of paragraph.lines || []) {
          for (const word of line.words || []) {
            const text = String(word.text || "").trim();
            const box = word.bbox;
            if (!text || !box) continue;
            // A stray smear is not a name or a mark.
            if (Number(word.confidence || 0) < 30) continue;
            words.push({
              text,
              confidence: Number(word.confidence || 0),
              x0: Number(box.x0 || 0),
              x1: Number(box.x1 || 0),
              y0: Number(box.y0 || 0),
              y1: Number(box.y1 || 0),
            });
          }
        }
      }
    }

    const rows = wordsIntoRows(words);
    const edges = pageColumns(words, rows);
    const lines = rows.map((row) => rowCells(row, edges)).filter((line) => line.replace(/[^A-Za-z0-9]/g, ""));
    if (lines.length) return lines.join("\n").slice(0, MAX_TEXT);

    const fallback = String(data.text || "")
      .split(/\r?\n/)
      .map((line) => line.replace(/\s+/g, " ").trim())
      .filter(Boolean);
    return fallback.join("\n").slice(0, MAX_TEXT);
  } finally {
    await worker.terminate().catch(() => {});
  }
}

export async function POST(request: NextRequest) {
  const session = workspaceSessionFromRequest(request);
  if (!session) return fail("STAFF_SESSION_NOT_ACTIVE", 401);
  const form = await request.formData().catch(() => null);
  if (!form) return fail("ASSISTANT_FILE_REQUIRED");
  const files = [...form.getAll("files"), ...form.getAll("file")].filter((entry): entry is File => entry instanceof File).slice(0, MAX_FILES);
  if (!files.length) return fail("ASSISTANT_FILE_REQUIRED");

  // One bad picture must not sink the rest, so each answer stands alone.
  const items = await pool(files, 3, async (file) => {
    const name = file.name.replace(/[^\w.\- ()]/g, "").slice(0, 90) || "file";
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
        return { ok: true, kind: "photo", name, text, rows: text ? text.split("\n").length : 0, columns: 0 };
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
