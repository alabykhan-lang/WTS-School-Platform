import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Staff Portal app 2.3.7",
  description: "Download version 2.3.7 of the Way to Success Staff Portal Android app.",
  robots: { index: false, follow: false },
};

export default function StaffPortalAppPage() {
  return <main style={{ maxWidth: 620, margin: "0 auto", padding: "28px 20px 64px", lineHeight: 1.6 }}>
    <p style={{ letterSpacing: ".14em", fontSize: 12, fontWeight: 700, color: "#0f7c5c", margin: 0 }}>WAY TO SUCCESS</p>
    <h1 style={{ fontSize: 30, lineHeight: 1.2, color: "#071d3b", margin: "8px 0 12px" }}>WTS Staff Portal app</h1>
    <p style={{ color: "#33415c" }}>Version 2.3.7 for Android fixes the old download that closed on launch. The Staff Portal now opens inside the app.</p>
    <a href="/downloads/WTS-Staff-Portal-v2.3.7.apk" download style={{ display: "block", textAlign: "center", background: "#0f7c5c", color: "#fff", padding: "15px 18px", borderRadius: 12, fontWeight: 700, textDecoration: "none", margin: "14px 0 22px" }}>Download Staff Portal 2.3.7 (Android)</a>
    <h2 style={{ fontSize: 19, color: "#071d3b" }}>Install on your phone</h2>
    <ol style={{ paddingLeft: 22, color: "#33415c" }}>
      <li>Tap the download button, then open the downloaded file.</li>
      <li>If Android asks, allow installs from this source and tap Install.</li>
      <li>Open <strong>WTS Staff Portal</strong> and sign in with your school account.</li>
    </ol>
    <p style={{ color: "#5b6880", fontSize: 14 }}>The earlier download labelled 2.3.0 contained an old Assistant app. This corrected download installs the separate WTS Staff Portal. Keep your Proprietor Assistant for chat.</p>
    <p style={{ color: "#5b6880", fontSize: 14 }}>Need chat? <a href="/assistant-app" style={{ color: "#0f5f46", fontWeight: 600 }}>Install the Proprietor Assistant</a>. For the latest Staff Portal download, <a href="/staff-app" style={{ color: "#0f5f46", fontWeight: 600 }}>visit the Staff Portal installer</a>.</p>
  </main>;
}
