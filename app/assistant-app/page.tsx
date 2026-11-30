import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Proprietor Assistant app",
  description: "Install the Way to Success proprietor assistant on an Android phone.",
  robots: { index: false, follow: false },
};

const APK = "/downloads/WTS-Proprietor-Assistant-v1.3.7.apk";

const page = { maxWidth: 620, margin: "0 auto", padding: "28px 20px 64px", lineHeight: 1.6 } as const;
const warn = { border: "2px solid #b3261e", background: "#fdf0ef", color: "#7d1d18", borderRadius: 12, padding: "14px 16px", margin: "0 0 20px" } as const;
const button = { display: "block", textAlign: "center", background: "#0f7c5c", color: "#fff", padding: "15px 18px", borderRadius: 12, fontWeight: 700, textDecoration: "none", margin: "14px 0 22px" } as const;
const step = { margin: "0 0 12px", color: "#33415c" } as const;
const link = { color: "#0f5f46", fontWeight: 600 } as const;

export default function AssistantAppPage() {
  return <main style={page}>
    <style>{`
      .gate { display: none; }
      .gate-label:has(#removed:checked) ~ .gate { display: block; }
      .gate-label { display: flex; gap: 10px; align-items: flex-start; background: #f2fbf6; border: 1px solid #b9dfcd; border-radius: 12px; padding: 12px 14px; font-weight: 600; color: #175c42; cursor: pointer; }
      .gate-label input { margin-top: 3px; width: 20px; height: 20px; flex: none; }
      .waiting { color: #6b7a72; font-size: 14px; margin: 10px 0 0; }
      .gate-label:has(#removed:checked) ~ .waiting { display: none; }
    `}</style>

    <p style={{ letterSpacing: ".14em", fontSize: 12, fontWeight: 700, color: "#0f7c5c", margin: 0 }}>WAY TO SUCCESS</p>
    <h1 style={{ fontSize: 30, lineHeight: 1.2, color: "#071d3b", margin: "8px 0 12px" }}>Proprietor Assistant app</h1>
    <p style={{ margin: "0 0 20px", color: "#33415c" }}>
      Version 1.3.7. This app opens Chat Assistant only. If sign-in is required, it returns directly to chat afterwards, not the Staff Portal dashboard.
    </p>

    <div style={warn}>
      <strong>The old assistant app (1.3.3 and below) must be removed first.</strong>
      <p style={{ margin: "8px 0 0" }}>
        Those builds were signed with a test key. Android cannot update over one, so the new file fails with “App not installed” while it is there.
        If you tap the old icon afterwards, it closes straight away.
      </p>
      <p style={{ margin: "8px 0 0" }}>
        <strong>Already on 1.3.4, 1.3.5 or 1.3.6?</strong> The new file is signed with the same key, so it installs straight over it — no removal needed.
      </p>
    </div>

    <h2 style={{ fontSize: 19, color: "#071d3b", margin: "0 0 10px" }}>Step 1 — remove the old app</h2>
    <p style={step}>Phone <strong>Settings → Apps → WTS Proprietor Assistant → Uninstall</strong>. If you do not see it there, it is already gone.</p>

    <label className="gate-label" htmlFor="removed">
      <input id="removed" type="checkbox" />
      <span>I have removed an old test-signed build, or already use version 1.3.4 or later</span>
    </label>
    <p className="waiting">Tick the box to show the download.</p>

    <div className="gate">
      <h2 style={{ fontSize: 19, color: "#071d3b", margin: "22px 0 10px" }}>Step 2 — install the new app</h2>
      <a href={APK} download style={button}>Download version 1.3.7 (Android)</a>
      <p style={step}>Open the downloaded file. When Android asks, allow installs from this source.</p>
      <p style={step}>
        <strong>If the phone is a Samsung and the install is blocked</strong>, it is one of the two below:
      </p>
      <ol style={{ paddingLeft: 22, color: "#33415c" }}>
        <li style={{ marginBottom: 10 }}>
          <strong>Auto Blocker:</strong> Settings → Security and privacy → Auto Blocker → turn it off (or tap “Allow” on the blocked screen), then install again.
        </li>
        <li>
          <strong>Play Protect:</strong> on the “Scan app for security threats” box tap <strong>More details → Install anyway</strong>. The app is signed by the school, not by Play.
        </li>
      </ol>

      <h2 style={{ fontSize: 19, color: "#071d3b", margin: "22px 0 10px" }}>Step 3 — open and sign in</h2>
      <p style={step}>Open <strong>WTS Proprietor Assistant</strong> from the home screen. Sign in if asked; the next screen is Chat Assistant.</p>
      <p style={step}>Then tap the bell and turn notifications on, so notices come from the app.</p>

      <h2 style={{ fontSize: 19, color: "#071d3b", margin: "22px 0 10px" }}>If it still closes at once</h2>
      <p style={step}>
        The app needs Chrome or another browser that supports Custom Tabs. Check <strong>Settings → Apps</strong> that Chrome is installed and not disabled, then try again.
        If Chrome is missing, install it from Play Store.
      </p>
    </div>

    <p style={{ marginTop: 24, color: "#5b6880", fontSize: 14 }}>
      Need the staff dashboard instead? <a href="/staff-app" style={link}>Install WTS Staff Portal</a>. These are separate apps and can be installed together.
    </p>
    <p style={{ marginTop: 24, color: "#5b6880", fontSize: 14 }}>
      The app opens the same private assistant. The bell and the notice details work as before, and a notice tapped from the phone&apos;s notification shade opens that notice inside the app.
      Questions? Ask the proprietor assistant on the website, or the school system agent.
    </p>
    <p style={{ color: "#5b6880", fontSize: 13 }}>
      Previous versions: <a href="/downloads/WTS-Proprietor-Assistant-v1.3.5.apk" style={link}>1.3.5</a>, <a href="/downloads/WTS-Proprietor-Assistant-v1.3.2.apk" style={link}>1.3.2</a>, <a href="/downloads/WTS-Proprietor-Assistant-v1.3.1.apk" style={link}>1.3.1</a>, <a href="/downloads/WTS-Proprietor-Assistant-v1.3.0.apk" style={link}>1.3.0</a>, <a href="/downloads/WTS-Proprietor-Assistant-v1.2.0.apk" style={link}>1.2.0</a>, <a href="/downloads/WTS-Proprietor-Assistant-v1.1.0.apk" style={link}>1.1.0</a> (all need the old app removed first).
    </p>
  </main>;
}
