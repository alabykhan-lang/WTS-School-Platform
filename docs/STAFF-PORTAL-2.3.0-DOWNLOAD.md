# Staff Portal 2.3.0 download

Historical record only. This download was mislabelled: its actual Android
package is `com.waytosuccess.proprietorassistant`, version `1.1.0` / code `2`.
It contains the old Assistant TWA launcher and must not be offered as Staff
Portal. The public install page now offers the corrected Staff Portal 2.3.7.
See `STAFF-PORTAL-2.3.7-LAUNCH-FIX.md`.

- Public install page: https://wts-school-platform.vercel.app/staff-portal-app
- APK: `/downloads/WTS-Staff-Portal-v2.3.0.apk`
- Source run: https://github.com/alabykhan-lang/WTS-School-Platform/actions/runs/46191762982
- Source commit: `a46d1e99742fb40e0d67ed0ef7c645595e0f1fb2`
- Artifact: `WTS-Staff-Portal-v2.3.0` (ID `15282455333`)
- File inside artifact: `android-app-release.apk`
- Size: 1,024,480 bytes
- SHA-256: `9fd20280d4ab3d0cd7b13400ab4502bacad443d413236ec04b70224fa6a44776`

The published APK is copied directly from this artifact, without rebuilding.
The existing `/staff-app` page continues to offer its newer version.

Download the source with:

```sh
gh run download 46191762982 --repo alabykhan-lang/WTS-School-Platform --name WTS-Staff-Portal-v2.3.0 --dir /tmp/opencode/wts-staff-artifact
```

Verify the public download with:

```sh
curl --fail --silent --show-error --location --output /tmp/opencode/wts-staff-served.apk --write-out '%{http_code}\n' https://wts-school-platform.vercel.app/downloads/WTS-Staff-Portal-v2.3.0.apk
stat -c '%s' /tmp/opencode/wts-staff-served.apk
sha256sum /tmp/opencode/wts-staff-served.apk
cmp /tmp/opencode/wts-staff-artifact/android-app-release.apk /tmp/opencode/wts-staff-served.apk
```

Phone installation is checked by Mubarak. No emulator or local app testing is
needed for this publication.
