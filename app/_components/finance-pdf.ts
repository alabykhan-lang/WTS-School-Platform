// Real PDF files, generated on the phone itself: each A4 page is drawn on a
// canvas (so the naira sign and the school crest print properly) and the pages are
// assembled into a standard PDF the user can save, share or print.
// The sandboxed app frame cannot open a browser print dialog, so Download
// PDF is the printing route; theme.css also carries a clean A4 print
// stylesheet for when the page itself is printed from a browser.

// The school's real crest, supplied by Mubarak — bundled, never hotlinked.
const schoolLogo = "/finance/wts-school-logo.jpg";

export interface PdfColumn { label: string; share: number; align: "left" | "right" | "center" }

export interface ListDocument {
  filename: string;
  title: string;
  subtitle: string;
  meta: string[];
  columns: PdfColumn[];
  rows: string[][];
  totals: string[];
  emptyText: string;
  footer: string;
}

export interface ReceiptDocument {
  filename: string;
  receiptNo: string;
  date: string;
  period: string;
  name: string;
  className: string;
  term: string;
  lines: { name: string; amount: string; corrections: string[]; net?: string }[];
  totalLabel: string;
  total: string;
  correctionTotal?: string;
  netTotal?: string;
  receivedBy: string;
  method: string;
  balanceLabel: string;
  balance: string;
  footer: string;
}

export const SCHOOL_NAME = "Way to Success Standard Schools, Ejigbo";

const PAGE_W = 1654; // A4 at 200dpi
const PAGE_H = 2339;
const MARGIN = 118;
const NAVY = "#1a2a4a";
const TEAL = "#0b6e57";
const MINT = "#edf8f4";
const LINE = "#c8d9d1";
const DIM = "#52637c";
const RED = "#8f2a20";
const FONT = "'IBM Plex Sans', system-ui, sans-serif";
const font = (weight: number, size: number) => `${weight} ${size}px ${FONT}`;

function newPage(): [HTMLCanvasElement, CanvasRenderingContext2D] {
  const canvas = document.createElement("canvas");
  canvas.width = PAGE_W;
  canvas.height = PAGE_H;
  const ctx = canvas.getContext("2d");
  if (!ctx) throw new Error("This device could not draw the PDF.");
  ctx.fillStyle = "#ffffff";
  ctx.fillRect(0, 0, PAGE_W, PAGE_H);
  ctx.textBaseline = "alphabetic";
  return [canvas, ctx];
}

let logoPromise: Promise<HTMLImageElement | null> | null = null;

/** Load the bundled school crest once; null only if the device refuses it. */
function loadSchoolLogo(): Promise<HTMLImageElement | null> {
  logoPromise ??= new Promise((resolve) => {
    const img = new Image();
    img.onload = () => resolve(img);
    img.onerror = () => resolve(null);
    img.src = schoolLogo;
  });
  return logoPromise;
}

/**
 * Letterhead for receipts and lists: the real crest, centred and larger,
 * aspect kept exactly (never stretched). Its banner already carries the
 * school name, Ifedapo Community, Ejigbo and Est. 2017, so no duplicate
 * name text is set beside it. Text is only a fallback if the image fails.
 */
function schoolHeader(ctx: CanvasRenderingContext2D, y: number, logo: HTMLImageElement | null): number {
  const logoH = 216;
  if (logo && logo.naturalWidth > 0 && logo.naturalHeight > 0) {
    const logoW = logoH * (logo.naturalWidth / logo.naturalHeight);
    ctx.drawImage(logo, (PAGE_W - logoW) / 2, y, logoW, logoH);
  } else {
    ctx.fillStyle = NAVY;
    ctx.font = font(700, 52);
    ctx.textAlign = "center";
    ctx.fillText("Way to Success Standard Schools", PAGE_W / 2, y + 96);
    ctx.fillStyle = TEAL;
    ctx.font = font(600, 34);
    ctx.fillText("Ifedapo Community, Ejigbo", PAGE_W / 2, y + 150);
    ctx.textAlign = "left";
  }
  const ruleY = y + logoH + 18;
  ctx.fillStyle = NAVY;
  ctx.fillRect(MARGIN, ruleY, PAGE_W - MARGIN * 2, 6);
  ctx.fillStyle = "#7dd4b0";
  ctx.fillRect(MARGIN, ruleY + 6, PAGE_W - MARGIN * 2, 4);
  return ruleY + 10;
}

function wrap(ctx: CanvasRenderingContext2D, text: string, maxWidth: number): string[] {
  const words = text.split(/\s+/).filter(Boolean);
  if (words.length === 0) return [""];
  const lines: string[] = [];
  let current = "";
  for (const word of words) {
    const next = current ? `${current} ${word}` : word;
    if (ctx.measureText(next).width <= maxWidth || !current) current = next;
    else { lines.push(current); current = word; }
  }
  if (current) lines.push(current);
  return lines;
}

function pageFooter(ctx: CanvasRenderingContext2D, footer: string, page: number, pages: number) {
  ctx.fillStyle = DIM;
  ctx.font = font(500, 25);
  ctx.textAlign = "left";
  ctx.fillText(footer, MARGIN, PAGE_H - 72);
  ctx.textAlign = "right";
  ctx.fillText(`Page ${page} of ${pages}`, PAGE_W - MARGIN, PAGE_H - 72);
  ctx.textAlign = "left";
}

/* ---------- class lists (fully paid / debtors) ---------- */

export async function downloadListPdf(doc: ListDocument) {
  const [logo] = await Promise.all([loadSchoolLogo(), document.fonts.ready]);
  const width = PAGE_W - MARGIN * 2;
  const shareTotal = doc.columns.reduce((s, c) => s + c.share, 0);
  const widths = doc.columns.map((c) => (c.share / shareTotal) * width);
  const xs: number[] = [];
  widths.reduce((x, w) => { xs.push(x); return x + w; }, MARGIN);
  const cellPad = 20;
  const lineH = 38;

  // Measure first, so pages and "Page x of y" are right.
  const [, measure] = newPage();
  measure.font = font(500, 29);
  const measured = doc.rows.map((row) => {
    const cells = row.map((cell, i) => wrap(measure, cell, (widths[i] ?? 100) - cellPad * 2));
    const lines = Math.max(1, ...cells.map((c) => c.length));
    return { cells, height: lines * lineH + 26 };
  });

  const headerH = 62;
  const totalsH = 76;
  const firstTop = 640; // below school header, title and meta
  const laterTop = 472; // below the crest letterhead + continued title
  const bottom = PAGE_H - 140;
  const pages: (typeof measured)[] = [];
  let current: typeof measured = [];
  let y = firstTop + headerH;
  for (const row of measured) {
    if (y + row.height + totalsH > bottom && current.length > 0) {
      pages.push(current);
      current = [];
      y = laterTop + headerH;
    }
    current.push(row);
    y += row.height;
  }
  pages.push(current);

  const canvases = pages.map((pageRows, pageIndex) => {
    const [canvas, ctx] = newPage();
    let cursor = schoolHeader(ctx, 96, logo);
    ctx.fillStyle = NAVY;
    ctx.font = font(700, 46);
    ctx.fillText(pageIndex === 0 ? doc.title : `${doc.title} (continued)`, MARGIN, cursor + 78);
    cursor += 78;
    if (pageIndex === 0) {
      ctx.fillStyle = TEAL;
      ctx.font = font(600, 32);
      ctx.fillText(doc.subtitle, MARGIN, cursor + 50);
      ctx.fillStyle = DIM;
      ctx.font = font(500, 28);
      doc.meta.forEach((line, i) => ctx.fillText(line, MARGIN, cursor + 102 + i * 40));
    }

    let tableY = pageIndex === 0 ? firstTop : laterTop;
    const drawRow = (cells: string[][], height: number, opts: {
      fill?: string; color: string; weight: number; size?: number;
    }) => {
      if (opts.fill) { ctx.fillStyle = opts.fill; ctx.fillRect(MARGIN, tableY, width, height); }
      ctx.strokeStyle = LINE;
      ctx.lineWidth = 2;
      ctx.strokeRect(MARGIN, tableY, width, height);
      xs.slice(1).forEach((x) => {
        ctx.beginPath(); ctx.moveTo(x, tableY); ctx.lineTo(x, tableY + height); ctx.stroke();
      });
      ctx.fillStyle = opts.color;
      ctx.font = font(opts.weight, opts.size ?? 29);
      cells.forEach((lines, i) => {
        const col = doc.columns[i];
        const x = xs[i] ?? MARGIN;
        const w = widths[i] ?? 100;
        lines.forEach((line, j) => {
          const baseY = tableY + 44 + j * lineH;
          if (col?.align === "right") { ctx.textAlign = "right"; ctx.fillText(line, x + w - cellPad, baseY); }
          else if (col?.align === "center") { ctx.textAlign = "center"; ctx.fillText(line, x + w / 2, baseY); }
          else { ctx.textAlign = "left"; ctx.fillText(line, x + cellPad, baseY); }
        });
      });
      ctx.textAlign = "left";
      tableY += height;
    };

    drawRow(doc.columns.map((c) => [c.label]), headerH, { fill: NAVY, color: "#ffffff", weight: 700, size: 27 });
    if (pageRows.length === 0) {
      ctx.fillStyle = DIM;
      ctx.font = font(500, 30);
      ctx.textAlign = "center";
      ctx.fillText(doc.emptyText, PAGE_W / 2, tableY + 90);
      ctx.textAlign = "left";
      tableY += 150;
    }
    pageRows.forEach((row, i) =>
      drawRow(row.cells, row.height, { fill: i % 2 ? MINT : "#ffffff", color: NAVY, weight: 500 }));
    if (pageIndex === pages.length - 1 && doc.rows.length > 0) {
      drawRow(doc.totals.map((t) => [t]), totalsH, { fill: "#dcefe6", color: NAVY, weight: 700 });
    }
    pageFooter(ctx, doc.footer, pageIndex + 1, pages.length);
    return canvas;
  });

  await savePdf(canvases, doc.filename);
}

/* ---------- official receipt ---------- */

export async function downloadReceiptPdf(doc: ReceiptDocument) {
  const [logo] = await Promise.all([loadSchoolLogo(), document.fonts.ready]);
  const [canvas, ctx] = newPage();
  const width = PAGE_W - MARGIN * 2;
  const top = 96;
  // A5-style receipt at the top of the A4 sheet, with a cut line under it.
  let y = schoolHeader(ctx, top + 40, logo);

  ctx.fillStyle = NAVY;
  ctx.font = font(700, 50);
  ctx.textAlign = "center";
  ctx.fillText("Official Receipt", PAGE_W / 2, y + 92);
  ctx.textAlign = "left";
  y += 140;

  const pair = (label: string, value: string, x: number, atY: number, alignRight = false) => {
    ctx.textAlign = alignRight ? "right" : "left";
    ctx.fillStyle = DIM;
    ctx.font = font(600, 25);
    ctx.fillText(label.toUpperCase(), x, atY);
    ctx.fillStyle = NAVY;
    let size = 34;
    ctx.font = font(700, size);
    while (ctx.measureText(value).width > 790 && size > 21) {
      size -= 2;
      ctx.font = font(700, size);
    }
    ctx.fillText(value, x, atY + 44);
    ctx.textAlign = "left";
  };
  pair("Receipt number", doc.receiptNo, MARGIN, y);
  pair("Date", doc.date, PAGE_W - MARGIN, y, true);
  y += 116;
  pair(`Received from (${doc.term})`, doc.name, MARGIN, y);
  pair("Class · Site", doc.className, PAGE_W - MARGIN, y, true);
  y += 116;
  pair("Session · Term", doc.period, MARGIN, y);
  y += 110;

  // Charge lines
  ctx.fillStyle = NAVY;
  ctx.fillRect(MARGIN, y, width, 58);
  ctx.fillStyle = "#ffffff";
  ctx.font = font(700, 27);
  ctx.fillText("Charge", MARGIN + 22, y + 39);
  ctx.textAlign = "right";
  ctx.fillText("Amount", PAGE_W - MARGIN - 22, y + 39);
  ctx.textAlign = "left";
  y += 58;
  doc.lines.forEach((line, i) => {
    ctx.font = font(500, 26);
    const subs = [
      ...line.corrections.flatMap((text) =>
        wrap(ctx, text, width - 44).map((part) => ({ part, color: RED, weight: 500 }))),
      ...(line.net
        ? wrap(ctx, line.net, width - 44).map((part) => ({ part, color: NAVY, weight: 700 }))
        : []),
    ];
    const height = 66 + subs.length * 40;
    ctx.fillStyle = i % 2 ? MINT : "#ffffff";
    ctx.fillRect(MARGIN, y, width, height);
    ctx.strokeStyle = LINE;
    ctx.lineWidth = 2;
    ctx.strokeRect(MARGIN, y, width, height);
    ctx.fillStyle = NAVY;
    ctx.font = font(600, 31);
    ctx.fillText(line.name, MARGIN + 22, y + 44);
    ctx.textAlign = "right";
    ctx.font = font(700, 31);
    ctx.fillText(line.amount, PAGE_W - MARGIN - 22, y + 44);
    ctx.textAlign = "left";
    let subY = y + 44;
    for (const sub of subs) {
      subY += 40;
      ctx.fillStyle = sub.color;
      ctx.font = font(sub.weight, 26);
      ctx.fillText(sub.part, MARGIN + 22, subY);
    }
    y += height;
  });

  const totalRow = (label: string, value: string, strong: boolean, color = NAVY) => {
    y += strong ? 84 : 62;
    ctx.fillStyle = color;
    ctx.font = font(strong ? 700 : 600, strong ? 38 : 30);
    ctx.fillText(label, MARGIN + 22, y);
    ctx.textAlign = "right";
    ctx.fillText(value, PAGE_W - MARGIN - 22, y);
    ctx.textAlign = "left";
  };
  if (doc.correctionTotal && doc.netTotal) {
    totalRow(doc.totalLabel, doc.total, false);
    totalRow("Correction withdrawn", doc.correctionTotal, false, RED);
    totalRow("Net received", doc.netTotal, true);
  } else {
    totalRow(doc.totalLabel, doc.total, true);
  }
  y += 34;
  ctx.strokeStyle = LINE;
  ctx.lineWidth = 2;
  ctx.beginPath(); ctx.moveTo(MARGIN, y); ctx.lineTo(PAGE_W - MARGIN, y); ctx.stroke();
  y += 66;
  pair("Received by", doc.receivedBy, MARGIN, y);
  pair("Payment method", doc.method, MARGIN + width * 0.36, y);
  pair(doc.balanceLabel, doc.balance, PAGE_W - MARGIN, y, true);
  y += 190;

  // Signature
  ctx.strokeStyle = NAVY;
  ctx.lineWidth = 2.5;
  ctx.beginPath(); ctx.moveTo(MARGIN, y); ctx.lineTo(MARGIN + 520, y); ctx.stroke();
  ctx.fillStyle = DIM;
  ctx.font = font(500, 26);
  ctx.fillText(`Signature (${doc.receivedBy})`, MARGIN, y + 42);
  ctx.textAlign = "right";
  ctx.fillText(doc.footer, PAGE_W - MARGIN, y + 42);
  ctx.textAlign = "left";

  // Receipt border and cut line
  ctx.strokeStyle = NAVY;
  ctx.lineWidth = 3;
  ctx.strokeRect(MARGIN - 44, top, width + 88, y + 96 - top);
  ctx.setLineDash([14, 12]);
  ctx.strokeStyle = DIM;
  ctx.lineWidth = 2;
  ctx.beginPath();
  ctx.moveTo(MARGIN - 44, y + 170);
  ctx.lineTo(PAGE_W - MARGIN + 44, y + 170);
  ctx.stroke();
  ctx.setLineDash([]);

  await savePdf([canvas], doc.filename);
}

/* ---------- PDF assembly (JPEG pages, standard PDF 1.4) ---------- */

export function buildPdfBytes(images: { bytes: Uint8Array; width: number; height: number }[]): Uint8Array {
  const enc = new TextEncoder();
  const chunks: Uint8Array[] = [];
  const offsets: number[] = [];
  let length = 0;
  const push = (data: Uint8Array | string) => {
    const bytes = typeof data === "string" ? enc.encode(data) : data;
    chunks.push(bytes);
    length += bytes.length;
  };
  const object = (id: number, body: string | Uint8Array, stream?: Uint8Array) => {
    offsets[id] = length;
    push(`${id} 0 obj\n`);
    push(body);
    if (stream) { push("\nstream\n"); push(stream); push("\nendstream"); }
    push("\nendobj\n");
  };

  push("%PDF-1.4\n%âãÏÓ\n");
  const pageIds = images.map((_, i) => 3 + i * 3);
  object(1, "<< /Type /Catalog /Pages 2 0 R >>");
  object(2, `<< /Type /Pages /Kids [${pageIds.map((id) => `${id} 0 R`).join(" ")}] /Count ${images.length} >>`);
  images.forEach((image, i) => {
    const pageId = 3 + i * 3;
    const contentId = pageId + 1;
    const imageId = pageId + 2;
    const content = `q 595.28 0 0 841.89 0 0 cm /Im${i} Do Q`;
    object(pageId,
      `<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595.28 841.89] ` +
      `/Resources << /XObject << /Im${i} ${imageId} 0 R >> >> /Contents ${contentId} 0 R >>`);
    object(contentId, `<< /Length ${content.length} >>`, enc.encode(content));
    object(imageId,
      `<< /Type /XObject /Subtype /Image /Width ${image.width} /Height ${image.height} ` +
      `/ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length ${image.bytes.length} >>`,
      image.bytes);
  });

  const xrefAt = length;
  const count = 3 + images.length * 3;
  push(`xref\n0 ${count}\n0000000000 65535 f \n`);
  for (let id = 1; id < count; id++) {
    push(`${String(offsets[id] ?? 0).padStart(10, "0")} 00000 n \n`);
  }
  push(`trailer\n<< /Size ${count} /Root 1 0 R >>\nstartxref\n${xrefAt}\n%%EOF\n`);

  const out = new Uint8Array(length);
  let at = 0;
  for (const chunk of chunks) { out.set(chunk, at); at += chunk.length; }
  return out;
}

async function savePdf(canvases: HTMLCanvasElement[], filename: string) {
  const images = await Promise.all(canvases.map(async (canvas) => {
    const blob = await new Promise<Blob | null>((resolve) => canvas.toBlob(resolve, "image/jpeg", 0.92));
    if (!blob) throw new Error("This device could not make the PDF.");
    return { bytes: new Uint8Array(await blob.arrayBuffer()), width: canvas.width, height: canvas.height };
  }));
  const pdf = new Blob([buildPdfBytes(images) as BlobPart], { type: "application/pdf" });
  const url = URL.createObjectURL(pdf);
  const link = document.createElement("a");
  link.href = url;
  link.download = filename;
  document.body.appendChild(link);
  link.click();
  link.remove();
  setTimeout(() => URL.revokeObjectURL(url), 10000);
}
