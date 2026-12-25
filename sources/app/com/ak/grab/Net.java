package com.ak.grab;

import android.content.Context;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: Net.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bJ\u000e\u0010\t\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\bR\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\n"}, d2 = {"Lcom/ak/grab/Net;", "", "()V", "WIFI_ONLY_MESSAGE", "", "blocked", "", "ctx", "Landroid/content/Context;", "kind", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Net {
    public static final Net INSTANCE = new Net();
    public static final String WIFI_ONLY_MESSAGE = "Wi-Fi only is on. Connect to Wi-Fi, or turn the switch off.";

    private Net() {
    }

    public final boolean blocked(Context ctx) {
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        return Settings.INSTANCE.wifiOnly(ctx) && Intrinsics.areEqual(kind(ctx), "mobile");
    }

    public final String kind(Context ctx) {
        NetworkCapabilities networkCapabilities;
        Intrinsics.checkNotNullParameter(ctx, "ctx");
        try {
            Object systemService = ctx.getSystemService("connectivity");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.net.ConnectivityManager");
            ConnectivityManager connectivityManager = (ConnectivityManager) systemService;
            Network activeNetwork = connectivityManager.getActiveNetwork();
            if (activeNetwork == null || (networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork)) == null) {
                return "none";
            }
            if (!networkCapabilities.hasTransport(1) && !networkCapabilities.hasTransport(3)) {
                return networkCapabilities.hasTransport(0) ? "mobile" : "other";
            }
            return "wifi";
        } catch (Throwable unused) {
            return "other";
        }
    }
}
