"use client";

import Link from "next/link";
import { ResumptionStatus, useResumptionStatus } from "./ResumptionStatus";
import { type FormEvent, useEffect, useState } from "react";
import { PortalIntro } from "./PortalIntro";
import { safeWorkspaceReturnTo, workspaceEntryModule, type WorkspaceEntryModule } from "../../data/workspace-return";

type LoginResponse = {
  ok: boolean;
  code?: string;
  must_change_password?: boolean;
};

function friendlyError(code?: string) {
  const messages: Record<string, string> = {
    INVALID_LOGIN: "The staff number, official email or password was not accepted. If the password was filled in for you, tap Show password, clear it and type it again.",
    LOGIN_AND_PASSWORD_REQUIRED: "Enter your staff number or official email and password.",
    STAFF_SUSPENDED: "This account is suspended. Please contact school management.",
    ACCOUNT_NOT_ACTIVE: "No password has been set on this staff account yet, so an old one will not work. Set one in Forgot Password with your staff email and the school key, then sign in with it.",
    ACCOUNT_TEMPORARILY_LOCKED: "This account is temporarily locked. Please contact authorised school management for recovery.",
    CENTRAL_REGISTRY_ACCESS_NOT_GRANTED: "This account does not currently have authorised Central Registry access.",
    PORTAL_ACCESS_NOT_GRANTED: "This account does not currently have access to the Staff Portal.",
    PORTAL_PERMISSION_SYNC_FAILED: "The account could not be matched to an active school access record. Please contact authorised school management.",
    STAFF_SESSION_NOT_ACTIVE: "Your session is no longer active. Please sign in again.",
    STAFF_SESSION_REQUIRED: "Your session is no longer active. Please sign in again.",
    INVALID_CURRENT_PASSWORD: "The current password was not accepted.",
    PASSWORD_REQUIREMENTS_NOT_MET: "Use at least 7 characters. Any letters, numbers or symbols will do.",
    IDENTITY_SERVICE_UNAVAILABLE: "The identity service is temporarily unavailable. Please try again later.",
  };
  return messages[code || ""] || "The protected service could not complete that request.";
}

async function workspaceSessionRequest<T>(action: string, body: Record<string, unknown> = {}): Promise<T> {
  const response = await fetch("/api/workspace-session", {
    method: "POST",
    credentials: "same-origin",
    headers: { "Content-Type": "application/json", Accept: "application/json" },
    body: JSON.stringify({ action, ...body }),
    cache: "no-store",
  });
  const payload = await response.json().catch(() => ({ ok: false, code: "IDENTITY_SERVICE_UNAVAILABLE" }));
  if (!response.ok || payload?.ok === false) throw new Error(payload?.code || "REQUEST_FAILED");
  return payload as T;
}

export function PortalSignIn() {
  const status = useResumptionStatus();
  const [login, setLogin] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [pendingChange, setPendingChange] = useState(false);
  const [newPassword, setNewPassword] = useState("");
  const [confirmPassword, setConfirmPassword] = useState("");
  const [showNewPassword, setShowNewPassword] = useState(false);
  const [showConfirmPassword, setShowConfirmPassword] = useState(false);
  const [message, setMessage] = useState("");
  const [messageTone, setMessageTone] = useState<"error" | "success" | "info">("error");
  /** An unactivated account is sent straight to the password route. */
  const [needsRecovery, setNeedsRecovery] = useState(false);
  const [busy, setBusy] = useState(false);
  const [returnTo, setReturnTo] = useState("/workspace");
  const [entryModule, setEntryModule] = useState<WorkspaceEntryModule | null>(null);
  const [checkingExisting, setCheckingExisting] = useState(true);

  useEffect(() => {
    const query = new URLSearchParams(window.location.search);
    const target = safeWorkspaceReturnTo(query.get("return_to"), window.location.origin);
    setReturnTo(target);
    setEntryModule(workspaceEntryModule(target, window.location.origin));

    let active = true;
    const controller = new AbortController();
    const timeout = setTimeout(() => {
      controller.abort();
      if (active) setCheckingExisting(false);
    }, 2000);

    fetch("/api/workspace-session", {
      method: "GET",
      credentials: "same-origin",
      headers: { Accept: "application/json" },
      cache: "no-store",
      signal: controller.signal,
    })
      .then(async (res) => {
        const data = await res.json();
        if (!active || controller.signal.aborted) return;
        clearTimeout(timeout);
        if (data?.code === "STAFF_SUSPENDED") setMessage(friendlyError(data.code));
        else if (res.ok && data?.ok) {
          window.location.replace(target);
          return;
        }
        setCheckingExisting(false);
      })
      .catch(() => {
        if (active) {
          clearTimeout(timeout);
          setCheckingExisting(false);
        }
      });

    return () => {
      active = false;
      controller.abort();
      clearTimeout(timeout);
    };
  }, []);

  /**
   * The sign-in is a fetch, so the browser never sees a form post and keeps an
   * old saved password. Handing the credential over updates the saved entry.
   */
  async function rememberLogin(loginValue: string, passwordValue: string) {
    const maker = (window as unknown as { PasswordCredential?: new (data: { id: string; password: string; name: string }) => Credential }).PasswordCredential;
    if (!maker || !navigator.credentials?.store) return;
    try { await navigator.credentials.store(new maker({ id: loginValue, password: passwordValue, name: loginValue })); } catch { /* browser without it */ }
  }

  async function submitLogin(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    setBusy(true);
    setMessage("");
    setMessageTone("error");
    setNeedsRecovery(false);
    try {
      const result = await workspaceSessionRequest<LoginResponse>("login", { login: login.trim(), password });
      if (result.must_change_password) {
        setPendingChange(true);
        setMessage("This is a first-time or reset credential. Choose your new password before continuing.");
        setMessageTone("info");
        return;
      }
      await rememberLogin(login.trim(), password);
      window.location.assign(returnTo);
    } catch (error) {
      const code = error instanceof Error ? error.message : undefined;
      setNeedsRecovery(code === "ACCOUNT_NOT_ACTIVE" || code === "ACCOUNT_TEMPORARILY_LOCKED");
      setMessage(friendlyError(code));
      setMessageTone("error");
    } finally {
      setBusy(false);
    }
  }

  async function submitPasswordChange(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (newPassword !== confirmPassword) {
      setMessage("The new passwords do not match.");
      setMessageTone("error");
      return;
    }
    setBusy(true);
    setMessage("");
    try {
      await workspaceSessionRequest("change_password", { login: login.trim(), current_password: password, new_password: newPassword });
      setPassword("");
      setNewPassword("");
      setConfirmPassword("");
      setShowNewPassword(false);
      setShowConfirmPassword(false);
      setPendingChange(false);
      await rememberLogin(login.trim(), newPassword);
      setMessage("Password changed, and the new one is saved. Sign in again with it.");
      setMessageTone("success");
    } catch (error) {
      setMessage(friendlyError(error instanceof Error ? error.message : undefined));
      setMessageTone("error");
    } finally {
      setBusy(false);
    }
  }

  const assistantEntry = returnTo === "/assistant" || returnTo.startsWith("/assistant?");
  const entryLabel = entryModule === "results" ? "Results" : entryModule === "registry" ? "Central Registry" : assistantEntry ? "Chat Assistant" : "Staff Portal";
  const helpQuery = new URLSearchParams({ return_to: returnTo });
  const recoveryQuery = new URLSearchParams(helpQuery);
  if (login.trim()) recoveryQuery.set("login", login.trim());

  // Resolve the validated handoff before mounting any branding or starting the intro.
  if (entryModule === null) return <main id="main-content" className="portalSignInPage portalEntryPage" />;

  return (
    <main id="main-content" className="portalSignInPage portalEntryPage">
      <PortalIntro module={entryModule} />
      <section className="portalSignInCard portalEntryCard" aria-labelledby="portal-sign-in-title">
        <div className="portalEntryBrand"><img src="/images/logo.webp" alt="Way to Success Standard Schools logo" /><span><strong>Way to Success Standard Schools</strong><small>{entryLabel}</small></span></div>
        <p className="eyebrow">{entryLabel.toUpperCase()}</p>
        <h1 id="portal-sign-in-title">Welcome back.</h1>
        <ResumptionStatus status={status} />
        {checkingExisting ? (
          <div style={{ textAlign: "center", padding: "2.5rem 1rem" }}>
            <p style={{ color: "#8fddbb", fontSize: "0.95rem", margin: 0 }}>Recognizing existing session…</p>
          </div>
        ) : !pendingChange ? (
          <form className="portalAuthForm" onSubmit={submitLogin}>
          <label>Staff number or official registered email
            <input autoComplete="username" required value={login} onChange={(event) => setLogin(event.target.value)} />
          </label>
          <label>Password
            <span className="portalPasswordControl">
              <input autoComplete="current-password" type={showPassword ? "text" : "password"} required value={password} onChange={(event) => setPassword(event.target.value)} />
              <button className="portalPasswordToggle" type="button" aria-pressed={showPassword} onClick={() => setShowPassword((value) => !value)}>{showPassword ? "Hide password" : "Show password"}</button>
            </span>
          </label>
          <button className="primaryButton" disabled={busy} type="submit">{busy ? "Checking access…" : `Open ${entryLabel}`}</button>
        </form>
        ) : (
        <form className="portalAuthForm" onSubmit={submitPasswordChange}>
          <label>New password
            <span className="portalPasswordControl">
              <input autoComplete="new-password" type={showNewPassword ? "text" : "password"} required minLength={7} maxLength={512} value={newPassword} onChange={(event) => setNewPassword(event.target.value)} />
              <button className="portalPasswordToggle" type="button" aria-pressed={showNewPassword} onClick={() => setShowNewPassword((value) => !value)}>{showNewPassword ? "Hide password" : "Show password"}</button>
            </span>
          </label>
          <label>Confirm new password
            <span className="portalPasswordControl">
              <input autoComplete="new-password" type={showConfirmPassword ? "text" : "password"} required minLength={7} maxLength={512} value={confirmPassword} onChange={(event) => setConfirmPassword(event.target.value)} />
              <button className="portalPasswordToggle" type="button" aria-pressed={showConfirmPassword} onClick={() => setShowConfirmPassword((value) => !value)}>{showConfirmPassword ? "Hide password" : "Show password"}</button>
            </span>
          </label>
          <button className="primaryButton" disabled={busy} type="submit">{busy ? "Updating password…" : "Create new password"}</button>
        </form>
        )}
        <p className={"portalAuthMessage " + (message ? "isVisible " : "") + "portalAuthMessage--" + messageTone} role="status" aria-live="polite">{message}{needsRecovery ? <> <Link className="portalAuthRecovery" href={`/portal/account-recovery?${recoveryQuery}`}>Forgot Password</Link></> : null}</p>
        <div className="portalEntryActions" aria-label="Account help">
          <Link href={`/portal/account-recovery?mode=reset&${helpQuery}`}>Forgot Password</Link>
          
          <Link href={`/portal/register?${helpQuery}`}>New Staff Registration</Link>
          
        </div>
        <ul className="portalAuthNotes">
          <li>Use the same school account for the Staff Portal and its authorised systems.</li>
          <li>Account recovery and activation use the verified details already held by the school.</li>
        </ul>
      </section>
    </main>
  );
}
