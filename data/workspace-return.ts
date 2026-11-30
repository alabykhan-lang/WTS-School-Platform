/** Keep the two entry points distinct without trusting an arbitrary redirect. */
export function safeWorkspaceReturnTo(value: string | null, origin: string): string {
  if (!value) return "/workspace";
  try {
    const parsed = new URL(value, origin);
    if (parsed.origin !== origin || parsed.username || parsed.password) return "/workspace";
    if (!["/api/sso/authorize", "/assistant", "/workspace"].includes(parsed.pathname)) return "/workspace";
    return `${parsed.pathname}${parsed.search}`;
  } catch {
    return "/workspace";
  }
}

export function workspaceSignInHref(target: string): string {
  return `/portal/sign-in?return_to=${encodeURIComponent(target)}`;
}
