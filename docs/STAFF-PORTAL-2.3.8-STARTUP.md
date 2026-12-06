# Staff Portal 2.3.8 startup rollback and diagnostics

Install page: https://wts-school-platform.vercel.app/staff-portal-app

2.3.7 changed the version and download, but did not change the Staff Portal's
startup code. The phone still reported a crash in com.waytosuccess.staffportal.
No phone exception trace is available. The APIs added in 2a9f7f0 are supported
on Android 14, so source inspection alone does not establish which line failed.
WebView construction can also fail when Android cannot load its WebView provider.
Neither explanation is claimed as a proven root cause.

2.3.8 / code 11 restores the pre-2a9f7f0 layout: a WebView as the content view,
with insets applied on that view. It removes the FrameLayout, edge-to-edge
window configuration, insets controller and consumed modern insets path.

The synchronous startup path, from WebView construction through the first
loadUrl, now catches Throwable (including provider-loading Errors). A plain
native TextView displays the build version, startup stage, exception classes,
messages and nested causes. It needs no WebView, network or school account.
Page-finish exceptions use the same screen. The failed WebView is detached and
destroyed, and onPause does not initialise CookieManager after startup failure.
This does not catch native process termination or renderer process crashes.

The Staff Portal GitHub workflow builds the APK and checks package identity,
version and signature. Its signing key is restored from a GitHub secret so it
matches the served 2.3.7 certificate:
051825cfdf3e41e40642f6d44f6dce7202c7fa4b6f596c48566a848350c005fd.
No signing key is added to source control.

Build source: 204fadff14516fd2f8b9dc66897ac24e91ba75fa
Workflow: https://github.com/alabykhan-lang/WTS-School-Platform/actions/runs/47687190020

Published file: `/downloads/WTS-Staff-Portal-v2.3.8.apk`

- Size: 90,207 bytes.
- SHA-256: `5265c5332caf911324fc706b9ac3a8df16ff88601b183733b756702026b3d194`.
- Package: `com.waytosuccess.staffportal`.
- Launcher: `com.waytosuccess.staffportal.MainActivity`.
- Label: `WTS Staff Portal`.
- Version: `2.3.8`, code `11`.
- APK v1 and v2 signatures verified; certificate matches 2.3.7.

Commands used for build and package inspection (no app execution):

```sh
gradle :staff-android-app:assembleRelease
gh run download 47687190020 --name WTS-Staff-Portal-v2.3.8 --dir /tmp/opencode/wts-staff-238-artifact
/tmp/opencode/sdk/build-tools/35.0.0/aapt dump badging public/downloads/WTS-Staff-Portal-v2.3.8.apk
/tmp/opencode/jdk/jdk-17.0.21.1+2/bin/java -jar /tmp/opencode/sdk/build-tools/35.0.0/lib/apksigner.jar verify --verbose --print-certs public/downloads/WTS-Staff-Portal-v2.3.8.apk
stat -c '%s' public/downloads/WTS-Staff-Portal-v2.3.8.apk
sha256sum public/downloads/WTS-Staff-Portal-v2.3.8.apk
```

Served-file verification:

```sh
curl --fail --silent --show-error --location --output /tmp/opencode/wts-staff-2.3.8-served.apk https://wts-school-platform.vercel.app/downloads/WTS-Staff-Portal-v2.3.8.apk
cmp public/downloads/WTS-Staff-Portal-v2.3.8.apk /tmp/opencode/wts-staff-2.3.8-served.apk
stat -c '%s' /tmp/opencode/wts-staff-2.3.8-served.apk
sha256sum /tmp/opencode/wts-staff-2.3.8-served.apk
```

No emulator, local app launch, browser app testing or device testing was run.
Mubarak performs launch verification on his real phone. If the native error
screen appears, its screenshot supplies the exception missing from this diagnosis.
