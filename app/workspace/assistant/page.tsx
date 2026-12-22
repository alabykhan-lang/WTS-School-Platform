import type { Metadata } from "next";
import { StaffAssistantClient } from "../../_components/StaffAssistantClient";
import "../../staff-assistant.css";

export const metadata: Metadata = {
  title: "My Assistant — Way to Success Staff Portal",
  description: "Your personal school assistant, scoped to your own classes, subjects and duties.",
  robots: { index: false, follow: false },
};

export default function StaffAssistantPage() {
  return <StaffAssistantClient />;
}
