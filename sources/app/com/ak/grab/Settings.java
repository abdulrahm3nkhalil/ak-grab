package com.ak.grab;

import android.content.Context;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import kotlinx.coroutines.DebugKt;

/* JADX INFO: compiled from: Settings.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0012\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0010\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010\u0015\u001a\u00020\u00142\u0006\u0010\u0011\u001a\u00020\u0012J\u0016\u0010\u0016\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0018\u001a\u00020\u0004J\u001e\u0010\u0019\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u0014J\u0016\u0010\u001c\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eJ\u0016\u0010\u001f\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010 \u001a\u00020\u0004J\u0016\u0010!\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020\u0004J\u0016\u0010#\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eJ\u0016\u0010$\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010%\u001a\u00020\u0004J\u001e\u0010&\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u00142\u0006\u0010\u001b\u001a\u00020\u0014J\u0016\u0010'\u001a\u00020\u00172\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eJ\u000e\u0010(\u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010)\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010*\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010+\u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010,\u001a\u00020\u00042\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010-\u001a\u00020\u00142\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010.\u001a\u00020\u00142\u0006\u0010\u0011\u001a\u00020\u0012J\u000e\u0010/\u001a\u00020\u001e2\u0006\u0010\u0011\u001a\u00020\u0012R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u00060"}, d2 = {"Lcom/ak/grab/Settings;", "", "()V", "KEY_NAME_TPL", "", "KEY_PL_END", "KEY_PL_START", "KEY_SHARE_PANEL", "KEY_SITES", "KEY_SKIPPED_UPDATE", "KEY_SPONSOR", "KEY_SUBS", "KEY_TRIM_END", "KEY_TRIM_START", "KEY_WIFI_ONLY", "PREFS", Settings.KEY_NAME_TPL, "ctx", "Landroid/content/Context;", Settings.KEY_PL_END, "", Settings.KEY_PL_START, "setNameTemplate", "", "tpl", "setPlaylistRange", "start", "end", "setSharePanel", DebugKt.DEBUG_PROPERTY_VALUE_ON, "", "setSites", "json", "setSkippedUpdate", "version", "setSponsorBlock", "setSubsLang", "code", "setTrim", "setWifiOnly", Settings.KEY_SHARE_PANEL, "sites", Settings.KEY_SKIPPED_UPDATE, Settings.KEY_SPONSOR, Settings.KEY_SUBS, Settings.KEY_TRIM_END, Settings.KEY_TRIM_START, Settings.KEY_WIFI_ONLY, "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Settings {
    public static final Settings INSTANCE = new Settings();
    private static final String KEY_NAME_TPL = "nameTemplate";
    private static final String KEY_PL_END = "playlistEnd";
    private static final String KEY_PL_START = "playlistStart";
    private static final String KEY_SHARE_PANEL = "sharePanel";
    private static final String KEY_SITES = "sitesCache";
    private static final String KEY_SKIPPED_UPDATE = "skippedUpdate";
    private static final String KEY_SPONSOR = "sponsorBlock";
    private static final String KEY_SUBS = "subsLang";
    private static final String KEY_TRIM_END = "trimEnd";
    private static final String KEY_TRIM_START = "trimStart";
    private static final String KEY_WIFI_ONLY = "wifiOnly";
    private static final String PREFS = "akgrab.settings";

    private Settings() {
    }

    public final String nameTemplate(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString(KEY_NAME_TPL, "");
        return string == null ? "" : string;
    }

    public final int playlistEnd(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getInt(KEY_PL_END, 0);
    }

    public final int playlistStart(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getInt(KEY_PL_START, 0);
    }

    public final void setNameTemplate(Context ctx, String tpl) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(tpl, "tpl");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString(KEY_NAME_TPL, tpl).apply();
    }

    public final void setPlaylistRange(Context ctx, int start, int end) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putInt(KEY_PL_START, start).putInt(KEY_PL_END, end).apply();
    }

    public final void setSharePanel(Context ctx, boolean on) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_SHARE_PANEL, on).apply();
    }

    public final void setSites(Context ctx, String json) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(json, "json");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString(KEY_SITES, json).apply();
    }

    public final void setSkippedUpdate(Context ctx, String version) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(version, "version");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString(KEY_SKIPPED_UPDATE, version).apply();
    }

    public final void setSponsorBlock(Context ctx, boolean on) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_SPONSOR, on).apply();
    }

    public final void setSubsLang(Context ctx, String code) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(code, "code");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString(KEY_SUBS, StringsKt.trim((CharSequence) code).toString()).apply();
    }

    public final void setTrim(Context ctx, int start, int end) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putInt(KEY_TRIM_START, start).putInt(KEY_TRIM_END, end).apply();
    }

    public final void setWifiOnly(Context ctx, boolean on) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putBoolean(KEY_WIFI_ONLY, on).apply();
    }

    public final boolean sharePanel(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getBoolean(KEY_SHARE_PANEL, true);
    }

    public final String sites(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString(KEY_SITES, "");
        return string == null ? "" : string;
    }

    public final String skippedUpdate(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString(KEY_SKIPPED_UPDATE, "");
        return string == null ? "" : string;
    }

    public final boolean sponsorBlock(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getBoolean(KEY_SPONSOR, false);
    }

    public final String subsLang(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString(KEY_SUBS, "");
        return string == null ? "" : string;
    }

    public final int trimEnd(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getInt(KEY_TRIM_END, 0);
    }

    public final int trimStart(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getInt(KEY_TRIM_START, 0);
    }

    public final boolean wifiOnly(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getBoolean(KEY_WIFI_ONLY, false);
    }
}
