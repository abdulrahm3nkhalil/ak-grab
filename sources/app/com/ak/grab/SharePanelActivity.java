package com.ak.grab;

import android.app.Activity;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import androidx.webkit.internal.AssetHelper;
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
import org.json.JSONObject;

/* JADX INFO: compiled from: SharePanelActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0005\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0014\u0010\u0007\u001a\u0004\u0018\u00010\u00042\b\u0010\b\u001a\u0004\u0018\u00010\tH\u0002J\u0012\u0010\n\u001a\u00020\u000b2\b\u0010\f\u001a\u0004\u0018\u00010\u0004H\u0002J\u0012\u0010\r\u001a\u00020\u000b2\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0014J\b\u0010\u0010\u001a\u00020\u000bH\u0014J\u0012\u0010\u0011\u001a\u00020\u000b2\b\u0010\b\u001a\u0004\u0018\u00010\tH\u0014J\u000e\u0010\u0012\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\u0004J\u0006\u0010\u0013\u001a\u00020\u0004R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.¢\u0006\u0002\n\u0000¨\u0006\u0014"}, d2 = {"Lcom/ak/grab/SharePanelActivity;", "Landroid/app/Activity;", "()V", "link", "", "web", "Landroid/webkit/WebView;", "firstUrl", "intent", "Landroid/content/Intent;", "forwardToApp", "", "url", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "onNewIntent", "openMain", "pendingLink", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class SharePanelActivity extends Activity {
    private String link;
    private WebView web;

    /* JADX WARN: Code duplicated, block: B:28:0x0055  */
    private final String firstUrl(Intent intent) {
        String dataString;
        MatchResult matchResultFind$default;
        if (intent == null) {
            return null;
        }
        String action = intent.getAction();
        if (action == null) {
            dataString = intent.getDataString();
        } else {
            int iHashCode = action.hashCode();
            if (iHashCode != -1173264947) {
                if (iHashCode != -1173171990) {
                    if (iHashCode == -58484670 && action.equals("android.intent.action.SEND_MULTIPLE")) {
                        ArrayList<String> stringArrayListExtra = intent.getStringArrayListExtra("android.intent.extra.TEXT");
                        dataString = stringArrayListExtra != null ? (String) CollectionsKt.firstOrNull((List) stringArrayListExtra) : null;
                    } else {
                        dataString = intent.getDataString();
                    }
                } else if (action.equals("android.intent.action.VIEW")) {
                    dataString = intent.getDataString();
                } else {
                    dataString = intent.getDataString();
                }
            } else if (action.equals("android.intent.action.SEND")) {
                dataString = intent.getStringExtra("android.intent.extra.TEXT");
            } else {
                dataString = intent.getDataString();
            }
        }
        String str = dataString;
        if (str == null || StringsKt.isBlank(str) || (matchResultFind$default = Regex.find$default(new Regex("https?://[^\\s\"']+", RegexOption.IGNORE_CASE), str, 0, 2, null)) == null) {
            return null;
        }
        return StringsKt.trim((CharSequence) matchResultFind$default.getValue()).toString();
    }

    private final void forwardToApp(String url) {
        if (url != null) {
            Intent intent = new Intent(this, (Class<?>) MainActivity.class);
            intent.setAction("android.intent.action.SEND");
            intent.setType(AssetHelper.DEFAULT_MIME_TYPE);
            intent.putExtra("android.intent.extra.TEXT", url);
            startActivity(intent);
        } else {
            startActivity(new Intent(this, (Class<?>) MainActivity.class));
        }
        finish();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        SharePanelActivity sharePanelActivity = this;
        if (!Settings.INSTANCE.sharePanel(sharePanelActivity)) {
            forwardToApp(firstUrl(getIntent()));
            return;
        }
        try {
            Result.Companion companion = Result.INSTANCE;
            SharePanelActivity sharePanelActivity2 = this;
            setFinishOnTouchOutside(true);
            Result.m49constructorimpl(Unit.INSTANCE);
        } catch (Throwable th) {
            Result.Companion companion2 = Result.INSTANCE;
            Result.m49constructorimpl(ResultKt.createFailure(th));
        }
        if (Build.VERSION.SDK_INT >= 33 && checkSelfPermission("android.permission.POST_NOTIFICATIONS") != 0) {
            try {
                Result.Companion companion3 = Result.INSTANCE;
                SharePanelActivity sharePanelActivity3 = this;
                requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, 43);
                Result.m49constructorimpl(Unit.INSTANCE);
            } catch (Throwable th2) {
                Result.Companion companion4 = Result.INSTANCE;
                Result.m49constructorimpl(ResultKt.createFailure(th2));
            }
        }
        String strFirstUrl = firstUrl(getIntent());
        this.link = strFirstUrl;
        if (strFirstUrl == null) {
            finish();
            return;
        }
        WebView webView = new WebView(sharePanelActivity);
        webView.setBackgroundColor(0);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        webView.getSettings().setAllowFileAccess(true);
        webView.getSettings().setCacheMode(-1);
        webView.getSettings().setTextZoom(100);
        webView.setVerticalScrollBarEnabled(false);
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(new WebViewClient() { // from class: com.ak.grab.SharePanelActivity$onCreate$3$1
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String url) {
                super.onPageFinished(view, url);
                String str = this.this$0.link;
                if (str == null || view == null) {
                    return;
                }
                view.evaluateJavascript("window.PanelUI && !PanelUI.started && PanelUI.start(" + JSONObject.quote(str) + ");", null);
            }
        });
        webView.addJavascriptInterface(new PanelBridge(this, webView), "AKPanel");
        this.web = webView;
        setContentView(webView);
        WebView webView2 = this.web;
        if (webView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView2 = null;
        }
        webView2.loadUrl("file:///android_asset/www/panel.html");
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            Result.Companion companion = Result.INSTANCE;
            SharePanelActivity sharePanelActivity = this;
            WebView webView = this.web;
            if (webView == null) {
                Intrinsics.throwUninitializedPropertyAccessException("web");
                webView = null;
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
        String strFirstUrl = firstUrl(intent);
        if (strFirstUrl == null) {
            return;
        }
        this.link = strFirstUrl;
        WebView webView = this.web;
        if (webView == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView = null;
        }
        webView.evaluateJavascript("window.PanelUI && PanelUI.start(" + JSONObject.quote(strFirstUrl) + ");", null);
    }

    public final void openMain(String url) {
        Intrinsics.checkNotNullParameter(url, "url");
        Intent intent = new Intent(this, (Class<?>) MainActivity.class);
        intent.setAction("android.intent.action.SEND");
        intent.setType(AssetHelper.DEFAULT_MIME_TYPE);
        intent.putExtra("android.intent.extra.TEXT", url);
        startActivity(intent);
        finish();
    }

    public final String pendingLink() {
        String str = this.link;
        return str == null ? "" : str;
    }
}
