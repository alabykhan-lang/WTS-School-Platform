"use client";

import Link from "next/link";
import { ResumptionStatus, useResumptionStatus } from "./ResumptionStatus";
import { classDisplayLabel } from "../../data/class-display";
import { useEffect, useMemo, useRef, useState } from "react";
import { getModuleLaunchUrl } from "../../data/portal-config";
import { TermAnalysis } from "./TermAnalysis";

type WorkspaceGrant = {
  app_code?: string;
  permissions?: string[];
  valid_until?: string | null;
};

type WorkspacePerson = {
  staff_id?: string;
  staff_number?: string | null;
  full_name?: string | null;
  designation?: string | null;
  staff_category?: string | null;
  employment_status?: string | null;
  registration_status?: string | null;
  photo_url?: string | null;
  portfolios?: PortfolioAssignment[];
};

type PortfolioAssignment = {
  assignment_id?: string;
  portfolio_code?: string;
  portfolio_name?: string | null;
  name?: string | null;
  office_name?: string | null;
  assignment_status?: string;
  access_template_code?: string | null;
};

type ClassAssignment = {
  class_key?: string;
  class_name?: string | null;
  display_name?: string | null;
};

type SubjectAssignment = {
  class_key?: string;
  class_name?: string | null;
  display_name?: string | null;
  subject_index?: number;
  subject_name?: string | null;
};

type WorkspaceSummary = {
  person?: WorkspacePerson;
  institutional_authority?: { active?: boolean; classification?: string };
  academic_context?: { session?: string | null; term?: string | null };
  class_teacher?: { available?: boolean; assignments?: ClassAssignment[] };
  subject_teacher?: { available?: boolean; assignments?: SubjectAssignment[] };
  subject_assignments?: SubjectAssignment[];
};

type Workspace = {
  ok: boolean;
  person?: WorkspacePerson;
  roles?: Array<{ role_code?: string; role_name?: string }>;
  grants?: WorkspaceGrant[];
  summary?: WorkspaceSummary | null;
  institutional_authority?: { active?: boolean; classification?: string };
  institutional_modules?: Record<string, boolean>;
  management_access?: boolean;
};

const resultsUrl = getModuleLaunchUrl("results");
const centralRegistryUrl = getModuleLaunchUrl("centralRegistry");

function friendlyError(code?: string) {
  const messages: Record<string, string> = {
    STAFF_SUSPENDED: "This account is suspended. Please contact school management.",
    STAFF_SESSION_REQUIRED: "Your Staff Portal session has ended. Sign in again to continue.",
    STAFF_SESSION_NOT_ACTIVE: "Your Staff Portal session has ended. Sign in again to continue.",
    PORTAL_ACCESS_NOT_GRANTED: "This account does not currently have Staff Portal access.",
    IDENTITY_SERVICE_UNAVAILABLE: "The school identity service is temporarily unavailable. Please try again shortly.",
    WORKSPACE_TIMEOUT: "The Staff Portal took too long to respond. Check your connection, then tap Retry.",
  };
  return messages[code || ""] || "The Staff Portal could not load your school view. Please try again.";
}

async function readWorkspace(signal: AbortSignal) {
  const response = await fetch("/api/workspace", {
    credentials: "same-origin",
    headers: { Accept: "application/json" },
    cache: "no-store",
    signal,
  });
  const payload = await response.json().catch(() => ({ ok: false, code: "IDENTITY_SERVICE_UNAVAILABLE" }));
  if (!response.ok || payload?.ok === false) throw new Error(payload?.code || "REQUEST_FAILED");
  return payload as Workspace;
}

function firstName(name: string) {
  return name.trim().split(/\s+/).filter(Boolean)[0] || "there";
}

function initials(name: string) {
  return name.split(/\s+/).filter(Boolean).slice(0, 2).map((part) => part[0]).join("").toUpperCase() || "WTS";
}

function readable(value: string | null | undefined, fallback = "Not provided") {
  if (!value) return fallback;
  return value.replaceAll("_", " ").replace(/\b\w/g, (letter) => letter.toUpperCase());
}

function unique(values: string[]) {
  return [...new Set(values.filter(Boolean))];
}

function normalizedDutyValue(value: string | null | undefined) {
  return String(value || "").trim().replace(/\s+/g, " ").toLocaleLowerCase();
}

function hasAny(values: Set<string>, ...items: string[]) {
  return items.some((item) => values.has(item));
}

function ModuleAction({
  href,
  title,
  description,
  icon,
  onLaunch,
}: {
  href?: string;
  title: string;
  description: string;
  icon: string;
  onLaunch?: () => void;
}) {
  if (!href) return null;
  return (
    <a className="staffPortalAction" href={href} onClick={() => onLaunch?.()}>
      <span className="staffPortalActionIcon" aria-hidden="true">{icon}</span>
      <span>
        <strong>{title}</strong>
        <small>{description}</small>
      </span>
      <span className="staffPortalActionArrow" aria-hidden="true">→</span>
    </a>
  );
}

export function StaffPortalClient({ analysisDetail, analysisTeacher = "" }: { analysisDetail?: string; analysisTeacher?: string }) {
  const status = useResumptionStatus();
  const [workspace, setWorkspace] = useState<Workspace | null>(null);
  const [checking, setChecking] = useState(true);
  const [error, setError] = useState("");
  const [authenticated, setAuthenticated] = useState(false);
  const [sessionRequired, setSessionRequired] = useState(false);
  const currentRequest = useRef<AbortController | null>(null);
  const [launching, setLaunching] = useState("");
  const [greeting, setGreeting] = useState("Welcome back");
  const [portalOrigin, setPortalOrigin] = useState("");

  async function refresh() {
    currentRequest.current?.abort();
    const controller = new AbortController();
    currentRequest.current = controller;
    const timeout = setTimeout(() => controller.abort(), 20000);
    setChecking(true);
    setError("");
    try {
      const result = await readWorkspace(controller.signal);
      if (currentRequest.current !== controller) return;
      setWorkspace(result);
      setAuthenticated(true);
    } catch (requestError) {
      if (currentRequest.current !== controller) return;
      const code = controller.signal.aborted ? "WORKSPACE_TIMEOUT" : requestError instanceof Error ? requestError.message : "";
      setWorkspace(null);
      setAuthenticated(false);
      setSessionRequired(["STAFF_SESSION_REQUIRED", "STAFF_SESSION_NOT_ACTIVE", "RESULT_SESSION_REQUIRED"].includes(code));
      setError(friendlyError(code));
    } finally {
      clearTimeout(timeout);
      if (currentRequest.current === controller) setChecking(false);
    }
  }

  useEffect(() => {
    void refresh();
    setPortalOrigin(window.location.origin);
    const hour = new Date().getHours();
    setGreeting(hour < 12 ? "Good morning" : hour < 18 ? "Good afternoon" : "Good evening");
    return () => {
      currentRequest.current?.abort();
      currentRequest.current = null;
    };
  }, []);

  async function signOut() {
    setAuthenticated(false);
    setWorkspace(null);
    await fetch("/api/workspace-session", {
      method: "POST",
      credentials: "same-origin",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ action: "logout" }),
    }).catch(() => {});
    window.location.assign("/portal/sign-in?return_to=%2Fworkspace");
  }

  const access = useMemo(() => {
    const grants = workspace?.grants || [];
    const activeGrants = grants.filter((grant) => {
      if (!grant.valid_until) return true;
      const expiry = Date.parse(grant.valid_until);
      return Number.isNaN(expiry) || expiry > Date.now();
    });
    const appCodes = new Set(activeGrants.map((grant) => grant.app_code).filter(Boolean) as string[]);
    const permissions = new Set(activeGrants.flatMap((grant) => grant.permissions || []));
    const authority = workspace?.institutional_authority || workspace?.summary?.institutional_authority;
    const institutionalModules = workspace?.institutional_modules || {};
    const roleCodes = new Set((workspace?.roles || []).map((role) => role.role_code).filter(Boolean) as string[]);
    const roleNames = (workspace?.roles || []).map((role) => role.role_name || "");
    const protectedAuthority = authority?.active === true && ["system_owner", "proprietor"].includes(authority.classification || "");
    const developer = protectedAuthority
      || hasAny(roleCodes, "developer", "system_owner", "proprietor")
      || [...roleNames, ...roleCodes].some((value) => /developer|system[ _-]?owner|proprietor/i.test(value));
    const management = developer
      || workspace?.management_access === true
      || institutionalModules.system_administration === true
      || hasAny(permissions, "access.manage", "central_registry.administer", "staff_management.administer", "system_administration.administer");

    return {
      results: developer || appCodes.has("results") || institutionalModules.results === true,
      centralRegistry: true,
      roleNames: unique(roleNames),
    };
  }, [workspace]);

  const launchUrls = useMemo(() => {
    const withPortalOrigin = (href?: string) => {
      if (!href || !portalOrigin) return href;
      try {
        const destination = new URL(href);
        destination.searchParams.set("portal_origin", portalOrigin);
        return destination.toString();
      } catch {
        return href;
      }
    };
    return {
      results: withPortalOrigin(resultsUrl),
      centralRegistry: withPortalOrigin(centralRegistryUrl),
    };
  }, [portalOrigin]);

  if (checking) {
    return <main id="main-content" className="staffPortalLoading" aria-busy="true"><div className="staffPortalLoadingCard" role="status" aria-live="polite"><img src="/images/logo.webp" alt="Way to Success Standard Schools logo" /><strong>Way to Success Standard Schools</strong><span>Staff Portal</span><p><i aria-hidden="true" />Loading…</p></div></main>;
  }

  if (!workspace || !authenticated) {
    const returnTo = analysisDetail !== undefined
      ? `/workspace/analysis?${new URLSearchParams({ item: analysisDetail, ...(analysisTeacher ? { teacher: analysisTeacher } : {}) })}`
      : `/workspace${analysisTeacher ? `?teacher=${encodeURIComponent(analysisTeacher)}` : ""}`;
    return (
      <main id="main-content" className="staffPortalGate" data-staff-portal-ready="true">
        <section>
          <p className="eyebrow">WAY TO SUCCESS STAFF PORTAL</p>
          <h1>{sessionRequired ? "Sign in is required." : "Staff Portal could not load."}</h1>
          <p role={error ? "alert" : undefined}>{error || "Sign in to view the school duties and services assigned to you."}</p>
          <div className="staffPortalGateActions">
            <Link className="primaryButton" href={`/portal/sign-in?return_to=${encodeURIComponent(returnTo)}`}>Sign in</Link>
            <Link className="secondaryButton" href="/portal/register">New staff registration</Link>
          </div>
          <button type="button" className="staffPortalRetry" onClick={() => void refresh()}>Retry</button>
        </section>
      </main>
    );
  }

  const summary = workspace.summary;
  const person = summary?.person || workspace.person || {};
  const fullName = person.full_name || "Way to Success staff member";
  const classAssignments = summary?.class_teacher?.assignments || [];
  const subjectAssignments = summary?.subject_teacher?.assignments || summary?.subject_assignments || [];
  // A scope row is one subject-to-class responsibility. The dashboard must
  // distinguish the number of subjects from the number of class allocations:
  // one subject can legitimately appear in more than one class.
  const subjectCount = unique(subjectAssignments.map((assignment) => normalizedDutyValue(assignment.subject_name || assignment.display_name))).length;
  const subjectClassCount = subjectAssignments.filter((assignment) => normalizedDutyValue(assignment.class_key || assignment.class_name || assignment.display_name)).length;
  const portfolios = (person.portfolios || workspace.person?.portfolios || []).filter((item) => !item.assignment_status || item.assignment_status === "active");
  const portfolioNames = unique(portfolios.map((item) => item.name || item.office_name || item.portfolio_name || ""));
  const designation = portfolioNames[0] || person.designation || person.staff_category || access.roleNames[0] || "School staff";
  const classTeacherVisible = classAssignments.length > 0;
  const subjectTeacherVisible = Boolean(summary?.subject_teacher?.available || subjectAssignments.length);
  const hasActions = Boolean((access.results && launchUrls.results) || (access.centralRegistry && launchUrls.centralRegistry));

  function launchModule(label: string) {
    setTimeout(() => {
      setLaunching(`Opening ${label}\u2026`);
    }, 50);
  }

  return (
    <>
    <main id="main-content" className="staffPortalPage" data-staff-portal-ready="true">
      <div className="staffPortalShell">
        <header className="staffPortalHeader">
          <Link className="staffPortalBrand" href="/workspace">
            <img src="/images/logo.webp" alt="Way to Success Standard Schools logo" />
            <span><strong>Staff Portal</strong><small>Way to Success Standard Schools</small></span>
          </Link>
        </header>

        {analysisDetail === undefined ? <section id="overview" className="staffPortalWelcome">
          <div className="staffPortalWelcomeCopy">
            <p className="eyebrow">STAFF PORTAL</p>
            <h1>{greeting}, {firstName(fullName)}.</h1>
            <p className="staffPortalLead">This is your one school entry point. Open the authorised service you need from here; your Staff Portal sign-in carries across without another module password.</p>
            <ResumptionStatus status={status} />
          </div>
          <aside id="profile" className="staffPortalProfileCard" aria-label="Your staff profile">
            <div className="staffPortalAvatar">
              {person.photo_url ? <img src={person.photo_url} alt={`${fullName} profile`} /> : <span>{initials(fullName)}</span>}
            </div>
            <div className="staffPortalProfileMain">
              <p className="staffPortalKicker">YOUR PROFILE</p>
              <h2>{fullName}</h2>
              <p>{designation}</p>
            </div>
            <dl className="staffPortalProfileFacts">
              <div><dt>Staff number</dt><dd>{person.staff_number || "Not provided"}</dd></div>
              <div><dt>Account</dt><dd>{readable(person.employment_status || person.registration_status, "Active")}</dd></div>
            </dl>
          </aside>
        </section> : null}

        {analysisDetail === undefined ? <><section id="duties" className="staffPortalSection" aria-labelledby="duties-heading">
          <div className="staffPortalSectionHeading">
            <div><p className="staffPortalKicker">YOUR CURRENT DUTIES</p><h2 id="duties-heading">What you are responsible for.</h2></div>
            <p>These assignments come from the school’s central records and change when authorised management updates your portfolio.</p>
          </div>
          <div className="staffPortalDutyGrid">
            <article className="staffPortalDutyCard staffPortalDutyCard--portfolio">
              <span className="staffPortalDutyIcon" aria-hidden="true">P</span>
              <p className="staffPortalKicker">PORTFOLIO</p>
              <h3>{designation}</h3>
              {portfolioNames.length ? <ul>{portfolioNames.map((name) => <li key={name}>{name}</li>)}</ul> : <p>{access.roleNames.length ? access.roleNames.join(" · ") : "Your designated school duty"}</p>}
            </article>
            {classTeacherVisible ? <article className="staffPortalDutyCard">
              <span className="staffPortalDutyIcon" aria-hidden="true">C</span>
              <p className="staffPortalKicker">CLASS TEACHER</p>
              <h3>{classAssignments.length === 1 ? "1 class" : `${classAssignments.length} classes`}</h3>
              <ul>{classAssignments.map((assignment, index) => <li key={`${assignment.class_key || assignment.display_name || "class"}-${index}`}>{classDisplayLabel(assignment.class_key, assignment.class_name || assignment.display_name)}</li>)}</ul>
            </article> : null}
            <article className="staffPortalDutyCard">
              <span className="staffPortalDutyIcon" aria-hidden="true">S</span>
              <p className="staffPortalKicker">SUBJECT TEACHER</p>
              {subjectTeacherVisible ? <><h3>{subjectCount ? `${subjectCount} subject${subjectCount === 1 ? "" : "s"}` : "Assigned"}</h3><p className="staffPortalDutyMeta">{subjectClassCount ? `${subjectClassCount} class${subjectClassCount === 1 ? "" : "es"}` : "No class allocation recorded"}</p><ul>{subjectAssignments.map((assignment, index) => <li key={`${assignment.class_key || "class"}-${assignment.subject_index || index}-${index}`}>{assignment.subject_name || assignment.display_name || "Subject"}{assignment.class_name || assignment.class_key ? <small> · {classDisplayLabel(assignment.class_key, assignment.class_name)}</small> : null}</li>)}</ul></> : <p className="staffPortalDutyEmpty">No subject-teacher assignment is currently recorded.</p>}
            </article>
          </div>
        </section>

        <TermAnalysis status={status} initialTeacher={analysisTeacher} />

        <section id="school-actions" className="staffPortalSection staffPortalActionsSection" aria-labelledby="actions-heading">
          <div className="staffPortalSectionHeading">
            <div><p className="staffPortalKicker">SCHOOL MODULES</p><h2 id="actions-heading">Choose where you need to work.</h2></div>
            <p>Only services authorised for this account are shown. Every action below opens through the same Staff Portal session.</p>
          </div>
          {hasActions ? <div className="staffPortalActionGrid">
            {access.results ? <ModuleAction href={launchUrls.results} title="Results System" description="Enter, review and manage authorised academic results." icon="R" onLaunch={() => launchModule("Results System")} /> : null}
            {access.centralRegistry ? <ModuleAction href={launchUrls.centralRegistry} title="Central Registry" description="Use authorised student, staff, allocation and academic records." icon="C" onLaunch={() => launchModule("Central Registry")} /> : null}
          </div> : <p className="staffPortalEmptyAction">Your authorised school actions will appear here after management assigns them to your account.</p>}
          <div className="staffPortalProfileReminder"><span aria-hidden="true">i</span><p><strong>Need a profile change?</strong> Your Staff Portal profile is controlled by authorised school management.</p></div>
        </section></> : null}

        {analysisDetail !== undefined ? <TermAnalysis status={status} detail={analysisDetail} initialTeacher={analysisTeacher} /> : null}

        <footer className="staffPortalFooter"><span>Way to Success Staff Portal</span>{status && <span>{status.academic_session} · {readable(status.term)}</span>}<button type="button" onClick={() => void signOut()}>Sign out</button></footer>
      </div>
      {launching ? <div className="staffPortalLaunchOverlay" role="status" aria-live="assertive"><div><i aria-hidden="true" /><strong>{launching}</strong><span>Connecting your Staff Portal session…</span></div></div> : null}
    </main>
    <nav className="wts-global-portal-nav">
      <a href="/portal">Dashboard</a>
      <a href={launchUrls.centralRegistry || centralRegistryUrl || "https://wts-central-registry.vercel.app/?sso=1&handoff=20261020a"} onClick={() => launchModule("Central Registry")}>Registry</a>
      <a href={launchUrls.results || resultsUrl || "https://wts-result-system.vercel.app/portal_core.html?sso=1&handoff=20261020a"} onClick={() => launchModule("Results System")}>Results</a>
    </nav>
    </>
  );
}
