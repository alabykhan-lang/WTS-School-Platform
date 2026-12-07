# Staff Portal 2.3.9 branded launch

Install page: https://wts-school-platform.vercel.app/staff-portal-app

The staff module previously inherited the shared AppTheme through its resource
source set. It now includes its own resources and selects StaffLaunchTheme in
the manifest. The starting window shows navy #092746 with the school crest.
Android 12 and later also receive explicit system splash background and icon.
The WebView is transparent until onPageCommitVisible, preserving the branded
window while the initial page loads. Native startup errors also use navy.

The WebView remains the content view. Its existing inset listener is unchanged.
No setDecorFitsSystemWindows or getInsetsController calls were added.
The assistant module and shared theme are unchanged.

Package: com.waytosuccess.staffportal; version 2.3.9; version code 12.
The APK uses the existing Staff Portal signing certificate, verified by CI.

Build and package checks (no app, emulator, or local browser was launched):

```sh
gradle :staff-android-app:compileReleaseJavaWithJavac :staff-android-app:processReleaseResources --console=plain
gh run watch 47772004762 --exit-status --interval 15
gh run download 47772004762 --name WTS-Staff-Portal-v2.3.9 --dir /tmp/opencode/wts-staff-239-artifact
aapt dump badging public/downloads/WTS-Staff-Portal-v2.3.9.apk
aapt dump xmltree public/downloads/WTS-Staff-Portal-v2.3.9.apk AndroidManifest.xml
aapt dump resources public/downloads/WTS-Staff-Portal-v2.3.9.apk
apksigner verify --verbose --print-certs public/downloads/WTS-Staff-Portal-v2.3.9.apk
sha256sum public/downloads/WTS-Staff-Portal-v2.3.9.apk
```

CI run: https://github.com/alabykhan-lang/WTS-School-Platform/actions/runs/47772004762

APK SHA-256: `38e859df4bfdb348388c10d514682b0eb640473afb723d697b4d5ed77eb78bb9`.

Both `/staff-app` and `/staff-portal-app` link to the versioned APK.
Mubarak checks installation and launch on his real phone.
