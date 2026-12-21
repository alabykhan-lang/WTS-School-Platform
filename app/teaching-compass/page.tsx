import type { Metadata } from "next";
import { TeachingCompassClient } from "../_components/TeachingCompassClient";
import "../teaching-compass.css";

export const metadata: Metadata = {
  title: "Teaching Compass — Way to Success Standard Schools",
  description: "Scheme of work, weekly breakdown and notes for Way to Success teachers.",
  robots: { index: false, follow: false },
};

export default function TeachingCompassPage() {
  return <TeachingCompassClient />;
}
