package com.ak.grab;

import android.content.Context;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: History.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0005\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0006\u001a\u00020\u0004H\u0002J\u001e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u000b\u001a\u00020\u0004J.\u0010\f\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u00042\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0010\u001a\u00020\u000eJ\u0016\u0010\u0011\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0004J\u0016\u0010\u0012\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0006\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000¨\u0006\u0013"}, d2 = {"Lcom/ak/grab/History;", "", "()V", "PREFS", "", "key", "name", "remember", "", "ctx", "Landroid/content/Context;", "url", "rememberTrim", "from", "", "to", "kept", "sourceOf", "trimOf", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class History {
    public static final History INSTANCE = new History();
    private static final String PREFS = "akgrab.history";

    private History() {
    }

    private final String key(String name) {
        return "n:" + StringsKt.takeLast(name, 120);
    }

    public final void remember(Context ctx, String name, String url) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(url, "url");
        if (StringsKt.isBlank(name) || StringsKt.isBlank(url)) {
            return;
        }
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString(key(name), url).apply();
    }

    public final void rememberTrim(Context ctx, String name, int from, int to, int kept) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(name, "name");
        if (StringsKt.isBlank(name)) {
            return;
        }
        ctx.getApplicationContext().getSharedPreferences(PREFS, 0).edit().putString("t:" + StringsKt.takeLast(name, 120), from + "|" + to + "|" + kept).apply();
    }

    public final String sourceOf(Context ctx, String name) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(name, "name");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString(key(name), "");
        return string == null ? "" : string;
    }

    public final String trimOf(Context ctx, String name) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        Intrinsics.checkNotNullParameter(name, "name");
        String string = ctx.getApplicationContext().getSharedPreferences(PREFS, 0).getString("t:" + StringsKt.takeLast(name, 120), "");
        return string == null ? "" : string;
    }
}
