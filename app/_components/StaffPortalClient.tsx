"use client";

import Link from "next/link";
import { useEffect, useMemo, useRef, useState } from "react";
import * as DropdownMenu from "@radix-ui/react-dropdown-menu";
import { Home, ClipboardList, BarChart3, History as HistoryIcon, Bell, Menu, LogOut, LayoutDashboard, FolderOpen, Bot, UserRound } from "lucide-react";
import { DutyCard, DutyHistory, ModuleCard, Notices, useDuties } from "./SchoolHome";
import { ResumptionStatus, useResumptionStatus } from "./ResumptionStatus";
import { getModuleLaunchUrl, getPortalModule } from "../../data/portal-config";
import "../staff-dashboard.css";
import { TermAnalysis } from "./TermAnalysis";
import { StaffAvatar, StaffProfileDialog } from "./StaffProfile";

type WorkspaceGrant = { app_code?: string; permissions?: string[]; valid_until?: string | null };

type PortfolioAssignment = {
  assignment_id?: string;
  portfolio_code?: string;
  portfolio_name?: string | null;
  name?: string | null;
  office_name?: string | null;
  assignment_status?: string;
  access_template_code?: string | null;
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

type WorkspaceSummary = {
  administrator_dashboard?: { available?: boolean; report_card_readiness?: { available?: boolean; classes_ready?: number; classes_incomplete?: number } };
  staff_attendance?: { available?: boolean; days_recorded?: number };
  person?: WorkspacePerson;
  institutional_authority?: { active?: boolean; classification?: string };
  academic_context?: { session?: string | null; term?: string | null };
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

type Tab = "home" | "duties" | "modules" | "analysis" | "history" | "notices";

const TABS: { id: Tab; label: string; Icon: typeof Home }[] = [
  { id: "home", label: "Home", Icon: Home },
  { id: "duties", label: "Duties", Icon: ClipboardList },
  { id: "modules", label: "Workspace", Icon: LayoutDashboard },
  { id: "analysis", label: "Analysis", Icon: BarChart3 },
  { id: "history", label: "History", Icon: HistoryIcon },
  { id: "notices", label: "Notices", Icon: Bell },
];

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

function unique(values: string[]) {
  return [...new Set(values.filter(Boolean))];
}

function hasAny(values: Set<string>, ...items: string[]) {
  return items.some((item) => values.has(item));
}

function termLabel(value: string) {
  return value.replaceAll("_", " ");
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
  const [tab, setTab] = useState<Tab>(analysisDetail !== undefined ? "analysis" : "home");
  const [financeAccess, setFinanceAccess] = useState(false);
  const [profileOpen, setProfileOpen] = useState(false);

  const view = useDuties(status, authenticated && (analysisDetail === undefined || tab !== "analysis"));

  useEffect(() => {
    if (!authenticated) { setFinanceAccess(false); return; }
    let cancelled = false;
    fetch("/api/finance", { credentials: "same-origin", headers: { Accept: "application/json" }, cache: "no-store" })
      .then((response) => response.ok ? response.json() : null)
      .then((payload) => { if (!cancelled) setFinanceAccess(Boolean(payload?.ok && payload?.role && payload.role !== "none")); })
      .catch(() => { if (!cancelled) setFinanceAccess(false); });
    return () => { cancelled = true; };
  }, [authenticated]);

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

  useEffect(() => {
    if (typeof window !== "undefined") window.scrollTo(0, 0);
  }, [tab]);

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
    const classification = String(authority?.classification || "").toLowerCase();
    const active = authority?.active === true;
    const portfolios = (workspace?.person?.portfolios || workspace?.summary?.person?.portfolios || [])
      .filter((item) => !item.assignment_status || item.assignment_status === "active");
    function canLaunch(key: "attendance" | "notifications") {
      const module = getPortalModule(key);
      return module?.launchable && (!module.developerOnly || developer) &&
        (appCodes.has(module.requiredCentralModuleGrant || key) || institutionalModules[key] === true);
    }
    return {
      attendance: canLaunch("attendance"), notifications: canLaunch("notifications"),
      results: developer || appCodes.has("results") || institutionalModules.results === true,
      centralRegistry: true,
      // Owner ruling: School Assistant is only for the Proprietor and the Vice Principal.
      assistant: (active && classification === "proprietor")
        || portfolios.some((item) => /^vice principal$/i.test(String(item.portfolio_name || item.name || item.office_name || "").trim())),
      management,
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
      results: withPortalOrigin(resultsUrl) || resultsUrl,
      centralRegistry: withPortalOrigin(centralRegistryUrl) || centralRegistryUrl,
      attendance: withPortalOrigin(getModuleLaunchUrl("attendance")),
      notifications: withPortalOrigin(getModuleLaunchUrl("notifications")),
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
  const person = { ...workspace.person, ...summary?.person, photo_url: summary?.person?.photo_url || workspace.person?.photo_url };
  const fullName = person.full_name || "Way to Success staff member";
  const portfolios = (person.portfolios || workspace.person?.portfolios || []).filter((item) => !item.assignment_status || item.assignment_status === "active");
  const portfolioNames = unique(portfolios.map((item) => item.name || item.office_name || item.portfolio_name || ""));
  const designation = portfolioNames[0] || person.designation || person.staff_category || access.roleNames[0] || "School staff";
  const assistantAllowed = access.assistant;
  const assistantHref = assistantAllowed ? "/assistant" : "/workspace/assistant";
  const sheets = view.data?.current.flatMap(item => item.sheets) || [];
  const admin = summary?.administrator_dashboard;
  const readiness = access.management && admin?.available ? admin.report_card_readiness : null;
  const attendance = summary?.staff_attendance;
  const metrics = [];
  if (access.results && sheets.length) metrics.push({ label: "Score sheets open", value: `${sheets.filter(s => s.open).length} / ${sheets.length}` });
  if (readiness?.available && typeof readiness.classes_ready === "number" && typeof readiness.classes_incomplete === "number") {
    metrics.push({ label: "Classes ready for reports", value: readiness.classes_ready }, { label: "Classes incomplete", value: readiness.classes_incomplete });
  }
  if (attendance?.available && typeof attendance.days_recorded === "number") metrics.push({ label: "Attendance days recorded", value: attendance.days_recorded });

  function launchModule(label: string) {
    setTimeout(() => { setLaunching(`Opening ${label}\u2026`); }, 50);
  }

  return (
    <>
      <main id="main-content" className="staffPortalPage schoolSurface sp-dashboard" data-staff-portal-ready="true">
        <div className="sp-shell">
          <header className="sp-header">
            <div className="sp-header-top">
              <Link className="sp-brand" href="/workspace" aria-label="Way to Success Standard Schools Staff Portal">
                <span className="sp-crest"><img src="/images/logo.webp" alt="" width="48" height="48" /></span>
                <span className="sp-brand-text"><strong>Way to Success</strong><small>STANDARD SCHOOLS</small></span>
              </Link>
              <DropdownMenu.Root>
                <DropdownMenu.Trigger asChild>
                  <button className="sp-icon-btn" type="button" aria-label="Open menu"><Menu size={20} aria-hidden /></button>
                </DropdownMenu.Trigger>
                <DropdownMenu.Portal>
                  <DropdownMenu.Content className="sp-menu" align="end" sideOffset={8}>
                    <DropdownMenu.Label className="sp-menu-label">{fullName}{person.staff_number ? ` · ${person.staff_number}` : ""}</DropdownMenu.Label>
                    {TABS.map((item) => (
                      <DropdownMenu.Item key={item.id} className="sp-menu-item" onSelect={() => setTab(item.id)}>
                        <item.Icon size={16} aria-hidden /> {item.label}
                      </DropdownMenu.Item>
                    ))}
                    <DropdownMenu.Separator className="sp-menu-sep" />
                    <DropdownMenu.Item className="sp-menu-item sp-danger" onSelect={() => void signOut()}>
                      <LogOut size={16} aria-hidden /> Sign out
                    </DropdownMenu.Item>
                  </DropdownMenu.Content>
                </DropdownMenu.Portal>
              </DropdownMenu.Root>
            </div>
            <div className="sp-greet" id="profile">
              <button className="sp-avatar-btn" type="button" onClick={() => setProfileOpen(true)} aria-label={`Open ${fullName} profile`} aria-haspopup="dialog">
                <StaffAvatar name={fullName} photoUrl={person.photo_url} size="md" />
              </button>
              <div className="sp-greet-text">
                <p>{greeting},</p>
                <h1>{fullName}</h1>
                <small>{designation}{person.staff_number && ` · ${person.staff_number}`}</small>
              </div>
            </div>
            <div className="sp-badges">
              {status && <span className="sp-chip sp-chip-role">{status.academic_session} · {termLabel(status.term)}</span>}
              {status?.today
                ? <span className="sp-chip sp-chip-count">Resumption is today — 2nd Term</span>
                : status && !status.switched && status.days > 0
                  ? <span className="sp-chip sp-chip-count">2nd Term in {status.days} {status.days === 1 ? "day" : "days"}</span>
                  : null}
            </div>
            <div className="sr-only"><ResumptionStatus status={status} /></div>
          </header>

          <nav className="sp-tabs" role="tablist" aria-label="Staff Portal sections">
            {TABS.map((item) => (
              <button key={item.id} type="button" role="tab" aria-selected={tab === item.id} aria-controls={`sp-panel-${item.id}`}
                className={`sp-tab ${tab === item.id ? "is-active" : ""}`} onClick={() => setTab(item.id)}>
                <item.Icon size={17} strokeWidth={1.8} aria-hidden /> {item.label}
              </button>
            ))}
          </nav>

          <div className={`sp-panel ${tab === "analysis" || tab === "history" ? "" : "sp-night"}`} id={`sp-panel-${tab}`} role="tabpanel">
            {(tab === "home" || tab === "duties") && <DutyCard view={view} calendar={!!status} portfolios={portfolioNames}
              management={access.management} analysis={() => setTab("analysis")} registry={access.centralRegistry ? launchUrls.centralRegistry : undefined}
              results={access.results ? launchUrls.results : undefined} />}
            {tab === "home" && <section className="sp-overview">
              <h2>Work Overview</h2>
              {metrics.length ? <div className="sp-metrics">{metrics.map(metric => <div key={metric.label}><strong>{metric.value}</strong>{metric.label}</div>)}</div>
                : <p className="sp-muted">{status && !view.data && !view.failed ? "Loading your overview…" : "No work figures available for this term."}</p>}
            </section>}
            {(tab === "home" || tab === "modules") && (
              <section className="sp-home" aria-labelledby="home-heading">
                <div className="sp-section-head">
                  <h2 id="home-heading">Modules</h2>
                </div>
                <div className="sp-modules">
                  {access.results && <ModuleCard href={launchUrls.results} icon="results" title="Results Portal" description="Scores and reports" launch={launchModule} />}
                  {access.centralRegistry && <ModuleCard href={launchUrls.centralRegistry} icon="registry" title="Central Registry" description="Records and allocations" launch={launchModule} />}
                  <ModuleCard href="/teaching-compass" icon="compass" title="Teaching Compass" description="Schemes and notes" />
                  <ModuleCard href="/exams" icon="exams" title="Exam Collation" description="Questions and deadlines" />
                  {financeAccess && <ModuleCard href="/finance" icon="finance" title="School Finance" description="Payments and cash book" />}
                  {access.attendance && <ModuleCard href={launchUrls.attendance} icon="attendance" title="Attendance" description="Attendance records" launch={launchModule} />}
                  {access.notifications && <ModuleCard href={launchUrls.notifications} icon="notifications" title="Notifications" description="School messages" launch={launchModule} />}
                  <ModuleCard href={assistantHref} icon="assistant" title="Assistant" description={assistantAllowed ? "School-wide insights" : "Help with your work"} />
                </div>
              </section>
            )}
            {tab === "home" && <Notices home />}
            {tab === "analysis" && <TermAnalysis status={status} mode={analysisDetail === undefined ? "current" : "both"} detail={analysisDetail} initialTeacher={analysisTeacher} />}
            {tab === "history" && (
              <div className="sp-stack">
                <DutyHistory view={view} />
                <TermAnalysis status={status} mode="history" initialTeacher={analysisTeacher} />
              </div>
            )}
            {tab === "notices" && <Notices />}
          </div>

          <footer className="sp-foot">
            <span>{fullName} · {designation}</span>
            <button className="sp-btn sp-btn-ghost" type="button" onClick={() => void signOut()}><LogOut size={15} aria-hidden /> Sign out</button>
          </footer>
        </div>
        <StaffProfileDialog
          open={profileOpen}
          onClose={() => setProfileOpen(false)}
          name={fullName}
          designation={designation}
          staffNumber={person.staff_number}
          photoUrl={person.photo_url}
          session={status?.academic_session}
          term={status ? termLabel(status.term) : null}
          roleLabel={access.roleNames.find((name) => name.toLowerCase() !== designation.toLowerCase()) || ""}
          onSignOut={() => void signOut()}
        />

        {launching ? <div className="staffPortalLaunchOverlay" role="status" aria-live="assertive"><div><i aria-hidden="true" /><strong>{launching}</strong><span>Connecting your Staff Portal session…</span></div></div> : null}
      </main>

      <nav className="sp-dock sp-work-dock" aria-label="School modules">
        {TABS.slice(0, 3).map(({ id, Icon, label }) => <button key={id} className="sp-dock-item sp-phone" type="button" aria-current={tab === id ? "page" : undefined}
          onClick={() => tab === id ? window.scrollTo(0, 0) : setTab(id)}><Icon aria-hidden /><span>{label}</span></button>)}
        <a className="sp-dock-item sp-phone" href={assistantHref}><Bot aria-hidden /><span>Assistant</span></a>
        <button className="sp-dock-item sp-phone" type="button" onClick={() => setProfileOpen(true)}><UserRound aria-hidden /><span>Profile</span></button>
        <a className="sp-dock-item" href="/workspace" aria-current="page"><LayoutDashboard size={19} aria-hidden /><span>Dashboard</span></a>
        {access.centralRegistry && <a className="sp-dock-item" href={launchUrls.centralRegistry} onClick={() => launchModule("Central Registry")}><FolderOpen size={19} aria-hidden /><span>Registry</span></a>}
        {access.results && <a className="sp-dock-item" href={launchUrls.results} onClick={() => launchModule("Results Portal")}><BarChart3 size={19} aria-hidden /><span>Results</span></a>}
      </nav>
    </>
  );
}
