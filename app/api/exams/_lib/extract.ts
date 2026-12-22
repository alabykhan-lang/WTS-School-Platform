import JSZip from "jszip";
import mammoth from "mammoth";
import htmlToDocx from "html-to-docx";
import { classLabel, formatLagosDateTime, getExamFile, LEVEL_ORDER, LEVEL_TITLE, levelGroup } from "../_lib";

export type ExamDeadline = { category: string; deadline_at: string | null };
export type ExamSubject = { class_key: string; class_label: string; subject_index: number; subject_name: string; teacher_name: string | null };
export type ExamSubmission = {
  id: string; class_key: string; class_label: string; subject_index: number; subject_name: string;
  category: string; teacher_person_id: string; teacher_name: string; input_method: "text" | "docx" | "pdf";
  file_path: string | null; file_name: string | null; file_size: number | null; text_content: string | null;
  submitted_at: string; late: boolean; vetting_status: string; version: number; unlocked: boolean;
};
export type ExamData = {
  ok: boolean; code?: string; academic_session: string; term: string; deadlines: ExamDeadline[];
  subjects: ExamSubject[]; submissions: ExamSubmission[];
};

export type WarningItem = { class_key: string; class_label: string; subject_index: number; subject_name: string; category: string; teacher_name?: string | null; detail?: string; submitted_at?: string; late?: boolean; file_name?: string | null };

const CATEGORIES = ["CA1", "CA2", "Exam"] as const;
const keyOf = (classKey: string, subjectIndex: number, category: string) => `${classKey}:${subjectIndex}:${category}`;
// Primary (Creche to Primary 5) submits Exam questions only; JSS 1 to SS 3 keep CA1, CA2 and Exam.
export function categoriesForClass(classKey: string): readonly string[] {
  return /^(jss|ss)/i.test(String(classKey || "")) ? CATEGORIES : ["Exam"];
}

function friendlySubject(subject: ExamSubject): ExamSubject {
  return { ...subject, class_label: classLabel(subject.class_key, subject.class_label), teacher_name: subject.teacher_name || null };
}

export function buildModel(data: ExamData) {
  const subjects = (data.subjects || []).map(friendlySubject);
  const submissions = (data.submissions || []).map((s) => ({ ...s, class_label: classLabel(s.class_key, s.class_label) }));
  const subMap = new Map(submissions.map((s) => [keyOf(s.class_key, s.subject_index, s.category), s]));
  const missing: WarningItem[] = [];
  const unallocated: WarningItem[] = [];
  const pdfOnly: WarningItem[] = [];
  const late: WarningItem[] = [];
  const seenUnallocated = new Set<string>();
  for (const subject of subjects) {
    for (const category of categoriesForClass(subject.class_key)) {
      const sub = subMap.get(keyOf(subject.class_key, subject.subject_index, category));
      if (!sub) {
        missing.push({ ...subject, category });
        if (!subject.teacher_name) {
          const k = `${subject.class_key}:${subject.subject_index}`;
          if (!seenUnallocated.has(k)) {
            seenUnallocated.add(k);
            unallocated.push({ ...subject, category: "All" });
          }
        }
      }
    }
  }
  for (const sub of submissions) {
    if (sub.input_method === "pdf") pdfOnly.push({ ...sub, detail: "PDF — print separately" });
    if (sub.late) late.push({ ...sub });
  }
  const allocatedMissing = missing.filter((m) => Boolean(m.teacher_name));
  const byTeacher = new Map<string, WarningItem[]>();
  for (const item of allocatedMissing) {
    const teacher = item.teacher_name || "Unassigned";
    if (!byTeacher.has(teacher)) byTeacher.set(teacher, []);
    byTeacher.get(teacher)!.push(item);
  }
  const groups = LEVEL_ORDER.map((level) => ({
    level,
    title: LEVEL_TITLE[level],
    CA: {
      applicable: level !== "Primary",
      subjects: subjects.filter((s) => levelGroup(s.class_key) === level).length,
      submissions: submissions.filter((s) => levelGroup(s.class_key) === level && (s.category === "CA1" || s.category === "CA2")).length,
      missing: missing.filter((m) => levelGroup(m.class_key) === level && (m.category === "CA1" || m.category === "CA2")).length,
      pdf: pdfOnly.filter((p) => levelGroup(p.class_key) === level && (p.category === "CA1" || p.category === "CA2")).length,
      late: late.filter((p) => levelGroup(p.class_key) === level && (p.category === "CA1" || p.category === "CA2")).length,
    },
    Exam: {
      applicable: true,
      subjects: subjects.filter((s) => levelGroup(s.class_key) === level).length,
      submissions: submissions.filter((s) => levelGroup(s.class_key) === level && s.category === "Exam").length,
      missing: missing.filter((m) => levelGroup(m.class_key) === level && m.category === "Exam").length,
      pdf: pdfOnly.filter((p) => levelGroup(p.class_key) === level && p.category === "Exam").length,
      late: late.filter((p) => levelGroup(p.class_key) === level && p.category === "Exam").length,
    },
  }));
  return { subjects, submissions, subMap, missing, unallocated, pdfOnly, late, allocatedMissing, byTeacher, groups };
}

export function warningsForClient(data: ExamData) {
  const model = buildModel(data);
  return {
    missingCount: model.missing.length,
    allocatedMissingCount: model.allocatedMissing.length,
    unallocatedCount: model.unallocated.length,
    pdfCount: model.pdfOnly.length,
    lateCount: model.late.length,
    missing: model.allocatedMissing.slice(0, 80).map(({ class_key, class_label, subject_index, subject_name, category, teacher_name }) => ({ class_key, class_label, subject_index, subject_name, category, teacher_name })),
    unallocated: model.unallocated.map(({ class_label, subject_name }) => ({ class_label, subject_name })),
    pdfOnly: model.pdfOnly.map(({ class_label, subject_name, category, teacher_name, file_name }) => ({ class_label, subject_name, category, teacher_name, file_name })),
    late: model.late.map(({ class_label, subject_name, category, teacher_name, submitted_at }) => ({ class_label, subject_name, category, teacher_name, submitted_at })),
    groups: model.groups,
    chasing: [...model.byTeacher.entries()].map(([teacher, items]) => ({ teacher, count: items.length, items: items.slice(0, 20).map(({ class_label, subject_name, category }) => ({ class_label, subject_name, category })) })).sort((a, b) => b.count - a.count),
  };
}

function escapeHtml(value: string) {
  return value.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
}

function textHtml(text: string) {
  return text.split(/\r?\n/).map((line) => `<p>${line.trim() ? escapeHtml(line) : "&nbsp;"}</p>`).join("");
}

function formatLabel(sub: ExamSubmission) {
  if (sub.input_method === "pdf") return "PDF — print separately";
  if (sub.input_method === "docx") return "Word (.docx)";
  return "Typed text";
}

async function contentHtml(sub: ExamSubmission) {
  if (sub.input_method === "text") return textHtml(sub.text_content || "");
  if (sub.input_method === "pdf") {
    return `<p><strong>PDF — print separately:</strong> ${escapeHtml(sub.file_name || "PDF file")}</p><p>Teacher: ${escapeHtml(sub.teacher_name)} · Submitted: ${escapeHtml(formatLagosDateTime(sub.submitted_at))}</p>`;
  }
  if (!sub.file_path) return `<p><em>Word file path missing — print separately.</em></p>`;
  try {
    const bytes = await getExamFile(sub.file_path);
    const converted = await mammoth.convertToHtml({ buffer: bytes });
    return (converted.value || "").replace(/<script[\s\S]*?<\/script>/gi, "").replace(/<style[\s\S]*?<\/style>/gi, "");
  } catch {
    return `<p><em>Word file could not be read here. File: ${escapeHtml(sub.file_name || "document")}</em></p>`;
  }
}

function indexCell(subject: ExamSubject, category: string, subMap: Map<string, ExamSubmission>) {
  const sub = subMap.get(keyOf(subject.class_key, subject.subject_index, category));
  if (!subject.teacher_name) return "No teacher allocated";
  if (!sub) return "Not submitted";
  const notes = [formatLabel(sub)];
  if (sub.late) notes.push("late");
  if (sub.vetting_status === "vetted") notes.push("vetted");
  if (sub.vetting_status === "returned") notes.push("returned");
  return notes.join(" · ");
}

async function documentHtml(data: ExamData, level: string, categoryGroup: "CA" | "Exam") {
  const model = buildModel(data);
  const subjects = model.subjects.filter((s) => levelGroup(s.class_key) === level);
  const cats = level === "Primary" ? ["Exam"] : categoryGroup === "CA" ? ["CA1", "CA2"] : ["Exam"];
  const groupSubs = model.submissions.filter((s) => levelGroup(s.class_key) === level && cats.includes(s.category));
  const groupMissing = model.missing.filter((m) => levelGroup(m.class_key) === level && cats.includes(m.category));
  const groupPdf = model.pdfOnly.filter((m) => levelGroup(m.class_key) === level && cats.includes(m.category));
  const groupLate = model.late.filter((m) => levelGroup(m.class_key) === level && cats.includes(m.category));
  const title = `${LEVEL_TITLE[level]} — ${cats.length > 1 ? "Continuous Assessment (CA1 & CA2)" : "Examination"}`;
  const generated = formatLagosDateTime(new Date().toISOString());
  const headerCells = ["Class", "Subject", "Teacher", ...cats].map((label) => `<th>${escapeHtml(label)}</th>`).join("");
  const indexRows = subjects.map((subject) => `<tr>
    <td>${escapeHtml(subject.class_label)}</td>
    <td>${escapeHtml(subject.subject_name)}</td>
    <td>${escapeHtml(subject.teacher_name || "No teacher allocated")}</td>
    ${cats.map((cat) => `<td>${escapeHtml(indexCell(subject, cat, model.subMap))}</td>`).join("")}
  </tr>`).join("");

  const bySubject = new Map<string, ExamSubject>();
  for (const subject of subjects) bySubject.set(`${subject.class_key}:${subject.subject_index}`, subject);
  const submittedKeys = new Set(groupSubs.map((s) => `${s.class_key}:${s.subject_index}`));
  const sections: string[] = [];
  for (const [k, subject] of bySubject) {
    if (!submittedKeys.has(k)) continue;
    const parts: string[] = [];
    for (const cat of cats) {
      const sub = model.subMap.get(keyOf(subject.class_key, subject.subject_index, cat));
      if (!sub) {
        parts.push(`<h3>${escapeHtml(cat)} — Not submitted</h3><p><em>Still outstanding for this subject.</em></p>`);
        continue;
      }
      const meta = `Teacher: ${escapeHtml(sub.teacher_name)} · Submitted: ${escapeHtml(formatLagosDateTime(sub.submitted_at))}${sub.late ? " · LATE" : ""} · Version ${sub.version}`;
      const content = await contentHtml(sub);
      parts.push(`<h3>${escapeHtml(cat)} — ${escapeHtml(formatLabel(sub))}</h3><p><em>${meta}</em></p>${content}`);
    }
    sections.push(`<div style="page-break-before: always"><h2>${escapeHtml(subject.class_label)} — ${escapeHtml(subject.subject_name)}</h2>${parts.join("")}</div>`);
  }
  const noSections = sections.length ? sections.join("") : `<div style="page-break-before: always"><h2>No submissions</h2><p>No teacher submissions have been recorded for this group yet.</p></div>`;

  return `<!DOCTYPE html><html><head><meta charset="utf-8"><title>${escapeHtml(title)}</title></head><body>
  <div style="text-align:center">
    <p style="letter-spacing:2px;font-size:10pt">WAY TO SUCCESS STANDARD SCHOOLS</p>
    <h1 style="font-size:24pt;margin:6px 0">Examination Collation</h1>
    <h2 style="font-size:15pt;margin:4px 0">${escapeHtml(title)}</h2>
    <p style="font-size:12pt">${escapeHtml(data.academic_session)} · ${escapeHtml(data.term)}</p>
    <p style="font-size:9pt">Generated ${escapeHtml(generated)} (Africa/Lagos)</p>
  </div>
  <p><strong>Summary:</strong> ${subjects.length} subject slots · ${groupSubs.length} submissions · ${groupMissing.length} missing · ${groupPdf.length} PDF-only · ${groupLate.length} late.</p>
  <h2>Index of subjects and teachers</h2>
  <table border="1" cellpadding="4" cellspacing="0" style="border-collapse:collapse;width:100%;font-size:8pt"><thead><tr>${headerCells}</tr></thead><tbody>${indexRows || `<tr><td colspan="${3 + cats.length}">No subjects in this level.</td></tr>`}</tbody></table>
  ${groupPdf.length ? `<p style="font-size:8pt"><strong>PDF — print separately:</strong> ${escapeHtml(groupPdf.map((p) => `${p.class_label} ${p.subject_name} ${p.category} (${p.file_name || "PDF"})`).join("; "))}</p>` : ""}
  ${noSections}
  </body></html>`;
}

const DOCX_OPTIONS = {
  orientation: "portrait",
  font: "Calibri",
  fontSize: 22,
  footer: true,
  pageNumber: true,
  margins: { top: 900, right: 900, bottom: 900, left: 900 },
  table: { row: { cantSplit: true } },
} as const;

async function buildDocxBuffer(data: ExamData, level: string, catGroup: "CA" | "Exam") {
  const html = await documentHtml(data, level, catGroup);
  const output = await htmlToDocx(html, null, { ...DOCX_OPTIONS, title: `WTS ${level} ${catGroup} Collation` });
  return Buffer.isBuffer(output) ? output : Buffer.from(await (output as Blob).arrayBuffer());
}

/** One grouped class Word document — the same document the .zip contains. */
export async function buildCollationDocument(data: ExamData, level: string, catGroup: "CA" | "Exam") {
  const buffer = await buildDocxBuffer(data, level, catGroup);
  const safe = (value: string) => value.replace(/[^0-9A-Za-z]+/g, "-").replace(/^-+|-+$/g, "");
  return { buffer, filename: `WTS-${safe(level)}-${catGroup}-${safe(data.academic_session)}-${safe(data.term)}.docx` };
}

export async function buildCollationZip(data: ExamData) {
  const zip = new JSZip();
  const model = buildModel(data);
  const included: string[] = [];
  for (const level of LEVEL_ORDER) {
    for (const catGroup of ["CA", "Exam"] as const) {
      // Primary CA documents are removed: Primary submits Exam questions only.
      if (level === "Primary" && catGroup === "CA") continue;
      const buffer = await buildDocxBuffer(data, level, catGroup);
      const fileName = `${level}-${catGroup}.docx`;
      zip.file(fileName, buffer);
      included.push(fileName);
    }
  }
  const readme = [
    "WAY TO SUCCESS STANDARD SCHOOLS — EXAMINATION COLLATION",
    `${data.academic_session} · ${data.term}`,
    "",
    `Generated: ${formatLagosDateTime(new Date().toISOString())} (Africa/Lagos)`,
    "Rule: Creche to Primary 5 submit Exam questions only (no Primary CA document). JSS 1 to SS 3 keep CA1, CA2 and Exam.",
    `Documents: ${included.join(", ")}`,
    "",
    `Missing submissions: ${model.missing.length}`,
    `PDF-only (print separately): ${model.pdfOnly.length}`,
    `Late submissions: ${model.late.length}`,
    `No teacher allocated (subject slots): ${model.unallocated.length}`,
    "",
    model.pdfOnly.length ? "PDF — print separately:" : "",
    ...model.pdfOnly.map((p) => `- ${p.class_label} — ${p.subject_name} — ${p.category} — ${p.teacher_name || ""} — ${p.file_name || "PDF"}`),
    "",
    model.late.length ? "Late submissions:" : "",
    ...model.late.map((p) => `- ${p.class_label} — ${p.subject_name} — ${p.category} — ${p.teacher_name || ""}`),
  ].filter(Boolean).join("\n");
  zip.file("00-Collation-README.txt", readme);
  const content = await zip.generateAsync({ type: "nodebuffer", compression: "DEFLATE", compressionOptions: { level: 6 } });
  const safeSession = data.academic_session.replace(/[^0-9A-Za-z]+/g, "-");
  const safeTerm = data.term.replace(/[^0-9A-Za-z]+/g, "-");
  return { buffer: content, filename: `WTS-Exam-Collation-${safeSession}-${safeTerm}.zip`, included, model };
}
