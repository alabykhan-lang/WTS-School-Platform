# Separate staff and assistant entry points

| Surface | Entry URL | Android module | Package ID | Version |
| --- | --- | --- | --- | --- |
| Staff Portal | `/workspace` (also `/portal` and the staff hostname) | `staff-android-app` | `com.waytosuccess.staffportal` | 2.3.7 / 10 |
| Chat Assistant | `/assistant` | `android-app` | `com.waytosuccess.proprietorassistant` | 1.3.7 / 11 |

The common sign-in page defaults to `/workspace`. Assistant links explicitly
carry `return_to=/assistant`; password recovery, registration and help retain
that destination. The destination is same-origin and allowlisted. Never change
the shared default to chat to implement an assistant shortcut.

The two Android apps have separate application IDs and cookie stores. Each
launcher starts at its own workspace. The staff WebView refuses chat navigation;
the assistant WebView corrects staff-dashboard navigation back to chat and keeps
its sign-in return target. Staff module SSO links remain supported.

Staff Portal applies system-bar, display-cutout and keyboard insets to a native
container around the WebView, never to the WebView itself. Consumed insets must
not be forwarded again as CSS safe-area padding. This keeps fixed page shortcuts
above Android navigation controls and the header below status icons.

Build both packages with:

```sh
gradle :staff-android-app:assembleRelease :android-app:assembleRelease
```

Install pages are `/staff-app` and `/assistant-app`. Keep APK names and version
codes distinct. The assistant uses its existing release key. The original staff
app used Android debug signing for internal distribution; the restored module
retains that convention, but an update over an older installed copy requires
the exact same original signing key. Do not promise upgrade compatibility with
an unverified installed certificate. Migrate staff distribution to an agreed
long-term signing key before a public release.

Regression checks:

```sh
bun tests/entry-routing-contract.ts
bun tests/assistant-contract.mjs
bun x tsc --noEmit
bun run build
```

Phone installation and authenticated live-school verification are separate from
local browser and release-package checks.
