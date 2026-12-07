# Staff Portal startup deadlines

## Source diagnosis

The native launcher requests `GET /workspace` on the School Platform origin.
The page renders `StaffPortalClient`, initially showing the school logo and
`Loading…`. Its mount effect requests `GET /api/workspace` with the existing
HttpOnly session cookie. Without a session the route immediately returns 401;
with a session it calls these existing Supabase POST RPC endpoints:

1. `/rest/v1/rpc/school_staff_workspace_read_session_api`, retried once on a
   transport/service exception. This is the authorization boundary.
2. `/rest/v1/rpc/school_profile_portfolios_read`, for optional profile enrichment.
3. `/rest/v1/rpc/school_staff_workspace_read_summary_api`, for read-only summary
   enrichment. The summary contract also validates the central session.

Before this change all three RPC fetches and the browser workspace fetch lacked
deadlines. Portfolio failure was caught, but a pending request never reached the
catch. Portfolio and summary ran sequentially. `checking` stayed true until the
entire browser request settled, leaving the branded web Loading screen visible.
This establishes the indefinite-wait defect; it does not establish which live
RPC was slow on the reported phone. Live database diagnosis is separate.

The parallel live investigation reported on 7 December 2026 that database,
Auth and REST health were all unhealthy, and even `SELECT 1` timed out at the
management endpoint (HTTP 544). A project restart was accepted at 18:16:47 UTC.
That service outage explains unavailable startup reads; the missing deadlines
explain why the UI did not recover into an error. The parallel investigation
confirmed database recovery at 18:21:40 UTC. Database, Auth and REST subsequently
all reported `ACTIVE_HEALTHY`. The database had seven connections, no blocked
queries or index builds, and the existing score-context index was valid, ready
and tracked as applied. The index was not rebuilt. At 18:22 UTC the reported
database size was 208 MB and `/data` had 7.81 GB free of 8.35 GB. The disk-utilization
endpoint returned 500; the remaining disk I/O burst budget could not be confirmed.
The original cause of the database's inability to
accept connections was not conclusively observable. These observations do not
prove or disprove an earlier resource-exhaustion event. No schema changes were
needed for recovery.

The published 2.3.9 source (`ba02b93`) also makes the WebView transparent over
its branded window background until `onPageCommitVisible`. It had no native
watchdog or main-frame network/HTTP failure screen. A page that never committed
could therefore leave the native branding visible too. The checkout used for
this fix was based on `2f9dc40` (2.3.8 Android source); reconcile it with the
published 2.3.9 commits before releasing the next APK. The release integration
rebased this fix onto `b98970e`, preserving the 2.3.9 branded launch resources
and the newer dashboard header and analysis changes.

## Resulting behavior

- Each workspace session RPC attempt has a six-second deadline, including
  response-body reading. The existing single retry is preserved.
- After successful authorization, portfolio and summary requests run together,
  each with a three-second deadline. Transport failure/timeout of summary still
  returns the authorized workspace with `summary_status: unavailable`.
- Explicit session rejection still returns 401 and clears the cookie.
  Transport failures return 503 without clearing the cookie.
- The shared RPC helper defaults to 15 seconds for other callers. Timeout logs
  contain the RPC name, category and a reference ID; no request credentials are
  added to logging.
- The browser aborts the workspace request after 20 seconds and shows an error
  with Retry. Temporary failures are no longer titled “Sign in is required.”
  Retry cancels the previous attempt; stale or unmounted attempts cannot replace
  current state. Successful dashboards and settled error screens advertise a
  DOM readiness marker for the native launcher.
- The sign-in page aborts its existing-session probe at its existing two-second
  UI deadline, preventing a late response from redirecting during sign-in.
- Android removes the Android 12+ splash exit view explicitly and replaces the
  branded window background at page commit/page finish. A separate 35-second
  watchdog waits for the workspace readiness marker, covering missing JavaScript,
  failed hydration, a stalled document and a permanently branded loading page.
- A native error screen with Retry handles startup timeout, main-frame network
  or HTTP errors, and renderer termination. Retry recreates the Activity while
  retaining its existing cookie store. Lifecycle cleanup cancels watchdog work.

## Static verification

No app, browser, emulator or device was launched. Checks used:

```sh
/tmp/opencode/node-v22.14.0-linux-x64/bin/node node_modules/typescript/bin/tsc --noEmit --incremental false
PATH=/tmp/opencode/node-v22.14.0-linux-x64/bin:$PATH /tmp/opencode/node-v22.14.0-linux-x64/bin/node node_modules/next/dist/bin/next build
JAVA_HOME=/tmp/opencode/jdk/jdk-17.0.21.1+2 /tmp/opencode/gradle-8.11.1/bin/gradle :staff-android-app:compileDebugJavaWithJavac --offline
git diff --check
```

No schema, operational records, scoring, ranking or percentage logic was changed.
## Published Android artifact

Release version: 2.3.10 / code 13. The existing GitHub Actions workflow restored
the established signing key from its secret, built the release and verified
package/version/signature:

- Source: `2721e8002f59027102b5d35fb77bebb1ab62fc7c`.
- Workflow: https://github.com/alabykhan-lang/WTS-School-Platform/actions/runs/47889860732
- Artifact: `WTS-Staff-Portal-v2.3.10`.
- Website file: `/downloads/WTS-Staff-Portal-v2.3.10.apk`.
- Size: 94,455 bytes.
- SHA-256: `3a97c1c93c5348176effb1f5c5e0d1c0f6303a062feef4eb984032c12d9c55dd`.
- Package: `com.waytosuccess.staffportal`; label: `WTS Staff Portal`.
- APK signatures v1 and v2 verified. Certificate SHA-256:
  `051825cfdf3e41e40642f6d44f6dce7202c7fa4b6f596c48566a848350c005fd`,
  matching the existing Staff Portal release certificate.

Both `/staff-app` and `/staff-portal-app` link this APK. Verification covers
builds, package metadata, signatures and served-file delivery. The owner must
confirm launch behavior on the phone; no runtime success is claimed here.
