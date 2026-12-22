import type { Metadata } from "next";

export const metadata: Metadata = {
  robots: { index: false, follow: false },
};

export default function ExamsLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return children;
}
