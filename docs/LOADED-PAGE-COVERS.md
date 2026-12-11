# Loaded-page decorative covers

## Root cause and scope

The School Platform's `PortalSignIn.tsx` mounts `PortalIntro` with the validated
entry module (`staff`, `results` or `registry`) alongside the sign-in card. The
previous intro rendered a fixed full-screen layer at `z-index:99999`, locked
scrolling and ran a 5,200 ms animation plus a fade. Its lifetime depended on the
animation timer or a skip click, not whether the sign-in page was already ready.
A fresh Results or Registry sign-in could therefore remain hidden just like a
Staff sign-in.

`PortalIntro` now returns `null` for every module, preserving its optional
`module` prop API and existing callers. No decorative markup, timers, animation
or scroll lock remains. Actual conditional loading/session checks are unchanged.
Authentication policy, operational data, settings and module handoffs are not
changed.

Native source was inspected, not changed: `MainActivity` removes the Android 12+
system splash exit view and dismisses launch branding on `onPageCommitVisible`.
There is no source evidence requiring an additional native overlay workaround.

## Static-only verification boundary

`node tests/staff-splash-contract.mjs` reads source only and asserts that all
module entries render no intro, real workspace loading remains conditional, and
native launch dismissal remains present. The expanded contract failed against
the staff-only fix before this all-module removal.

Additional checks: portal-shell and Phase-2 integration source contracts,
TypeScript/JSX syntax transpilation, test-file syntax and `git diff --check`.
These are not real-phone validation or a full dependency-backed build. No app,
browser, emulator or WebView was launched, and no operational API was called.
The owner must confirm loaded Staff, fresh Results and Registry sign-in pages
remain visible and usable on the real phone.
