import type { Metadata } from "next";
import { ExamCollationClient } from "../_components/ExamCollationClient";
import { createPageMetadata } from "../_components/page-metadata";
import "../exam-collation.css";

export const metadata: Metadata = {
  ...createPageMetadata({
    title: "Examination Collation Centre — Way to Success Standard Schools",
    description: "Submit CA1, CA2 and Exam questions, track collation deadlines, and extract grouped examination documents.",
    path: "/exams",
    image: "/images/campus2.webp",
    imageAlt: "A view across the Way to Success Standard Schools campus",
  }),
  robots: { index: false, follow: false },
};

export default function ExamsPage() {
  return <ExamCollationClient />;
}
