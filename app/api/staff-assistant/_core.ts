/**
 * Personalised staff assistant — narrow, server-scoped tool policy.
 *
 * Non-management staff get ONLY the structured tools below. Every tool is
 * backed by an existing session-scoped RPC that enforces the signed-in
 * account's own scope server-side:
 *   my_profile / my_allocations  staff_assistant_context (own row only)
 *   my_teaching_compass          teaching_compass_state / _subject
 *                                (own allocated classes/subjects only)
 *   my_notices                   school_assistant_notifications_list
 *                                (own person_id only)
 *   my_scores_summary            school_staff_term_analysis_read with
 *                                p_teacher_id = null (self only; another
 *                                teacher is denied unless management)
 *   my_finance_summary           finance_state (own bursar site only),
 *                                aggregated here, no pupil-level rows
 *   compass_set_progress         teaching_compass_set_progress, write,
 *                                only when management enables writes and
 *                                only after a confirmation card + audit
 * There is deliberately NO generic registry / results / attendance /
 * notification tool for non-management accounts. The Proprietor / Vice
 * Principal full assistant at /assistant is unchanged and separate.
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

/** The exact tool names this account may use. Nothing else is ever offered. */
export function allowedToolNames(context: StaffContext): string[] {
  const policy = resolvePolicy(context);
  const management = context.is_management === true;
  if (!management && (!policy.enabled || !policy.reads_enabled)) return [];
  const tools: string[] = [...READ_TOOLS];
  if (isBursar(context)) tools.push("my_finance_summary");
  if (management || policy.writes_enabled) tools.push("compass_set_progress");
  return tools;
}

export const TOOL_DEFINITIONS: Record<string, { description: string; parameters: Record<string, unknown> }> = {
  my_profile: {
    description: "Read the signed-in staff member's own profile (name, staff number, designation, roles, session and term).",
    parameters: { type: "object", properties: {} },
  },
  my_allocations: {
    description: "Read the signed-in staff member's own class allocations, subject allocations and portfolios for the current session.",
    parameters: { type: "object", properties: {} },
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
  compass_set_progress: {
    description: "Propose marking one Teaching Compass week (from my_teaching_compass subject weeks) as not_started, in_progress or completed. This never writes directly: the staff member sees a confirmation card and must confirm before anything is saved.",
    parameters: {
      type: "object",
      required: ["weekId", "status"],
      properties: {
        weekId: { type: "integer" },
        status: { type: "string", enum: ["not_started", "in_progress", "completed"] },
        completedOn: { type: "string", description: "YYYY-MM-DD, only for completed" },
        label: { type: "string", description: "Short human label, e.g. 'JSS1 Mathematics Week 3'" },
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
  const tools = allowedToolNames(context).join(", ") || "none";
  const writeNote = allowedToolNames(context).includes("compass_set_progress")
    ? "The only write you can propose is Teaching Compass progress, and it is saved only after the staff member confirms the card. You cannot record payments, scores, attendance or messages."
    : "You are read-only for this account: management has not enabled writes, so do not claim you can change anything. Direct the staff member to the relevant Staff Portal module.";
  return [
    `You are the personal school assistant for ${person.full_name || "a staff member"} (${person.designation || "School staff"}) at Way to Success Standard Schools.`,
    `Current session: ${context.academic_session || "unknown"}, term: ${context.term || "unknown"}.`,
    `You may use ONLY these tools: ${tools}. They are scoped by the server to this account's own allocations${isBursar(context) ? " and own bursar site" : ""}.`,
    "Never claim access to another teacher's classes, another site's finance, the whole-school registry, attendance or guardian contacts. If asked for something outside this account's scope, say plainly that it is outside their assistant's access and point them to school management or the relevant portal module.",
    writeNote,
    "Answer briefly and plainly. Use tool results for figures; never invent marks, amounts, dates or names. If a tool returns a denial, report it as a denial, not as empty data.",
  ].join("\n");
}
