"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import type { FormEvent } from "react";
import { safeWorkspaceReturnTo, workspaceSignInHref } from "../../../data/workspace-return";

const emptyForm = { title: "", fullName: "", email: "", password: "", confirmPassword: "" };
const TITLES = ["Miss", "Mrs", "Mr"];

function friendlyMessage(code: string) {
  const messages: Record<string, string> = {
    TITLE_REQUIRED: "Select your title.",
    FULL_NAME_REQUIRED: "Enter your full name.",
    VALID_EMAIL_REQUIRED: "Enter a valid email address.",
    PASSWORD_MISMATCH: "Passwords do not match. Enter the same password in both fields.",
    PASSWORD_REQUIREMENTS_NOT_MET: "Use a password of at least 7 characters. Any letters, numbers or symbols will do.",
    STAFF_REGISTRATION_ALREADY_ON_FILE: "A registration or staff identity is already on file for these details. Do not register again.",
    STAFF_REGISTRATION_SERVICE_UNAVAILABLE: "Registration is temporarily unavailable. Please try again later.",
    STAFF_REGISTRATION_FAILED: "Registration could not be submitted. Please try again.",
  };
  return messages[code] || "Registration could not be submitted. Please try again.";
}

export default function StaffRegistrationPage() {
  const [form, setForm] = useState(emptyForm);
  const [busy, setBusy] = useState(false);
  const [submitted, setSubmitted] = useState(false);
  const [message, setMessage] = useState("");
  const [returnTo, setReturnTo] = useState("/workspace");

  useEffect(() => {
    const query = new URLSearchParams(window.location.search);
    setReturnTo(safeWorkspaceReturnTo(query.get("return_to"), window.location.origin));
  }, []);

  function updateField(field: keyof typeof emptyForm, value: string) {
    setForm((current) => ({ ...current, [field]: value }));
  }

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (busy) return;
    if (form.password !== form.confirmPassword) {
      setMessage(friendlyMessage("PASSWORD_MISMATCH"));
      return;
    }
    setBusy(true);
    setMessage("");
    try {
      const response = await fetch("/api/staff-registration", {
        method: "POST",
        credentials: "same-origin",
        headers: { "Content-Type": "application/json", Accept: "application/json" },
        body: JSON.stringify(form),
        cache: "no-store",
      });
      const result = await response.json().catch(() => ({ ok: false, code: "STAFF_REGISTRATION_FAILED" }));
      if (!response.ok || result?.ok !== true || result.code !== "STAFF_REGISTRATION_PENDING" || result.status !== "pending") {
        setMessage(friendlyMessage(result?.code));
        return;
      }
      setForm(emptyForm);
      setSubmitted(true);
    } catch {
      setMessage(friendlyMessage("STAFF_REGISTRATION_SERVICE_UNAVAILABLE"));
    } finally {
      setBusy(false);
    }
  }

  const signInHref = workspaceSignInHref(returnTo);
  const helpQuery = new URLSearchParams({ return_to: returnTo });
  const entryLabel = returnTo === "/assistant" || returnTo.startsWith("/assistant?") ? "Chat Assistant" : "Staff Portal";

  return (
    <main id="main-content" className="portalSignInPage portalEntryPage">
      <section className="portalSignInCard portalEntryCard portalRegistrationCard" aria-labelledby="registration-title">
        <Link className="portalBackLink" href={signInHref}>← Back to {entryLabel}</Link>
        <p className="eyebrow">STAFF PORTAL</p>
        <h1 id="registration-title">{submitted ? "Registration received." : "New Staff Registration"}</h1>
        <p role="status">{submitted ? "You’re on the staff waiting list." : "Join the staff waiting list."}</p>
        <div className="portalEntryNotice">
          <strong>You cannot sign in until management approves your registration.</strong>
          <span>After approval, sign in with your email and password. Complete your profile in Central Registry under Staff.</span>
        </div>

        {!submitted ? <form className="portalAuthForm portalRegistrationForm" onSubmit={submit}>
          <label>Title<select name="title" autoComplete="honorific-prefix" required value={form.title} onChange={(event) => updateField("title", event.target.value)}><option value="">Select title</option>{TITLES.map((title) => <option key={title} value={title}>{title}</option>)}</select></label>
          <label>Full Name<input name="fullName" autoComplete="name" required maxLength={160} value={form.fullName} onChange={(event) => updateField("fullName", event.target.value)} /></label>
          <label>Email<input name="email" type="email" autoComplete="email" required maxLength={254} value={form.email} onChange={(event) => updateField("email", event.target.value)} /></label>
          <label>Password<input name="password" type="password" autoComplete="new-password" required minLength={7} maxLength={512} placeholder="At least 7 characters" value={form.password} onChange={(event) => updateField("password", event.target.value)} /></label>
          <label>Confirm Password<input name="confirmPassword" type="password" autoComplete="new-password" required minLength={7} maxLength={512} value={form.confirmPassword} onChange={(event) => updateField("confirmPassword", event.target.value)} /></label>
          <button className="primaryButton portalFieldWide" disabled={busy} type="submit">{busy ? "Submitting securely…" : "Submit Registration"}</button>
        </form> : null}

        <p className={"portalAuthMessage " + (message ? "isVisible " : "") + "portalAuthMessage--error"} role="status" aria-live="polite">{message}</p>
        <div className="portalEntryActions">
          <Link href={`/portal/account-recovery?${helpQuery}`}>Forgot Password</Link>
          <Link href={`/portal/help?${helpQuery}`}>Need Help Signing In?</Link>
        </div>
      </section>
    </main>
  );
}
