import React, { type ReactNode } from "react";
import path from "node:path";
import { Document, Font, Page, StyleSheet, Text, View, renderToBuffer } from "@react-pdf/renderer";

export type PdfWeek = {
  id: number;
  week_no: number;
  topic: string;
  scheme_row: string[];
  breakdown: string;
  notes: string | null;
};
export type PdfSubject = {
  id: number;
  class_key: string;
  display_name: string;
  curriculum_label: string;
  subject_key: string;
  subject_name: string;
  has_notes: boolean;
  scheme_headers: string[];
};

let fontsReady = false;
function ensureFonts() {
  if (fontsReady) return;
  const dir = path.join(process.cwd(), "public", "fonts");
  Font.register({ family: "TC", src: path.join(dir, "TeachingCompassSans.ttf") });
  Font.register({ family: "TCB", src: path.join(dir, "TeachingCompassSans-Bold.ttf") });
  fontsReady = true;
}

const styles = StyleSheet.create({
  page: { paddingTop: 24, paddingBottom: 30, paddingHorizontal: 24, fontSize: 8.2, lineHeight: 1.35, fontFamily: "TC", color: "#1a2a4a" },
  top: { paddingBottom: 8, borderBottomWidth: 2, borderBottomColor: "#1a2a4a", marginBottom: 10 },
  eyebrow: { fontSize: 7, fontFamily: "TCB", letterSpacing: 1.2, color: "#0f766e", marginBottom: 4 },
  title: { fontSize: 20, fontFamily: "TCB", color: "#1a2a4a", marginBottom: 4 },
  meta: { fontSize: 9, color: "#4d5f7a" },
  h2: { fontSize: 13, fontFamily: "TCB", color: "#1a2a4a", marginTop: 8, marginBottom: 5 },
  weekTitle: { fontSize: 11.5, fontFamily: "TCB", color: "#1a2a4a", paddingBottom: 3, borderBottomWidth: 0.7, borderBottomColor: "#c8d9d1", marginBottom: 6 },
  subhead: { fontSize: 7.5, fontFamily: "TCB", color: "#0f766e", textTransform: "uppercase", letterSpacing: 0.5, marginTop: 8, marginBottom: 3 },
  p: { fontSize: 8.2, lineHeight: 1.35, marginBottom: 4, color: "#1a2a4a" },
  b: { fontFamily: "TCB" },
  mdH1: { fontSize: 11, fontFamily: "TCB", marginTop: 6, marginBottom: 2, color: "#1a2a4a" },
  mdH2: { fontSize: 10, fontFamily: "TCB", marginTop: 5, marginBottom: 2, color: "#1a2a4a" },
  mdH3: { fontSize: 9.2, fontFamily: "TCB", marginTop: 4, marginBottom: 2, color: "#1a2a4a" },
  listRow: { flexDirection: "row", marginBottom: 2, paddingRight: 2 },
  listNum: { width: 15, fontFamily: "TCB", fontSize: 8.2, color: "#0f766e" },
  listBullet: { width: 10, fontSize: 8.2, color: "#0f766e" },
  listText: { flex: 1, fontSize: 8.2, lineHeight: 1.35, color: "#1a2a4a" },
  quote: { marginVertical: 3, padding: 5, backgroundColor: "#edf8f4", borderLeftWidth: 2, borderLeftColor: "#7dd4b0" },
  table: { width: "100%", borderWidth: 0.6, borderColor: "#9fb3ad", marginBottom: 4 },
  tr: { flexDirection: "row", width: "100%" },
  th: { padding: 3, backgroundColor: "#e8f3ed", borderRightWidth: 0.5, borderBottomWidth: 0.6, borderColor: "#9fb3ad", fontFamily: "TCB", fontSize: 6.8, lineHeight: 1.25, color: "#1a2a4a" },
  td: { padding: 3, borderRightWidth: 0.5, borderBottomWidth: 0.5, borderColor: "#9fb3ad", fontSize: 6.9, lineHeight: 1.28, color: "#1a2a4a" },
  tableLabel: { fontFamily: "TCB", color: "#0f766e" },
  code: { fontFamily: "Courier", fontSize: 6.2, lineHeight: 1.22, marginTop: 3, marginBottom: 5, padding: 5, backgroundColor: "#f3f6f9", color: "#1a2a4a", whiteSpace: "pre" },
  footer: { position: "absolute", bottom: 12, left: 24, right: 24, fontSize: 6.5, color: "#4d5f7a", textAlign: "center" },
  week: { marginBottom: 6 },
});

function inlineNodes(text: string): ReactNode[] {
  const source = String(text || "");
  const parts: ReactNode[] = [];
  const pattern = /(\*\*[^*]+\*\*|`[^`]+`)/g;
  let last = 0;
  let key = 0;
  let match: RegExpExecArray | null;
  while ((match = pattern.exec(source))) {
    if (match.index > last) parts.push(source.slice(last, match.index));
    const token = match[0];
    if (token.startsWith("**")) parts.push(<Text key={key++} style={styles.b}>{token.slice(2, -2)}</Text>);
    else parts.push(token.slice(1, -1));
    last = match.index + token.length;
  }
  if (last < source.length) parts.push(source.slice(last));
  return parts;
}

function cells(line: string) {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((cell) => cell.trim());
}
function isTableSeparator(line: string) {
  return /^\s*\|?[\s:|-]+\|[\s:|-]*$/.test(line) && line.includes("-");
}

function stripWeekLead(text: string, weekNo: number) {
  const source = String(text || "").trim();
  if (!source) return "";
  const heading = new RegExp(`^###\\s*Week\\s*${weekNo}\\b[^\\n]*\\n?`, "i");
  if (heading.test(source)) return source.replace(heading, "").trim();
  const bullet = new RegExp(`^-\\s*\\*\\*Week\\s*${weekNo}\\b.*?\\*\\*:?\\s*`, "i");
  if (bullet.test(source)) return source.replace(bullet, "").trim();
  return source;
}

function markdownNodes(text: string, keyPrefix: string): ReactNode[] {
  const lines = String(text || "").replace(/\r/g, "").split("\n");
  const blocks: ReactNode[] = [];
  let i = 0;
  let key = 0;
  while (i < lines.length) {
    const raw = lines[i];
    const line = raw.trim();
    if (!line) { i += 1; continue; }

    if (line.startsWith("```")) {
      i += 1;
      const code: string[] = [];
      while (i < lines.length && !lines[i].trim().startsWith("```")) { code.push(lines[i]); i += 1; }
      i += 1;
      blocks.push(<Text key={`${keyPrefix}-c${key++}`} style={styles.code}>{code.join("\n")}</Text>);
      continue;
    }

    if (line.startsWith("|") && i + 1 < lines.length && isTableSeparator(lines[i + 1])) {
      const head = cells(line);
      i += 2;
      const rows: string[][] = [];
      while (i < lines.length && lines[i].trim().startsWith("|")) { rows.push(cells(lines[i])); i += 1; }
      const width = `${Math.floor(100 / Math.max(head.length, 1))}%`;
      blocks.push(
        <View key={`${keyPrefix}-t${key++}`} style={styles.table} wrap={false}>
          <View style={styles.tr}>
            {head.map((h, idx) => <Text key={idx} style={[styles.th, { width: width as unknown as number }]}>{inlineNodes(h)}</Text>)}
          </View>
          {rows.map((row, r) => (
            <View key={r} style={styles.tr}>
              {head.map((_, c) => <Text key={c} style={[styles.td, { width: width as unknown as number }]}>{inlineNodes(row[c] || "")}</Text>)}
            </View>
          ))}
        </View>
      );
      continue;
    }

    const heading = /^(#{1,4})\s+(.*)$/.exec(line);
    if (heading) {
      const level = heading[1].length;
      const style = level <= 1 ? styles.mdH1 : level === 2 ? styles.mdH2 : styles.mdH3;
      blocks.push(<Text key={`${keyPrefix}-h${key++}`} style={style}>{inlineNodes(heading[2])}</Text>);
      i += 1; continue;
    }

    if (/^\d+\.\s+/.test(line)) {
      const items: { num: string; text: string }[] = [];
      while (i < lines.length && /^\d+\.\s+/.test(lines[i].trim())) {
        const m = /^(\d+)\.\s+(.*)$/.exec(lines[i].trim())!;
        items.push({ num: `${m[1]}.`, text: m[2] }); i += 1;
      }
      items.forEach((item, idx) => blocks.push(
        <View key={`${keyPrefix}-o${key++}-${idx}`} style={styles.listRow}>
          <Text style={styles.listNum}>{item.num}</Text>
          <Text style={styles.listText}>{inlineNodes(item.text)}</Text>
        </View>
      ));
      continue;
    }

    if (/^[-•]\s+/.test(line)) {
      const items: string[] = [];
      while (i < lines.length && /^[-•]\s+/.test(lines[i].trim())) {
        items.push(lines[i].trim().replace(/^[-•]\s+/, "")); i += 1;
      }
      items.forEach((item, idx) => blocks.push(
        <View key={`${keyPrefix}-u${key++}-${idx}`} style={styles.listRow}>
          <Text style={styles.listBullet}>•</Text>
          <Text style={styles.listText}>{inlineNodes(item)}</Text>
        </View>
      ));
      continue;
    }

    if (line.startsWith(">")) {
      const quote: string[] = [];
      while (i < lines.length && lines[i].trim().startsWith(">")) { quote.push(lines[i].trim().replace(/^>\s?/, "")); i += 1; }
      blocks.push(<View key={`${keyPrefix}-q${key++}`} style={styles.quote}><Text style={styles.p}>{inlineNodes(quote.join(" "))}</Text></View>);
      continue;
    }

    const paragraph: string[] = [line];
    i += 1;
    while (i < lines.length) {
      const next = lines[i].trim();
      if (!next || next.startsWith("|") || next.startsWith("```") || /^(#{1,4})\s+/.test(next) || /^\d+\.\s+/.test(next) || /^[-•]\s+/.test(next) || next.startsWith(">")) break;
      paragraph.push(next); i += 1;
    }
    blocks.push(<Text key={`${keyPrefix}-p${key++}`} style={styles.p}>{inlineNodes(paragraph.join(" "))}</Text>);
  }
  return blocks;
}

function schemeWidths(count: number) {
  if (count >= 7) return [6, 19, 14, 25, 18, 12, 6];
  if (count === 6) return [7, 20, 16, 25, 19, 13];
  if (count === 5) return [8, 27, 25, 25, 15];
  if (count === 4) return [8, 34, 34, 24];
  if (count === 3) return [9, 53, 38];
  return Array.from({ length: count }, () => 100 / Math.max(count, 1));
}

export function teachingCompassFilename(subject: PdfSubject) {
  const base = `${subject.display_name}-${subject.subject_name}-Second-Term`
    .replace(/[^A-Za-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "");
  return `${base}.pdf`;
}

export async function renderTeachingCompassPdf(subject: PdfSubject, weeks: PdfWeek[]): Promise<Buffer> {
  ensureFonts();
  const widths = schemeWidths(subject.scheme_headers.length || 1);
  const doc = (
    <Document title={`Teaching Compass — ${subject.display_name} ${subject.subject_name}`} author="Way to Success Standard Schools" subject="Scheme of Work & Weekly Breakdown">
      <Page size="A4" style={styles.page}>
        <View style={styles.top}>
          <Text style={styles.eyebrow}>WAY TO SUCCESS STANDARD SCHOOLS</Text>
          <Text style={styles.title}>Teaching Compass</Text>
          <Text style={styles.meta}>{subject.display_name} · {subject.curriculum_label} · {subject.subject_name} · Second Term · Weeks 1–10</Text>
        </View>
        <Text style={styles.h2}>Scheme of Work</Text>
        <View style={styles.table}>
          <View style={styles.tr} wrap={false}>
            {subject.scheme_headers.map((header, idx) => (
              <Text key={idx} style={[styles.th, { width: `${widths[idx] || 10}%` }]}>{header}</Text>
            ))}
          </View>
          {weeks.map((week) => (
            <View key={week.id} style={styles.tr} wrap={false}>
              {subject.scheme_headers.map((_, idx) => (
                <Text key={idx} style={[styles.td, { width: `${widths[idx] || 10}%` }]}>{week.scheme_row[idx] || ""}</Text>
              ))}
            </View>
          ))}
        </View>
        <Text style={styles.footer} fixed render={({ pageNumber, totalPages }) => `Teaching Compass · ${subject.display_name} · ${subject.subject_name} · Page ${pageNumber} of ${totalPages}`} />
      </Page>

      {weeks.map((week) => (
        <Page key={week.id} size="A4" style={styles.page}>
          <Text style={styles.weekTitle}>Week {week.week_no} — {week.topic}</Text>
          <Text style={styles.subhead}>Weekly breakdown</Text>
          {markdownNodes(stripWeekLead(week.breakdown || "", week.week_no), `w${week.week_no}b`)}
          {subject.has_notes ? (
            <>
              <Text style={styles.subhead}>Notes</Text>
              {markdownNodes(week.notes || "", `w${week.week_no}n`)}
            </>
          ) : null}
          <Text style={styles.footer} fixed render={({ pageNumber, totalPages }) => `Teaching Compass · ${subject.display_name} · ${subject.subject_name} · Page ${pageNumber} of ${totalPages}`} />
        </Page>
      ))}
    </Document>
  );
  return renderToBuffer(doc);
}
