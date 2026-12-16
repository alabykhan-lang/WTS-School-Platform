import type { Metadata } from "next";
import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { WORKSPACE_SESSION_COOKIE } from "../api/workspace-session/_lib";
import { currentSession } from "../api/assistant/engine";
import { ProprietorAssistant } from "../_components/ProprietorAssistant";

export const metadata: Metadata = {
  title: "Proprietor Assistant",
  description: "Private Way to Success school administration assistant.",
  robots: { index: false, follow: false },
  manifest: "/assistant/manifest.webmanifest",
};

export default async function AssistantPage() {
  const cookieStore = await cookies();
  if (!cookieStore.has(WORKSPACE_SESSION_COOKIE) && process.env.NODE_ENV === "production") redirect("/portal/sign-in?return_to=%2Fassistant");
  // Owner ruling: the Assistant is only for the Proprietor and Vice Principal.
  try {
    await currentSession(new Request("https://wts-school-platform.vercel.app/assistant", { headers: { cookie: cookieStore.toString() } }));
  } catch {
    redirect("/workspace");
  }
  // The stamp proves which build a phone is actually running after a deploy.
  const build = (process.env.VERCEL_GIT_COMMIT_SHA || process.env.VERCEL_DEPLOYMENT_ID || "dev").slice(0, 7);
  return <ProprietorAssistant build={build} />;
}
