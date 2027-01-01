import JSZip from "jszip";
import mammoth from "mammoth";
import htmlToDocx from "html-to-docx";
import { classLabel, getExamFile, isPrimaryLevel, LEVEL_ORDER, LEVEL_TITLE, levelGroup } from "../_lib";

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
      applicable: !isPrimaryLevel(level),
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

async function contentHtml(sub: ExamSubmission) {
  if (sub.input_method === "text") return textHtml(sub.text_content || "");
  if (sub.input_method === "pdf") {
    return `<p><strong>PDF — print separately:</strong> ${escapeHtml(sub.file_name || "PDF file")}</p>`;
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

async function documentHtml(data: ExamData, level: string, categoryGroup: "CA" | "Exam") {
  const model = buildModel(data);
  const subjects = model.subjects.filter((s) => levelGroup(s.class_key) === level);
  const cats = isPrimaryLevel(level) ? ["Exam"] : categoryGroup === "CA" ? ["CA1", "CA2"] : ["Exam"];
  const title = `${LEVEL_TITLE[level]} \u2014 ${cats.length > 1 ? "Continuous Assessment (CA1 & CA2)" : "Examination"}`;
  const bySubject = new Map<string, ExamSubject>();
  for (const subject of subjects) bySubject.set(`${subject.class_key}:${subject.subject_index}`, subject);
  const sections: string[] = [];
  for (const subject of bySubject.values()) {
    const parts: string[] = [];
    for (const cat of cats) {
      const sub = model.subMap.get(keyOf(subject.class_key, subject.subject_index, cat));
      if (!sub) continue;
      const content = await contentHtml(sub);
      parts.push(cats.length > 1 ? `<h3>${escapeHtml(cat)}</h3>${content}` : content);
    }
    if (parts.length) sections.push(`<div style="page-break-before: always"><h2>${escapeHtml(subject.class_label)} \u2014 ${escapeHtml(subject.subject_name)}</h2>${parts.join("")}</div>`);
  }
  const body = sections.length ? sections.join("") : `<p>No questions submitted yet.</p>`;
  return `<!DOCTYPE html><html><head><meta charset="utf-8"><title>${escapeHtml(title)}</title></head><body>
  <div style="text-align:center">
    <p style="letter-spacing:2px;font-size:10pt">WAY TO SUCCESS STANDARD SCHOOLS</p>
    <h1 style="font-size:20pt;margin:6px 0">${escapeHtml(title)}</h1>
    <p style="font-size:12pt">${escapeHtml(data.academic_session)} \u00b7 ${escapeHtml(data.term)}</p>
  </div>
  ${body}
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
      // Primary classes are per class like secondary, Exam only: no CA document per primary class.
      if (isPrimaryLevel(level) && catGroup === "CA") continue;
      const buffer = await buildDocxBuffer(data, level, catGroup);
      const fileName = `${level}-${catGroup}.docx`;
      zip.file(fileName, buffer);
      included.push(fileName);
    }
  }
  const readme = [
    "WAY TO SUCCESS STANDARD SCHOOLS \u2014 EXAMINATION COLLATION",
    `${data.academic_session} \u00b7 ${data.term}`,
    "",
    `Documents: ${included.join(", ")}`,
  ].join("\n");
  zip.file("00-Collation-README.txt", readme);
  const content = await zip.generateAsync({ type: "nodebuffer", compression: "DEFLATE", compressionOptions: { level: 6 } });
  const safeSession = data.academic_session.replace(/[^0-9A-Za-z]+/g, "-");
  const safeTerm = data.term.replace(/[^0-9A-Za-z]+/g, "-");
  return { buffer: content, filename: `WTS-Exam-Collation-${safeSession}-${safeTerm}.zip`, included, model };
}
