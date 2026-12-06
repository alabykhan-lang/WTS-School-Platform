import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Staff Portal app",
  description: "Install the separate Way to Success Staff Portal Android app.",
  robots: { index: false, follow: false },
};

export default function StaffAppPage() {
  return <main style={{ maxWidth: 620, margin: "0 auto", padding: "28px 20px 64px", lineHeight: 1.6 }}>
    <p style={{ letterSpacing: ".14em", fontSize: 12, fontWeight: 700 }}>WAY TO SUCCESS</p>
    <h1>WTS Staff Portal app</h1>
    <p>Version 2.3.7 replaces the old download that closed on launch. It opens staff duties inside the app and keeps shortcuts clear of the phone&apos;s top status icons and bottom navigation controls.</p>
    <p><a href="/downloads/WTS-Staff-Portal-v2.3.7.apk" download style={{ display: "inline-block", padding: "14px 18px", borderRadius: 8, background: "#1a2a4a", color: "#fff", fontWeight: 700 }}>Download Staff Portal 2.3.7 (Android)</a></p>
    <p>The Staff Portal and Chat Assistant use different Android app identities and can be installed together. Open <strong>WTS Staff Portal</strong> for staff duties; open <strong>WTS Proprietor Assistant</strong> for chat.</p>
    <p>Try updating your existing Staff Portal installation first. If Android reports a signing-key conflict, this internal build cannot update that installation directly. Do not remove it until you have confirmed you can sign in again.</p>
    <p><a href="/workspace">Open Staff Portal in the browser</a> · <a href="/assistant-app">Chat Assistant installer</a></p>
  </main>;
}
