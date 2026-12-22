import type { Metadata, Viewport } from "next";
import { headers } from "next/headers";
import "./globals.css";
import "./public-pass.css";
import "./workspace.css";
import "./assistant.css";
import "./staff-assistant.css";
import "./school-home.css";
import { FloatingStaffAssistant } from "./_components/FloatingStaffAssistant";
import { FloatingWhatsApp } from "./_components/FloatingWhatsApp";
import { SiteFooter } from "./_components/SiteFooter";
import { SiteHeader } from "./_components/SiteHeader";
import { school, siteKeywords } from "./_components/site-data";
import { isStaffPortalHost } from "../data/portal-config";

const schoolStructuredData = {
  "@context": "https://schema.org",
  "@type": ["School", "EducationalOrganization"],
  name: school.name,
  alternateName: school.shortName,
  description: "A school in Ejigbo, Osun State, providing quality education with discipline from Creche through Senior Secondary School.",
  url: school.url,
  logo: `${school.url}/images/logo.webp`,
  image: `${school.url}/images/graduation.webp`,
  telephone: school.phone.replace(/\D/g, "").replace(/^0/, "+234"),
  email: school.email,
  foundingDate: "2017",
  address: {
    "@type": "PostalAddress",
    streetAddress: "Ifedapo Community, off Oko-Ijado Road",
    addressLocality: "Ejigbo",
    addressRegion: "Osun State",
    addressCountry: "NG",
  },
  contactPoint: {
    "@type": "ContactPoint",
    telephone: school.phone.replace(/\D/g, "").replace(/^0/, "+234"),
    contactType: "admissions and general enquiries",
    availableLanguage: "English",
  },
  areaServed: "Ejigbo, Osun State, Nigeria",
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  viewportFit: "cover",
  // Let the on-screen keyboard shrink the layout viewport so sheet footers stay visible.
  interactiveWidget: "resizes-content",
  themeColor: "#092746",
};

export const metadata: Metadata = {
  metadataBase: new URL(school.url),
  title: {
    default: "Way to Success Standard Schools",
    template: "%s | Way to Success Standard Schools",
  },
  description: "Quality Education with Discipline — official website of Way to Success Standard Schools, Ejigbo, Osun State.",
  verification: process.env.GOOGLE_SITE_VERIFICATION ? { google: process.env.GOOGLE_SITE_VERIFICATION } : undefined,
  keywords: siteKeywords,
  applicationName: school.name,
  category: "Education",
  alternates: { canonical: "/" },
  icons: {
    icon: [{ url: "/images/logo.webp", type: "image/webp" }],
    shortcut: ["/images/logo.webp"],
    apple: [{ url: "/images/logo.webp", type: "image/webp" }],
  },
  manifest: "/manifest.webmanifest",
  robots: { index: true, follow: true },
  openGraph: {
    type: "website",
    locale: "en_NG",
    url: "/",
    siteName: school.name,
    title: school.name,
    description: "Quality Education with Discipline — official website of Way to Success Standard Schools, Ejigbo, Osun State.",
    images: [{ url: "/images/graduation.webp", alt: "Way to Success Standard Schools graduating class at their valedictory celebration" }],
  },
  twitter: {
    card: "summary_large_image",
    title: school.name,
    description: "Quality Education with Discipline — official website of Way to Success Standard Schools, Ejigbo, Osun State.",
    images: ["/images/graduation.webp"],
  },
};

export default async function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  const requestHeaders = await headers();
  const host = (requestHeaders.get("x-forwarded-host") || requestHeaders.get("host") || "")
    .split(",")[0]
    .trim()
    .split(":")[0]
    .toLowerCase();
  const portalHost = isStaffPortalHost(host);
  const protectedRoute = portalHost || requestHeaders.get("x-wts-protected-route") === "1";

  return (
    <html lang="en">
      <head>
        <script dangerouslySetInnerHTML={{ __html: `if (/Android/.test(navigator.userAgent) && /; wv\\)/.test(navigator.userAgent)) document.documentElement.classList.add('wts-android-webview');` }} />
      </head>
      <body className={protectedRoute ? "staffPortalHost" : "publicSchoolHost"}>
        <div className="wts-status-strip" aria-hidden="true" />
        <a className="skipLink" href="#main-content">Skip to main content</a>
        {protectedRoute ? null : <SiteHeader />}
        {children}
        {protectedRoute && (requestHeaders.get("cookie") || "").split(";").some((cookie) => cookie.trim().startsWith("wts_school_workspace_session=")) ? <FloatingStaffAssistant /> : null}
        {!protectedRoute ? <><SiteFooter /><FloatingWhatsApp /><script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(schoolStructuredData) }} /></> : null}
      </body>
    </html>
  );
}
