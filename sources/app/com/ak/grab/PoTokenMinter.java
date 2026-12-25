package com.ak.grab;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Base64;
import android.util.Log;
import android.webkit.JavascriptInterface;
import android.webkit.WebView;
import androidx.core.app.NotificationCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.Reader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicLong;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.UByte;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.StringsKt;
import org.apache.commons.io.FilenameUtils;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: PoTokenMinter.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0002\b\u001a\u0018\u0000 =2\u00020\u0001:\u0001=B\u000f\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u000e\u0010\u001b\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\u0006J\u0010\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\bH\u0002J\u0010\u0010 \u001a\u00020\b2\u0006\u0010!\u001a\u00020\bH\u0002J\u0010\u0010\"\u001a\u00020\b2\u0006\u0010\u001f\u001a\u00020\bH\u0002J\b\u0010#\u001a\u00020$H\u0007J\u0010\u0010%\u001a\u00020$2\u0006\u0010&\u001a\u00020\bH\u0002J\b\u0010'\u001a\u00020$H\u0002J\u0006\u0010(\u001a\u00020\u0014J\u0010\u0010)\u001a\u0004\u0018\u00010\b2\u0006\u0010*\u001a\u00020\bJ\u0010\u0010+\u001a\u00020$2\u0006\u0010,\u001a\u00020\bH\u0007J\u0018\u0010-\u001a\u00020$2\u0006\u0010.\u001a\u00020\b2\u0006\u0010/\u001a\u00020\bH\u0007J\u0018\u00100\u001a\u00020$2\u0006\u0010.\u001a\u00020\b2\u0006\u0010,\u001a\u00020\bH\u0007J\u0010\u00101\u001a\u00020$2\u0006\u00102\u001a\u00020\bH\u0007J\u0010\u00103\u001a\u00020\b2\u0006\u00104\u001a\u00020\bH\u0002J\u0018\u00105\u001a\u00020\b2\u0006\u00106\u001a\u00020\b2\u0006\u00107\u001a\u00020\bH\u0002J\b\u00108\u001a\u00020$H\u0002J\u0010\u00109\u001a\u00020\b2\u0006\u0010:\u001a\u00020\bH\u0002J\u0010\u0010;\u001a\u00020\b2\u0006\u0010/\u001a\u00020\bH\u0002J\b\u0010<\u001a\u0004\u0018\u00010\bR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\"\u0010\t\u001a\u0004\u0018\u00010\b2\b\u0010\u0007\u001a\u0004\u0018\u00010\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\b0\u0011X\u0082\u0004¢\u0006\u0002\n\u0000R\"\u0010\u0017\u001a\u0004\u0018\u00010\b2\b\u0010\u0007\u001a\u0004\u0018\u00010\b@BX\u0086\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u000bR\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006>"}, d2 = {"Lcom/ak/grab/PoTokenMinter;", "", "app", "Landroid/content/Context;", "(Landroid/content/Context;)V", "expiryMs", "", "<set-?>", "", "lastError", "getLastError", "()Ljava/lang/String;", "main", "Landroid/os/Handler;", "nextId", "Ljava/util/concurrent/atomic/AtomicLong;", "pending", "Ljava/util/concurrent/ConcurrentHashMap;", "Ljava/util/concurrent/CountDownLatch;", "ready", "", "readyLatch", "results", "visitorData", "getVisitorData", "web", "Landroid/webkit/WebView;", "awaitReady", "timeoutSeconds", "b64ToBytes", "", "s", "base64ToU8", "b64", "descramble", "downloadAndRunBotguard", "", "fail", NotificationCompat.CATEGORY_MESSAGE, "fetchVisitorData", "isReady", "mint", "identifier", "onJsError", "error", "onMint", "requestId", "csv", "onMintError", "onRunBotguardResult", "botguardResponse", "parseChallenge", "raw", "post", "url", "body", "start", "stringToU8", "value", "u8ToBase64", "visitor", "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class PoTokenMinter {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String GOOGLE_API_KEY = "AIzaSyDyT5W0Jh49F30Pqqtyfdf7pDLFKLJoAnw";
    private static final String JS_NAME = "PoTokenWebView";
    private static final String REQUEST_KEY = "O43z0dpjhgX20SCx4KAo";
    private static final String TAG = "AKPoToken";
    private static final String UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.3";
    private static volatile PoTokenMinter instance;
    private final Context app;
    private volatile long expiryMs;
    private volatile String lastError;
    private final Handler main;
    private final AtomicLong nextId;
    private final ConcurrentHashMap<Long, CountDownLatch> pending;
    private volatile boolean ready;
    private final CountDownLatch readyLatch;
    private final ConcurrentHashMap<Long, String> results;
    private volatile String visitorData;
    private volatile WebView web;

    /* JADX INFO: compiled from: PoTokenMinter.kt */
    @Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u000e\u0010\u000b\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u000e"}, d2 = {"Lcom/ak/grab/PoTokenMinter$Companion;", "", "()V", "GOOGLE_API_KEY", "", "JS_NAME", "REQUEST_KEY", "TAG", "UA", "instance", "Lcom/ak/grab/PoTokenMinter;", "get", "ctx", "Landroid/content/Context;", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        public final synchronized PoTokenMinter get(Context ctx) {
            PoTokenMinter poTokenMinter;
            Intrinsics.checkNotNullParameter(ctx, "ctx");
            poTokenMinter = PoTokenMinter.instance;
            if (poTokenMinter == null) {
                Context applicationContext = ctx.getApplicationContext();
                Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
                poTokenMinter = new PoTokenMinter(applicationContext, null);
                PoTokenMinter.instance = poTokenMinter;
                poTokenMinter.start();
            }
            return poTokenMinter;
        }
    }

    private PoTokenMinter(Context context) {
        this.app = context;
        this.main = new Handler(Looper.getMainLooper());
        this.readyLatch = new CountDownLatch(1);
        this.pending = new ConcurrentHashMap<>();
        this.results = new ConcurrentHashMap<>();
        this.nextId = new AtomicLong();
    }

    public /* synthetic */ PoTokenMinter(Context context, DefaultConstructorMarker defaultConstructorMarker) {
        this(context);
    }

    private final byte[] b64ToBytes(String s) {
        byte[] bArrDecode = Base64.decode(StringsKt.replace$default(StringsKt.replace$default(StringsKt.replace$default(s, '-', '+', false, 4, (Object) null), '_', '/', false, 4, (Object) null), FilenameUtils.EXTENSION_SEPARATOR, '=', false, 4, (Object) null), 0);
        Intrinsics.checkNotNullExpressionValue(bArrDecode, "decode(...)");
        return bArrDecode;
    }

    private final String base64ToU8(String b64) {
        byte[] bArrB64ToBytes = b64ToBytes(b64);
        StringBuilder sb = new StringBuilder("new Uint8Array([");
        int length = bArrB64ToBytes.length;
        for (int i = 0; i < length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            sb.append(bArrB64ToBytes[i] & UByte.MAX_VALUE);
        }
        String string = sb.append("])").toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private final String descramble(String s) {
        byte[] bArrB64ToBytes = b64ToBytes(s);
        byte[] bArr = new byte[bArrB64ToBytes.length];
        int length = bArrB64ToBytes.length;
        for (int i = 0; i < length; i++) {
            bArr[i] = (byte) ((bArrB64ToBytes[i] + 97) & 255);
        }
        return new String(bArr, Charsets.UTF_8);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void downloadAndRunBotguard$lambda$4(final PoTokenMinter this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            String string = new JSONArray().put(REQUEST_KEY).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            final String strTrimIndent = StringsKt.trimIndent("\n                    try {\n                        data = " + this$0.parseChallenge(this$0.post("https://www.youtube.com/api/jnn/v1/Create", string)) + ";\n                        runBotGuard(data).then(function (r) {\n                            window.webPoSignalOutput = r.webPoSignalOutput;\n                            PoTokenWebView.onRunBotguardResult(r.botguardResponse);\n                        }, function (e) {\n                            PoTokenWebView.onJsError('' + e + '\\n' + (e && e.stack));\n                        });\n                    } catch (e) {\n                        PoTokenWebView.onJsError('' + e + '\\n' + (e && e.stack));\n                    }\n                ");
            this$0.main.post(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda5
                @Override // java.lang.Runnable
                public final void run() {
                    PoTokenMinter.downloadAndRunBotguard$lambda$4$lambda$3(this.f$0, strTrimIndent);
                }
            });
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null) {
                message = th.toString();
            }
            this$0.fail("create: " + message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void downloadAndRunBotguard$lambda$4$lambda$3(PoTokenMinter this$0, String js) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(js, "$js");
        WebView webView = this$0.web;
        if (webView != null) {
            webView.evaluateJavascript(js, null);
        }
    }

    private final void fail(String msg) {
        this.lastError = msg;
        Log.e(TAG, msg);
        this.readyLatch.countDown();
    }

    private final void fetchVisitorData() {
        try {
            URLConnection uRLConnectionOpenConnection = new URL("https://www.youtube.com/").openConnection();
            Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
            HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("User-Agent", UA);
            httpURLConnection.setRequestProperty("Accept-Language", "en-US,en;q=0.9");
            InputStream inputStream = httpURLConnection.getInputStream();
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                httpURLConnection.disconnect();
                MatchResult matchResultFind$default = Regex.find$default(new Regex("\"VISITOR_DATA\":\"([^\"]+)\""), text, 0, 2, null);
                if (matchResultFind$default == null) {
                    Log.w(TAG, "visitor data not found in homepage");
                    return;
                }
                this.visitorData = matchResultFind$default.getGroupValues().get(1);
                String str = this.visitorData;
                Intrinsics.checkNotNull(str);
                Log.i(TAG, "visitor data: " + StringsKt.take(str, 24) + "...");
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            Log.e(TAG, "visitor data failed", th3);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void mint$lambda$7(PoTokenMinter this$0, String u8, long j) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(u8, "$u8");
        WebView webView = this$0.web;
        if (webView != null) {
            webView.evaluateJavascript(StringsKt.trimIndent("\n                try {\n                    var out = obtainPoToken(window.webPoSignalOutput, window.integrityToken, " + u8 + ");\n                    PoTokenWebView.onMint('" + j + "', Array.prototype.join.call(out, ','));\n                } catch (e) {\n                    PoTokenWebView.onMintError('" + j + "', '' + e);\n                }\n                "), null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onRunBotguardResult$lambda$6(String botguardResponse, final PoTokenMinter this$0) {
        Intrinsics.checkNotNullParameter(botguardResponse, "$botguardResponse");
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            String string = new JSONArray().put(REQUEST_KEY).put(botguardResponse).toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            JSONArray jSONArray = new JSONArray(this$0.post("https://www.youtube.com/api/jnn/v1/GenerateIT", string));
            String string2 = jSONArray.getString(0);
            final long jOptLong = jSONArray.optLong(1, 3600L);
            this$0.expiryMs = System.currentTimeMillis() + ((jOptLong - 600) * 1000);
            Intrinsics.checkNotNull(string2);
            final String strBase64ToU8 = this$0.base64ToU8(string2);
            this$0.main.post(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda6
                @Override // java.lang.Runnable
                public final void run() {
                    PoTokenMinter.onRunBotguardResult$lambda$6$lambda$5(this.f$0, strBase64ToU8, jOptLong);
                }
            });
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null) {
                message = th.toString();
            }
            this$0.fail("integrity: " + message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onRunBotguardResult$lambda$6$lambda$5(PoTokenMinter this$0, String u8, long j) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(u8, "$u8");
        WebView webView = this$0.web;
        if (webView != null) {
            webView.evaluateJavascript("window.integrityToken = " + u8 + ";", null);
        }
        this$0.ready = true;
        this$0.readyLatch.countDown();
        Log.i(TAG, "integrity token ready, ttl=" + j + "s");
    }

    private final String parseChallenge(String raw) throws JSONException {
        JSONArray jSONArrayOptJSONArray;
        Object objOpt;
        JSONArray jSONArray = new JSONArray(raw);
        if (jSONArray.length() <= 1 || !(jSONArray.opt(1) instanceof String)) {
            jSONArrayOptJSONArray = jSONArray.optJSONArray(0);
            if (jSONArrayOptJSONArray == null) {
                throw new IllegalStateException("botguard challenge changed: no challenge array in the answer");
            }
        } else {
            String strOptString = jSONArray.optString(1, "");
            Intrinsics.checkNotNullExpressionValue(strOptString, "optString(...)");
            jSONArrayOptJSONArray = new JSONArray(descramble(strOptString));
        }
        JSONArray jSONArrayOptJSONArray2 = jSONArrayOptJSONArray.optJSONArray(1);
        if (jSONArrayOptJSONArray2 == null) {
            objOpt = null;
            break;
        }
        int length = jSONArrayOptJSONArray2.length();
        int i = 0;
        while (true) {
            if (i >= length) {
                objOpt = null;
                break;
            }
            objOpt = jSONArrayOptJSONArray2.opt(i);
            if (objOpt instanceof String) {
                break;
            }
            i++;
        }
        String strOptString2 = jSONArrayOptJSONArray.optString(0, "");
        String strOptString3 = jSONArrayOptJSONArray.optString(3, "");
        String strOptString4 = jSONArrayOptJSONArray.optString(4, "");
        String strOptString5 = jSONArrayOptJSONArray.optString(5, "");
        List listListOf = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("messageId", strOptString2), TuplesKt.to("interpreterHash", strOptString3), TuplesKt.to("program", strOptString4), TuplesKt.to("globalName", strOptString5)});
        ArrayList arrayList = new ArrayList();
        for (Object obj : listListOf) {
            Object second = ((Pair) obj).getSecond();
            Intrinsics.checkNotNullExpressionValue(second, "<get-second>(...)");
            if (((CharSequence) second).length() == 0) {
                arrayList.add(obj);
            }
        }
        ArrayList arrayList2 = arrayList;
        ArrayList arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(arrayList2, 10));
        Iterator it = arrayList2.iterator();
        while (it.hasNext()) {
            arrayList3.add((String) ((Pair) it.next()).getFirst());
        }
        ArrayList arrayList4 = arrayList3;
        if (!arrayList4.isEmpty()) {
            throw new IllegalStateException("botguard challenge changed: missing " + CollectionsKt.joinToString$default(arrayList4, ", ", null, null, 0, null, null, 62, null));
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("messageId", strOptString2);
        JSONObject jSONObject2 = new JSONObject();
        Object obj2 = (String) objOpt;
        if (obj2 == null) {
            obj2 = JSONObject.NULL;
        }
        jSONObject.put("interpreterJavascript", jSONObject2.put("privateDoNotAccessOrElseSafeScriptWrappedValue", obj2));
        jSONObject.put("interpreterHash", strOptString3);
        jSONObject.put("program", strOptString4);
        jSONObject.put("globalName", strOptString5);
        jSONObject.put("clientExperimentsStateBlob", jSONArrayOptJSONArray.length() > 7 ? jSONArrayOptJSONArray.optString(7, "") : "");
        String string = jSONObject.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    /* JADX WARN: Code duplicated, block: B:24:0x00a8  */
    private final String post(String url, String body) throws IOException {
        String text;
        URLConnection uRLConnectionOpenConnection = new URL(url).openConnection();
        Intrinsics.checkNotNull(uRLConnectionOpenConnection, "null cannot be cast to non-null type java.net.HttpURLConnection");
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        httpURLConnection.setRequestMethod("POST");
        httpURLConnection.setConnectTimeout(AccessibilityNodeInfoCompat.EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH);
        httpURLConnection.setReadTimeout(AccessibilityNodeInfoCompat.EXTRA_DATA_TEXT_CHARACTER_LOCATION_ARG_MAX_LENGTH);
        httpURLConnection.setDoOutput(true);
        httpURLConnection.setRequestProperty("User-Agent", UA);
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("Content-Type", "application/json+protobuf");
        httpURLConnection.setRequestProperty("x-goog-api-key", GOOGLE_API_KEY);
        httpURLConnection.setRequestProperty("x-user-agent", "grpc-web-javascript/0.1");
        OutputStream outputStream = httpURLConnection.getOutputStream();
        try {
            byte[] bytes = body.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
            outputStream.write(bytes);
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(outputStream, null);
            int responseCode = httpURLConnection.getResponseCode();
            InputStream errorStream = (200 > responseCode || responseCode >= 300) ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream();
            if (errorStream != null) {
                Reader inputStreamReader = new InputStreamReader(errorStream, Charsets.UTF_8);
                BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
                try {
                    text = TextStreamsKt.readText(bufferedReader);
                    CloseableKt.closeFinally(bufferedReader, null);
                    if (text == null) {
                        text = "";
                    }
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(bufferedReader, th);
                        throw th2;
                    }
                }
            } else {
                text = "";
            }
            httpURLConnection.disconnect();
            if (200 > responseCode || responseCode >= 300) {
                throw new RuntimeException("HTTP " + responseCode + ": " + StringsKt.take(text, 200));
            }
            return text;
        } catch (Throwable th3) {
            try {
                throw th3;
            } catch (Throwable th4) {
                CloseableKt.closeFinally(outputStream, th3);
                throw th4;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void start() {
        this.main.post(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda3
            @Override // java.lang.Runnable
            public final void run() {
                PoTokenMinter.start$lambda$1(this.f$0);
            }
        });
        new Thread(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                PoTokenMinter.start$lambda$2(this.f$0);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void start$lambda$1(PoTokenMinter this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        try {
            WebView webView = new WebView(this$0.app);
            webView.getSettings().setJavaScriptEnabled(true);
            webView.getSettings().setUserAgentString(UA);
            webView.getSettings().setBlockNetworkLoads(true);
            webView.getSettings().setAllowFileAccess(false);
            webView.getSettings().setAllowContentAccess(false);
            webView.addJavascriptInterface(this$0, JS_NAME);
            this$0.web = webView;
            InputStream inputStreamOpen = this$0.app.getAssets().open("po_token.html");
            Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
            Reader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
            BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                String text = TextStreamsKt.readText(bufferedReader);
                CloseableKt.closeFinally(bufferedReader, null);
                webView.loadDataWithBaseURL("https://www.youtube.com", StringsKt.replaceFirst$default(text, "</script>", "\nPoTokenWebView.downloadAndRunBotguard();</script>", false, 4, (Object) null), "text/html", "utf-8", null);
                Log.i(TAG, "webview created, loading botguard page");
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(bufferedReader, th);
                    throw th2;
                }
            }
        } catch (Throwable th3) {
            String message = th3.getMessage();
            if (message == null) {
                message = th3.toString();
            }
            this$0.fail("webview: " + message);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void start$lambda$2(PoTokenMinter this$0) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.fetchVisitorData();
    }

    private final String stringToU8(String value) {
        byte[] bytes = value.getBytes(Charsets.UTF_8);
        Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
        StringBuilder sb = new StringBuilder("new Uint8Array([");
        int length = bytes.length;
        for (int i = 0; i < length; i++) {
            if (i > 0) {
                sb.append(',');
            }
            sb.append(bytes[i] & UByte.MAX_VALUE);
        }
        String string = sb.append("])").toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }

    private final String u8ToBase64(String csv) {
        List listSplit$default = StringsKt.split$default((CharSequence) csv, new char[]{','}, false, 0, 6, (Object) null);
        byte[] bArr = new byte[listSplit$default.size()];
        int size = listSplit$default.size();
        for (int i = 0; i < size; i++) {
            bArr[i] = (byte) (Integer.parseInt(StringsKt.trim((CharSequence) listSplit$default.get(i)).toString()) & 255);
        }
        String strEncodeToString = Base64.encodeToString(bArr, 11);
        Intrinsics.checkNotNullExpressionValue(strEncodeToString, "encodeToString(...)");
        return strEncodeToString;
    }

    public final boolean awaitReady(long timeoutSeconds) throws InterruptedException {
        if (isReady()) {
            return true;
        }
        this.readyLatch.await(timeoutSeconds, TimeUnit.SECONDS);
        return isReady();
    }

    @JavascriptInterface
    public final void downloadAndRunBotguard() {
        new Thread(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                PoTokenMinter.downloadAndRunBotguard$lambda$4(this.f$0);
            }
        }).start();
    }

    public final String getLastError() {
        return this.lastError;
    }

    public final String getVisitorData() {
        return this.visitorData;
    }

    public final boolean isReady() {
        return this.ready && System.currentTimeMillis() < this.expiryMs;
    }

    public final String mint(String identifier) {
        Intrinsics.checkNotNullParameter(identifier, "identifier");
        if (!awaitReady(25L)) {
            return null;
        }
        final long jIncrementAndGet = this.nextId.incrementAndGet();
        CountDownLatch countDownLatch = new CountDownLatch(1);
        this.pending.put(Long.valueOf(jIncrementAndGet), countDownLatch);
        final String strStringToU8 = stringToU8(identifier);
        this.main.post(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                PoTokenMinter.mint$lambda$7(this.f$0, strStringToU8, jIncrementAndGet);
            }
        });
        if (countDownLatch.await(20L, TimeUnit.SECONDS)) {
            return this.results.remove(Long.valueOf(jIncrementAndGet));
        }
        this.pending.remove(Long.valueOf(jIncrementAndGet));
        return null;
    }

    @JavascriptInterface
    public final void onJsError(String error) {
        Intrinsics.checkNotNullParameter(error, "error");
        fail("js: " + StringsKt.take(error, 400));
    }

    @JavascriptInterface
    public final void onMint(String requestId, String csv) {
        Intrinsics.checkNotNullParameter(requestId, "requestId");
        Intrinsics.checkNotNullParameter(csv, "csv");
        try {
            this.results.put(Long.valueOf(Long.parseLong(requestId)), u8ToBase64(csv));
        } catch (Throwable th) {
            Log.e(TAG, "mint parse failed", th);
        }
        CountDownLatch countDownLatchRemove = this.pending.remove(Long.valueOf(Long.parseLong(requestId)));
        if (countDownLatchRemove != null) {
            countDownLatchRemove.countDown();
        }
    }

    @JavascriptInterface
    public final void onMintError(String requestId, String error) {
        Intrinsics.checkNotNullParameter(requestId, "requestId");
        Intrinsics.checkNotNullParameter(error, "error");
        Log.e(TAG, "mint error: " + error);
        this.lastError = StringsKt.take(error, 300);
        CountDownLatch countDownLatchRemove = this.pending.remove(Long.valueOf(Long.parseLong(requestId)));
        if (countDownLatchRemove != null) {
            countDownLatchRemove.countDown();
        }
    }

    @JavascriptInterface
    public final void onRunBotguardResult(final String botguardResponse) {
        Intrinsics.checkNotNullParameter(botguardResponse, "botguardResponse");
        new Thread(new Runnable() { // from class: com.ak.grab.PoTokenMinter$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                PoTokenMinter.onRunBotguardResult$lambda$6(botguardResponse, this);
            }
        }).start();
    }

    public final String visitor() {
        if (this.visitorData == null) {
            fetchVisitorData();
        }
        return this.visitorData;
    }
}
