.class public final Lcom/ak/grab/PanelBridge;
.super Ljava/lang/Object;
.source "PanelBridge.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPanelBridge.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PanelBridge.kt\ncom/ak/grab/PanelBridge\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,86:1\n1#2:87\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0008\u0010\u0007\u001a\u00020\u0008H\u0007J\u0008\u0010\t\u001a\u00020\nH\u0007J\u0010\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\rH\u0007J0\u0010\u000e\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\r2\u0006\u0010\u0012\u001a\u00020\r2\u0006\u0010\u0013\u001a\u00020\rH\u0007J\u0010\u0010\u0014\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\rH\u0007J\u0008\u0010\u0015\u001a\u00020\rH\u0007J\u0010\u0010\u0016\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\rH\u0007J\u0010\u0010\u0017\u001a\u00020\n2\u0006\u0010\u0018\u001a\u00020\u0019H\u0002J\u0008\u0010\u001a\u001a\u00020\rH\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/ak/grab/PanelBridge;",
        "",
        "act",
        "Lcom/ak/grab/SharePanelActivity;",
        "web",
        "Landroid/webkit/WebView;",
        "(Lcom/ak/grab/SharePanelActivity;Landroid/webkit/WebView;)V",
        "canNotify",
        "",
        "close",
        "",
        "copy",
        "text",
        "",
        "download",
        "url",
        "formatId",
        "mode",
        "audioFormat",
        "bitrate",
        "formats",
        "link",
        "openApp",
        "push",
        "obj",
        "Lorg/json/JSONObject;",
        "status",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final act:Lcom/ak/grab/SharePanelActivity;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$CTpXgON7b2KAxIJvjO-LMqQ4Xq4(Lcom/ak/grab/PanelBridge;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/PanelBridge;->close$lambda$6(Lcom/ak/grab/PanelBridge;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PeTMdAPGatHTbW1SgRPKk0Dtf1M(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PanelBridge;->push$lambda$1(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V

    return-void
.end method

.method public static synthetic $r8$lambda$lBCucYqlaxGbE0WntrhfA6APaPc(Lcom/ak/grab/PanelBridge;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PanelBridge;->copy$lambda$5(Lcom/ak/grab/PanelBridge;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/ak/grab/SharePanelActivity;Landroid/webkit/WebView;)V
    .registers 4

    const-string v0, "act"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "web"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    iput-object p2, p0, Lcom/ak/grab/PanelBridge;->web:Landroid/webkit/WebView;

    return-void
.end method

.method public static final synthetic access$push(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V
    .registers 2

    .line 8
    invoke-direct {p0, p1}, Lcom/ak/grab/PanelBridge;->push(Lorg/json/JSONObject;)V

    return-void
.end method

.method private static final close$lambda$6(Lcom/ak/grab/PanelBridge;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 78
    iget-object p0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    invoke-virtual {p0}, Lcom/ak/grab/SharePanelActivity;->finish()V

    return-void
.end method

.method private static final copy$lambda$5(Lcom/ak/grab/PanelBridge;Ljava/lang/String;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 71
    iget-object p0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/ak/grab/SharePanelActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/ClipboardManager;

    const-string v0, "AK Grab log"

    .line 72
    check-cast v0, Ljava/lang/CharSequence;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-void
.end method

.method private final push(Lorg/json/JSONObject;)V
    .registers 4

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 11
    new-instance v1, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;-><init>(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Lcom/ak/grab/SharePanelActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final push$lambda$1(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V
    .registers 4

    const-string v0, "window.PanelUI && PanelUI.event("

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$obj"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    :try_start_c
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 13
    iget-object p0, p0, Lcom/ak/grab/PanelBridge;->web:Landroid/webkit/WebView;

    .line 14
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 13
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 16
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_34
    .catchall {:try_start_c .. :try_end_34} :catchall_35

    goto :goto_3f

    :catchall_35
    move-exception p0

    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_3f
    return-void
.end method


# virtual methods
.method public final canNotify()Z
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_13

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    .line 37
    invoke-virtual {v0, v1}, Lcom/ak/grab/SharePanelActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v0, 0x1

    :goto_14
    return v0
.end method

.method public final close()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 78
    new-instance v1, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda1;-><init>(Lcom/ak/grab/PanelBridge;)V

    invoke-virtual {v0, v1}, Lcom/ak/grab/SharePanelActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final copy(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 70
    new-instance v1, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda2;-><init>(Lcom/ak/grab/PanelBridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/ak/grab/SharePanelActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 23
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, "url"

    move-object/from16 v8, p1

    invoke-static {v8, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "formatId"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "mode"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "audioFormat"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "bitrate"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    sget-object v5, Lcom/ak/grab/Net;->INSTANCE:Lcom/ak/grab/Net;

    iget-object v6, v0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/ak/grab/Net;->blocked(Landroid/content/Context;)Z

    move-result v5

    if-eqz v5, :cond_4f

    .line 51
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "kind"

    const-string v3, "error"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "msg"

    const-string v3, "Wi-Fi only is on. Connect to Wi-Fi, or turn the switch off."

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "put(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lcom/ak/grab/PanelBridge;->push(Lorg/json/JSONObject;)V

    return-void

    .line 54
    :cond_4f
    sget-object v5, Lcom/ak/grab/DownloadService;->Companion:Lcom/ak/grab/DownloadService$Companion;

    iget-object v6, v0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v5, v6}, Lcom/ak/grab/DownloadService$Companion;->start(Landroid/content/Context;)V

    .line 55
    sget-object v6, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    iget-object v5, v0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 56
    move-object v7, v5

    check-cast v7, Landroid/content/Context;

    const-string v5, "audio"

    .line 57
    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_69

    move-object v9, v5

    goto :goto_6c

    :cond_69
    const-string v2, "video"

    move-object v9, v2

    :goto_6c
    const-string v10, "0"

    const-string v2, "m4a"

    .line 59
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_77

    goto :goto_79

    :cond_77
    const-string v2, "mp3"

    :goto_79
    move-object v11, v2

    .line 60
    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_85

    const-string v2, "192"

    :cond_85
    move-object v12, v2

    check-cast v12, Ljava/lang/String;

    const/4 v13, 0x0

    .line 62
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_92

    const/4 v1, 0x0

    :cond_92
    move-object v14, v1

    check-cast v14, Ljava/lang/String;

    const/4 v15, 0x0

    .line 55
    new-instance v1, Lcom/ak/grab/PanelBridge$download$3;

    invoke-direct {v1, v0}, Lcom/ak/grab/PanelBridge$download$3;-><init>(Lcom/ak/grab/PanelBridge;)V

    move-object/from16 v16, v1

    check-cast v16, Lkotlin/jvm/functions/Function1;

    move-object/from16 v8, p1

    invoke-virtual/range {v6 .. v16}, Lcom/ak/grab/Engine;->download(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)Ljava/lang/String;

    return-void
.end method

.method public final formats(Ljava/lang/String;)V
    .registers 10
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    move-object v2, v0

    check-cast v2, Landroid/content/Context;

    const/4 v4, 0x0

    new-instance v0, Lcom/ak/grab/PanelBridge$formats$1;

    invoke-direct {v0, p0}, Lcom/ak/grab/PanelBridge$formats$1;-><init>(Lcom/ak/grab/PanelBridge;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/4 v6, 0x4

    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/ak/grab/Engine;->probe$default(Lcom/ak/grab/Engine;Landroid/content/Context;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    return-void
.end method

.method public final link()Ljava/lang/String;
    .registers 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 22
    invoke-virtual {v0}, Lcom/ak/grab/SharePanelActivity;->pendingLink()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final openApp(Ljava/lang/String;)V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/ak/grab/PanelBridge;->act:Lcom/ak/grab/SharePanelActivity;

    .line 83
    invoke-virtual {v0, p1}, Lcom/ak/grab/SharePanelActivity;->openMain(Ljava/lang/String;)V

    return-void
.end method

.method public final status()Ljava/lang/String;
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 25
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 26
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v1}, Lcom/ak/grab/Engine;->getReady()Z

    move-result v1

    const-string v2, "ready"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 27
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v1}, Lcom/ak/grab/Engine;->getVersion()Ljava/lang/String;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method
