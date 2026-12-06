# Staff Portal 2.3.7 launch correction

Install page: https://wts-school-platform.vercel.app/staff-portal-app

The download labelled Staff Portal 2.3.0 came from run 46191762982 at commit
`a46d1e99742fb40e0d67ed0ef7c645595e0f1fb2`. Inspection of the APK manifest
shows that it is actually Proprietor Assistant 1.1.0, code 2, package
`com.waytosuccess.proprietorassistant`. Renaming an APK does not change its
Android identity or launcher.

That launcher's `onCreate` calls `launch`, which calls
`TrustedWebActivityIntentBuilder.build(null)`. AndroidX Browser 1.8.0 requires
a non-null Custom Tabs session and throws a NullPointerException. The catch
only handles ActivityNotFoundException and NoClassDefFoundError, so the error
escapes startup. The old manifest also lacks Custom Tabs service queries.
This matches the earlier Assistant launch failure; no phone crash log was
available, and no device or emulator reproduction was attempted.

The corrected release uses the existing dedicated `staff-android-app` module,
bumped from 2.3.6 / code 9 to 2.3.7 / code 10. Its exported launcher is
`com.waytosuccess.staffportal.MainActivity`, its label is WTS Staff Portal,
and it opens `/workspace` directly in its own WebView. There is no TWA
builder, browser-session lookup, self-resolving launch intent, or startup
`finish()` call. The existing system-bar layout, sign-in routing, printing,
downloads, file chooser, and separate Assistant identity are retained.

The Staff Portal workflow now builds the staff module, pins Gradle 8.11.1,
and checks output package identity and version before uploading. Both Staff
Portal install pages point to the corrected versioned APK.

Published APK: `/downloads/WTS-Staff-Portal-v2.3.7.apk`

- Size: 89,934 bytes.
- SHA-256: `ca34ad97b5a45b6012baa4d8806186acc441a5876904171c63b7b83d779a05b3`.
- Android release build and lint passed (0 errors, 7 warnings).
- APK signatures verified; package, launcher, label, and version inspected.
- Website TypeScript compilation passed with `bun x tsc --noEmit`.

The mislabelled old APK has the Assistant package ID, so the corrected Staff
Portal is a separate installation from that file. The staff module retains
its internal debug-signing convention. Its certificate differs from the
repository's 2.3.6 artifact, so it cannot update that particular build directly.
The mislabelled 2.3.0 package has a different app identity and does not conflict.

Build and static Android checks (no app execution):

```sh
gradle :staff-android-app:assembleRelease :staff-android-app:lintRelease --console=plain
aapt dump badging public/downloads/WTS-Staff-Portal-v2.3.7.apk
apksigner verify --verbose --print-certs public/downloads/WTS-Staff-Portal-v2.3.7.apk
```

Verify the served file:

```sh
curl --fail --silent --show-error --location --output /tmp/opencode/wts-staff-2.3.7-served.apk --write-out '%{http_code}\n' https://wts-school-platform.vercel.app/downloads/WTS-Staff-Portal-v2.3.7.apk
stat -c '%s' /tmp/opencode/wts-staff-2.3.7-served.apk
sha256sum /tmp/opencode/wts-staff-2.3.7-served.apk
cmp public/downloads/WTS-Staff-Portal-v2.3.7.apk /tmp/opencode/wts-staff-2.3.7-served.apk
```

Mubarak performs installation and launch verification on his real phone.
No emulator or on-machine app testing is authorized for this task.
