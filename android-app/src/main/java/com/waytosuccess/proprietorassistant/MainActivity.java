package com.waytosuccess.proprietorassistant;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.net.Uri;
import android.os.Bundle;

import androidx.browser.trusted.TrustedWebActivityDisplayMode;
import androidx.browser.trusted.TrustedWebActivityIntent;
import androidx.browser.trusted.TrustedWebActivityIntentBuilder;

/**
 * The proprietor assistant as a Trusted Web Activity.
 *
 * Chrome renders the assistant page, so web push works and a tapped notice
 * can open this app at that notice instead of a browser tab. Digital Asset
 * Links on the site prove the app owns the address, which is what lets Chrome
 * hand the link to this activity.
 */
public class MainActivity extends Activity {
    private static final String HOST = "wts-school-platform.vercel.app";
    private static final String HOME = "https://" + HOST + "/assistant";

    @Override
    protected void onCreate(Bundle state) {
        super.onCreate(state);
        Uri target = trustedTarget(getIntent() == null ? null : getIntent().getData());
        launch(target, true);
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        Uri target = trustedTarget(intent == null ? null : intent.getData());
        if (target != null) launch(target, false);
    }

    /** Only an assistant link on the school host is followed inside the app. */
    private Uri trustedTarget(Uri data) {
        if (data == null) return Uri.parse(HOME);
        boolean host = "https".equalsIgnoreCase(data.getScheme()) && HOST.equalsIgnoreCase(data.getHost());
        String path = data.getPath() == null ? "" : data.getPath();
        return host && path.startsWith("/assistant") ? data : Uri.parse(HOME);
    }

    private void launch(Uri target, boolean first) {
        TrustedWebActivityIntentBuilder builder = new TrustedWebActivityIntentBuilder(target)
            .setDisplayMode(new TrustedWebActivityDisplayMode.ImmersiveMode(false, 0))
            .setToolbarColor(0xFF071D3B)
            .setNavigationBarColor(0xFF071D3B)
            .setScreenOrientation(ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED);

        try {
            TrustedWebActivityIntent activity = builder.build(null);
            activity.launchTrustedWebActivity(this);
            if (first) finish();
        } catch (ActivityNotFoundException | NoClassDefFoundError chromeMissing) {
            // No browser that can host a Trusted Web Activity: a Custom Tab
            // still opens the assistant, just with browser chrome on top.
            try {
                builder.buildCustomTabsIntent().launchUrl(this, target);
                if (first) finish();
            } catch (Exception noCustomTabs) {
                startActivity(new Intent(Intent.ACTION_VIEW, target));
                if (first) finish();
            }
        }
    }
}
