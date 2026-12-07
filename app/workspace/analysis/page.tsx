import type { Metadata } from "next";
import { StaffPortalClient } from "../../_components/StaffPortalClient";

export const metadata: Metadata = {
  title: "Term Analysis | Staff Portal",
  robots: { index: false, follow: false },
};

export default async function AnalysisPage({ searchParams }: { searchParams: Promise<{ item?: string; teacher?: string }> }) {
  const query = await searchParams;
  return <StaffPortalClient
    analysisDetail={typeof query.item === "string" ? query.item : ""}
    analysisTeacher={typeof query.teacher === "string" ? query.teacher : ""}
  />;
}
