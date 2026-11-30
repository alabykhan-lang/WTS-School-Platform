package com.waytosuccess.proprietorassistant;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsetsController;
import android.webkit.PermissionRequest;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;
import android.widget.LinearLayout;
import android.widget.TextView;

import androidx.browser.customtabs.CustomTabsCallback;
import androidx.browser.customtabs.CustomTabsClient;
import androidx.browser.customtabs.CustomTabsIntent;
import androidx.browser.customtabs.CustomTabsService;
import androidx.browser.customtabs.CustomTabsServiceConnection;
import androidx.browser.customtabs.CustomTabsSession;
import androidx.browser.trusted.TrustedWebActivityDisplayMode;
import androidx.browser.trusted.TrustedWebActivityIntent;
import androidx.browser.trusted.TrustedWebActivityIntentBuilder;

import java.util.ArrayList;
import java.util.List;

/**
 * The proprietor assistant as a Trusted Web Activity.
 *
 * Chrome renders the assistant page, so web push works and a tapped notice can
 * open this app at that notice instead of a browser tab. Digital Asset Links on
 * the site prove the app owns the address, which is what lets Chrome hand the
 * link to this activity.
 *
 * Three faults in the earlier builds all ended as "white window, dims, closes":
 *
 *  1. {@code TrustedWebActivityIntentBuilder.build(null)} throws
 *     "CustomTabsSession is required for launching a TWA", so the TWA was never
 *     launched and the activity fell through to a bare tab.
 *  2. Target 30+ hides other apps unless they are declared. Without the
 *     {@code <queries>} element in the manifest the Custom Tabs lookup returned
 *     nothing, so there was no browser to make a session with and it fell
 *     through again.
 *  3. The fallback then started an {@code https} intent with no package. That
 *     address also matches this activity's own VIEW filter, so Android resolved
 *     it back into this activity, which called {@code finish()} again, over and
 *     over, emptying the task each time. White, dim, gone.
 *
 * So: only ever start a URL intent with an explicit browser package, give a slow
 * device a second chance, and if no browser can be had at all show the page in
 * an in-app WebView instead of closing.
 */
public class MainActivity extends Activity {
    private static final String HOST = "wts-school-platform.vercel.app";
    private static final String HOME = "https://" + HOST + "/assistant";
    private static final String TAG = "WTS-TWA";
    /** Chrome first, always. A phone with another default browser (Brave, Edge, a
     *  vendor browser) answers the Custom Tabs query first, and a browser whose
     *  Trusted Web Activity support or Digital Asset Links verifier differs
     *  degrades the launch to a bare tab with a "Running in Chrome" banner. */
    private static final String CHROME = "com.android.chrome";

    /** How long one browser may take to hand over a session before the next is tried. */
    private static final long FIRST_TIMEOUT_MS = 6000;
    /** A cold start of the browser itself can take far longer than that; the second pass waits. */
    private static final long SECOND_TIMEOUT_MS = 20000;
    /** onCreate re-entries in this process. More than this means we are bouncing. */
    private static int entries;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private CustomTabsServiceConnection boundConnection;
    private Uri target;
    private boolean trustedLaunched;
    private boolean showingPage;
    private boolean needsDrain;
    private String trustNote = "Tap here to open in Chrome (notices need Chrome)";
    private TextView trustStrip;
    /** The page's own file pickers answer here; one pick at a time. */
    private ValueCallback<Uri[]> fileCallback;
    private static final int FILE_CHOOSER = 1001;
    /** The browser that answered. Our own filter also matches the address, so
     *  every outbound intent names it explicitly or it bounces straight back. */
    private String browserPackage;
    /** Android 13+ back callback; on 15 it replaces onBackPressed entirely. */
    private OnBackInvokedCallback backCallback;

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        entries++;
        target = trustedTarget(getIntent() == null ? null : getIntent().getData());
        if (entries > 3) {
            Log.i(TAG, "onCreate, bouncing, show in-app page");
            showPage(target);
            return;
        }
        Log.i(TAG, "onCreate " + entries);
        start(target);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        Uri next = trustedTarget(intent == null ? null : intent.getData());
        if (next == null) return;
        target = next;
        if (showingPage) {
            showPage(next);
            return;
        }
        if (trustedLaunched) {
            launchTrustedAgain();
            return;
        }
        start(next);
    }

    @Override
    protected void onResume() {
        super.onResume();
        // Back in front: drain once, so anything queued while away is not held.
        WebView web = currentWebView();
        if (web != null) {
            web.evaluateJavascript(
                "fetch('/api/assistant/notifications/dispatch',{method:'POST',credentials:'same-origin'})" +
                ".catch(function(){})", null);
        }
    }

    @Override
    protected void onDestroy() {
        handler.removeCallbacksAndMessages(null);
        unbind();
        unregisterBack();
        super.onDestroy();
    }

    /** Only an assistant link on the school host is followed inside the app. */
    private Uri trustedTarget(Uri data) {
        if (data == null) return Uri.parse(HOME);
        boolean host = "https".equalsIgnoreCase(data.getScheme()) && HOST.equalsIgnoreCase(data.getHost());
        String path = data.getPath() == null ? "" : data.getPath();
        return host && (path.equals("/assistant") || path.startsWith("/assistant/")) ? data : Uri.parse(HOME);
    }

    /** Authentication belongs to this entry point, not the staff default. */
    private Uri assistantNavigationTarget(Uri uri) {
        String path = uri.getPath() == null ? "" : uri.getPath();
        if (path.equals("/portal/sign-in") || path.equals("/portal/account-recovery") || path.equals("/portal/register")) {
            String back = uri.getQueryParameter("return_to");
            if (back == null || !(back.equals("/assistant") || back.startsWith("/assistant?"))) {
                Uri.Builder next = uri.buildUpon().clearQuery();
                for (String key : uri.getQueryParameterNames()) {
                    if (!key.equals("return_to")) {
                        for (String value : uri.getQueryParameters(key)) next.appendQueryParameter(key, value);
                    }
                }
                return next.appendQueryParameter("return_to", "/assistant").build();
            }
        }
        if (path.equals("/") || path.equals("/portal") || path.equals("/workspace") || path.startsWith("/workspace/")) {
            return Uri.parse(HOME);
        }
        return uri;
    }

    /**
     * Ask every browser that offers Custom Tabs, twice, for a session good enough
     * to launch a Trusted Web Activity. If none can, show the page in-app.
     */
    private void start(Uri url) {
        List<String> browsers = customTabBrowsers();
        if (!browsers.isEmpty()) {
            browserPackage = browsers.get(0);
            logTrustCheck(browsers.get(0));
        }
        Log.i(TAG, "start " + url + " in-app, browsers=" + browsers);
        // Chrome refuses the Trusted Web Activity handshake on Mubarak's phone
        // even though the site's asset links list this app's certificate, so a
        // TWA launch there ends as a browser tab. The tab is what he keeps
        // seeing, so the app now shows the assistant itself and offers Chrome
        // as an action instead of making a tab the normal result.
        showPage(url);
    }

    private List<String> customTabBrowsers() {
        List<String> packages = new ArrayList<>();
        Intent service = new Intent(CustomTabsService.ACTION_CUSTOM_TABS_CONNECTION);
        for (ResolveInfo info : getPackageManager().queryIntentServices(service, 0)) {
            String name = info.serviceInfo == null ? null : info.serviceInfo.packageName;
            if (name != null && !packages.contains(name)) packages.add(name);
        }
        // Chrome is the only browser whose Trusted Web Activity we can rely on, and
        // notification delegation needs it. Move it to the head whatever order the
        // package manager returned.
        if (packages.remove(CHROME)) packages.add(0, CHROME);
        return packages;
    }

    private void connectTrusted(final Uri url, final List<String> browsers, final int index, final int round) {
        if (index >= browsers.size()) {
            if (round == 0) {
                Log.i(TAG, "second pass");
                connectTrusted(url, browsers, 0, 1);
                return;
            }
            // A tab still renders in Chrome, so web push keeps working there.
            launchCustomTab(url);
            return;
        }

        final String packageName = browsers.get(index);
        final boolean[] connected = {false};

        CustomTabsServiceConnection connection = new CustomTabsServiceConnection() {
            @Override
            public void onCustomTabsServiceConnected(ComponentName name, CustomTabsClient client) {
                connected[0] = true;
                browserPackage = name.getPackageName();
                Log.i(TAG, "service connected " + browserPackage);
                if (launchTrusted(url, client, browserPackage)) {
                    trustedLaunched = true;
                    return;
                }
                unbind();
                connectTrusted(url, browsers, index + 1, round);
            }

            @Override
            public void onServiceDisconnected(ComponentName name) {
                connected[0] = false;
            }
        };

        boolean bound;
        try {
            bound = CustomTabsClient.bindCustomTabsService(this, packageName, connection);
        } catch (Throwable t) {
            bound = false;
        }
        Log.i(TAG, "bind " + packageName + " -> " + bound + " round=" + round);
        if (!bound) {
            unbind();
            connectTrusted(url, browsers, index + 1, round);
            return;
        }
        boundConnection = connection;

        handler.postDelayed(() -> {
            if (connected[0]) return;
            unbind();
            connectTrusted(url, browsers, index + 1, round);
        }, round == 0 ? FIRST_TIMEOUT_MS : SECOND_TIMEOUT_MS);
    }

    /**
     * Records what Chrome will decide later, so a run that comes back as a bare
     * tab says why: the certificate this build is signed with, and whether the
     * site's asset links list it. Off the main thread and never blocking the
     * launch; a network failure just means "unknown".
     */
    private void logTrustCheck(final String packageName) {
        new Thread(() -> {
            String cert = "unknown";
            String links = "unchecked";
            try {
                android.content.pm.Signature[] signatures =
                    getPackageManager().getPackageInfo(getPackageName(), PackageManager.GET_SIGNING_CERTIFICATES)
                        .signingInfo.getApkContentsSigners();
                java.security.MessageDigest digest = java.security.MessageDigest.getInstance("SHA-256");
                StringBuilder hex = new StringBuilder();
                for (byte b : digest.digest(signatures[0].toByteArray())) hex.append(String.format("%02X:", b));
                cert = hex.substring(0, hex.length() - 1).toLowerCase();
            } catch (Throwable ignored) {
                // Straight through as unknown.
            }
            try {
                java.net.HttpURLConnection request = (java.net.HttpURLConnection)
                    new java.net.URL("https://" + HOST + "/.well-known/assetlinks.json").openConnection();
                request.setConnectTimeout(8000);
                request.setReadTimeout(8000);
                java.io.ByteArrayOutputStream body = new java.io.ByteArrayOutputStream();
                java.io.InputStream in = request.getInputStream();
                byte[] chunk = new byte[4096];
                int read;
                while ((read = in.read(chunk)) > 0) body.write(chunk, 0, read);
                in.close();
                String json = body.toString("UTF-8").toLowerCase();
                boolean pack = json.contains(getPackageName().toLowerCase());
                boolean finger = json.contains(cert);
                links = pack && finger ? "listed" : (pack ? "package listed, cert differs" : "package missing");
            } catch (Throwable offline) {
                links = "unreachable";
            }
            Log.i(TAG, "trust: browser=" + packageName + " cert=" + cert + " assetlinks=" + links);
            final String summary = "link check: " + links + " \u00b7 tap to open in Chrome";
            runOnUiThread(() -> {
                trustNote = summary;
                if (trustStrip != null) trustStrip.setText(summary);
            });
        }, "trust-check").start();
    }

    /** A browser answered: warm it, take a session, and launch. */
    private boolean launchTrusted(Uri url, CustomTabsClient client, String packageName) {
        CustomTabsSession session;
        try {
            client.warmup(0);
            session = client.newSession(new CustomTabsCallback());
        } catch (Throwable noSession) {
            Log.i(TAG, "no session: " + noSession);
            return false;
        }
        if (session == null) return false;
        return launchTrusted(url, session, packageName);
    }

    private boolean launchTrusted(Uri url, CustomTabsSession session, String packageName) {
        try {
            TrustedWebActivityIntent activity = builder(url).build(session);
            // Without this the address resolves back into this activity.
            activity.getIntent().setPackage(packageName);
            Log.i(TAG, "launch twa pkg=" + packageName);
            activity.launchTrustedWebActivity(this);
            finish();
            return true;
        } catch (Throwable noTrustedWebActivity) {
            Log.i(TAG, "twa failed: " + noTrustedWebActivity);
            return false;
        }
    }

    /**
     * A notice tapped while the app is already open. 1.3.2 built a TWA builder
     * and then called buildCustomTabsIntent() on it, so even a running app
     * opened a Custom Tab here. Bind Chrome and launch a real TWA.
     */
    private void launchTrustedAgain() {
        final Uri url = target;
        String chrome = CHROME;
        CustomTabsServiceConnection connection = new CustomTabsServiceConnection() {
            @Override
            public void onCustomTabsServiceConnected(ComponentName name, CustomTabsClient client) {
                if (launchTrusted(url, client, name.getPackageName())) {
                    trustedLaunched = true;
                    showingPage = false;
                }
            }

            @Override
            public void onServiceDisconnected(ComponentName name) {
                // The page behind still works.
            }
        };
        try {
            if (CustomTabsClient.bindCustomTabsService(this, chrome, connection)) {
                boundConnection = connection;
            } else {
                launchCustomTab(url);
            }
        } catch (Throwable ignored) {
            launchCustomTab(url);
        }
    }

    /** The strip's action: the same page in Chrome, where web push lives. */
    private void openInChrome() {
        launchCustomTab(target);
    }

    private TrustedWebActivityIntentBuilder builder(Uri url) {
        return new TrustedWebActivityIntentBuilder(url)
            .setDisplayMode(new TrustedWebActivityDisplayMode.ImmersiveMode(false, 0))
            .setToolbarColor(0xFF071D3B)
            .setNavigationBarColor(0xFF071D3B)
            .setScreenOrientation(ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED);
    }

    /** A Custom Tab, for a browser we already have a package for. */
    private void launchCustomTab(Uri url) {
        try {
            CustomTabsIntent tab = builder(url).buildCustomTabsIntent();
            if (browserPackage != null) tab.intent.setPackage(browserPackage);
            Log.i(TAG, "launch tab pkg=" + browserPackage);
            tab.launchUrl(this, url);
            finish();
            return;
        } catch (Throwable noCustomTabs) {
            // Fall through to the system or the in-app page.
        }

        Intent view = new Intent(Intent.ACTION_VIEW, url);
        if (browserPackage != null) view.setPackage(browserPackage);
        try {
            startActivity(view);
            finish();
        } catch (ActivityNotFoundException noBrowser) {
            showPage(url);
        }
    }

    private void unbind() {
        if (boundConnection == null) return;
        try {
            unbindService(boundConnection);
        } catch (Throwable alreadyGone) {
            // Nothing to release.
        }
        boundConnection = null;
    }

    /**
     * The page itself, in a plain WebView: no Chrome, no asset links, no
     * session, and it always draws. A thin strip underneath carries the link
     * check result for the record and a way into Chrome, where web push lives.
     */
    private void showPage(Uri url) {
        handler.removeCallbacksAndMessages(null);
        unbind();
        showingPage = true;
        try {
            inAppPage(url);
        } catch (Throwable noWebView) {
            Log.i(TAG, "no webview: " + noWebView);
            showAddress(url);
        }
    }

    private void inAppPage(Uri url) {
        WebView web = new WebView(this);
        WebSettings settings = web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setDatabaseEnabled(true);
        settings.setLoadWithOverviewMode(true);
        settings.setUseWideViewPort(true);
        settings.setMediaPlaybackRequiresUserGesture(false);
        web.setBackgroundColor(0xFF092746);

        // The in-app camera and the file pickers only work through the page's
        // own chromeless client: without it a hidden file input opens nothing.
        web.setWebChromeClient(new WebChromeClient() {
            @Override
            public boolean onShowFileChooser(WebView view, ValueCallback<Uri[]> callback,
                                             FileChooserParams params) {
                if (fileCallback != null) fileCallback.onReceiveValue(null);
                fileCallback = callback;
                Intent pick = new Intent(Intent.ACTION_GET_CONTENT);
                pick.addCategory(Intent.CATEGORY_OPENABLE);
                boolean pictures = false;
                String[] accepts = params == null ? null : params.getAcceptTypes();
                if (accepts != null) {
                    for (String accept : accepts) {
                        if (accept != null && accept.toLowerCase().contains("image")) pictures = true;
                    }
                }
                pick.setType(pictures ? "image/*" : "*/*");
                if (params != null && params.getMode() == FileChooserParams.MODE_OPEN_MULTIPLE) {
                    pick.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
                }
                try {
                    startActivityForResult(Intent.createChooser(pick, pictures ? "Choose photos" : "Choose a file"), FILE_CHOOSER);
                    return true;
                } catch (ActivityNotFoundException missing) {
                    fileCallback = null;
                    callback.onReceiveValue(null);
                    return false;
                }
            }

            @Override
            public void onPermissionRequest(final PermissionRequest request) {
                // The in-page camera asks for the device camera; the page has
                // already asked the person, so grant what it wants.
                runOnUiThread(() -> request.grant(request.getResources()));
            }
        });

        web.setWebViewClient(new WebViewClient() {
            private boolean navigate(WebView view, Uri next) {
                boolean ours = "https".equalsIgnoreCase(next.getScheme()) && HOST.equalsIgnoreCase(next.getHost());
                if (ours) {
                    Uri destination = assistantNavigationTarget(next);
                    if (!destination.equals(next)) { view.loadUrl(destination.toString()); return true; }
                    return false;
                }
                try {
                    startActivity(new Intent(Intent.ACTION_VIEW, next));
                } catch (Throwable ignored) {
                    // Keep the page as it is.
                }
                return true;
            }

            @Override
            public boolean shouldOverrideUrlLoading(WebView view, android.webkit.WebResourceRequest request) {
                return request.isForMainFrame() && navigate(view, request.getUrl());
            }

            @Override
            @SuppressWarnings("deprecation")
            public boolean shouldOverrideUrlLoading(WebView view, String address) {
                return navigate(view, Uri.parse(address));
            }

            @Override
            public void onPageFinished(WebView view, String address) {
                Uri current = Uri.parse(address);
                if (HOST.equalsIgnoreCase(current.getHost())) {
                    Uri destination = assistantNavigationTarget(current);
                    if (!destination.equals(current)) { view.loadUrl(destination.toString()); return; }
                }
                // While this page is open it drains the queue, so a finished task
                // is not held for the minute cron. Plain fetch, the page's own
                // cookie authenticates it.
                view.evaluateJavascript(
                    "(function(){if(window.__wtsDrain)return;window.__wtsDrain=1;" +
                    "setInterval(function(){fetch('/api/assistant/notifications/dispatch'," +
                    "{method:'POST',credentials:'same-origin'}).catch(function(){})},30000);})()", null);
                if (needsDrain) {
                    needsDrain = false;
                    view.evaluateJavascript(
                        "fetch('/api/assistant/notifications/dispatch',{method:'POST',credentials:'same-origin'})" +
                        ".catch(function(){})", null);
                }
            }
        });

        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setBackgroundColor(0xFF092746);
        box.addView(web, new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        TextView strip = new TextView(this);
        strip.setText(trustNote);
        strip.setTextSize(11);
        strip.setTextColor(0xFF9FB3C8);
        strip.setBackgroundColor(0xFF071D3B);
        int pad = Math.round(10 * getResources().getDisplayMetrics().density);
        strip.setPadding(pad, pad / 2, pad, pad / 2);
        strip.setOnClickListener(v -> openInChrome());
        box.addView(strip, new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        trustStrip = strip;

        // Android 15 draws every app under the status bar, and the page's own
        // safe-area value is 0 in a WebView, so the activity clears the bars
        // itself: the page starts below the notification icons and the strip
        // stays above the gesture bar.
        if (Build.VERSION.SDK_INT >= 30) {
            getWindow().setDecorFitsSystemWindows(false);
            WindowInsetsController controller = getWindow().getInsetsController();
            if (controller != null) {
                controller.setSystemBarsAppearance(0, WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS);
            }
        } else {
            getWindow().getDecorView().setSystemUiVisibility(
                View.SYSTEM_UI_FLAG_LAYOUT_STABLE | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN);
        }
        box.setOnApplyWindowInsetsListener((v, insets) -> {
            int top = insets.getSystemWindowInsetTop();
            int bottom = insets.getSystemWindowInsetBottom();
            v.setPadding(0, top, 0, 0);
            strip.setPadding(pad, pad / 2, pad, pad / 2 + bottom);
            return insets;
        });

        registerBack();
        web.loadUrl(url.toString());
        setContentView(box);
        box.requestApplyInsets();
    }

    /** A chosen photo or file goes back to the page's file input. */
    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        if (requestCode != FILE_CHOOSER) {
            super.onActivityResult(requestCode, resultCode, data);
            return;
        }
        ValueCallback<Uri[]> callback = fileCallback;
        fileCallback = null;
        if (callback == null) return;
        if (resultCode != RESULT_OK || data == null) {
            callback.onReceiveValue(null);
            return;
        }
        Uri[] picked = null;
        ClipData many = data.getClipData();
        if (many != null) {
            picked = new Uri[many.getItemCount()];
            for (int i = 0; i < many.getItemCount(); i++) picked[i] = many.getItemAt(i).getUri();
        } else if (data.getData() != null) {
            picked = new Uri[] { data.getData() };
        }
        callback.onReceiveValue(picked);
    }

    /**
     * Back steps through the in-app page before it leaves the app: the page
     * keeps a history entry per screen (chats, a notice, a tab), so this walks
     * those, and only closes the app when nothing is left behind.
     */
    private void handleBack() {
        WebView web = currentWebView();
        if (web != null && web.canGoBack()) {
            web.goBack();
            return;
        }
        unregisterBack();
        finish();
    }

    @Override
    public void onBackPressed() {
        handleBack();
    }

    /** Android 15 (target 35) enables predictive back, where onBackPressed is
     *  skipped, so the same rule is registered with the dispatcher there. */
    private void registerBack() {
        if (Build.VERSION.SDK_INT < 33) return;
        unregisterBack();
        backCallback = this::handleBack;
        getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
            OnBackInvokedDispatcher.PRIORITY_DEFAULT, backCallback);
    }

    private void unregisterBack() {
        if (Build.VERSION.SDK_INT < 33 || backCallback == null) return;
        try {
            getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(backCallback);
        } catch (Throwable alreadyGone) {
            // Nothing to release.
        }
        backCallback = null;
    }

    private WebView currentWebView() {
        return showingPage ? findWebView(getWindow().getDecorView()) : null;
    }

    private WebView findWebView(android.view.View view) {
        if (view instanceof WebView) return (WebView) view;
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int i = 0; i < group.getChildCount(); i++) {
                WebView found = findWebView(group.getChildAt(i));
                if (found != null) return found;
            }
        }
        return null;
    }

    /** Absolute last resort, when even a WebView cannot be made. */
    private void showAddress(Uri url) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER);
        box.setBackgroundColor(Color.WHITE);
        int pad = Math.round(24 * getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);

        TextView title = new TextView(this);
        title.setText("Open the assistant at");
        title.setTextSize(20);
        title.setTextColor(0xFF071D3B);
        title.setGravity(Gravity.CENTER);

        TextView body = new TextView(this);
        body.setText(url.toString());
        body.setTextSize(15);
        body.setTextColor(0xFF334155);
        body.setGravity(Gravity.CENTER);
        body.setPadding(0, pad / 2, 0, 0);

        box.addView(title);
        box.addView(body);
        setContentView(box);
    }
}
