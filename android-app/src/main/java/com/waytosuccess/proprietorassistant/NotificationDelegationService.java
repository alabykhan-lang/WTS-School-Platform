package com.waytosuccess.proprietorassistant;

import androidx.browser.trusted.TokenStore;
import androidx.browser.trusted.TrustedWebActivityService;

/**
 * Lets the phone show school notices under this app's name and icon. Tapping
 * one opens the assistant at that notice, in this app.
 */
public class NotificationDelegationService extends TrustedWebActivityService {
    private TokenStore tokens;

    @Override
    public TokenStore getTokenStore() {
        if (tokens == null) tokens = new BrowserTokenStore(this);
        return tokens;
    }

    @Override
    public int onGetSmallIconId() {
        return R.drawable.ic_notification;
    }
}
