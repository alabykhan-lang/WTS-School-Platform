import type { Metadata } from "next";
import { StaffPortalClient } from "../../_components/StaffPortalClient";

export const metadata: Metadata = {
  title: "My Term Analysis · Details",
  robots: { index: false, follow: false },
};

export default async function AnalysisPage({ searchParams }: {
  searchParams: Promise<Record<string, string | string[] | undefined>>;
}) {
  const params = await searchParams;
  return <StaffPortalClient analysisDetail={{
    id: typeof params.analysis === "string" ? params.analysis : "",
    teacher: typeof params.teacher === "string" ? params.teacher : "",
  }} />;
}
