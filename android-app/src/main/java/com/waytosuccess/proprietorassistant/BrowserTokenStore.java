package com.waytosuccess.proprietorassistant;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;

import androidx.browser.trusted.Token;
import androidx.browser.trusted.TokenStore;

/** Keeps the browser token that proves which package may delegate notices. */
public class BrowserTokenStore implements TokenStore {
    private static final String FILE = "wts_twa_token";
    private static final String KEY = "token";
    private final SharedPreferences preferences;

    public BrowserTokenStore(Context context) {
        preferences = context.getSharedPreferences(FILE, Context.MODE_PRIVATE);
    }

    @Override
    public void store(Token token) {
        if (token == null) return;
        preferences.edit()
            .putString(KEY, Base64.encodeToString(token.serialize(), Base64.NO_WRAP))
            .apply();
    }

    @Override
    public Token load() {
        String saved = preferences.getString(KEY, null);
        if (saved == null) return null;
        try {
            return Token.deserialize(Base64.decode(saved, Base64.NO_WRAP));
        } catch (Exception broken) {
            return null;
        }
    }
}
