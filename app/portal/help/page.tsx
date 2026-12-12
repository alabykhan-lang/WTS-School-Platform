import Link from "next/link";
import { safeWorkspaceReturnTo, workspaceSignInHref } from "../../../data/workspace-return";

export default async function StaffPortalHelpPage({ searchParams }: { searchParams: Promise<{ return_to?: string }> }) {
  const query = await searchParams;
  const returnTo = safeWorkspaceReturnTo(query.return_to || null, "https://wts-school-platform.vercel.app");
  const signInHref = workspaceSignInHref(returnTo);
  const helpQuery = new URLSearchParams({ return_to: returnTo });
  const entryLabel = returnTo === "/assistant" || returnTo.startsWith("/assistant?") ? "Chat Assistant" : "Staff Portal";
  return (
    <main id="main-content" className="portalSignInPage portalEntryPage">
      <section className="portalSignInCard portalEntryCard" aria-labelledby="help-title">
        <Link className="portalBackLink" href={signInHref}>← Back to {entryLabel}</Link>
        <p className="eyebrow">{entryLabel.toUpperCase()}</p>
        <h1 id="help-title">Need Help Signing In?</h1>
        <p>Choose the path that matches your school account.</p>
        <div className="portalHelpList">
          <div><strong>Already use the School Portal?</strong><span>Sign in with your official registered email or staff number.</span></div>
          <div><strong>Forgot your password?</strong><span>Use Forgot Password with your staff email and the shared school key, then set a password of at least 7 characters.</span></div>
          <div><strong>Existing staff?</strong><span>Sign in with the password you already have. Never set one before, or lost it? Use Forgot Password with the school key.</span></div>
          <div><strong>Newly employed?</strong><span>Use New Staff Registration. After successful registration, your staff account is active immediately and you can sign in.</span></div>
          <div><strong>Signed in but no duties yet?</strong><span>Management assigns your duties, classes, subjects and authorised module access later. Account activation does not allocate teaching responsibilities or grant management access.</span></div>
        </div>
        <div className="portalEntryActions">
          <Link href={signInHref}>Open {entryLabel}</Link>
          <Link href={`/portal/account-recovery?${helpQuery}`}>Forgot Password</Link>
          <Link href={`/portal/register?${helpQuery}`}>New Staff Registration</Link>
        </div>
      </section>
    </main>
  );
}
