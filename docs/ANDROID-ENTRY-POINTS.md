# Separate staff and assistant entry points

| Surface | Entry URL | Android module | Package ID | Version |
| --- | --- | --- | --- | --- |
| Staff Portal | `/workspace` (also `/portal` and the staff hostname) | `staff-android-app` | `com.waytosuccess.staffportal` | 2.3.9 / 12 |
| Chat Assistant | `/assistant` | `android-app` | `com.waytosuccess.proprietorassistant` | 1.3.7 / 11 |

The common sign-in page defaults to `/workspace`. Assistant links explicitly
carry `return_to=/assistant`; password recovery, registration and help retain
that destination. The destination is same-origin and allowlisted. Never change
the shared default to chat to implement an assistant shortcut.

The two Android apps have separate application IDs and cookie stores. Each
launcher starts at its own workspace. The staff WebView refuses chat navigation;
the assistant WebView corrects staff-dashboard navigation back to chat and keeps
its sign-in return target. Staff module SSO links remain supported.

Staff Portal 2.3.9 keeps the plain WebView content view and its existing inset
listener. A Staff Portal launch theme displays the school crest on navy before
the activity starts, including Android 12's system splash. The WebView stays
transparent until its first visible page commit. Startup failures show a native
navy error screen. No edge-to-edge container or window inset controller is used.

Build both packages with:

```sh
gradle :staff-android-app:assembleRelease :android-app:assembleRelease
```

Install pages are `/staff-app` and `/assistant-app`. Keep APK names and version
codes distinct. The assistant uses its existing release key. The original staff
app used Android debug signing for internal distribution; the restored module
retains that convention. The workflow restores the 2.3.7 key from the repository
secret WTS_STAFF_DEBUG_KEYSTORE_BASE64 and verifies the certificate fingerprint.
An update over other older copies requires their exact signing key.

Regression checks:

```sh
bun tests/entry-routing-contract.ts
bun tests/assistant-contract.mjs
bun x tsc --noEmit
bun run build
```

Phone installation and authenticated live-school verification are separate from
local browser and release-package checks.
