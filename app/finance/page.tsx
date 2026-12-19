import type { Metadata } from "next";
import { FinanceClient } from "../_components/FinanceClient";
import "../finance.css";

export const metadata: Metadata = {
  title: "School Finance — Way to Success Standard Schools",
  description: "Money in, money out: Today, Classes, Cash Book and Settings for the Way to Success Standard Schools finance office.",
  robots: { index: false, follow: false },
};

export default function FinancePage() {
  return <FinanceClient />;
}
