import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Proprietor Assistant app",
  description: "Install the Way to Success proprietor assistant on an Android phone.",
  robots: { index: false, follow: false },
};

const APK = "/downloads/WTS-Proprietor-Assistant-v1.1.0.apk";

export default function AssistantAppPage() {
  return <main style={{ maxWidth: 620, margin: "0 auto", padding: "28px 20px 64px", lineHeight: 1.6 }}>
    <p style={{ letterSpacing: ".14em", fontSize: 12, fontWeight: 700, color: "#0f7c5c", margin: 0 }}>WAY TO SUCCESS</p>
    <h1 style={{ fontSize: 30, lineHeight: 1.2, color: "#071d3b", margin: "8px 0 12px" }}>Proprietor Assistant app</h1>
    <p style={{ margin: "0 0 22px", color: "#33415c" }}>
      Install the assistant on the phone. School notices then arrive from the app and open the app at that notice, not a browser tab.
    </p>
    <a href={APK} download style={{
      display: "block", textAlign: "center", background: "#0f7c5c", color: "#fff",
      padding: "14px 18px", borderRadius: 12, fontWeight: 700, textDecoration: "none", marginBottom: 24,
    }}>Download the app (Android)</a>
    <ol style={{ paddingLeft: 22, color: "#33415c" }}>
      <li>If the old assistant app is on the phone, uninstall it first — this build is signed with the school&apos;s own app key.</li>
      <li>Download the file above and open it. Allow installs from this source when Android asks.</li>
      <li>Open <strong>WTS Proprietor Assistant</strong> and sign in as usual.</li>
      <li>Tap <strong>Allow notifications</strong> when the app asks, once.</li>
    </ol>
    <p style={{ marginTop: 22, color: "#5b6880", fontSize: 14 }}>
      The app opens the same private assistant. The bell and the notice details work exactly as before, and a notice tapped from the phone&apos;s
      notification shade opens that notice inside the app.
    </p>
  </main>;
}
