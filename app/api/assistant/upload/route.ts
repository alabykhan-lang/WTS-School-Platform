import { NextRequest } from "next/server";
import * as XLSX from "xlsx";
import { workspaceSessionFromRequest } from "../../workspace-session/_lib";
import { currentSession, registry } from "../engine";
import { MAX_TEXT, fixNames, keepPhoto, readPhoto } from "../photo";
import { nameKey } from "../photo";
import type { RosterName } from "../photo";

export const runtime = "nodejs";
export const maxDuration = 120;

/** A recording sheet or a photo of one is small; anything bigger is not. */
// The host refuses a request body over 4.5 MB before the app even runs, so the
// route's own gate sits under it and answers in words instead of a bare page.
const MAX_BYTES = 4 * 1024 * 1024;
const MAX_FILES = 10;
const MAX_ROWS = 500;
const MAX_COLUMNS = 25;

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
    if (file.size > MAX_BYTES) return { ok: false, code: "ASSISTANT_FILE_TOO_LARGE", detail: "That picture is too large to send. Take it again so the phone saves a smaller one.", name };
    const buffer = Buffer.from(await file.arrayBuffer());
    try {
      if (isImage(name, file.type)) {
        // The picture is kept before it is read, so a poor read can be looked
        // at again without another trip to the phone.
        const stored = await keepPhoto(buffer, file.type);
        let text = "";
        try {
          text = await readPhoto(buffer);
        } catch {
          // A blurred photo is still worth sending; the chip and the name survive.
          text = "";
        }
        // A blank read is the honest answer, and the chip is marked unread so
        // the model asks for a clearer picture instead of guessing.
        // The reader is a print reader: a printed sheet reads, and handwriting
        // — however neat — comes back as nothing. Saying that plainly, with the
        // two ways that do work, is more use than blaming the light.
        if (!text) return { ok: false, code: "ASSISTANT_PHOTO_UNREADABLE", detail: "I could not read any names or marks from that photo. The reader only reads printed sheets, so a handwritten sheet comes back blank however clear it looks. Type the marks in the chat, or send the sheet as Excel or CSV, and I will record them.", name, stored };
        // A name the roster clearly knows is put right; a line it cannot place
        // is marked so the model asks instead of guessing.
        if (roster.length) text = text.split("\n").map((line) => fixNames(line, roster)).join("\n");
        return { ok: true, kind: "photo", name, text, rows: text.split("\n").length, columns: 0, stored };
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
