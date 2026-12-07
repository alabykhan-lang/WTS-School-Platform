package com.waytosuccess.staffportal;

import android.app.Activity;
import android.app.DownloadManager;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Looper;
import android.graphics.drawable.ColorDrawable;
import android.print.PrintAttributes;
import android.print.PrintManager;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.ValueCallback;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceError;
import android.webkit.WebResourceResponse;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.TextView;
import android.widget.Button;
import android.widget.LinearLayout;
import android.text.method.ScrollingMovementMethod;

/** A separate staff launcher and cookie store, never the assistant's workspace. */
public class MainActivity extends Activity {
    private static final String HOME = "https://wts-school-platform.vercel.app/workspace";
    private static final String[] ALLOWED_HOSTS = {
        "wts-school-platform.vercel.app", "portal.waytosuccessschools.com",
        "wts-result-system.vercel.app", "wts-central-registry.vercel.app"
    };
    private static final int FILE_PICKER = 1001;
    private WebView web;
    private ValueCallback<Uri[]> fileCallback;
    private String startupStage = "Starting Staff Portal";
    private boolean startupFailed;
    private boolean startupReady;
    private final Handler startupHandler = new Handler(Looper.getMainLooper());
    private final Runnable startupTimeout = () -> {
        if (!startupFailed && !startupReady) {
            startupStage = "Waiting for Staff Portal to become ready";
            showStartupFailure(new IllegalStateException("The Staff Portal took too long to respond. Check your connection and tap Retry."));
        }
    };
    private final Runnable readinessCheck = new Runnable() {
        @Override public void run() {
            final WebView current = web;
            if (current == null || startupFailed || startupReady) return;
            try {
                // A page-finish event alone does not mean React finished startup.
                current.evaluateJavascript("(function(){var p=location.pathname;return !!document.querySelector('[data-staff-portal-ready]') || (!/^\\/workspace(?:\\/|$)/.test(p) && document.readyState==='complete' && !!document.querySelector('main'));})()", value -> {
                    if (current != web || startupFailed || startupReady) return;
                    if ("true".equals(value)) {
                        startupReady = true;
                        startupHandler.removeCallbacks(startupTimeout);
                        dismissLaunchBackground(current);
                    } else startupHandler.postDelayed(this, 500);
                });
            } catch (Throwable failure) {
                showStartupFailure(failure);
            }
        }
    };

    private void dismissLaunchBackground(WebView view) {
        view.setBackgroundColor(0xFFF0F7F4);
        getWindow().setBackgroundDrawable(new ColorDrawable(0xFFF0F7F4));
    }

    private String appVersion() {
        try { return getPackageManager().getPackageInfo(getPackageName(), 0).versionName; }
        catch (Exception ignored) { return ""; }
    }

    private static boolean isTrusted(Uri uri) {
        if (uri == null || !"https".equalsIgnoreCase(uri.getScheme())) return false;
        for (String host : ALLOWED_HOSTS) {
            if (host.equalsIgnoreCase(uri.getHost())) return true;
        }
        return false;
    }

    private static boolean isAssistant(Uri uri) {
        String path = uri.getPath() == null ? "" : uri.getPath();
        return ("wts-school-platform.vercel.app".equalsIgnoreCase(uri.getHost())
                || "portal.waytosuccessschools.com".equalsIgnoreCase(uri.getHost()))
            && (path.equals("/assistant") || path.startsWith("/assistant/") || path.equals("/assistant-app"));
    }

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        try {
            if (android.os.Build.VERSION.SDK_INT >= 31) {
                getSplashScreen().setOnExitAnimationListener(splash -> splash.remove());
            }
            openStaffPortal();
        } catch (Throwable failure) {
            // WebView provider loading can throw an Error as well as an Exception.
            showStartupFailure(failure);
        }
    }

    private void openStaffPortal() {
        startupStage = "Creating Android WebView";
        web = new WebView(this);
        startupStage = "Configuring Android WebView";
        // Let the themed navy window and crest show until real page pixels exist.
        web.setBackgroundColor(android.graphics.Color.TRANSPARENT);
        // Restore the pre-2a9f7f0 layout: no edge-to-edge container or controller.
        web.setOnApplyWindowInsetsListener((view, insets) -> {
            view.setPadding(insets.getSystemWindowInsetLeft(), insets.getSystemWindowInsetTop(),
                insets.getSystemWindowInsetRight(), insets.getSystemWindowInsetBottom());
            return insets;
        });
        WebSettings settings = web.getSettings();
        settings.setJavaScriptEnabled(true);
        settings.setDomStorageEnabled(true);
        settings.setAllowFileAccess(false);
        settings.setAllowContentAccess(true);
        settings.setTextZoom(100);
        CookieManager.getInstance().setAcceptCookie(true);
        CookieManager.getInstance().setAcceptThirdPartyCookies(web, true);
        web.addJavascriptInterface(new PrintBridge(), "AndroidPrint");

        web.setWebViewClient(new WebViewClient() {
            @Override
            public void onPageCommitVisible(WebView view, String address) {
                if (!startupFailed && view == web) dismissLaunchBackground(view);
            }

            @Override
            public void onReceivedError(WebView view, WebResourceRequest request, WebResourceError error) {
                if (request.isForMainFrame() && view == web && !startupFailed) {
                    startupStage = "Loading Staff Portal page";
                    showStartupFailure(new IllegalStateException("The page could not be reached. Check your connection and tap Retry. Error " + error.getErrorCode()));
                }
            }

            @Override
            public void onReceivedHttpError(WebView view, WebResourceRequest request, WebResourceResponse response) {
                if (request.isForMainFrame() && view == web && !startupFailed) {
                    startupStage = "Loading Staff Portal page";
                    showStartupFailure(new IllegalStateException("The school service is unavailable. Tap Retry. HTTP " + response.getStatusCode()));
                }
            }

            @Override
            public boolean onRenderProcessGone(WebView view, RenderProcessGoneDetail detail) {
                if (view == web && !startupFailed) {
                    startupStage = "Displaying Staff Portal";
                    showStartupFailure(new IllegalStateException("The page display stopped. Tap Retry to reopen Staff Portal."));
                }
                return true;
            }

            private boolean navigate(Uri uri) {
                if (startupFailed) return true;
                if (isTrusted(uri)) {
                    if (isAssistant(uri)) {
                        // A stale link or server redirect must not turn this app into chat.
                        web.loadUrl(HOME);
                        return true;
                    }
                    if ("/portal/sign-in".equals(uri.getPath()) || "/portal/account-recovery".equals(uri.getPath())
                            || "/portal/register".equals(uri.getPath())) {
                        String target = uri.getQueryParameter("return_to");
                        String returnPath = target == null ? "" : Uri.parse(target).getPath();
                        if (target == null || (returnPath != null && returnPath.startsWith("/assistant"))) {
                            Uri.Builder destination = uri.buildUpon().clearQuery();
                            for (String key : uri.getQueryParameterNames()) {
                                if (!key.equals("return_to")) {
                                    for (String value : uri.getQueryParameters(key)) destination.appendQueryParameter(key, value);
                                }
                            }
                            web.loadUrl(destination.appendQueryParameter("return_to", "/workspace").build().toString());
                            return true;
                        }
                    }
                    return false;
                }
                try { startActivity(new Intent(Intent.ACTION_VIEW, uri)); }
                catch (Exception ignored) { /* The current page remains available. */ }
                return true;
            }

            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                return request.isForMainFrame() && navigate(request.getUrl());
            }

            @Override
            @SuppressWarnings("deprecation")
            public boolean shouldOverrideUrlLoading(WebView view, String address) {
                return navigate(Uri.parse(address));
            }

            @Override
            public void onPageFinished(WebView view, String address) {
                if (startupFailed || view != web) return;
                try {
                    CookieManager.getInstance().flush();
                    Uri uri = Uri.parse(address);
                    if (isAssistant(uri)) { view.loadUrl(HOME); return; }
                    if (isTrusted(uri)) {
                        dismissLaunchBackground(view);
                        view.evaluateJavascript("window.print=function(){AndroidPrint.printPage('portrait');};", null);
                    }
                } catch (Throwable failure) {
                    startupStage = "Finishing Staff Portal page";
                    showStartupFailure(failure);
                }
            }
        });
        web.setWebChromeClient(new WebChromeClient() {
            @Override
            public boolean onShowFileChooser(WebView view, ValueCallback<Uri[]> callback, FileChooserParams params) {
                if (fileCallback != null) fileCallback.onReceiveValue(null);
                fileCallback = callback;
                try { startActivityForResult(params.createIntent(), FILE_PICKER); return true; }
                catch (Exception ignored) { fileCallback = null; return false; }
            }
        });
        web.setDownloadListener((address, agent, disposition, mime, length) -> {
            Uri uri = Uri.parse(address);
            if (!isTrusted(uri)) return;
            try {
                DownloadManager.Request request = new DownloadManager.Request(uri);
                request.setMimeType(mime);
                String cookies = CookieManager.getInstance().getCookie(address);
                if (cookies != null) request.addRequestHeader("Cookie", cookies);
                if (agent != null) request.addRequestHeader("User-Agent", agent);
                request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED);
                request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS,
                    android.webkit.URLUtil.guessFileName(address, disposition, mime));
                ((DownloadManager) getSystemService(Context.DOWNLOAD_SERVICE)).enqueue(request);
            } catch (Exception ignored) { /* Leave the page available for another attempt. */ }
        });
        startupStage = "Attaching Staff Portal view";
        setContentView(web);
        web.requestApplyInsets();
        // Always enter the staff workspace, not an accidentally restored chat URL.
        startupStage = "Loading Staff Portal";
        startupHandler.postDelayed(startupTimeout, 35000);
        startupHandler.post(readinessCheck);
        web.loadUrl(HOME);
    }

    private void showStartupFailure(Throwable failure) {
        startupFailed = true;
        startupHandler.removeCallbacksAndMessages(null);
        WebView failedWeb = web;
        web = null;
        StringBuilder details = new StringBuilder("WTS Staff Portal " + appVersion() + " could not start.\n\n")
            .append("Please screenshot this error.\n\nStage: ").append(startupStage);
        Throwable cause = failure;
        for (int depth = 0; cause != null && depth < 8; depth++) {
            details.append("\n\n").append(cause.getClass().getName())
                .append(": ").append(cause.getMessage());
            StackTraceElement[] trace = cause.getStackTrace();
            if (trace.length > 0) details.append("\nAt ").append(trace[0]);
            cause = cause.getCause();
        }
        // Use only native widgets: the error screen must not need a WebView provider.
        TextView error = new TextView(this);
        error.setText(details.toString());
        error.setTextColor(0xFFF0F7F4);
        error.setBackgroundColor(0xFF092746);
        error.setTextSize(16);
        int padding = Math.round(24 * getResources().getDisplayMetrics().density);
        error.setPadding(padding, padding, padding, padding);
        error.setMovementMethod(new ScrollingMovementMethod());
        LinearLayout screen = new LinearLayout(this);
        screen.setOrientation(LinearLayout.VERTICAL);
        screen.setBackgroundColor(0xFFFFFFFF);
        screen.addView(error, new LinearLayout.LayoutParams(-1, 0, 1));
        Button retry = new Button(this);
        retry.setText("Retry");
        retry.setOnClickListener(view -> recreate());
        screen.addView(retry, new LinearLayout.LayoutParams(-1, -2));
        getWindow().setBackgroundDrawable(new ColorDrawable(0xFFFFFFFF));
        setContentView(screen);
        if (failedWeb != null) {
            try { failedWeb.destroy(); }
            catch (Throwable ignored) { /* Keep the native error screen visible. */ }
        }
    }

    @Override
    protected void onDestroy() {
        startupHandler.removeCallbacksAndMessages(null);
        if (fileCallback != null) {
            fileCallback.onReceiveValue(null);
            fileCallback = null;
        }
        if (web != null) {
            WebView closing = web;
            web = null;
            try { closing.destroy(); } catch (Throwable ignored) { }
        }
        super.onDestroy();
    }

    @Override
    protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request == FILE_PICKER && fileCallback != null) {
            fileCallback.onReceiveValue(WebChromeClient.FileChooserParams.parseResult(result, data));
            fileCallback = null;
        }
    }

    @Override
    public void onBackPressed() {
        if (web != null && web.canGoBack()) web.goBack();
        else super.onBackPressed();
    }

    @Override
    protected void onPause() {
        super.onPause();
        // Do not reinitialise a broken WebView provider while showing its error.
        if (!startupFailed && web != null) {
            try { CookieManager.getInstance().flush(); }
            catch (Throwable failure) { showStartupFailure(failure); }
        }
    }

    private class PrintBridge {
        @JavascriptInterface public void printPage() { printPage("portrait"); }
        @JavascriptInterface public void printPortrait() { printPage("portrait"); }
        @JavascriptInterface public void printLandscape() { printPage("landscape"); }
        @JavascriptInterface public void printPage(String orientation) {
            runOnUiThread(() -> {
                if (web == null || !isTrusted(Uri.parse(web.getUrl() == null ? "" : web.getUrl()))) return;
                PrintAttributes.MediaSize size = "landscape".equalsIgnoreCase(orientation)
                    ? PrintAttributes.MediaSize.ISO_A4.asLandscape() : PrintAttributes.MediaSize.ISO_A4.asPortrait();
                ((PrintManager) getSystemService(Context.PRINT_SERVICE)).print("WTS Staff Portal Print",
                    web.createPrintDocumentAdapter("WTS Staff Portal"), new PrintAttributes.Builder()
                        .setMediaSize(size).setColorMode(PrintAttributes.COLOR_MODE_COLOR).build());
            });
        }
    }
}
