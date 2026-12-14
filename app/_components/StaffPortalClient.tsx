"use client";

import Link from "next/link";
import { DutyCard, DutyHistory, SchoolLink, Notices, useDuties } from "./SchoolHome";
import { useResumptionStatus } from "./ResumptionStatus";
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

  const view = useDuties(status,authenticated && analysisDetail===undefined);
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
      assistant: developer || workspace?.management_access === true,
      attendance: hasAny(roleCodes,"developer") && (appCodes.has("attendance") || institutionalModules.attendance===true),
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
      attendance: withPortalOrigin(getModuleLaunchUrl("attendance")),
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
  const portfolios = (person.portfolios || workspace.person?.portfolios || []).filter((item) => !item.assignment_status || item.assignment_status === "active");
  const portfolioNames = unique(portfolios.map((item) => item.name || item.office_name || item.portfolio_name || ""));
  const designation = portfolioNames[0] || person.designation || person.staff_category || access.roleNames[0] || "School staff";
  function launchModule(label: string) {
    setTimeout(() => {
      setLaunching(`Opening ${label}\u2026`);
    }, 50);
  }

  return (
    <>
    <main id="main-content" className="staffPortalPage schoolSurface" data-staff-portal-ready="true">
      <div className="schoolHome">
        <header className="schoolHero">
          <div className="schoolTop"><Link href="/workspace"><img src="/images/logo.webp" alt="" width="58" height="58"/><span>Way to Success Standard Schools<small>Staff Portal</small></span></Link><button type="button" onClick={()=>void signOut()}>Sign out</button></div>
          <div id="profile" className="schoolGreeting"><div><p>{greeting}</p><h1>{fullName}</h1></div>{person.photo_url && <img src={person.photo_url} alt=""/>}</div>
          <div className="schoolTags"><span>{designation}</span>{status && <span>{status.academic_session} · {status.term}</span>}
            {status?.today ? <span>Resumption is today — 2nd Term</span> : status && !status.switched && status.days>0 ? <span>2nd Term in {status.days} {status.days===1?"day":"days"}</span>:null}
          </div>
        </header>
        {analysisDetail===undefined ? <>
          <DutyCard view={view} calendar={!!status}/>
          <section id="school-actions"><h2>Choose where to go</h2><div className="schoolGrid">
            {access.results && <SchoolLink href={launchUrls.results} icon="results" title="Results Portal" description="Enter C.A. and exam scores, view broadsheets and class analytics, and prepare report cards." launch={launchModule}/>}
            {access.centralRegistry && <SchoolLink href={launchUrls.centralRegistry} icon="registry" title="Central Registry" description="Pupil and staff records. Admit new pupils, update guardian phone numbers, and manage allocations." launch={launchModule}/>}
            <SchoolLink href="#term-analysis" icon="analysis" title="My Term Analysis" description="How your subjects performed this term — averages, best pupils and completion, term by term."/>
            {access.assistant && <SchoolLink href="/assistant" icon="assistant" title="School Assistant" description="Ask questions about results and school records in plain language and get answers instantly."/>}
            {access.attendance && <SchoolLink href={launchUrls.attendance} icon="attendance" title="Attendance" description="Review school attendance and daily registers." launch={launchModule}/>}
          </div></section>
          <TermAnalysis status={status} initialTeacher={analysisTeacher} historyIntro={<DutyHistory view={view}/>}/>
          <Notices/>
        </> : <TermAnalysis status={status} detail={analysisDetail} initialTeacher={analysisTeacher}/>}
        <footer className="schoolEnd"><div><strong>{fullName}</strong><small>{designation}{person.staff_number && ` · ${person.staff_number}`}</small></div><button type="button" onClick={()=>void signOut()}>Sign out</button></footer>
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