package com.ak.grab;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import androidx.core.app.NotificationCompat;
import java.util.ArrayList;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.MatchResult;
import kotlin.text.Regex;
import kotlin.text.RegexOption;
import kotlin.text.StringsKt;
import kotlinx.coroutines.DebugKt;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: compiled from: MainActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u000b\u0018\u0000 #2\u00020\u0001:\u0001#B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\u000b\u001a\u0004\u0018\u00010\u00072\b\u0010\f\u001a\u0004\u0018\u00010\u0007H\u0002J\u0012\u0010\r\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J\"\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\b\u0010\u0015\u001a\u0004\u0018\u00010\u0010H\u0014J\b\u0010\u0016\u001a\u00020\u000eH\u0016J\u0012\u0010\u0017\u001a\u00020\u000e2\b\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0014J\b\u0010\u001a\u001a\u00020\u000eH\u0014J\u0012\u0010\u001b\u001a\u00020\u000e2\b\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0014J\u0010\u0010\u001c\u001a\u00020\u000e2\u0006\u0010\u001d\u001a\u00020\u0007H\u0002J\u0018\u0010\u001e\u001a\u00020\u000e2\u0006\u0010\u001f\u001a\u00020\u00072\u0006\u0010 \u001a\u00020\u0004H\u0002J\u000e\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.¢\u0006\u0002\n\u0000¨\u0006$"}, d2 = {"Lcom/ak/grab/MainActivity;", "Landroid/app/Activity;", "()V", "pageReady", "", "pendingAuto", "pendingFile", "", "pendingLink", "web", "Landroid/webkit/WebView;", "firstUrl", "raw", "handleIntent", "", "intent", "Landroid/content/Intent;", "onActivityResult", "requestCode", "", "resultCode", "data", "onBackPressed", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "onNewIntent", "pushLibrary", "name", "pushLink", "link", DebugKt.DEBUG_PROPERTY_VALUE_AUTO, "startLogin", NotificationCompat.CATEGORY_SERVICE, "Companion", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class MainActivity extends Activity {
    public static final String EXTRA_FILE = "openLibraryFile";
    private boolean pageReady;
    private boolean pendingAuto;
    private String pendingFile;
    private String pendingLink;
    private WebView web;

    private final String firstUrl(String raw) {
        MatchResult matchResultFind$default;
        String str = raw;
        if (str == null || StringsKt.isBlank(str) || (matchResultFind$default = Regex.find$default(new Regex("https?://[^\\s\"']+", RegexOption.IGNORE_CASE), str, 0, 2, null)) == null) {
            return null;
        }
        return StringsKt.trim((CharSequence) matchResultFind$default.getValue()).toString();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0073 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:33:0x0074  */
    private final void handleIntent(Intent intent) {
        String strFirstUrl;
        String type;
        if (intent == null) {
            return;
        }
        String stringExtra = intent.getStringExtra(EXTRA_FILE);
        String str = stringExtra;
        if (str != null && !StringsKt.isBlank(str)) {
            this.pendingFile = stringExtra;
            if (this.pageReady) {
                pushLibrary(stringExtra);
            }
            intent.removeExtra(EXTRA_FILE);
            return;
        }
        String action = intent.getAction();
        boolean z = false;
        String dataString = null;
        if (Intrinsics.areEqual(action, "android.intent.action.SEND") && (type = intent.getType()) != null && StringsKt.startsWith$default(type, "text/", false, 2, (Object) null)) {
            dataString = intent.getStringExtra("android.intent.extra.TEXT");
        } else {
            if (!Intrinsics.areEqual(action, "android.intent.action.VIEW")) {
                if (Intrinsics.areEqual(action, "android.intent.action.SEND_MULTIPLE")) {
                    ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra("android.intent.extra.TEXT");
                    if (stringArrayListExtra != null) {
                        dataString = (String) CollectionsKt.firstOrNull((List) stringArrayListExtra);
                    }
                }
                strFirstUrl = firstUrl(dataString);
                if (strFirstUrl == null) {
                    return;
                }
                this.pendingLink = strFirstUrl;
                this.pendingAuto = z;
                pushLink(strFirstUrl, z);
            }
            dataString = intent.getDataString();
        }
        z = true;
        strFirstUrl = firstUrl(dataString);
        if (strFirstUrl == null) {
            return;
        }
        this.pendingLink = strFirstUrl;
        this.pendingAuto = z;
        pushLink(strFirstUrl, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onActivityResult$lambda$4(MainActivity this$0, boolean z, int i) throws JSONException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        WebView webView = this$0.web;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView = null;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("kind", "login");
        jSONObject.put("ok", z);
        jSONObject.put(NotificationCompat.CATEGORY_MESSAGE, z ? i + " cookies saved" : "Sign-in cancelled");
        webView.evaluateJavascript("window.AKUI && AKUI.event(" + JSONObject.quote(jSONObject.toString()) + ");", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void pushLibrary(final String name) {
        if (!this.pageReady) {
            this.pendingFile = name;
        } else {
            this.pendingFile = null;
            runOnUiThread(new Runnable() { // from class: com.ak.grab.MainActivity$$ExternalSyntheticLambda1
                @Override // java.lang.Runnable
                public final void run() {
                    MainActivity.pushLibrary$lambda$5(this.f$0, name);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pushLibrary$lambda$5(MainActivity this$0, String name) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(name, "$name");
        WebView webView = this$0.web;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView = null;
        }
        webView.evaluateJavascript("window.AKUI && AKUI.openLibrary(" + JSONObject.quote(name) + ");", null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void pushLink(final String link, final boolean auto) {
        runOnUiThread(new Runnable() { // from class: com.ak.grab.MainActivity$$ExternalSyntheticLambda0
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.pushLink$lambda$6(this.f$0, link, auto);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void pushLink$lambda$6(MainActivity this$0, String link, boolean z) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Intrinsics.checkNotNullParameter(link, "$link");
        WebView webView = this$0.web;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView = null;
        }
        webView.evaluateJavascript("window.AKUI && AKUI.incoming(" + JSONObject.quote(link) + ", " + z + ");", null);
        this$0.pendingLink = null;
        this$0.pendingAuto = false;
    }

    @Override // android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == 7) {
            final int intExtra = data != null ? data.getIntExtra("cookies", 0) : 0;
            final boolean z = resultCode == -1;
            runOnUiThread(new Runnable() { // from class: com.ak.grab.MainActivity$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() throws JSONException {
                    MainActivity.onActivityResult$lambda$4(this.f$0, z, intExtra);
                }
            });
        }
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        WebView webView = this.web;
        if (webView != null) {
            WebView webView2 = null;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("web");
                webView = null;
            }
            if (webView.canGoBack()) {
                WebView webView3 = this.web;
                if (webView3 == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("web");
                } else {
                    webView2 = webView3;
                }
                webView2.goBack();
                return;
            }
        }
        super.onBackPressed();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) throws JSONException {
        super.onCreate(savedInstanceState);
        MainActivity mainActivity = this;
        WebView webView = new WebView(mainActivity);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        webView.getSettings().setAllowFileAccess(true);
        webView.getSettings().setAllowContentAccess(true);
        webView.getSettings().setCacheMode(-1);
        webView.getSettings().setMediaPlaybackRequiresUserGesture(false);
        webView.getSettings().setTextZoom(100);
        webView.setBackgroundColor(-16052713);
        webView.setOverScrollMode(2);
        webView.setVerticalScrollBarEnabled(false);
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(new WebViewClient() { // from class: com.ak.grab.MainActivity$onCreate$1$1
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                this.this$0.pageReady = true;
                String str = this.this$0.pendingLink;
                String str2 = this.this$0.pendingFile;
                if (str != null) {
                    MainActivity mainActivity2 = this.this$0;
                    mainActivity2.pushLink(str, mainActivity2.pendingAuto);
                } else if (str2 != null) {
                    this.this$0.pushLibrary(str2);
                }
            }
        });
        webView.addJavascriptInterface(new Bridge(this, webView), "AK");
        this.web = webView;
        FrameLayout frameLayout = new FrameLayout(mainActivity);
        frameLayout.setBackgroundColor(-16052713);
        WebView webView2 = this.web;
        WebView webView3 = null;
        if (webView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView2 = null;
        }
        frameLayout.addView(webView2, new FrameLayout.LayoutParams(-1, -1));
        setContentView(frameLayout);
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 43);
        }
        if (Build.VERSION.SDK_INT < 29 && checkSelfPermission("android.permission.WRITE_EXTERNAL_STORAGE") != 0) {
            requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 42);
        }
        handleIntent(getIntent());
        WebView webView4 = this.web;
        if (webView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
        } else {
            webView3 = webView4;
        }
        webView3.loadUrl("file:///android_asset/www/index.html");
        if (this.pendingLink == null) {
            Engine.INSTANCE.resumeIfPending(mainActivity);
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        WebView webView = null;
        Engine.INSTANCE.setSink(null);
        Updater.INSTANCE.detach();
        try {
            Result.Companion companion = Result.INSTANCE;
            MainActivity mainActivity = this;
            WebView webView2 = this.web;
            if (webView2 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("web");
            } else {
                webView = webView2;
            }
            webView.destroy();
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        super.onDestroy();
    }

    @Override // android.app.Activity
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        if (intent != null) {
            handleIntent(intent);
        }
    }

    public final void startLogin(String service) {
        String str;
        Intrinsics.checkNotNullParameter(service, "service");
        String str2 = "https://www.instagram.com/accounts/login/";
        if (Intrinsics.areEqual(service, "instagram")) {
            str = "Instagram sign-in";
        } else if (Intrinsics.areEqual(service, "youtube")) {
            str2 = "https://accounts.google.com/ServiceLogin?service=youtube";
            str = "YouTube sign-in";
        } else {
            str = "Sign in";
        }
        Intent intentPutExtra = new Intent(this, (Class<?>) LoginActivity.class).putExtra("url", str2).putExtra("label", str);
        Intrinsics.checkNotNullExpressionValue(intentPutExtra, "putExtra(...)");
        startActivityForResult(intentPutExtra, 7);
    }
}
