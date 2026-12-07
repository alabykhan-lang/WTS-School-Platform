import { portalSsoClients } from "./portal-config";

export type WorkspaceEntryModule = "staff" | "results" | "registry";

/** Keep the two entry points distinct without trusting an arbitrary redirect. */
export function safeWorkspaceReturnTo(value: string | null, origin: string): string {
  if (!value) return "/workspace";
  try {
    const parsed = new URL(value, origin);
    if (parsed.origin !== origin || parsed.username || parsed.password) return "/workspace";
    if (!["/api/sso/authorize", "/assistant", "/workspace", "/workspace/analysis"].includes(parsed.pathname)) return "/workspace";
    return `${parsed.pathname}${parsed.search}`;
  } catch {
    return "/workspace";
  }
}

export function workspaceSignInHref(target: string): string {
  return `/portal/sign-in?return_to=${encodeURIComponent(target)}`;
}

/** Presentation only; the authorization endpoint still validates the SSO request. */
export function workspaceEntryModule(value: string | null, origin: string): WorkspaceEntryModule {
  const target = new URL(safeWorkspaceReturnTo(value, origin), origin);
  if (target.pathname !== "/api/sso/authorize") return "staff";
  const clientId = target.searchParams.get("client_id");
  if (clientId === portalSsoClients.result_portal.clientId) return "results";
  if (clientId === portalSsoClients.central_registry.clientId) return "registry";
  return "staff";
}
