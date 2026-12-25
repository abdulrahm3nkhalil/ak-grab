package com.ak.grab;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.webkit.CookieManager;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: LoginActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u0005\u001a\u00020\u0006H\u0002J\b\u0010\u0007\u001a\u00020\u0006H\u0016J\u0012\u0010\b\u001a\u00020\u00062\b\u0010\t\u001a\u0004\u0018\u00010\nH\u0014J\b\u0010\u000b\u001a\u00020\u0006H\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.¢\u0006\u0002\n\u0000¨\u0006\f"}, d2 = {"Lcom/ak/grab/LoginActivity;", "Landroid/app/Activity;", "()V", "web", "Landroid/webkit/WebView;", "finishWithCookies", "", "onBackPressed", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "app_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public final class LoginActivity extends Activity {
    private WebView web;

    private final void finishWithCookies() throws InterruptedException {
        CookieManager.getInstance().flush();
        int iDump = CookieStore.INSTANCE.dump(this);
        setResult(iDump > 0 ? -1 : 0, new Intent().putExtra("cookies", iDump));
        finish();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$4$lambda$3(LoginActivity this$0, View view) throws InterruptedException {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.finishWithCookies();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreate$lambda$6$lambda$5(LoginActivity this$0, View view) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.setResult(0);
        this$0.finish();
    }

    @Override // android.app.Activity
    public void onBackPressed() throws InterruptedException {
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
        finishWithCookies();
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        String stringExtra = getIntent().getStringExtra("url");
        if (stringExtra == null) {
            stringExtra = "https://www.instagram.com/accounts/login/";
        }
        String stringExtra2 = getIntent().getStringExtra("label");
        if (stringExtra2 == null) {
            stringExtra2 = "Sign in";
        }
        LoginActivity loginActivity = this;
        WebView webView = new WebView(loginActivity);
        webView.getSettings().setJavaScriptEnabled(true);
        webView.getSettings().setDomStorageEnabled(true);
        webView.getSettings().setDatabaseEnabled(true);
        webView.getSettings().setCacheMode(-1);
        webView.getSettings().setUserAgentString("Mozilla/5.0 (Linux; Android 13; Pixel 7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36");
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(new WebViewClient() { // from class: com.ak.grab.LoginActivity$onCreate$1$1
            @Override // android.webkit.WebViewClient
            public void onPageFinished(WebView view, String u) {
                super.onPageFinished(view, u);
                CookieManager.getInstance().flush();
            }
        });
        this.web = webView;
        LinearLayout linearLayout = new LinearLayout(loginActivity);
        linearLayout.setOrientation(0);
        linearLayout.setBackgroundColor(Color.parseColor("#0B0E17"));
        linearLayout.setPadding(20, 18, 20, 18);
        linearLayout.setGravity(16);
        TextView textView = new TextView(loginActivity);
        textView.setText(stringExtra2);
        textView.setTextColor(Color.parseColor("#FFD23F"));
        textView.setTextSize(14.0f);
        textView.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
        Button button = new Button(loginActivity);
        button.setText("DONE");
        button.setBackgroundColor(Color.parseColor("#FFD23F"));
        button.setTextColor(Color.parseColor("#1A1400"));
        button.setOnClickListener(new View.OnClickListener() { // from class: com.ak.grab.LoginActivity$$ExternalSyntheticLambda0
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) throws InterruptedException {
                LoginActivity.onCreate$lambda$4$lambda$3(this.f$0, view);
            }
        });
        Button button2 = new Button(loginActivity);
        button2.setText("CANCEL");
        button2.setBackgroundColor(Color.parseColor("#1F2740"));
        button2.setTextColor(Color.parseColor("#C3CBE4"));
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.ak.grab.LoginActivity$$ExternalSyntheticLambda1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                LoginActivity.onCreate$lambda$6$lambda$5(this.f$0, view);
            }
        });
        linearLayout.addView(textView);
        linearLayout.addView(button);
        linearLayout.addView(button2);
        LinearLayout linearLayout2 = new LinearLayout(loginActivity);
        linearLayout2.setOrientation(1);
        linearLayout2.setBackgroundColor(Color.parseColor("#0B0E17"));
        linearLayout2.addView(linearLayout, new LinearLayout.LayoutParams(-1, -2));
        WebView webView2 = this.web;
        WebView webView3 = null;
        if (webView2 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
            webView2 = null;
        }
        linearLayout2.addView(webView2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        setContentView(linearLayout2);
        WebView webView4 = this.web;
        if (webView4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("web");
        } else {
            webView3 = webView4;
        }
        webView3.loadUrl(stringExtra);
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        try {
            Result.Companion companion = Result.INSTANCE;
            LoginActivity loginActivity = this;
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
}
