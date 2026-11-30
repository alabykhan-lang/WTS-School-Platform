import path from "node:path";
import sharp from "sharp";
import { createWorker, PSM } from "tesseract.js";

/** How much text one photo may contribute. */
export const MAX_TEXT = 60000;

/** A photo of a sheet still has to become rows, so read the words off it. */
type OcrWord = { text: string; confidence: number; x0: number; x1: number; y0: number; y1: number; line?: number };

/**
 * Rows are the reader's own lines when it gave them: a name and the marks
 * beside it are one line of the sheet, and guessing the row from height alone
 * splits a tall capital from the rest of its line.
 */
function wordsIntoRows(words: OcrWord[]) {
  const heights = words.map((word) => Math.max(word.y1 - word.y0, 1)).sort((a, b) => a - b);
  const typical = heights[Math.floor(heights.length / 2)] || 16;
  // Half a line of text. A row must not creep down the page one word at a
  // time, or a whole sheet with tight spacing becomes a single row.
  const band = Math.max(5, typical * 0.55);
  const lined = words.filter((word) => word.line !== undefined);
  if (lined.length >= words.length * 0.8) {
    const groups = new Map<number, OcrWord[]>();
    for (const word of lined) {
      const key = word.line as number;
      const group = groups.get(key) || [];
      group.push(word);
      groups.set(key, group);
    }
    // The reader sometimes puts every word on a line of its own, so two lines
    // sitting at the same height are joined back into one sheet row.
    const byHeight = [...groups.values()]
      .map((group) => ({ group, middle: group.reduce((sum, word) => sum + (word.y0 + word.y1) / 2, 0) / group.length }))
      .sort((a, b) => a.middle - b.middle);
    const rows: OcrWord[][] = [];
    let previous = -Infinity;
    for (const entry of byHeight) {
      if (rows.length && entry.middle - previous <= band) {
        rows[rows.length - 1].push(...entry.group);
        previous = (previous + entry.middle) / 2;
      } else {
        rows.push([...entry.group]);
        previous = entry.middle;
      }
    }
    return rows.map((row) => row.sort((a, b) => a.x0 - b.x0));
  }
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
export async function pageImage(buffer: Buffer, sharpness: number, angle = 0, stretch = 1) {
  const meta = await sharp(buffer, { failOn: "none" }).metadata();
  const sidewaysMeta = (meta.orientation || 1) >= 5;
  const pageWidth = (sidewaysMeta ? meta.height : meta.width) || 0;
  const pageHeight = (sidewaysMeta ? meta.width : meta.height) || 0;
  // A whole sheet of names needs about 30px per line of text, so a small
  // picture is enlarged even when the phone saved it small.
  // 1800px is enough for a sheet's names and marks, and a smaller read is a
  // third of the work of a 2600px one — which is what the hosting timeout hit.
  const width = Math.min(1800, Math.max(1300, Math.round(pageWidth * 1.4)));
  // A stretch widens the page without making it taller, so a squeezed typeface
  // is given normal letters while the read stays at the same weight.
  const height = Math.round(width * (pageHeight / Math.max(pageWidth, 1)));
  let image = sharp(buffer, { failOn: "none" })
    .rotate()
    // Level the page: a tilted line is what puts a mark under the wrong name.
    .rotate(angle, { background: "#ffffff" })
    .resize({ width: Math.round(width * stretch), height, fit: "fill", withoutEnlargement: false })
    .greyscale()
    .normalise();
  // 1 is a firm copy. 2 is the hardest contrast, for pencil or a shadow.
  // 3 keeps the grey edges of ink: handwriting reads better with them than
  // with a hard threshold, which crumbles a joined letter.
  if (sharpness === 2) image = image.sharpen().linear(1.35, -28).threshold(168);
  else if (sharpness >= 3) image = image.sharpen().linear(1.7, -48);
  else if (sharpness >= 1) image = image.sharpen().linear(1.35, -28);
  return image.png().toBuffer();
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
export async function skewOf(buffer: Buffer) {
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

/**
 * Text is dark rows. A page the phone saved on its side has those rows running
 * down the picture instead, so its ink varies far more across the columns than
 * down the rows — and a lined exercise book, whose rules are dark rows, says
 * the same thing even before a word is read. A square grid sheet varies
 * neither way, so only a clear column-wise page is called sideways.
 */
export async function isSideways(buffer: Buffer) {
  const small = await smallPage(buffer, 0, 800).catch(() => null);
  if (!small) return false;
  const { data, info } = await sharp(small).greyscale().raw().toBuffer({ resolveWithObject: true });
  const row = new Float64Array(info.height);
  const column = new Float64Array(info.width);
  for (let y = 0; y < info.height; y += 1) {
    for (let x = 0; x < info.width; x += 1) {
      const ink = 255 - data[y * info.width + x];
      row[y] += ink;
      column[x] += ink;
    }
  }
  const spread = (values: Float64Array) => {
    let sum = 0;
    for (const value of values) sum += value;
    const mean = sum / Math.max(values.length, 1);
    if (!mean) return 0;
    let squares = 0;
    for (const value of values) squares += (value - mean) ** 2;
    return Math.sqrt(squares / Math.max(values.length, 1)) / mean;
  };
  const down = spread(row);
  const across = spread(column);
  if (!down || !across) return false;
  return down / across < 0.9;
}

/** Words with their boxes, from one prepared read. */
export async function readWords(worker: Awaited<ReturnType<typeof createWorker>>, image: Buffer, psm: PSM) {
  await worker.setParameters({ tessedit_pageseg_mode: psm, preserve_interword_spaces: "1" });
  const { data } = await worker.recognize(image, {}, { blocks: true });
  const blocks = (data as { blocks?: Block[] }).blocks || [];
  const words: OcrWord[] = [];
  let lineNumber = 0;
  for (const block of blocks) {
    for (const paragraph of block.paragraphs || []) {
      for (const line of paragraph.lines || []) {
        lineNumber += 1;
        for (const word of line.words || []) {
          const text = String(word.text || "").trim();
          const box = word.bbox;
          if (!text || !box) continue;
          const confidence = Number(word.confidence || 0);
          // A smear is ignored, but a faint name still counts when the page
          // around it read well — the page score decides that.
          if (confidence < 12) continue;
          words.push({ text, confidence, x0: Number(box.x0 || 0), x1: Number(box.x1 || 0), y0: Number(box.y0 || 0), y1: Number(box.y1 || 0), line: lineNumber });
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

/** The best of several prepared reads of one page. `stopAt` caps the time spent. */
export async function bestRead(worker: Awaited<ReturnType<typeof createWorker>>, page: Buffer, angle: number, stopAt = 0) {
  const prepared = await Promise.all([pageImage(page, 1, angle), pageImage(page, 3, angle), pageImage(page, 0, angle), pageImage(page, 2, angle)]).catch(() => []);
  const [strong, soft, plain = strong, hard = strong] = prepared;
  if (!strong) return { words: [] as OcrWord[], score: 0 };
  const attempts: { image: Buffer; psm: PSM }[] = [
    { image: strong, psm: PSM.SINGLE_BLOCK },
    // A grey, firm copy keeps the joins inside a word, which is what a
    // handwriting sheet is full of.
    { image: soft, psm: PSM.SPARSE_TEXT },
    { image: plain, psm: PSM.SINGLE_BLOCK },
    { image: hard, psm: PSM.SPARSE_TEXT },
  ];
  let best: { words: OcrWord[]; score: number } = { words: [], score: 0 };
  for (const attempt of attempts) {
    if (best.words.length && stopAt && Date.now() > stopAt) break;
    let read: { words: OcrWord[]; score: number };
    try { read = await readWords(worker, attempt.image, attempt.psm); } catch { continue; }
    if (read.score > best.score) best = read;
    // A clear read ends it, and so does a page that already has plenty of
    // confident words — handwriting scores lower than print, so it must not
    // burn the whole time budget on repeats.
    if (best.score >= 55 || best.words.filter((word) => word.confidence >= 40).length >= 25) break;
  }
  // A sheet printed in a squeezed, tall typeface reads as a row of bars until
  // the page is widened; only a weak read is worth that extra copy.
  for (const [sharpness, stretched] of [[0, 1.7], [1, 2.1]] as const) {
    if (best.score >= 72) break;
    if (best.words.length && stopAt && Date.now() > stopAt) break;
    let read: { words: OcrWord[]; score: number };
    try { read = await readWords(worker, await pageImage(page, sharpness, angle, stretched), sharpness ? PSM.SPARSE_TEXT : PSM.SINGLE_BLOCK); } catch { continue; }
    if (read.score > best.score) best = read;
  }
  return best;
}

export async function readPhoto(buffer: Buffer) {
  const worker = await createWorker("eng", 1, {
    // The language data ships with the app, so no download is needed at run time.
    langPath: path.join(process.cwd(), "node_modules/@tesseract.js-data/eng/4.0.0"),
    cachePath: "/tmp",
    logger: () => {},
  });
  try {
    // The hosting cuts the function at 120 s, so the read keeps a budget rather
    // than guessing its own speed. Past it the best copy so far is the answer.
    const deadline = Date.now() + 45000;
    let page = await sharp(buffer, { failOn: "none" }).rotate().toBuffer().catch(() => buffer);
    // Decide the page's direction from the pixels once, cheaply, instead of
    // reading it four ways. A sideways phone photo is turned upright first.
    if (await isSideways(page).catch(() => false)) {
      page = await sharp(page).rotate(90, { background: "#ffffff" }).toBuffer();
    }
    // A photo taken in a dim room is evenly dark, and normalising alone leaves
    // the ink too faint to hold. A dark page is lifted hard first; a page in
    // good light is left exactly as the phone saved it.
    const brightness = await sharp(page).greyscale().stats()
      .then((stats) => stats.channels[0]?.mean ?? 255)
      .catch(() => 255);
    if (brightness < 60) page = await sharp(page).linear(1.8, -60).toBuffer();
    const angle = await skewOf(page).catch(() => 0);
    let best: { words: OcrWord[]; score: number } = await bestRead(worker, page, angle, deadline);
    // Nothing readable yet: one turn each way is still cheap, and catches a
    // page the pixel check got wrong or one saved upside down.
    if (best.words.length < 6) {
      for (const turn of [90, 270, 180]) {
        if (Date.now() > deadline) break;
        const other = await sharp(page).rotate(turn, { background: "#ffffff" }).toBuffer().catch(() => null);
        if (!other) continue;
        const turnAngle = await skewOf(other).catch(() => 0);
        const read = await bestRead(worker, other, turnAngle, deadline);
        if (read.words.length > best.words.length) best = read;
        if (best.words.length >= 6) break;
      }
    }

    // A page is readable when words and letters came back, however poor the
    // average confidence is: handwriting reads at about half the confidence of
    // print, and the old 58 cut-off threw away pages that were plainly there.
    // Only a smear with almost nothing on it is called unreadable; a partial
    // read is worth more to the proprietor than "no text at all".
    const letters = best.words.filter((word) => /[A-Za-z]/.test(word.text)).length;
    if (best.words.length < 3 || letters < 2) return "";
    if (best.words.length < 5 && best.score < 15) return "";

    const rows = wordsIntoRows(best.words);
    const edges = pageColumns(best.words, rows);
    const lines = rows.map((row) => rowCells(row, edges)).filter((line) => line.replace(/[^A-Za-z0-9]/g, ""));
    return lines.join("\n").slice(0, MAX_TEXT);
  } finally {
    await worker.terminate().catch(() => {});
  }
}

const STORAGE_URL = process.env.WTS_SUPABASE_URL || process.env.NEXT_PUBLIC_SUPABASE_URL || "https://wuftzyeajmsxdrbwaawl.supabase.co";
const STORAGE_KEY = process.env.WTS_SUPABASE_PUBLISHABLE_KEY
  || process.env.SUPABASE_PUBLISHABLE_KEY
  || process.env.SUPABASE_ANON_KEY
  || process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY
  || "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Ind1ZnR6eWVham1zeGRyYndhYXdsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM4NjczNTgsImV4cCI6MjA4OTQ0MzM1OH0.QUeDRP1IpHCjvecqAOEZAqmMalEFlCLXylZP5D5iLog";

/**
 * Keep the picture the reader was given, so a read that came back wrong can be
 * looked at again instead of asking the proprietor to take it a third time.
 * A failed save never fails the read.
 */
export async function keepPhoto(buffer: Buffer, type: string) {
  const day = new Date().toISOString().slice(0, 10);
  const name = `${day}/${Date.now()}-${Math.random().toString(36).slice(2, 8)}.jpg`;
  try {
    const response = await fetch(`${STORAGE_URL}/storage/v1/object/assistant-photos/${name}`, {
      method: "POST",
      headers: {
        apikey: STORAGE_KEY,
        Authorization: `Bearer ${STORAGE_KEY}`,
        "Content-Type": /^image\//i.test(type) ? type : "image/jpeg",
        "x-upsert": "false",
      },
      body: new Uint8Array(buffer),
      cache: "no-store",
      signal: AbortSignal.timeout(8000),
    });
    return response.ok ? name : "";
  } catch {
    return "";
  }
}

/** A name as the roster keeps it, for matching only. */
export type RosterName = { full: string; surname: string; first: string };

export function nameKey(value: string) {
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
export function fixNames(line: string, roster: RosterName[]) {
  const parts = line.split("|");
  const cell = (parts[0] || "").trim();
  const tokens = nameKey(cell).split(" ").filter(Boolean);
  if (tokens.length < 2 || tokens.length > 4) return line;
  const surname = tokens[0];
  const first = tokens[1];
  if (surname.length < 2 || first.length < 2) return line;
  const open = 3 + Math.floor((surname.length + first.length) * 0.4);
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
