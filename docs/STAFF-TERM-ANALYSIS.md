# Staff profile term analysis

The Staff Portal dashboard at `/workspace` shows **My Term Analysis** below the
portfolio and class/subject duty cards. It is a view of existing Results scores, with no submission form.
The current session and term appear first. Saved earlier periods appear below.
The dashboard shows compact linked rows only: subject/class, status, average and
pass rate. Each row opens `/workspace/analysis` with its period and assignment
identifier. That dedicated page shows only the selected full report, including
rankings, coverage and guidance. It uses the same session-checked reader and
refresh behaviour. The teacher selection is preserved when returning to the
dashboard. No pupil names or scores appear in report URLs.

The header scrolls with the page so it cannot cover analysis controls. The top
Menu button is removed; the bottom Dashboard / Registry / Results navigation
provides portal movement. The page reserves space above that navigation,
including the Android safe area.

Subject teachers see their allocated subjects. Class teachers also see their
class overview, subject comparison and pupil averages across complete subjects.
Only the Vice Principal and protected Proprietor/owner authority can select other
teachers. This decision is made in the database from the validated Staff Portal
session and active roles/portfolios; a browser-supplied teacher ID cannot grant access.

## Figures and advice

- A pupil's subject result is ready when CA1, CA2, CA3 and exam are all recorded.
  Zero is recorded; null is missing. Incomplete marks never become failures.
- Subject badges show Available when more than half of the expected students
  have complete marks, and Partial analysis when half or fewer do. No complete
  results still shows Pending marks. The dashboard and full report use the same
  rule: 55 of 61 is Available. Class overview coverage rules are unchanged.
- Total is CA (maximum 30) plus exam (maximum 70). The existing Results pass
  threshold is 40/100. Averages and pass rates use complete results only.
- Class averages give each pupil equal weight, averaging that pupil's complete
  subject results. Subject coverage is shown, and partial class figures are labelled.
- Strongest and lowest lists retain ties across the three highest/lowest distinct
  scores. Subject advice compares CA and exam on a percentage scale. Class advice
  identifies the lowest subject averages. No topic-level weaknesses are invented.

## Saved history and updates

Migration `20261206120000_staff_term_analysis.sql` creates the private
`wts_internal.staff_term_analyses` table, calculation helpers, score-change triggers
and the session-checked `school_staff_term_analysis_read` function. It changes no
existing sign-in contracts or row access policies.

Score inserts, updates and removals refresh affected subject and class analyses
automatically while the teacher's recorded allocation for that period still applies.
Statement transition tables combine batch changes. Opening a profile reconciles
current allocations, including pending subjects. The visible section refreshes
every minute, on window focus and on request.

Existing period-specific subject/class allocations are used for historical
attribution. Legacy allocations without period metadata apply to the current
period only. Older results are not attributed to a teacher merely because they
teach the subject now. Saved history remains after an allocation changes. A
revoked teacher's saved analysis stops receiving later results. Follow-up migration
`20261206123000_term_analysis_allocation_lifetime.sql` enforces this and keeps the
CA comparison consistent with the capped CA value used in the Results total.

No school records, names, scores, secrets or session cookies are included in this
document or validation output.

## Release verification

- Applied the migration to WTS project `wuftzyeajmsxdrbwaawl`, Account 1, using
  `python /tmp/opencode/wts-db.py supabase/migrations/20261206120000_staff_term_analysis.sql`
  through the Supabase management database endpoint.
- Database checks returned booleans only: anonymous access requires a session;
  snapshots and helper functions are private; all three score triggers exist;
  saved figures match the recorded scores and stay within valid bounds.
- Production build command: `bun run build` (Next.js build and type checks).
- Deployment command: `/var/lib/openbot/.local/bin/vercel --global-config /var/lib/openbot/.local/share/com.vercel.cli --prod --yes`.
- Check the live `/workspace` page, its published JavaScript, and the unsigned
  `/api/term-analysis` response without exposing private profile data.

This is a web and database change. No APK change or rebuild is needed. No
emulator, local app server, browser automation or on-machine app testing is used.
Mubarak performs the signed-in phone checks.
