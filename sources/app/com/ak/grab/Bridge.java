package com.ak.grab;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.ContentValues;
import android.content.Intent;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.os.Parcelable;
import android.os.StatFs;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;
import kotlinx.coroutines.DebugKt;
import org.apache.commons.io.FilenameUtils;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: Bridge.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\f\n\u0002\u0010\t\n\u0002\b!\n\u0002\u0010\b\n\u0002\b\u001d\u0018\u0000 d2\u00020\u0001:\u0001dB\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\b\u0010\u000b\u001a\u00020\fH\u0007J\b\u0010\r\u001a\u00020\fH\u0007J\b\u0010\u000e\u001a\u00020\fH\u0007J\b\u0010\u000f\u001a\u00020\nH\u0007J\b\u0010\u0010\u001a\u00020\nH\u0007J\u0010\u0010\u0011\u001a\u00020\n2\u0006\u0010\u0012\u001a\u00020\fH\u0007J\b\u0010\u0013\u001a\u00020\nH\u0007J\b\u0010\u0014\u001a\u00020\nH\u0007J\b\u0010\u0015\u001a\u00020\nH\u0007J\u0010\u0010\u0016\u001a\u00020\n2\u0006\u0010\u0017\u001a\u00020\fH\u0007J\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\fH\u0007JH\u0010\u001b\u001a\u00020\f2\u0006\u0010\u001c\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\f2\u0006\u0010\u001e\u001a\u00020\f2\u0006\u0010\u001f\u001a\u00020\f2\u0006\u0010 \u001a\u00020\f2\u0006\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\f2\u0006\u0010#\u001a\u00020\u0019H\u0007J\u0010\u0010$\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\fH\u0007J\b\u0010%\u001a\u00020&H\u0007J\u0010\u0010'\u001a\u00020\f2\u0006\u0010\u001a\u001a\u00020\fH\u0002J\b\u0010(\u001a\u00020\nH\u0007J\u0018\u0010)\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\f2\u0006\u0010*\u001a\u00020\fH\u0007J\b\u0010+\u001a\u00020\u0019H\u0007J\b\u0010,\u001a\u00020\fH\u0007J\b\u0010-\u001a\u00020\fH\u0007J\u0010\u0010.\u001a\u00020\n2\u0006\u0010/\u001a\u00020\fH\u0007J\u0018\u00100\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\f2\u0006\u0010 \u001a\u00020\fH\u0007J\b\u00101\u001a\u00020\fH\u0007J\b\u00102\u001a\u00020\fH\u0007J\b\u00103\u001a\u00020\fH\u0007J\u0010\u00104\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\fH\u0007J\b\u00105\u001a\u00020\nH\u0007J\b\u00106\u001a\u00020\u0019H\u0007J\u0010\u00107\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\fH\u0007J\b\u00108\u001a\u00020\fH\u0007J\u0018\u00109\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\b\u0010;\u001a\u00020\fH\u0007J\u0010\u0010<\u001a\u00020\n2\u0006\u0010=\u001a\u00020\tH\u0002JJ\u0010>\u001a\u00020\n2\u0006\u0010?\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\f2\u0006\u0010\u001e\u001a\u00020\f2\u0006\u0010\u001f\u001a\u00020\f2\u0006\u0010 \u001a\u00020\f2\u0006\u0010!\u001a\u00020\u00192\u0006\u0010#\u001a\u00020\u00192\b\b\u0002\u0010@\u001a\u00020\fH\u0007J\b\u0010A\u001a\u00020\nH\u0007J \u0010B\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\f2\u0006\u0010C\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\u0010\u0010D\u001a\u00020\n2\u0006\u0010E\u001a\u00020\fH\u0007J\u0018\u0010F\u001a\u00020\n2\u0006\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020HH\u0007J(\u0010J\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\f2\u0006\u0010\u001e\u001a\u00020\f2\u0006\u0010\"\u001a\u00020\f2\u0006\u0010\u001d\u001a\u00020\fH\u0007J\u0010\u0010K\u001a\u00020\n2\u0006\u0010L\u001a\u00020\u0019H\u0007J\u0010\u0010M\u001a\u00020\n2\u0006\u0010L\u001a\u00020\u0019H\u0007J\u0010\u0010N\u001a\u00020\n2\u0006\u0010O\u001a\u00020\fH\u0007J\u0018\u0010P\u001a\u00020\n2\u0006\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020HH\u0007J\u0010\u0010Q\u001a\u00020\n2\u0006\u0010L\u001a\u00020\u0019H\u0007J\u0018\u0010R\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\u0018\u0010S\u001a\u00020\n2\u0006\u0010T\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\b\u0010U\u001a\u00020\u0019H\u0007J\u0010\u0010V\u001a\u00020\n2\u0006\u0010*\u001a\u00020\fH\u0007J\b\u0010W\u001a\u00020\fH\u0007J\u0010\u0010X\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\b\u0010Y\u001a\u00020\u0019H\u0007J\b\u0010Z\u001a\u00020\fH\u0007J\u0018\u0010[\u001a\u00020\n2\u0006\u0010\u001c\u001a\u00020\f2\u0006\u0010\"\u001a\u00020\fH\u0007J\b\u0010\\\u001a\u00020\fH\u0007J\u0010\u0010]\u001a\u00020\n2\u0006\u0010^\u001a\u00020\fH\u0007J\u0010\u0010_\u001a\u00020\f2\u0006\u0010:\u001a\u00020\fH\u0007J\b\u0010`\u001a\u00020\fH\u0007J\b\u0010a\u001a\u00020\nH\u0007J\b\u0010b\u001a\u00020\fH\u0007J\b\u0010c\u001a\u00020\u0019H\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006e"}, d2 = {"Lcom/ak/grab/Bridge;", "", "act", "Lcom/ak/grab/MainActivity;", "web", "Landroid/webkit/WebView;", "(Lcom/ak/grab/MainActivity;Landroid/webkit/WebView;)V", "sink", "Lkotlin/Function1;", "Lorg/json/JSONObject;", "", "accounts", "", "appVersion", "cachedSites", "cancel", "cancelAll", "cancelJob", "jobId", "cancelQueue", "checkUpdate", "clearCookies", "copy", "text", "deleteFile", "", "uri", "download", "url", "mode", "quality", "audioFormat", "bitrate", "playlist", "formatId", "verbose", "formats", "freeSpace", "", "guessMime", "installReady", "installUpdate", "version", "isSilent", "jobs", "listFiles", "login", NotificationCompat.CATEGORY_SERVICE, "mp3", "mp3Ready", "nameTemplate", "network", "openFile", "openFolder", "openReleasePage", "openUrl", "paste", "playFile", "name", "playlistRange", "push", "obj", "queue", "urlsJson", "picksJson", "refreshSites", "renameFile", "path", "setNameTemplate", "tpl", "setPlaylistRange", "start", "", "end", "setQueuePick", "setSharePanel", DebugKt.DEBUG_PROPERTY_VALUE_ON, "setSponsorBlock", "setSubsLang", "code", "setTrimRange", "setWifiOnly", "shareFile", "shareFiles", "urisJson", "sharePanel", "skipUpdate", "skippedUpdate", "sourceOf", "sponsorBlock", NotificationCompat.CATEGORY_STATUS, "stream", "subsLang", "toast", NotificationCompat.CATEGORY_MESSAGE, "trimOf", "trimRange", "updateEngine", "updateState", "wifiOnly", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class Bridge {
    public static final String DEV_NAME = "Abdulrahman Khalil";
    public static final String DEV_URL = "https://www.facebook.com/share/196MSWHufz/";
    private final MainActivity act;
    private final Function1<JSONObject, Unit> sink;
    private final WebView web;

    public Bridge(MainActivity act, WebView web) {
        Intrinsics.checkNotNullParameter(act, "act");
        Intrinsics.checkNotNullParameter(web, "web");
        this.act = act;
        this.web = web;
        Function1<JSONObject, Unit> function1 = new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge$sink$1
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
                this.this$0.push(it);
            }
        };
        this.sink = function1;
        Engine.INSTANCE.setSink(function1);
        Updater.INSTANCE.attach(function1);
        Engine.INSTANCE.setUi(new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.1
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Unit invoke(JSONObject jSONObject) {
                invoke2(jSONObject);
                return Unit.INSTANCE;
            }

            /* JADX INFO: renamed from: invoke, reason: avoid collision after fix types in other method */
            public final void invoke2(JSONObject obj) {
                Intrinsics.checkNotNullParameter(obj, "obj");
                Bridge.this.push(obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void accounts$lambda$15(Ref.BooleanRef ig, Bridge this$0, Ref.BooleanRef yt) {
        Intrinsics.checkNotNullParameter(ig, "$ig");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(yt, "$yt");
        ig.element = CookieStore.INSTANCE.signedIn(this$0.act, "https://www.instagram.com");
        yt.element = CookieStore.INSTANCE.signedIn(this$0.act, "https://www.youtube.com");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void checkUpdate$lambda$10(Bridge this$0) throws JSONException {
        Object objM49constructorimpl;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            Result.Companion companion = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(Updater.INSTANCE.latest(this$0.act));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m55isFailureimpl(objM49constructorimpl)) {
            objM49constructorimpl = null;
        }
        JSONObject jSONObject = (JSONObject) objM49constructorimpl;
        if (jSONObject == null) {
            return;
        }
        JSONObject jSONObjectPut = new JSONObject().put("kind", "update").put("data", jSONObject);
        Intrinsics.checkNotNullExpressionValue(jSONObjectPut, "put(...)");
        this$0.push(jSONObjectPut);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void copy$lambda$4(Bridge this$0, String text) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(text, "$text");
        Object systemService = this$0.act.getSystemService("clipboard");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.content.ClipboardManager");
        ((ClipboardManager) systemService).setPrimaryClip(ClipData.newPlainText("link", text));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:30:0x0071 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x0089 A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:39:0x008c A[ORIG_RETURN, RETURN] */
    private final String guessMime(String uri) {
        String lowerCase = StringsKt.substringAfterLast(StringsKt.substringAfterLast$default(uri, '/', (String) null, 2, (Object) null), FilenameUtils.EXTENSION_SEPARATOR, "").toLowerCase(Locale.ROOT);
        Intrinsics.checkNotNullExpressionValue(lowerCase, "toLowerCase(...)");
        switch (lowerCase) {
            case "jpg":
                return "image/jpeg";
            case "m4a":
                return "audio/mp4";
            case "m4v":
                return "video/mp4";
            case "mkv":
                return "video/x-matroska";
            case "mp3":
                return "audio/mpeg";
            case "mp4":
                return "video/mp4";
            case "png":
                return "image/png";
            case "jpeg":
                return "image/jpeg";
            case "webm":
                return "video/webm";
            default:
                return "*/*";
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void installReady$lambda$12(Bridge this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        if (Updater.INSTANCE.installReady(this$0.act)) {
            this$0.toast("Opening the installer");
            return;
        }
        String strOptString = Updater.INSTANCE.snapshot().optString(NotificationCompat.CATEGORY_MESSAGE);
        if (StringsKt.isBlank(strOptString)) {
            strOptString = "The update file is gone, download it again";
        }
        Intrinsics.checkNotNullExpressionValue(strOptString, "ifBlank(...)");
        this$0.toast(strOptString);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void openFile$lambda$22(Bridge this$0, String uri) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(uri, "$uri");
        try {
            Intent intent = new Intent("android.intent.action.VIEW");
            intent.setDataAndType(Uri.parse(uri), this$0.guessMime(uri));
            intent.addFlags(268435457);
            this$0.act.startActivity(intent);
        } catch (Throwable unused) {
            this$0.toast("No app can open this file type");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void openFolder$lambda$30(Bridge this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            this$0.act.startActivity(new Intent("android.intent.action.VIEW_DOWNLOADS"));
        } catch (Throwable unused) {
            this$0.toast("Could not open Downloads");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void openUrl$lambda$3(Bridge this$0, String u) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(u, "$u");
        try {
            this$0.act.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(u)));
        } catch (Throwable unused) {
            this$0.toast("Could not open the link");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void playFile$lambda$25(Bridge this$0, String uri, String name) {
        Object objM49constructorimpl;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(uri, "$uri");
        Intrinsics.checkNotNullParameter(name, "$name");
        try {
            Result.Companion companion = Result.INSTANCE;
            PlayerActivity.INSTANCE.open(this$0.act, uri, name);
            objM49constructorimpl = Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m52exceptionOrNullimpl(objM49constructorimpl) != null) {
            this$0.toast("Could not play this file");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void push(JSONObject obj) {
        final String str = "window.AKUI && AKUI.event(" + JSONObject.quote(obj.toString()) + ");";
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda11
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.push$lambda$1(this.f$0, str);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void push$lambda$1(Bridge this$0, String js) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(js, "$js");
        try {
            Result.Companion companion = Result.INSTANCE;
            this$0.web.evaluateJavascript(js, null);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void shareFile$lambda$27(Bridge this$0, String uri, String name) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(uri, "$uri");
        Intrinsics.checkNotNullParameter(name, "$name");
        try {
            Intent intent = new Intent("android.intent.action.SEND");
            intent.setType(this$0.guessMime(uri));
            intent.putExtra("android.intent.extra.STREAM", Uri.parse(uri));
            intent.putExtra("android.intent.extra.TEXT", name);
            intent.addFlags(1);
            this$0.act.startActivity(Intent.createChooser(intent, "Share"));
        } catch (Throwable unused) {
            this$0.toast("Could not share this file");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void shareFiles$lambda$29(String urisJson, Bridge this$0, String name) {
        Intrinsics.checkNotNullParameter(urisJson, "$urisJson");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(name, "$name");
        try {
            JSONArray jSONArray = new JSONArray(urisJson);
            ArrayList<? extends Parcelable> arrayList = new ArrayList<>();
            int length = jSONArray.length();
            String str = null;
            for (int i = 0; i < length; i++) {
                String strOptString = jSONArray.optString(i, "");
                Intrinsics.checkNotNull(strOptString);
                if (strOptString.length() != 0) {
                    arrayList.add(Uri.parse(strOptString));
                    String strGuessMime = this$0.guessMime(strOptString);
                    if (str == null) {
                        str = strGuessMime;
                    } else if (!Intrinsics.areEqual(str, strGuessMime)) {
                        str = "*/*";
                    }
                }
            }
            if (arrayList.isEmpty()) {
                this$0.toast("There is nothing to share");
                return;
            }
            Intent intent = new Intent("android.intent.action.SEND_MULTIPLE");
            if (str == null) {
                str = "*/*";
            }
            intent.setType(str);
            intent.putParcelableArrayListExtra("android.intent.extra.STREAM", arrayList);
            intent.putExtra("android.intent.extra.TEXT", name);
            intent.addFlags(1);
            ClipData clipDataNewRawUri = ClipData.newRawUri(name, (Uri) arrayList.get(0));
            int size = arrayList.size();
            for (int i2 = 1; i2 < size; i2++) {
                clipDataNewRawUri.addItem(new ClipData.Item((Uri) arrayList.get(i2)));
            }
            intent.setClipData(clipDataNewRawUri);
            this$0.act.startActivity(Intent.createChooser(intent, "Share"));
        } catch (Throwable unused) {
            this$0.toast("Could not share these files");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void toast$lambda$32(Bridge this$0, String msg) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(msg, "$msg");
        Toast.makeText(this$0.act, msg, 0).show();
    }

    @JavascriptInterface
    public final String accounts() throws JSONException {
        final Ref.BooleanRef booleanRef = new Ref.BooleanRef();
        final Ref.BooleanRef booleanRef2 = new Ref.BooleanRef();
        Thread thread = new Thread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda7
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.accounts$lambda$15(booleanRef, this, booleanRef2);
            }
        });
        thread.start();
        try {
            Result.Companion companion = Result.INSTANCE;
            Bridge bridge = this;
            thread.join(4000L);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("instagram", booleanRef.element);
        jSONObject.put("youtube", booleanRef2.element);
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final String appVersion() {
        return Updater.INSTANCE.installedVersion(this.act);
    }

    @JavascriptInterface
    public final String cachedSites() {
        return Settings.INSTANCE.sites(this.act);
    }

    @JavascriptInterface
    public final void cancel() {
        Engine.INSTANCE.cancel();
        DownloadService.INSTANCE.stop(this.act);
    }

    @JavascriptInterface
    public final void cancelAll() {
        Engine.INSTANCE.cancel();
        DownloadService.INSTANCE.stop(this.act);
    }

    @JavascriptInterface
    public final void cancelJob(String jobId) {
        Intrinsics.checkNotNullParameter(jobId, "jobId");
        Engine.INSTANCE.cancelJob(jobId);
    }

    @JavascriptInterface
    public final void cancelQueue() {
        Engine.INSTANCE.cancelQueue();
        DownloadService.INSTANCE.stop(this.act);
    }

    @JavascriptInterface
    public final void checkUpdate() {
        new Thread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda9
            @Override // java.lang.Runnable
            public final void run() throws JSONException {
                Bridge.checkUpdate$lambda$10(this.f$0);
            }
        }).start();
    }

    @JavascriptInterface
    public final void clearCookies() {
        CookieStore.INSTANCE.clear(this.act);
        toast("Cookies cleared");
    }

    @JavascriptInterface
    public final void copy(final String text) {
        Intrinsics.checkNotNullParameter(text, "text");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.copy$lambda$4(this.f$0, text);
            }
        });
    }

    @JavascriptInterface
    public final boolean deleteFile(String uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        return Engine.INSTANCE.deleteSaved(this.act, uri);
    }

    @JavascriptInterface
    public final String download(String url, String mode, String quality, String audioFormat, String bitrate, boolean playlist, String formatId, boolean verbose) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(audioFormat, "audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        DownloadService.INSTANCE.start(this.act);
        Engine engine = Engine.INSTANCE;
        MainActivity mainActivity = this.act;
        String str = formatId;
        if (StringsKt.isBlank(str)) {
            str = null;
        }
        return engine.download(mainActivity, url, mode, quality, audioFormat, bitrate, playlist, str, verbose, this.sink);
    }

    @JavascriptInterface
    public final void formats(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Engine.probe$default(Engine.INSTANCE, this.act, url, false, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.formats.1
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
                Bridge.this.push(it);
            }
        }, 4, null);
    }

    @JavascriptInterface
    public final long freeSpace() {
        Object objM49constructorimpl;
        try {
            Result.Companion companion = Result.INSTANCE;
            Bridge bridge = this;
            objM49constructorimpl = Result.m49constructorimpl(Long.valueOf(new StatFs(Environment.getExternalStorageDirectory().getAbsolutePath()).getAvailableBytes()));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m55isFailureimpl(objM49constructorimpl)) {
            objM49constructorimpl = 0L;
        }
        return ((Number) objM49constructorimpl).longValue();
    }

    @JavascriptInterface
    public final void installReady() {
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda6
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.installReady$lambda$12(this.f$0);
            }
        });
    }

    @JavascriptInterface
    public final void installUpdate(String url, String version) throws JSONException {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(version, "version");
        Updater.INSTANCE.attach(this.sink);
        Updater.INSTANCE.start(this.act, url, version);
    }

    @JavascriptInterface
    public final boolean isSilent() {
        try {
            Object systemService = this.act.getSystemService("audio");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.media.AudioManager");
            return ((AudioManager) systemService).getRingerMode() != 2;
        } catch (Exception unused) {
            return false;
        }
    }

    @JavascriptInterface
    public final String jobs() {
        String string = Engine.INSTANCE.jobsJson().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final String listFiles() {
        String string = Engine.INSTANCE.listSaved(this.act).toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final void login(String service) {
        Intrinsics.checkNotNullParameter(service, "service");
        this.act.startLogin(service);
    }

    @JavascriptInterface
    public final void mp3(String uri, String bitrate) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Engine.INSTANCE.extractAudio(this.act, uri, bitrate, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.mp3.1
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
                Bridge.this.push(it);
            }
        });
    }

    @JavascriptInterface
    public final String mp3Ready() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        boolean zMp3Ready = Engine.INSTANCE.mp3Ready(this.act);
        jSONObject.put("ok", zMp3Ready);
        jSONObject.put("why", zMp3Ready ? "" : Engine.INSTANCE.mp3Why(this.act));
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final String nameTemplate() {
        return Settings.INSTANCE.nameTemplate(this.act);
    }

    @JavascriptInterface
    public final String network() {
        return Net.INSTANCE.kind(this.act);
    }

    @JavascriptInterface
    public final void openFile(final String uri) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda10
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.openFile$lambda$22(this.f$0, uri);
            }
        });
    }

    @JavascriptInterface
    public final void openFolder() {
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.openFolder$lambda$30(this.f$0);
            }
        });
    }

    @JavascriptInterface
    public final boolean openReleasePage() {
        return Updater.INSTANCE.openReleasePage(this.act);
    }

    @JavascriptInterface
    public final void openUrl(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        final String string = StringsKt.trim((CharSequence) url).toString();
        if (StringsKt.startsWith$default(string, "https://", false, 2, (Object) null) || StringsKt.startsWith$default(string, "http://", false, 2, (Object) null)) {
            this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    Bridge.openUrl$lambda$3(this.f$0, string);
                }
            });
        }
    }

    @JavascriptInterface
    public final String paste() {
        try {
            Object systemService = this.act.getSystemService("clipboard");
            Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.content.ClipboardManager");
            ClipData primaryClip = ((ClipboardManager) systemService).getPrimaryClip();
            return (primaryClip == null || primaryClip.getItemCount() <= 0) ? "" : primaryClip.getItemAt(0).coerceToText(this.act).toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    @JavascriptInterface
    public final void playFile(final String uri, final String name) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(name, "name");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.playFile$lambda$25(this.f$0, uri, name);
            }
        });
    }

    @JavascriptInterface
    public final String playlistRange() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("start", Settings.INSTANCE.playlistStart(this.act));
        jSONObject.put("end", Settings.INSTANCE.playlistEnd(this.act));
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final void queue(String urlsJson, String mode, String quality, String audioFormat, String bitrate, boolean playlist, boolean verbose, String picksJson) {
        Object objM49constructorimpl;
        Intrinsics.checkNotNullParameter(urlsJson, "urlsJson");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(audioFormat, "audioFormat");
        Intrinsics.checkNotNullParameter(bitrate, "bitrate");
        Intrinsics.checkNotNullParameter(picksJson, "picksJson");
        try {
            Result.Companion companion = Result.INSTANCE;
            Bridge bridge = this;
            objM49constructorimpl = Result.m49constructorimpl(new JSONArray(urlsJson));
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Result.m55isFailureimpl(objM49constructorimpl)) {
            objM49constructorimpl = null;
        }
        JSONArray jSONArray = (JSONArray) objM49constructorimpl;
        if (jSONArray == null) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        int length = jSONArray.length();
        for (int i = 0; i < length; i++) {
            String strOptString = jSONArray.optString(i);
            Intrinsics.checkNotNull(strOptString);
            if (!StringsKt.isBlank(strOptString)) {
                arrayList.add(strOptString);
            }
        }
        if (arrayList.isEmpty()) {
            return;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        try {
            Result.Companion companion3 = Result.INSTANCE;
            Bridge bridge2 = this;
            JSONObject jSONObject = new JSONObject(picksJson);
            Iterator<String> itKeys = jSONObject.keys();
            Intrinsics.checkNotNullExpressionValue(itKeys, "keys(...)");
            while (itKeys.hasNext()) {
                String next = itKeys.next();
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject(next);
                if (jSONObjectOptJSONObject != null) {
                    Intrinsics.checkNotNull(jSONObjectOptJSONObject);
                    LinkedHashMap linkedHashMap2 = linkedHashMap;
                    Intrinsics.checkNotNull(next);
                    String strOptString2 = jSONObjectOptJSONObject.optString("quality", quality);
                    Intrinsics.checkNotNullExpressionValue(strOptString2, "optString(...)");
                    JSONObject jSONObject2 = jSONObject;
                    Iterator<String> it = itKeys;
                    String strOptString3 = jSONObjectOptJSONObject.optString("formatId", "");
                    if (strOptString3.length() == 0) {
                        strOptString3 = null;
                    }
                    String strOptString4 = jSONObjectOptJSONObject.optString("mode", mode);
                    Intrinsics.checkNotNullExpressionValue(strOptString4, "optString(...)");
                    linkedHashMap2.put(next, new Engine.QueuePick(strOptString2, strOptString3, strOptString4));
                    itKeys = it;
                    jSONObject = jSONObject2;
                }
            }
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th2) {
            Result.Companion companion4 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th2));
        }
        DownloadService.INSTANCE.start(this.act);
        Engine.INSTANCE.downloadQueue(this.act, arrayList, mode, quality, audioFormat, bitrate, playlist, verbose, this.sink, linkedHashMap);
    }

    @JavascriptInterface
    public final void refreshSites() {
        Engine.INSTANCE.listSites(this.act, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.refreshSites.1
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
                Bridge.this.push(it);
            }
        });
    }

    @JavascriptInterface
    public final boolean renameFile(String uri, String path, String name) {
        Object objM49constructorimpl;
        boolean zRenameTo;
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(path, "path");
        Intrinsics.checkNotNullParameter(name, "name");
        String strTake = StringsKt.take(StringsKt.replace$default(StringsKt.trim((CharSequence) name).toString(), "/", "_", false, 4, (Object) null), 120);
        boolean z = false;
        if (strTake.length() == 0) {
            return false;
        }
        try {
            if (Build.VERSION.SDK_INT >= 29 && StringsKt.startsWith$default(uri, "content://", false, 2, (Object) null)) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("_display_name", strTake);
                if (this.act.getContentResolver().update(Uri.parse(uri), contentValues, null, null) > 0) {
                    zRenameTo = true;
                    z = zRenameTo;
                }
            } else if (path.length() > 0) {
                File file = new File(path);
                zRenameTo = file.renameTo(new File(file.getParentFile(), strTake));
                z = zRenameTo;
            }
        } catch (Exception unused) {
        }
        if (z) {
            try {
                Result.Companion companion = Result.INSTANCE;
                Bridge bridge = this;
                objM49constructorimpl = Result.m49constructorimpl(History.INSTANCE.sourceOf(this.act, name));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.INSTANCE;
                objM49constructorimpl = Result.m49constructorimpl(ResultKt.createFailure(th));
            }
            if (Result.m55isFailureimpl(objM49constructorimpl)) {
                objM49constructorimpl = "";
            }
            String str = (String) objM49constructorimpl;
            if (str.length() > 0) {
                try {
                    Result.Companion companion3 = Result.INSTANCE;
                    Bridge bridge2 = this;
                    History.INSTANCE.remember(this.act, strTake, str);
                    Result.m49constructorimpl(Unit.INSTANCE);
                } catch (Throwable th2) {
                    Result.Companion companion4 = Result.INSTANCE;
                    Result.m49constructorimpl(ResultKt.createFailure(th2));
                }
            }
        }
        return z;
    }

    @JavascriptInterface
    public final void setNameTemplate(String tpl) {
        Intrinsics.checkNotNullParameter(tpl, "tpl");
        Settings.INSTANCE.setNameTemplate(this.act, StringsKt.take(tpl, 160));
    }

    @JavascriptInterface
    public final void setPlaylistRange(int start, int end) {
        Settings.INSTANCE.setPlaylistRange(this.act, RangesKt.coerceAtLeast(start, 0), RangesKt.coerceAtLeast(end, 0));
    }

    @JavascriptInterface
    public final void setQueuePick(String url, String quality, String formatId, String mode) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(quality, "quality");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        Intrinsics.checkNotNullParameter(mode, "mode");
        Engine.INSTANCE.setQueuePick(url, quality, formatId, mode);
    }

    @JavascriptInterface
    public final void setSharePanel(boolean on) {
        Settings.INSTANCE.setSharePanel(this.act, on);
    }

    @JavascriptInterface
    public final void setSponsorBlock(boolean on) {
        Settings.INSTANCE.setSponsorBlock(this.act, on);
    }

    @JavascriptInterface
    public final void setSubsLang(String code) {
        Intrinsics.checkNotNullParameter(code, "code");
        Settings.INSTANCE.setSubsLang(this.act, code);
    }

    @JavascriptInterface
    public final void setTrimRange(int start, int end) {
        Settings.INSTANCE.setTrim(this.act, RangesKt.coerceAtLeast(start, 0), RangesKt.coerceAtLeast(end, 0));
    }

    @JavascriptInterface
    public final void setWifiOnly(boolean on) {
        Settings.INSTANCE.setWifiOnly(this.act, on);
    }

    @JavascriptInterface
    public final void shareFile(final String uri, final String name) {
        Intrinsics.checkNotNullParameter(uri, "uri");
        Intrinsics.checkNotNullParameter(name, "name");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.shareFile$lambda$27(this.f$0, uri, name);
            }
        });
    }

    @JavascriptInterface
    public final void shareFiles(final String urisJson, final String name) {
        Intrinsics.checkNotNullParameter(urisJson, "urisJson");
        Intrinsics.checkNotNullParameter(name, "name");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.shareFiles$lambda$29(urisJson, this, name);
            }
        });
    }

    @JavascriptInterface
    public final boolean sharePanel() {
        return Settings.INSTANCE.sharePanel(this.act);
    }

    @JavascriptInterface
    public final void skipUpdate(String version) {
        Intrinsics.checkNotNullParameter(version, "version");
        Settings.INSTANCE.setSkippedUpdate(this.act, version);
    }

    @JavascriptInterface
    public final String skippedUpdate() {
        return Settings.INSTANCE.skippedUpdate(this.act);
    }

    @JavascriptInterface
    public final String sourceOf(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        return History.INSTANCE.sourceOf(this.act, name);
    }

    @JavascriptInterface
    public final boolean sponsorBlock() {
        return Settings.INSTANCE.sponsorBlock(this.act);
    }

    @JavascriptInterface
    public final String status() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("ready", Engine.INSTANCE.getReady());
        String error = Engine.INSTANCE.getError();
        if (error == null) {
            error = "";
        }
        jSONObject.put("error", error);
        jSONObject.put("version", Engine.INSTANCE.getVersion());
        jSONObject.put("engineChecked", this.act.getSharedPreferences("akgrab", 0).getLong("lastEngineUpdate", 0L));
        jSONObject.put("busy", Engine.INSTANCE.getBusy());
        jSONObject.put("updating", Engine.INSTANCE.getUpdating());
        jSONObject.put("appVersion", BuildConfig.VERSION_NAME);
        jSONObject.put("appCode", BuildConfig.VERSION_CODE);
        jSONObject.put("devName", DEV_NAME);
        jSONObject.put("devUrl", DEV_URL);
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final void stream(String url, String formatId) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intrinsics.checkNotNullParameter(formatId, "formatId");
        Engine.INSTANCE.streamUrl(this.act, url, formatId, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.stream.1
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
                Bridge.this.push(it);
            }
        });
    }

    @JavascriptInterface
    public final String subsLang() {
        return Settings.INSTANCE.subsLang(this.act);
    }

    @JavascriptInterface
    public final void toast(final String msg) {
        Intrinsics.checkNotNullParameter(msg, "msg");
        this.act.runOnUiThread(new Runnable() { // from class: com.ak.grab.Bridge$$ExternalSyntheticLambda8
            @Override // java.lang.Runnable
            public final void run() {
                Bridge.toast$lambda$32(this.f$0, msg);
            }
        });
    }

    @JavascriptInterface
    public final String trimOf(String name) {
        Intrinsics.checkNotNullParameter(name, "name");
        return History.INSTANCE.trimOf(this.act, name);
    }

    @JavascriptInterface
    public final String trimRange() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("start", Settings.INSTANCE.trimStart(this.act));
        jSONObject.put("end", Settings.INSTANCE.trimEnd(this.act));
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final void updateEngine() {
        Engine.INSTANCE.update(this.act, new Function1<JSONObject, Unit>() { // from class: com.ak.grab.Bridge.updateEngine.1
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
                Bridge.this.push(it);
            }
        });
    }

    @JavascriptInterface
    public final String updateState() {
        String string = Updater.INSTANCE.snapshot().toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    @JavascriptInterface
    public final boolean wifiOnly() {
        return Settings.INSTANCE.wifiOnly(this.act);
    }
}
