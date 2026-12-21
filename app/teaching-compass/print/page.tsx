import type { Metadata } from "next";
import { TeachingCompassPrintClient } from "../../_components/TeachingCompassPrintClient";
import "../../teaching-compass.css";

export const metadata: Metadata = {
  title: "Teaching Compass — Print View",
  robots: { index: false, follow: false },
};

export default async function TeachingCompassPrintPage({ searchParams }: { searchParams: Promise<{ subject?: string }> }) {
  const query = await searchParams;
  const subjectId = Number(typeof query.subject === "string" ? query.subject : "");
  return <TeachingCompassPrintClient subjectId={subjectId} />;
}
