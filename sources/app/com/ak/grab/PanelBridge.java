package com.ak.grab;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.os.Build;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import androidx.core.app.NotificationCompat;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: PanelBridge.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\b\u0010\u0007\u001a\u00020\bH\u0007J\b\u0010\t\u001a\u00020\nH\u0007J\u0010\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\rH\u0007J0\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\rH\u0007J\u0010\u0010\u0014\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\rH\u0007J\b\u0010\u0015\u001a\u00020\rH\u0007J\u0010\u0010\u0016\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\rH\u0007J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\b\u0010\u001a\u001a\u00020\rH\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, d2 = {"Lcom/ak/grab/PanelBridge;", "", "act", "Lcom/ak/grab/SharePanelActivity;", "web", "Landroid/webkit/WebView;", "(Lcom/ak/grab/SharePanelActivity;Landroid/webkit/WebView;)V", "canNotify", "", "close", "", "copy", "text", "", "download", "url", "formatId", "mode", "audioFormat", "bitrate", "formats", "link", "openApp", "push", "obj", "Lorg/json/JSONObject;", NotificationCompat.CATEGORY_STATUS, "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class PanelBridge {
    private final SharePanelActivity act;
    private final WebView web;

    public PanelBridge(SharePanelActivity act, WebView web) {
        Intrinsics.checkNotNullParameter(act, "act");
        Intrinsics.checkNotNullParameter(web, "web");
        this.act = act;
        this.web = web;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void close$lambda$6(PanelBridge this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.act.finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void copy$lambda$5(PanelBridge this$0, String text) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(text, "$text");
        Object systemService = this$0.act.getSystemService("clipboard");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.content.ClipboardManager");
        ((ClipboardManager) systemService).setPrimaryClip(ClipData.newPlainText("AK Grab log", text));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void push(final JSONObject obj) {
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.PanelBridge$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PanelBridge.push$lambda$1(this.f$0, obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void push$lambda$1(PanelBridge this$0, JSONObject obj) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(obj, "$obj");
        try {
            Result.Companion companion = Result.INSTANCE;
            this$0.web.evaluateJavascript("window.PanelUI && PanelUI.event(" + JSONObject.quote(obj.toString()) + ");", null);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    @JavascriptInterface
    public final boolean canNotify() {
        return Build.VERSION.SDK_INT < 33 || this.act.checkSelfPermission("android.permission.POST_NOTIFICATIONS") == 0;
    }

    @JavascriptInterface
    public final void close() {
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.PanelBridge$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                PanelBridge.close$lambda$6(this.f$0);
            }
        });
    }

    @JavascriptInterface
    public final void copy(final String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.PanelBridge$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                PanelBridge.copy$lambda$5(this.f$0, text);
            }
        });
    }

    @JavascriptInterface
    public final void download(String url, String formatId, String mode, String audioFormat, String bitrate) throws JSONException {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(audioFormat, "audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        if (Net.INSTANCE.blocked(this.act)) {
            JSONObject jSONObjectPut = new JSONObject().put("kind", "error").put(NotificationCompat.CATEGORY_MESSAGE, Net.WIFI_ONLY_MESSAGE);
            Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
            push(jSONObjectPut);
            return;
        }
        DownloadService.INSTANCE.start(this.act);
        Engine engine = Engine.INSTANCE;
        SharePanelActivity sharePanelActivity = this.act;
        String str = Intrinsics.areEqual(mode, "audio") ? "audio" : "video";
        String str2 = Intrinsics.areEqual(audioFormat, "m4a") ? "m4a" : "mp3";
        String str3 = bitrate;
        if (StringsKt.isBlank(str3)) {
            str3 = "192";
        }
        String str4 = str3;
        String str5 = formatId;
        if (StringsKt.isBlank(str5)) {
            str5 = null;
        }
        engine.download(sharePanelActivity, url, str, "0", str2, str4, false, str5, false, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.PanelBridge.download.3
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(JSONObject jSONObject) {
                invoke2(jSONObject);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(JSONObject it) {
                Intrinsics.checkNotNullParameter(it, "it");
                PanelBridge.this.push(it);
            }
        });
    }

    @JavascriptInterface
    public final void formats(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Engine.probe$default(Engine.INSTANCE, this.act, url, false, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.PanelBridge.formats.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(JSONObject jSONObject) {
                invoke2(jSONObject);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(JSONObject it) {
                Intrinsics.checkNotNullParameter(it, "it");
                PanelBridge.this.push(it);
            }
        }, 4, null);
    }

    @JavascriptInterface
    public final String link() {
        return this.act.pendingLink();
    }

    @JavascriptInterface
    public final void openApp(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        this.act.openMain(url);
    }

    @JavascriptInterface
    public final String status() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("ready", Engine.INSTANCE.getReady());
        jSONObject.put("version", Engine.INSTANCE.getVersion());
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }
}
