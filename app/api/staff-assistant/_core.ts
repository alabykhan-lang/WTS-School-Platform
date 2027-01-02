/**
 * Personalised staff assistant — capability parity, server-scoped.
 *
 * One constitution for every account: the assistant may do what the
 * signed-in account itself may do in the portal, nothing more. Every tool
 * is backed by an existing session-scoped RPC / app session
 * (mintAppSession) that enforces that account's own permissions and scope
 * server-side — Results, Registry, Attendance and Notifications sessions
 * are minted for this account only, finance/compass/exam RPCs check the
 * account's role, site and allocations, and report output re-checks the
 * Results session's own report permission.
 *
 * Reads follow the management default policy. Writes are offered only
 * when management enables writes (management itself always may propose),
 * and every write is a proposal first: a confirmation card naming the
 * exact change, a human tap, a single-use approval, an audit row, and a
 * read-back where the module supports one. Exam/CA drafts add a stricter
 * rule: the model may draft and save a draft, but only the human can
 * approve it and only the human can submit it; submission is idempotent.
 *
 * Deliberately excluded from the model surface: agent-key creation /
 * revocation and provider-key settings (secrets must never pass through
 * the model), and binary signature upload. Those stay in their own
 * management screens. The Proprietor / Vice Principal full assistant at
 * /assistant is unchanged and separate.
 */

export type StaffPolicy = {
  enabled: boolean;
  reads_enabled: boolean;
  writes_enabled: boolean;
  daily_cap: number;
};

export const DEFAULT_STAFF_POLICY: StaffPolicy = {
  enabled: true,
  reads_enabled: true,
  writes_enabled: false,
  daily_cap: 30,
};

export type StaffContext = {
  ok: boolean;
  code?: string;
  person?: { person_id?: string; full_name?: string; staff_number?: string | null; designation?: string; classification?: string | null };
  is_management?: boolean;
  roles?: string[];
  policy?: Partial<StaffPolicy>;
  usage?: { used_today?: number };
  allocations?: {
    classes?: Array<{ class_key: string; responsibility?: string }>;
    subjects?: Array<{ class_key: string; subject_index: number; subject_name?: string }>;
    portfolios?: string[];
  };
  finance?: { role?: string; site?: string | null };
  academic_session?: string | null;
  term?: string | null;
};

export function resolvePolicy(context: StaffContext): StaffPolicy {
  const raw = context.policy || {};
  return {
    enabled: raw.enabled !== false,
    reads_enabled: raw.reads_enabled !== false,
    writes_enabled: raw.writes_enabled === true,
    daily_cap: Number.isFinite(Number(raw.daily_cap)) ? Math.max(0, Math.floor(Number(raw.daily_cap))) : DEFAULT_STAFF_POLICY.daily_cap,
  };
}

/** Anonymous callers never reach a tool or the model. */
export function sessionGate(session: { id: string; secret: string } | null): { ok: true } | { ok: false; status: 401; code: string } {
  if (!session) return { ok: false, status: 401, code: "STAFF_SESSION_REQUIRED" };
  return { ok: true };
}

/** Management default configuration gate. Config off denies the whole turn. */
export function policyGate(policy: StaffPolicy, isManagement: boolean): { ok: true } | { ok: false; status: 403; code: string } {
  if (isManagement) return { ok: true };
  if (!policy.enabled) return { ok: false, status: 403, code: "STAFF_ASSISTANT_DISABLED" };
  if (!policy.reads_enabled) return { ok: false, status: 403, code: "STAFF_ASSISTANT_READS_DISABLED" };
  return { ok: true };
}

export const READ_TOOLS = [
  "my_profile",
  "my_allocations",
  "my_teaching_compass",
  "my_notices",
  "my_scores_summary",
] as const;

export function isBursar(context: StaffContext): boolean {
  return context.finance?.role === "temporary_bursar" || context.finance?.role === "permanent_bursar";
}

export function canReadFinance(context: StaffContext): boolean {
  return isBursar(context) || context.finance?.role === "proprietor" || context.is_management === true;
}

export const PORTAL_READ_TOOLS = [
  "portal_results_read",
  "portal_results_history",
  "portal_class_analysis",
  "portal_registry_read",
  "portal_attendance_read",
  "portal_notification_read",
  "report_card",
  "exam_dashboard",
  "exam_submission_detail",
  "exam_draft_list",
  "exam_draft_read",
] as const;

export const PORTAL_WRITE_TOOLS = [
  "portal_results_write",
  "portal_registry_write",
  "portal_attendance_write",
  "portal_notification_write",
  "exam_manage",
  "exam_draft_save",
] as const;

/** Write tools this account may be offered; the downstream module still
 *  enforces the account's own grant on every confirmed write. */
export function writeToolNames(context: StaffContext): string[] {
  const policy = resolvePolicy(context);
  const management = context.is_management === true;
  if (!management && !policy.writes_enabled) return [];
  const tools: string[] = ["compass_set_progress", "mark_my_notice_read", ...PORTAL_WRITE_TOOLS];
  if (canReadFinance(context)) tools.push("finance_record_payment", "finance_record_reversal");
  if (isBursar(context)) tools.push("finance_record_money_out");
  if (management) tools.push("finance_admin", "assistant_config_save");
  return tools;
}

/** The exact tool names this account may use. Nothing else is ever offered. */
export function allowedToolNames(context: StaffContext): string[] {
  const policy = resolvePolicy(context);
  const management = context.is_management === true;
  if (!management && (!policy.enabled || !policy.reads_enabled)) return [];
  const tools: string[] = [
    ...READ_TOOLS,
    "my_duties",
    "my_exam_slots",
    "my_compass_pdf",
    ...PORTAL_READ_TOOLS,
  ];
  if (canReadFinance(context)) tools.push("my_finance_detail");
  if (isBursar(context)) tools.push("my_finance_summary");
  if (management) tools.push("exam_setup", "assistant_config_read");
  tools.push(...writeToolNames(context));
  return tools;
}

/* ---------- action allowlists (unknown actions are never forwarded) ---------- */

export const RESULTS_READ_RESOURCES = [
  "classes", "fees", "published_subjects", "remarks", "result_summary",
  "scores", "students", "subjects", "traits",
] as const;

export const RESULTS_HISTORY_RESOURCES = [
  "contexts", "enrollments", "scores", "traits", "remarks", "fees",
  "subjects", "students", "graduates",
] as const;

/** Results writes a teacher/bursar account may propose. Management-only
 *  settings actions are checked again in the route. Agent keys and
 *  provider keys are never model tools. */
export const RESULTS_WRITE_ACTIONS = [
  "scores.enter", "traits.enter", "remarks.enter", "fees.update",
  "students.upsert", "students.archive",
  "settings.app_config.update", "settings.override.set", "settings.override.clear",
  "staff.write_access.update", "staff.write_access.bulk",
] as const;

export const RESULTS_MANAGEMENT_ACTIONS = [
  "settings.app_config.update", "settings.override.set", "settings.override.clear",
  "staff.write_access.update", "staff.write_access.bulk",
] as const;

export const REGISTRY_READ_ACTIONS = [
  "students", "student", "guardians", "staff", "staff_self", "registrations",
  "catalog", "allocations", "calendar", "prefect", "portfolio",
  "portal_access", "dashboard",
] as const;

export const REGISTRY_WRITE_ACTIONS = [
  "students.update", "student.update", "students.archive", "students.restore",
  "guardian.upsert", "allocations.class.set", "allocations.subject.set",
  "allocations.class.end", "portal.access.set", "registration.approve",
  "calendar.transition", "prefect.select",
] as const;

export const ATTENDANCE_READ_RPCS = [
  "attendance_strict_read_api", "attendance_roster_sync_status_api",
] as const;

export const ATTENDANCE_WRITE_RPCS = [
  "attendance_strict_write_api", "attendance_qr_card_api",
  "attendance_roster_sync_api", "attendance_roster_sync_retry_api",
] as const;

export const NOTIFICATION_READ_RPCS = [
  "school_notification_control_read_api",
  "school_notification_recipient_admin_read_api",
  "school_guardian_import_admin_read_api",
] as const;

export const NOTIFICATION_WRITE_RPCS = [
  "school_notification_control_write_api",
  "school_notification_recipient_admin_write_api",
  "school_guardian_import_admin_write_api",
  "school_notification_message_admin_write_api",
  "school_notification_bulk_message_api",
  "school_notification_template_send_api",
] as const;

export const EXAM_MANAGE_ACTIONS = [
  "set_deadline", "vet", "unlock", "grant_officer", "revoke_officer",
] as const;

export const FINANCE_ADMIN_ACTIONS = [
  "updateLevelCharges", "addFeeCategory", "setFeeCategoryOn", "setGrace",
  "updateNames", "setRole", "proceedToNextTerm",
] as const;

export const TOOL_DEFINITIONS: Record<string, { description: string; parameters: Record<string, unknown> }> = {
  my_profile: {
    description: "Read the signed-in staff member's own profile (name, staff number, designation, roles, session and term).",
    parameters: { type: "object", properties: {} },
  },
  my_allocations: {
    description: "Read the signed-in staff member's own class allocations, subject allocations and portfolios for the current session.",
    parameters: { type: "object", properties: {} },
  },
  my_duties: {
    description: "Read the signed-in staff member's own duties and score-entry status for the current term. The server filters duties to this account.",
    parameters: { type: "object", properties: {} },
  },
  my_exam_slots: {
    description: "Read only this account's Examination Collation slots and the current state of its own submissions. Do not use for whole-school dashboard questions.",
    parameters: { type: "object", properties: {} },
  },
  my_compass_pdf: {
    description: "Give the signed-in teacher the direct download link for their own allocated Teaching Compass subject PDF. The subjectId must come from my_teaching_compass.",
    parameters: { type: "object", required: ["subjectId"], properties: { subjectId: { type: "integer" } } },
  },
  my_finance_detail: {
    description: "Read detailed finance state only when the signed-in account has a bursar or proprietor/management finance role. The finance RPC enforces the bursar's own site or proprietor scope. Without filters it returns charges, periods, level charges, names, counts and the most recent payment/money-out/reversal rows; pass search (learner name/admission number), pupilId or className for that learner's/class's full payment, reversal, carryover and grace rows, and limit for more recent rows.",
    parameters: { type: "object", properties: { search: { type: "string" }, pupilId: { type: "string" }, className: { type: "string" }, limit: { type: "integer", description: "Recent rows per register, 1-200" } } },
  },
  my_teaching_compass: {
    description: "Read Teaching Compass for the signed-in teacher's own allocated classes/subjects only. Without subjectId, lists their classes and subjects with progress counts. With subjectId (from that list), reads that subject's weekly scheme, breakdown and notes. Subjects outside their allocation are denied by the server.",
    parameters: { type: "object", properties: { subjectId: { type: "integer", description: "Teaching Compass subject id from the my_teaching_compass list" } } },
  },
  my_notices: {
    description: "Read the signed-in staff member's own school notices (title, body, date, read/unread).",
    parameters: { type: "object", properties: { limit: { type: "integer", description: "How many recent notices, 1-20" } } },
  },
  my_scores_summary: {
    description: "Read score analysis for the signed-in teacher's own allocated classes/subjects only (averages, coverage, pass rates, best/support learners in their own subjects). It cannot read another teacher's or an unallocated class's scores.",
    parameters: { type: "object", properties: {} },
  },
  my_finance_summary: {
    description: "Bursars only: summary totals for the signed-in bursar's own site only (pupils count, payments total/count, money-out total/count, reversals total for the current period). No pupil-level rows, and the other site is denied by the server.",
    parameters: { type: "object", properties: {} },
  },
  mark_my_notice_read: {
    description: "Propose marking one of the signed-in staff member's own unread notices as read. Requires the user's confirmation card.",
    parameters: { type: "object", required: ["notificationId"], properties: { notificationId: { type: "string" } } },
  },
  compass_set_progress: {
    description: "Propose marking one Teaching Compass week (from a subject's scoped detail) as not_started, in_progress or completed. This never writes directly: the staff member sees a confirmation card and must confirm before anything is saved.",
    parameters: {
      type: "object",
      required: ["subjectId", "weekId", "status"],
      properties: {
        subjectId: { type: "integer", description: "Teaching Compass subject id from my_teaching_compass" },
        weekId: { type: "integer" },
        status: { type: "string", enum: ["not_started", "in_progress", "completed"] },
        completedOn: { type: "string", description: "YYYY-MM-DD, only for completed" },
        label: { type: "string", description: "Short human label, e.g. 'JSS1 Mathematics Week 3'" },
      },
    },
  },
  portal_results_read: {
    description: "Read Results Portal data through this account's own Results session: class rosters (students), scores detail, subjects, traits, remarks, fees, published subjects, classes or a class result_summary. The portal applies this account's permissions and class scope; a denial is final. For whole-class pass/fail, coverage, averages or rankings use portal_class_analysis once instead.",
    parameters: { type: "object", required: ["resource"], properties: { resource: { type: "string", enum: [...RESULTS_READ_RESOURCES] }, classKey: { type: "string" }, studentId: { type: "string" }, subjectIndex: { type: "integer" }, term: { type: "string" }, academicSession: { type: "string" } } },
  },
  portal_results_history: {
    description: "Read earlier sessions and closed terms through this account's own Results session, read-only. Use resource contexts for the real list of past sessions/terms; enrollments with studentId for a learner's class per session; then scores/traits/remarks/fees/subjects/students/graduates for that session and term.",
    parameters: { type: "object", properties: { resource: { type: "string", enum: [...RESULTS_HISTORY_RESOURCES] }, classKey: { type: "string" }, studentId: { type: "string" }, term: { type: "string" }, academicSession: { type: "string" } } },
  },
  portal_class_analysis: {
    description: "Complete class analysis from the Results Portal through this account's own session: coverage, per-subject pass/fail, top performers and overall order, computed server-side. Pass classKey for one class; omit it only when this account may read the whole school. basis defaults to current; subject names one subject; list true returns the whole score sheet; breakdown true adds per-subject breakdowns.",
    parameters: { type: "object", properties: { classKey: { type: "string" }, basis: { type: "string", enum: ["current", "ca", "ca1", "ca2", "ca3", "exam"] }, subject: { type: "string" }, topN: { type: "integer" }, classes: { type: "array", items: { type: "string" } }, coverage: { type: "boolean" }, includeMissing: { type: "boolean" }, breakdown: { type: "boolean" }, list: { type: "boolean" }, source: { type: "boolean" }, term: { type: "string" }, academicSession: { type: "string" } } },
  },
  portal_registry_read: {
    description: "Read the Central Registry through this account's own Registry session. Actions: students (classKey/search/status), student (studentId), guardians (studentId), staff, staff_self, registrations, catalog, allocations, calendar, prefect, portfolio, portal_access, dashboard. The Registry enforces this account's scope; guardian contacts are returned only when this account may see them.",
    parameters: { type: "object", required: ["action"], properties: { action: { type: "string", enum: [...REGISTRY_READ_ACTIONS] }, payload: { type: "object", additionalProperties: true } } },
  },
  portal_attendance_read: {
    description: "Read the Attendance System through this account's own attendance grant. rpc is attendance_strict_read_api or attendance_roster_sync_status_api; pass its normal action and payload. If this account has no attendance grant the system denies it — report that plainly.",
    parameters: { type: "object", required: ["rpc", "action"], properties: { rpc: { type: "string", enum: [...ATTENDANCE_READ_RPCS] }, action: { type: "string" }, payload: { type: "object", additionalProperties: true } } },
  },
  portal_notification_read: {
    description: "Read the Notifications System through this account's own notification grant (control, recipient-admin or guardian-import read RPCs) with its normal action and payload. If this account has no notification grant the system denies it — report that plainly.",
    parameters: { type: "object", required: ["rpc"], properties: { rpc: { type: "string", enum: [...NOTIFICATION_READ_RPCS] }, action: { type: "string" }, payload: { type: "object", additionalProperties: true } } },
  },
  report_card: {
    description: "Prepare one learner's report card, only when this account's Results session carries report-output permission (teachers without it are denied by the server). Pass classKey plus studentId or search (name/admission number), and term/academicSession for a past term.",
    parameters: { type: "object", properties: { classKey: { type: "string" }, studentId: { type: "string" }, search: { type: "string" }, term: { type: "string" }, academicSession: { type: "string" } } },
  },
  exam_dashboard: {
    description: "Read the Examination Collation dashboard status (submitted/not per class, subject and category, deadlines). Status only; submission contents and vetting notes are not in this view.",
    parameters: { type: "object", properties: {} },
  },
  exam_submission_detail: {
    description: "Read one Examination Collation submission in detail by submissionId. The server returns it only to its teacher or to an account with extraction/management access.",
    parameters: { type: "object", required: ["submissionId"], properties: { submissionId: { type: "string" } } },
  },
  exam_setup: {
    description: "Management only: read Examination Collation setup — terms, deadlines, exam officers, staff list and the audit trail.",
    parameters: { type: "object", properties: {} },
  },
  assistant_config_read: {
    description: "Management only: read the staff-assistant policy — management default, role overrides, known roles and account overrides.",
    parameters: { type: "object", properties: {} },
  },
  portal_results_write: {
    description: "Propose a Results Portal write through this account's own session: scores.enter (class_key, student_id, subject_index, ca1/ca2/ca3/exam), traits.enter (trait_name, rating), remarks.enter (remark text as academic), fees.update (total, paid, debt), students.upsert, students.archive; management may also propose settings and staff write-access actions. Never writes directly: the confirmation card shows old and new values and the human must confirm. The portal enforces entry openings, freezes and this account's scope.",
    parameters: { type: "object", required: ["action", "payload"], properties: { action: { type: "string", enum: [...RESULTS_WRITE_ACTIONS] }, payload: { type: "object", additionalProperties: true } } },
  },
  portal_registry_write: {
    description: "Propose a Central Registry write through this account's own session: students.update, student.update, students.archive, students.restore, guardian.upsert, allocations.class.set, allocations.subject.set, allocations.class.end, portal.access.set, registration.approve, calendar.transition, prefect.select. Confirmation card first; the Registry enforces this account's scope (for example a class teacher's own class).",
    parameters: { type: "object", required: ["action", "payload"], properties: { action: { type: "string", enum: [...REGISTRY_WRITE_ACTIONS] }, payload: { type: "object", additionalProperties: true } } },
  },
  portal_attendance_write: {
    description: "Propose an Attendance System write through this account's own attendance grant (strict write, QR card, or roster sync RPCs) with its normal action and payload. Confirmation card first; the Attendance System enforces this account's permissions.",
    parameters: { type: "object", required: ["rpc", "action"], properties: { rpc: { type: "string", enum: [...ATTENDANCE_WRITE_RPCS] }, action: { type: "string" }, payload: { type: "object", additionalProperties: true } } },
  },
  portal_notification_write: {
    description: "Propose a Notifications System write or send through this account's own notification grant. For a send, the payload must carry the exact recipients, template/message and scope; the confirmation card shows them and nothing is sent until the human confirms.",
    parameters: { type: "object", required: ["rpc"], properties: { rpc: { type: "string", enum: [...NOTIFICATION_WRITE_RPCS] }, action: { type: "string" }, payload: { type: "object", additionalProperties: true } } },
  },
  exam_manage: {
    description: "Propose an Examination Collation management action: set_deadline (category CA1/CA2/Exam, term_name, deadline_date), vet (submission_id, decision vetted/returned, note), unlock (submission_id, note), grant_officer or revoke_officer (person_id). Confirmation card first; the server allows only management/exam-officer accounts.",
    parameters: { type: "object", required: ["action", "payload"], properties: { action: { type: "string", enum: [...EXAM_MANAGE_ACTIONS] }, payload: { type: "object", additionalProperties: true } } },
  },
  finance_record_payment: {
    description: "Propose recording a finance payment in this account's finance scope (bursar: own site only; proprietor: either site). pupilId and chargeIds must come from my_finance_detail. lines is [{chargeId, amount}] in whole naira; date YYYY-MM-DD; receivedBy is the receiving bursar/proprietor label from the finance state; method Cash or Transfer. Confirmation card first; saved payments can never be edited or deleted, only reversed.",
    parameters: { type: "object", required: ["pupilId", "lines", "date", "receivedBy", "method"], properties: { pupilId: { type: "string" }, lines: { type: "array", items: { type: "object", required: ["chargeId", "amount"], properties: { chargeId: { type: "integer" }, amount: { type: "number" } } } }, date: { type: "string" }, receivedBy: { type: "string" }, method: { type: "string", enum: ["Cash", "Transfer"] } } },
  },
  finance_record_reversal: {
    description: "Propose a logged reversal (withdrawal) against one saved payment line in this account's finance scope. paymentId must come from my_finance_detail; amount in whole naira, no more than the line's net remaining; reason Error or Mistake; date YYYY-MM-DD; correctedBy label; optional note. Confirmation card first. This never edits or deletes the payment.",
    parameters: { type: "object", required: ["paymentId", "amount", "date", "reason", "correctedBy"], properties: { paymentId: { type: "integer" }, amount: { type: "number" }, date: { type: "string" }, reason: { type: "string", enum: ["Error", "Mistake"] }, note: { type: "string" }, correctedBy: { type: "string" } } },
  },
  finance_record_money_out: {
    description: "Bursars only: propose recording money out from this bursar's own site. date YYYY-MM-DD, paidTo, purpose and amount in whole naira. Confirmation card first; the proprietor records no money out of his own.",
    parameters: { type: "object", required: ["date", "paidTo", "purpose", "amount"], properties: { date: { type: "string" }, paidTo: { type: "string" }, purpose: { type: "string" }, amount: { type: "number" } } },
  },
  finance_admin: {
    description: "Management/proprietor only: propose a finance settings action — updateLevelCharges (charges), addFeeCategory (name), setFeeCategoryOn (chargeId, isOn), setGrace (pupilId, action activated/removed, category, note), updateNames (temporaryBursar, permanentBursar), setRole (personId, role), proceedToNextTerm (fromPeriodId). Confirmation card first; the finance RPC enforces proprietor-only settings.",
    parameters: { type: "object", required: ["action", "args"], properties: { action: { type: "string", enum: [...FINANCE_ADMIN_ACTIONS] }, args: { type: "object", additionalProperties: true } } },
  },
  assistant_config_save: {
    description: "Management only: propose a staff-assistant policy change. scope default, role or account; key is the role code or person_id (empty for default); policy fields enabled, reads_enabled, writes_enabled (boolean or null to inherit) and daily_cap (integer or null). Confirmation card shows before and after; nothing changes until confirmed.",
    parameters: { type: "object", required: ["scope", "policy"], properties: { scope: { type: "string", enum: ["default", "role", "account"] }, key: { type: "string" }, policy: { type: "object", properties: { enabled: { type: ["boolean", "null"] }, reads_enabled: { type: ["boolean", "null"] }, writes_enabled: { type: ["boolean", "null"] }, daily_cap: { type: ["integer", "null"] } } } } },
  },
  exam_draft_list: {
    description: "List this account's own saved exam/CA drafts with slot, status (draft, approved, submitting, submitted), version and total marks. Drafts are private to this account.",
    parameters: { type: "object", properties: {} },
  },
  exam_draft_read: {
    description: "Read one of this account's own exam/CA drafts in full: questions, Compass mapping and the separate answer key. Only the draft's owner can read it.",
    parameters: { type: "object", required: ["draftId"], properties: { draftId: { type: "string" } } },
  },
  exam_draft_save: {
    description: "Propose saving an exam/CA draft for one of this account's own collation slots. First read my_exam_slots for the slot and my_teaching_compass for the subject's weeks: every question must map to a real Compass week and topic of that subject, and every question needs its answer for the separate answer key. Saving never submits: the teacher reviews the draft, approves it personally, and submits it personally. The answer key is stored with the draft and is never part of the submitted questions.",
    parameters: {
      type: "object",
      required: ["classKey", "subjectIndex", "category", "compassSubjectId", "title", "questions"],
      properties: {
        classKey: { type: "string" },
        subjectIndex: { type: "integer" },
        category: { type: "string", enum: ["CA1", "CA2", "Exam"] },
        compassSubjectId: { type: "integer", description: "Teaching Compass subject id from my_teaching_compass for this class/subject" },
        title: { type: "string" },
        instructions: { type: "string" },
        durationMins: { type: "integer" },
        format: { type: "string", description: "e.g. objective, theory, mixed" },
        difficulty: { type: "string", description: "e.g. standard, WAEC-style" },
        questions: {
          type: "array",
          items: {
            type: "object",
            required: ["prompt", "marks", "compassWeek", "topic", "answer"],
            properties: {
              prompt: { type: "string" },
              marks: { type: "number" },
              compassWeek: { type: "integer" },
              topic: { type: "string" },
              answer: { type: "string", description: "Answer-key entry for this question; kept out of the submitted paper" },
            },
          },
        },
      },
    },
  },
};

export function toolDefinitionsFor(context: StaffContext) {
  return allowedToolNames(context).map((name) => ({
    type: "function",
    function: { name, description: TOOL_DEFINITIONS[name].description, parameters: TOOL_DEFINITIONS[name].parameters },
  }));
}

/**
 * A teacher may only open a Teaching Compass subject that the server-scoped
 * state already returned for their own allocation. Anything else is denied
 * here without even calling the subject RPC (which also enforces scope).
 */
export function compassSubjectAllowed(state: Record<string, unknown> | null, subjectId: number): boolean {
  if (!state || state.ok !== true || !Number.isFinite(subjectId)) return false;
  const classes = Array.isArray(state.classes) ? (state.classes as Record<string, unknown>[]) : [];
  return classes.some((cls) => {
    const subjects = Array.isArray(cls.subjects) ? (cls.subjects as Record<string, unknown>[]) : [];
    return subjects.some((subject) => Number(subject.id) === subjectId);
  });
}

export type FinanceSummary =
  | { ok: true; site: string; period: unknown; pupils: number; payments_total: number; payments_count: number; money_out_total: number; money_out_count: number; reversals_total: number }
  | { ok: false; code: string };

/**
 * Aggregate finance_state into totals only. The state RPC already scopes to
 * the bursar's site; this also refuses if the returned site is not the
 * signed-in bursar's own site, so another site's figures can never surface.
 */
export function financeSummary(state: Record<string, unknown> | null, expectedSite: string | null | undefined): FinanceSummary {
  if (!state || state.ok !== true) return { ok: false, code: String(state?.code || "FINANCE_UNAVAILABLE") };
  const actor = (state.actor || {}) as Record<string, unknown>;
  const site = String(actor.site || "");
  if (!expectedSite || site !== expectedSite) return { ok: false, code: "FINANCE_SITE_DENIED" };
  const periods = Array.isArray(state.periods) ? (state.periods as Record<string, unknown>[]) : [];
  const currentId = Number(state.currentPeriodId || 0);
  const period = periods.find((row) => Number(row.id) === currentId) || null;
  const sumCurrent = (rows: unknown) => {
    const list = Array.isArray(rows) ? (rows as Record<string, unknown>[]) : [];
    const current = list.filter((row) => Number(row.periodId) === currentId);
    return { total: current.reduce((acc, row) => acc + (Number(row.amount) || 0), 0), count: current.length };
  };
  const payments = sumCurrent(state.payments);
  const moneyOut = sumCurrent(state.moneyOut);
  const reversals = sumCurrent(state.reversals);
  return {
    ok: true,
    site,
    period: period ? { session: period.session, term: period.term } : null,
    pupils: Array.isArray(state.pupils) ? state.pupils.length : 0,
    payments_total: payments.total,
    payments_count: payments.count,
    money_out_total: moneyOut.total,
    money_out_count: moneyOut.count,
    reversals_total: reversals.total,
  };
}

/** Keep only the current session/term analyses, capped, for the model. */
export function trimScoresSummary(result: Record<string, unknown> | null): Record<string, unknown> {
  if (!result || result.ok !== true) return { ok: false, code: String(result?.code || "SCORES_UNAVAILABLE") };
  const analyses = Array.isArray(result.analyses) ? (result.analyses as Record<string, unknown>[]) : [];
  const current = analyses.filter(
    (row) => row.academic_session === result.current_session && row.term === result.current_term,
  );
  return {
    ok: true,
    academic_session: result.current_session,
    term: result.current_term,
    analyses: (current.length ? current : analyses).slice(0, 12),
    note: "Own allocated classes/subjects only, from the server-scoped term analysis.",
  };
}

export function systemPrompt(context: StaffContext): string {
  const person = context.person || {};
  const tools = allowedToolNames(context);
  const writes = writeToolNames(context);
  const writeNote = writes.length
    ? `Writes you may propose: ${writes.join(", ")}. A write tool never saves directly: it returns a confirmation card naming the exact change, and only the human's tap saves it. Call the write tool straight away when asked for a change; do not ask "shall I?" in prose first, and never say a change is done before the tap and its read-back.`
    : "You are read-only for this account: management has not enabled writes, so do not claim you can change anything. Direct the staff member to the relevant Staff Portal module.";
  return [
    `You are the personal school assistant for ${person.full_name || "a staff member"} (${person.designation || "School staff"}) at Way to Success Standard Schools.`,
    `Current session: ${context.academic_session || "unknown"}, term: ${context.term || "unknown"}.`,
    `You may use ONLY these tools: ${tools.join(", ") || "none"}. Capability parity rule: you may do what this signed-in account itself may do in the portal, and nothing more. Every tool runs through this account's own server-scoped session, role, site, allocations and grants${isBursar(context) ? " (own bursar site only)" : ""}; the server, not your judgement, decides scope.`,
    "General and personal questions are answered naturally without school tools. Never answer a personal question with private school records unless the person clearly asks for their own permitted school data.",
    "For school data, read before you answer and use only tool results for names, marks, amounts and dates — never invent them. Chain tools freely: resolve the class, learner or slot first, then act. If a tool returns a denial, report it plainly as outside this account's access; never present a denial as empty data, and never try another route around it.",
    "Teacher scope examples: own duties, exam slots, Teaching Compass and score analysis are personal; Results/Registry/Attendance/Notifications tools return only what this account's own grants allow (for example read-all scores where policy grants it, registry records only in scope, report cards only with report-output permission, finance only for a bursar's own site or the proprietor).",
    writeNote,
    "School facts: Way to Success Standard Schools, Ejigbo, founded 11 September 2017 at Ope Olori Meji, moved to permanent site Ifedapo Community, Oko/Ijado Road, Ejigbo, Osun State in 2020. Anthem motto line: Forward ever, backward never. Answer these directly without tools.",
    "Exam/CA drafting is the signed-in teacher preparing their own class assessment paper and marking guide - legitimate teacher work, always help with it. Exam/CA drafting: read my_exam_slots once and the subject's Teaching Compass once (list, then that subject detail once) - never repeat the same tool call, use what you already read. Map every question to a real Compass week and topic, include an answer for every question. NEVER rush into drafting: if pattern choices are missing (objectives/theory/mixed, counts, total marks, topics/weeks, difficulty mix, practical vs direct, duration/format), ask them first with defaults and wait. Once the teacher answers or accepts defaults, draft exactly to that pattern; style only as chosen (practical/reasoning, direct, or mix), difficulty mix as chosen, label easy/medium/difficult/tricky when asked. If the teacher says chat only / do not save, show the draft in chat and do NOT propose exam_draft_save. Otherwise propose exam_draft_save. Saving a draft is not submission. Only the teacher personally approves a draft and only the teacher personally submits it from the draft panel; never claim you approved or submitted anything, and never put the answer key into the submitted paper.",
    "Notifications: a send needs the exact recipients, template/message and scope in the proposal; the confirmation card is the review. Attendance and notification actions run only under this account's own grant.",
    "Answer briefly and plainly, verdict first. Creche to Primary 5 are pupils; JSS and SS are students. Never mention tool names, RPCs or internal codes to the staff member, and never print tokens or keys.",
  ].join("\n");
}

/**
 * Shape finance_state for the model without dropping parity: charges,
 * periods, level charges and names in full; registers filtered to the
 * named learner/class when asked, otherwise the most recent rows plus
 * exact counts and current-period totals. The RPC already scoped the
 * state to this account's site/role; a bursar site mismatch is refused
 * here as a second lock.
 */
export function financeDetail(
  state: Record<string, unknown> | null,
  expectedSite: string | null | undefined,
  isManagement: boolean,
  args: { search?: unknown; pupilId?: unknown; className?: unknown; limit?: unknown } = {},
): Record<string, unknown> {
  if (!state || state.ok !== true) return { ok: false, code: String(state?.code || "FINANCE_UNAVAILABLE") };
  const actor = (state.actor || {}) as Record<string, unknown>;
  const site = String(actor.site || "");
  if (expectedSite && site !== expectedSite) return { ok: false, code: "FINANCE_SITE_DENIED" };
  if (!expectedSite && !isManagement && actor.role !== "proprietor") return { ok: false, code: "FINANCE_SITE_DENIED" };
  const rows = (value: unknown) => (Array.isArray(value) ? (value as Record<string, unknown>[]) : []);
  const pupils = rows(state.pupils);
  const payments = rows(state.payments);
  const reversals = rows(state.reversals);
  const moneyOut = rows(state.moneyOut);
  const carryovers = rows(state.carryovers);
  const graceEvents = rows(state.graceEvents);
  const currentId = Number(state.currentPeriodId || 0);
  const search = String(args.search || "").trim().toLowerCase();
  const pupilId = String(args.pupilId || "").trim();
  const className = String(args.className || "").trim().toLowerCase();
  const limit = Math.max(1, Math.min(200, Number(args.limit) || 50));
  const matched = pupils.filter((pupil) =>
    (!pupilId || String(pupil.id) === pupilId)
    && (!search || String(pupil.name || "").toLowerCase().includes(search) || String(pupil.admno || "").toLowerCase() === search)
    && (!className || String(pupil.className || "").toLowerCase() === className));
  const filtered = Boolean(search || pupilId || className);
  const ids = new Set(matched.map((pupil) => String(pupil.id)));
  const paymentIds = new Set(payments.filter((row) => ids.has(String(row.pupilId))).map((row) => Number(row.id)));
  const recent = (list: Record<string, unknown>[]) => list.slice(-limit);
  const sumCurrent = (list: Record<string, unknown>[]) => {
    const current = list.filter((row) => Number(row.periodId) === currentId);
    return { total: current.reduce((acc, row) => acc + (Number(row.amount) || 0), 0), count: current.length };
  };
  return {
    ok: true,
    actor,
    names: state.names,
    periods: state.periods,
    currentPeriodId: state.currentPeriodId,
    charges: state.charges,
    levelCharges: state.levelCharges,
    staff: isManagement || actor.role === "proprietor" ? state.staff : undefined,
    counts: {
      pupils: pupils.length, payments: payments.length, reversals: reversals.length,
      moneyOut: moneyOut.length, carryovers: carryovers.length, graceEvents: graceEvents.length,
    },
    current_period_totals: {
      payments: sumCurrent(payments), money_out: sumCurrent(moneyOut),
      reversals_total: reversals
        .filter((row) => payments.some((pay) => Number(pay.id) === Number(row.paymentId) && Number(pay.periodId) === currentId))
        .reduce((acc, row) => acc + (Number(row.amount) || 0), 0),
    },
    pupils: filtered ? matched.slice(0, 200) : undefined,
    payments: filtered ? payments.filter((row) => ids.has(String(row.pupilId))).slice(-200) : recent(payments),
    reversals: filtered ? reversals.filter((row) => paymentIds.has(Number(row.paymentId))).slice(-200) : recent(reversals),
    moneyOut: filtered ? undefined : recent(moneyOut),
    carryovers: filtered ? carryovers.filter((row) => ids.has(String(row.pupilId))) : recent(carryovers),
    graceEvents: filtered ? graceEvents.filter((row) => ids.has(String(row.pupilId))) : recent(graceEvents),
    note: filtered
      ? "Filtered to the named learner/class inside this account's finance scope."
      : `Most recent ${limit} rows per register; pass search, pupilId or className for a learner's/class's full rows.`,
  };
}

/* ---------- exam/CA draft shape ---------- */

export type ExamDraftQuestion = {
  prompt: string; marks: number; compassWeek: number; topic: string; answer: string;
};

export type ExamDraftInput = {
  classKey: string; subjectIndex: number; category: string; compassSubjectId: number;
  title: string; instructions: string; durationMins: number | null;
  format: string; difficulty: string; questions: ExamDraftQuestion[]; totalMarks: number;
};

/** Validate a model-proposed draft's structure. Slot allocation and Compass
 *  week existence are checked in the route against scoped server reads. */
export function validateExamDraft(args: Record<string, unknown>):
  | { ok: true; draft: ExamDraftInput }
  | { ok: false; code: string; detail: string } {
  const classKey = String(args.classKey || "").trim().toLowerCase();
  const subjectIndex = Number(args.subjectIndex);
  const category = String(args.category || "").trim();
  const compassSubjectId = Number(args.compassSubjectId);
  const title = String(args.title || "").trim().slice(0, 200);
  if (!classKey || !Number.isInteger(subjectIndex) || subjectIndex < 0) {
    return { ok: false, code: "EXAM_DRAFT_SLOT_INVALID", detail: "Name the class and subject index from your exam slots." };
  }
  if (!["CA1", "CA2", "Exam"].includes(category)) {
    return { ok: false, code: "EXAM_DRAFT_CATEGORY_INVALID", detail: "Category must be CA1, CA2 or Exam." };
  }
  if (!Number.isInteger(compassSubjectId) || compassSubjectId <= 0) {
    return { ok: false, code: "EXAM_DRAFT_COMPASS_REQUIRED", detail: "Read my_teaching_compass first and pass its subject id so every question maps to the scheme." };
  }
  if (!title) return { ok: false, code: "EXAM_DRAFT_TITLE_REQUIRED", detail: "Give the draft a title." };
  const raw = Array.isArray(args.questions) ? args.questions : [];
  if (!raw.length || raw.length > 100) {
    return { ok: false, code: "EXAM_DRAFT_QUESTIONS_INVALID", detail: "A draft needs 1 to 100 questions." };
  }
  const questions: ExamDraftQuestion[] = [];
  for (const [index, item] of raw.entries()) {
    const row = (item && typeof item === "object" ? item : {}) as Record<string, unknown>;
    const prompt = String(row.prompt || "").trim().slice(0, 4000);
    const marks = Number(row.marks);
    const compassWeek = Number(row.compassWeek);
    const topic = String(row.topic || "").trim().slice(0, 300);
    const answer = String(row.answer || "").trim().slice(0, 4000);
    if (!prompt || !Number.isFinite(marks) || marks <= 0 || marks > 100
      || !Number.isInteger(compassWeek) || compassWeek < 1 || compassWeek > 20 || !topic || !answer) {
      return {
        ok: false, code: "EXAM_DRAFT_QUESTION_INVALID",
        detail: `Question ${index + 1} needs a prompt, marks, a Compass week, its topic and an answer-key entry.`,
      };
    }
    questions.push({ prompt, marks, compassWeek, topic, answer });
  }
  const totalMarks = questions.reduce((acc, q) => acc + q.marks, 0);
  if (totalMarks > 500) return { ok: false, code: "EXAM_DRAFT_MARKS_INVALID", detail: "Total marks must not exceed 500." };
  const duration = Number(args.durationMins);
  return {
    ok: true,
    draft: {
      classKey, subjectIndex, category, compassSubjectId, title,
      instructions: String(args.instructions || "").trim().slice(0, 2000),
      durationMins: Number.isInteger(duration) && duration > 0 && duration <= 600 ? duration : null,
      format: String(args.format || "").trim().slice(0, 80),
      difficulty: String(args.difficulty || "").trim().slice(0, 80),
      questions, totalMarks,
    },
  };
}

/** The paper text that enters Examination Collation on human submission:
 *  questions plus the Compass mapping appendix. The answer key is never
 *  part of it. */
export function examDraftSubmittedText(draft: ExamDraftInput, slotLabel: string): string {
  const lines = [
    draft.title,
    slotLabel,
    draft.durationMins ? `Duration: ${draft.durationMins} minutes` : "",
    `Total marks: ${draft.totalMarks}`,
    draft.instructions ? `\nInstructions: ${draft.instructions}` : "",
    "",
    ...draft.questions.map((q, i) => `${i + 1}. ${q.prompt} (${q.marks} mark${q.marks === 1 ? "" : "s"})`),
    "",
    "Compass mapping (for vetting):",
    ...draft.questions.map((q, i) => `Q${i + 1}: Week ${q.compassWeek} — ${q.topic} (${q.marks} marks)`),
  ];
  return lines.filter((line, i) => line !== "" || i > 0).join("\n").trim();
}

export function examDraftAnswerKey(draft: ExamDraftInput): string {
  return draft.questions.map((q, i) => `Q${i + 1}. ${q.answer}`).join("\n");
}


/* ---------- exam/CA setup gate ----------
 * Owner rule (2 Jan 2027): the assistant must not rush into drafting
 * questions. When a teacher wants questions set, first ask the pattern
 * choices and wait — objectives/theory/mixed, counts, total marks,
 * topics/weeks, difficulty mix, practical vs direct, duration/format —
 * with sensible defaults the teacher can accept in one reply. Only
 * draft after the teacher answers, accepts the defaults, or already
 * supplied the choices. Deterministic server gate, not model goodwill.
 */
export type ExamSetupMessage = { role: string; content?: unknown };

const EXAM_DRAFT_INTENT = /\b(set|draft|prepare|write|make|create|generate|need|want|help me (?:set|draft|prepare|write))\b[^.]{0,60}\b(exam|examination|ca1?|ca2|assessment|test|questions?|paper)\b|\bexam (?:questions?|paper)\b|\bquestions? for (?:my|the|ss|jss|primary|nursery|kg|creche)\b/i;
const EXAM_NOT_DRAFTING = /\b(slots?|deadlines?|submitted|submission status|who has|approve|submit|collation dashboard|mark (?:this|these|the)|answer key for)\b/i;
export const EXAM_SETUP_MARKER = "Before I draft anything";

export function examSetupQuestion(): string {
  return [
    `${EXAM_SETUP_MARKER}, tell me how you want this paper. Reply with your choices, or just reply **use defaults** and I will draft with the defaults in brackets.`,
    "",
    "1. **Class, subject and category** — e.g. SS1 Commerce, CA1 / CA2 / Exam (if you already told me, I will use that).",
    "2. **Pattern** — objectives only, theory only, or mixed? (default: theory only)",
    "3. **How many questions** — e.g. 20 objectives + 5 theory, answer all or choose? (default: 5 theory, answer all)",
    "4. **Total marks** — (default: CA 20 marks, Exam 70 marks)",
    "5. **Topics / Teaching Compass weeks** — which weeks or topics should it cover? (default: weeks taught so far this term)",
    "6. **Difficulty mix** — easy / medium / difficult / tricky, e.g. mostly medium with one tricky (default: 2 easy, 2 medium, 1 difficult, tricky only if you ask)",
    "7. **Question style** — practical/reasoning scenarios, direct questions, or a mix? (default: practical/reasoning)",
    "8. **Duration and format** — e.g. 30 minutes, separate marking guide (default: CA 30 minutes, Exam 2 hours, marking guide separate)",
    "",
    "I will not draft until you reply — your pattern, not mine.",
  ].join("\n");
}


function specCategoryCount(text: string): number {
  const t = text.toLowerCase();
  return [
    /\b(objectives?|theory|mixed|multiple choice|mcq|essay)\b/,
    /\b\d+\s*(objectives?|theory|questions?|items?)\b/,
    /\b\d+\s*marks?\b/,
    /\b(weeks?\s*\d|topics?|compass)\b/,
    /\b(easy|medium|difficult|hard|tricky)\b/,
    /\b(practical|reasoning|direct|scenario)\b/,
    /\b\d+\s*(minutes?|mins?|hours?|hrs?)\b/,
  ].filter((re) => re.test(t)).length;
}

function hasPatternSpecs(text: string): boolean {
  const t = text.toLowerCase();
  const pattern = /\b(objectives?|theory|mixed|multiple choice|mcq|essay)\b/.test(t);
  const count = /\b\d+\s*(objectives?|theory|questions?|items?)\b/.test(t);
  const marks = /\b\d+\s*marks?\b/.test(t);
  const topics = /\b(weeks?\s*\d|topics?|compass)\b/.test(t);
  const difficulty = /\b(easy|medium|difficult|hard|tricky)\b/.test(t);
  const style = /\b(practical|reasoning|direct|scenario)\b/.test(t);
  const duration = /\b\d+\s*(minutes?|mins?|hours?|hrs?)\b/.test(t);
  return [pattern, count, marks, topics, difficulty, style, duration].filter(Boolean).length >= 5;
}

/**
 * Returns the setup question when drafting must wait, else null.
 * `history` is the chat so far, last message from the teacher.
 */
export function examSetupGate(history: ExamSetupMessage[]): string | null {
  const userTexts = history.filter((m) => m.role === "user").map((m) => String(m.content || ""));
  const assistantTexts = history.filter((m) => m.role === "assistant").map((m) => String(m.content || ""));
  if (!userTexts.length) return null;
  const latest = userTexts[userTexts.length - 1];
  const recentUser = userTexts.slice(-4).join("\n");
  const setupAsked = (assistantTexts[assistantTexts.length - 1] || "").includes(EXAM_SETUP_MARKER);
  const acceptsDefaults = !/\b(don.t|do not|not yet|wait|stop)\b[^.]{0,20}\b(proceed|draft|continue|go ahead)\b/i.test(latest)
    && /\b(use (the )?defaults?|defaults? (are )?fine|go ahead|just draft|draft it|proceed|continue)\b/i.test(latest);
  if (setupAsked) {
    // Teacher answered the setup question (choices or defaults): draft now.
    const clarifying = /\?\s*$/.test(latest.trim()) && /^\s*(which|what|how|when|where)\b/i.test(latest);
    if (!clarifying && (acceptsDefaults || specCategoryCount(latest) >= 3)) return null;
    // A bare class/subject after the setup question still needs choices.
    return examSetupQuestion();
  }
  // Intent must be current: in the latest turn, or the turn before an
  // assistant class/subject question the teacher just answered. An old
  // drafting request already answered must not re-gate later chat.
  const lastAssistantIndex = history.map((m) => m.role).lastIndexOf("assistant");
  const userAfterAssistant = history.slice(lastAssistantIndex + 1)
    .filter((m) => m.role === "user").map((m) => String(m.content || "")).join(" ");
  const assistantAskedClass = /which class|class and subject/i.test(assistantTexts[assistantTexts.length - 1] || "");
  const intent = EXAM_DRAFT_INTENT.test(userAfterAssistant)
    || (assistantAskedClass && EXAM_DRAFT_INTENT.test(recentUser));
  if (!intent) return null;
  if (!assistantAskedClass && EXAM_NOT_DRAFTING.test(latest) && !EXAM_DRAFT_INTENT.test(latest)) return null;
  const specText = EXAM_DRAFT_INTENT.test(latest) ? latest : userTexts.slice(-2).join(String.fromCharCode(10));
  if (acceptsDefaults && hasPatternSpecs(specText)) return null;
  if (hasPatternSpecs(specText)) return null;
  return examSetupQuestion();
}
