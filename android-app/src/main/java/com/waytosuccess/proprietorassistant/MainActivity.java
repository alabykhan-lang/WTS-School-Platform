package com.waytosuccess.proprietorassistant;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.TextView;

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
 *
 * Every launch step has a fallback with its own catch, ending in a plain
 * screen with the address, so a phone without Chrome can never close the app
 * with nothing on screen.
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
            return;
        } catch (Throwable noTrustedWebActivity) {
            // No browser that can host a Trusted Web Activity. Try a Custom Tab.
        }

        try {
            builder.buildCustomTabsIntent().launchUrl(this, target);
            if (first) finish();
            return;
        } catch (Throwable noCustomTabs) {
            // No browser at all, or it refused. The system can still open the link.
        }

        try {
            startActivity(new Intent(Intent.ACTION_VIEW, target));
            if (first) finish();
        } catch (ActivityNotFoundException noBrowser) {
            showAddress(target);
        }
    }

    /** Last resort: say where the assistant lives instead of a silent close. */
    private void showAddress(Uri target) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER);
        box.setBackgroundColor(Color.WHITE);
        int pad = Math.round(24 * getResources().getDisplayMetrics().density);
        box.setPadding(pad, pad, pad, pad);

        TextView title = new TextView(this);
        title.setText("No browser found");
        title.setTextSize(20);
        title.setTextColor(0xFF071D3B);
        title.setGravity(Gravity.CENTER);

        TextView body = new TextView(this);
        body.setText("Install or enable Chrome, then open this address:\n\n" + target.toString());
        body.setTextSize(15);
        body.setTextColor(0xFF334155);
        body.setGravity(Gravity.CENTER);
        body.setPadding(0, pad / 2, 0, 0);

        box.addView(title);
        box.addView(body);
        setContentView(box);
    }
}
