.class public final Lcom/ak/grab/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/MainActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/ak/grab/MainActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,210:1\n1#2:211\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0018\u0000 #2\u00020\u0001:\u0001#B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0014\u0010\u000b\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0007H\u0002J\u0012\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J\"\u0010\u0011\u001a\u00020\u000e2\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0010H\u0014J\u0008\u0010\u0016\u001a\u00020\u000eH\u0016J\u0012\u0010\u0017\u001a\u00020\u000e2\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0019H\u0014J\u0008\u0010\u001a\u001a\u00020\u000eH\u0014J\u0012\u0010\u001b\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0014J\u0010\u0010\u001c\u001a\u00020\u000e2\u0006\u0010\u001d\u001a\u00020\u0007H\u0002J\u0018\u0010\u001e\u001a\u00020\u000e2\u0006\u0010\u001f\u001a\u00020\u00072\u0006\u0010 \u001a\u00020\u0004H\u0002J\u000e\u0010!\u001a\u00020\u000e2\u0006\u0010\"\u001a\u00020\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006$"
    }
    d2 = {
        "Lcom/ak/grab/MainActivity;",
        "Landroid/app/Activity;",
        "()V",
        "pageReady",
        "",
        "pendingAuto",
        "pendingFile",
        "",
        "pendingLink",
        "web",
        "Landroid/webkit/WebView;",
        "firstUrl",
        "raw",
        "handleIntent",
        "",
        "intent",
        "Landroid/content/Intent;",
        "onActivityResult",
        "requestCode",
        "",
        "resultCode",
        "data",
        "onBackPressed",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "onNewIntent",
        "pushLibrary",
        "name",
        "pushLink",
        "link",
        "auto",
        "startLogin",
        "service",
        "Companion",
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


# static fields
.field public static final Companion:Lcom/ak/grab/MainActivity$Companion;

.field public static final EXTRA_FILE:Ljava/lang/String; = "openLibraryFile"


# instance fields
.field private pageReady:Z

.field private pendingAuto:Z

.field private pendingFile:Ljava/lang/String;

.field private pendingLink:Ljava/lang/String;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$893nJNm8KIHd90rr2mj2hJO1AqU(Lcom/ak/grab/MainActivity;ZI)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/ak/grab/MainActivity;->onActivityResult$lambda$4(Lcom/ak/grab/MainActivity;ZI)V

    return-void
.end method

.method public static synthetic $r8$lambda$VXptdViZAupd8_UHGEPXokl0XVQ(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/MainActivity;->pushLibrary$lambda$5(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$scTSOlcYSq1EHmyZePJGwohj0fk(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/ak/grab/MainActivity;->pushLink$lambda$6(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/MainActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ak/grab/MainActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ak/grab/MainActivity;->Companion:Lcom/ak/grab/MainActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static final synthetic access$getPendingAuto$p(Lcom/ak/grab/MainActivity;)Z
    .registers 1

    .line 16
    iget-boolean p0, p0, Lcom/ak/grab/MainActivity;->pendingAuto:Z

    return p0
.end method

.method public static final synthetic access$getPendingFile$p(Lcom/ak/grab/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/ak/grab/MainActivity;->pendingFile:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getPendingLink$p(Lcom/ak/grab/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 16
    iget-object p0, p0, Lcom/ak/grab/MainActivity;->pendingLink:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$pushLibrary(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 16
    invoke-direct {p0, p1}, Lcom/ak/grab/MainActivity;->pushLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$pushLink(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V
    .registers 3

    .line 16
    invoke-direct {p0, p1, p2}, Lcom/ak/grab/MainActivity;->pushLink(Ljava/lang/String;Z)V

    return-void
.end method

.method public static final synthetic access$setPageReady$p(Lcom/ak/grab/MainActivity;Z)V
    .registers 2

    .line 16
    iput-boolean p1, p0, Lcom/ak/grab/MainActivity;->pageReady:Z

    return-void
.end method

.method private final firstUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 123
    check-cast p1, Ljava/lang/CharSequence;

    const/4 v0, 0x0

    if-eqz p1, :cond_2d

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_2d

    .line 124
    :cond_c
    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "https?://[^\\s\"\']+"

    sget-object v3, Lkotlin/text/RegexOption;->IGNORE_CASE:Lkotlin/text/RegexOption;

    invoke-direct {v1, v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;Lkotlin/text/RegexOption;)V

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v1, p1, v2, v3, v0}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object p1

    if-nez p1, :cond_1e

    return-object v0

    .line 125
    :cond_1e
    invoke-interface {p1}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2d
    :goto_2d
    return-object v0
.end method

.method private final handleIntent(Landroid/content/Intent;)V
    .registers 10

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "openLibraryFile"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 96
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    if-eqz v2, :cond_22

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_22

    :cond_15
    iput-object v1, p0, Lcom/ak/grab/MainActivity;->pendingFile:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/ak/grab/MainActivity;->pageReady:Z

    if-eqz v2, :cond_1e

    .line 98
    invoke-direct {p0, v1}, Lcom/ak/grab/MainActivity;->pushLibrary(Ljava/lang/String;)V

    .line 99
    :cond_1e
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    return-void

    .line 102
    :cond_22
    :goto_22
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SEND"

    .line 105
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "android.intent.extra.TEXT"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v1, :cond_47

    invoke-virtual {p1}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_47

    const-string v6, "text/"

    const/4 v7, 0x2

    invoke-static {v1, v6, v3, v7, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-ne v1, v5, :cond_47

    .line 106
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_53

    :cond_47
    const-string v1, "android.intent.action.VIEW"

    .line 108
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_55

    .line 109
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object v4

    :cond_53
    :goto_53
    move v3, v5

    goto :goto_6d

    :cond_55
    const-string v1, "android.intent.action.SEND_MULTIPLE"

    .line 111
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 112
    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_53

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    move-object v4, p1

    goto :goto_53

    .line 115
    :cond_6d
    :goto_6d
    invoke-direct {p0, v4}, Lcom/ak/grab/MainActivity;->firstUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_74

    return-void

    :cond_74
    iput-object p1, p0, Lcom/ak/grab/MainActivity;->pendingLink:Ljava/lang/String;

    iput-boolean v3, p0, Lcom/ak/grab/MainActivity;->pendingAuto:Z

    .line 118
    invoke-direct {p0, p1, v3}, Lcom/ak/grab/MainActivity;->pushLink(Ljava/lang/String;Z)V

    return-void
.end method

.method private static final onActivityResult$lambda$4(Lcom/ak/grab/MainActivity;ZI)V
    .registers 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    iget-object p0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, 0x0

    if-nez p0, :cond_10

    const-string p0, "web"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p0, v0

    .line 159
    :cond_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "kind"

    const-string v3, "login"

    .line 160
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "ok"

    .line 161
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    if-eqz p1, :cond_37

    .line 162
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " cookies saved"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_39

    :cond_37
    const-string p1, "Sign-in cancelled"

    :goto_39
    const-string p2, "msg"

    invoke-virtual {v1, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 163
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 158
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "window.AKUI && AKUI.event("

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 157
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private final pushLibrary(Ljava/lang/String;)V
    .registers 3

    iget-boolean v0, p0, Lcom/ak/grab/MainActivity;->pageReady:Z

    if-nez v0, :cond_7

    iput-object p1, p0, Lcom/ak/grab/MainActivity;->pendingFile:Ljava/lang/String;

    return-void

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/ak/grab/MainActivity;->pendingFile:Ljava/lang/String;

    .line 177
    new-instance v0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/ak/grab/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final pushLibrary$lambda$5(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V
    .registers 5

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    iget-object p0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v0, 0x0

    if-nez p0, :cond_15

    const-string p0, "web"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p0, v0

    .line 179
    :cond_15
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.AKUI && AKUI.openLibrary("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ");"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 178
    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method private final pushLink(Ljava/lang/String;Z)V
    .registers 4

    .line 185
    new-instance v0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2}, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V

    invoke-virtual {p0, v0}, Lcom/ak/grab/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static final pushLink$lambda$6(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V
    .registers 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$link"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 186
    iget-object v0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    if-nez v0, :cond_15

    const-string v0, "web"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    .line 187
    :cond_15
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "window.AKUI && AKUI.incoming("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ");"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 186
    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 189
    iput-object v1, p0, Lcom/ak/grab/MainActivity;->pendingLink:Ljava/lang/String;

    const/4 p1, 0x0

    .line 190
    iput-boolean p1, p0, Lcom/ak/grab/MainActivity;->pendingAuto:Z

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 152
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x7

    if-ne p1, v0, :cond_1d

    const/4 p1, 0x0

    if-eqz p3, :cond_10

    const-string v0, "cookies"

    .line 154
    invoke-virtual {p3, v0, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p3

    goto :goto_11

    :cond_10
    move p3, p1

    :goto_11
    const/4 v0, -0x1

    if-ne p2, v0, :cond_15

    const/4 p1, 0x1

    .line 156
    :cond_15
    new-instance p2, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p1, p3}, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ak/grab/MainActivity;ZI)V

    invoke-virtual {p0, p2}, Lcom/ak/grab/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1d
    return-void
.end method

.method public onBackPressed()V
    .registers 4

    iget-object v0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_20

    const/4 v1, 0x0

    const-string v2, "web"

    if-nez v0, :cond_d

    .line 195
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_d
    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_1b

    .line 196
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1c

    :cond_1b
    move-object v1, v0

    :goto_1c
    invoke-virtual {v1}, Landroid/webkit/WebView;->goBack()V

    goto :goto_23

    .line 198
    :cond_20
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    :goto_23
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 8

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 33
    new-instance p1, Landroid/webkit/WebView;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-direct {p1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 34
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 35
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 36
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 37
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 38
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 39
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 40
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/16 v4, 0x64

    invoke-virtual {v1, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    const v1, -0xf4f1e9

    .line 41
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    const/4 v4, 0x2

    .line 42
    invoke-virtual {p1, v4}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 43
    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 44
    new-instance v3, Landroid/webkit/WebChromeClient;

    invoke-direct {v3}, Landroid/webkit/WebChromeClient;-><init>()V

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 45
    new-instance v3, Lcom/ak/grab/MainActivity$onCreate$1$1;

    invoke-direct {v3, p0}, Lcom/ak/grab/MainActivity$onCreate$1$1;-><init>(Lcom/ak/grab/MainActivity;)V

    check-cast v3, Landroid/webkit/WebViewClient;

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 60
    new-instance v3, Lcom/ak/grab/Bridge;

    invoke-direct {v3, p0, p1}, Lcom/ak/grab/Bridge;-><init>(Lcom/ak/grab/MainActivity;Landroid/webkit/WebView;)V

    const-string v4, "AK"

    invoke-virtual {p1, v3, v4}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    .line 63
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 64
    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v1, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v3, 0x0

    const-string v4, "web"

    if-nez v1, :cond_7f

    .line 65
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v3

    :cond_7f
    check-cast v1, Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v5, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p1, v1, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 67
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/ak/grab/MainActivity;->setContentView(Landroid/view/View;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt p1, v1, :cond_a7

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    .line 70
    invoke-virtual {p0, p1}, Lcom/ak/grab/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_a7

    .line 72
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x2b

    invoke-virtual {p0, p1, v1}, Lcom/ak/grab/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_a7
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge p1, v1, :cond_be

    const-string p1, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 76
    invoke-virtual {p0, p1}, Lcom/ak/grab/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_be

    .line 77
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x2a

    invoke-virtual {p0, p1, v1}, Lcom/ak/grab/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 81
    :cond_be
    invoke-virtual {p0}, Lcom/ak/grab/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ak/grab/MainActivity;->handleIntent(Landroid/content/Intent;)V

    iget-object p1, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    if-nez p1, :cond_cd

    .line 82
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_ce

    :cond_cd
    move-object v3, p1

    :goto_ce
    const-string p1, "file:///android_asset/www/index.html"

    invoke-virtual {v3, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ak/grab/MainActivity;->pendingLink:Ljava/lang/String;

    if-nez p1, :cond_dc

    .line 85
    sget-object p1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {p1, v0}, Lcom/ak/grab/Engine;->resumeIfPending(Landroid/content/Context;)V

    :cond_dc
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 203
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/ak/grab/Engine;->setSink(Lkotlin/jvm/functions/Function1;)V

    .line 205
    sget-object v0, Lcom/ak/grab/Updater;->INSTANCE:Lcom/ak/grab/Updater;

    invoke-virtual {v0}, Lcom/ak/grab/Updater;->detach()V

    .line 206
    :try_start_b
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/MainActivity;

    iget-object v0, p0, Lcom/ak/grab/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_1a

    const-string v0, "web"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1b

    :cond_1a
    move-object v1, v0

    :goto_1b
    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_b .. :try_end_23} :catchall_24

    goto :goto_2e

    :catchall_24
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 207
    :goto_2e
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 2

    .line 89
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_8

    .line 90
    invoke-direct {p0, p1}, Lcom/ak/grab/MainActivity;->handleIntent(Landroid/content/Intent;)V

    :cond_8
    return-void
.end method

.method public final startLogin(Ljava/lang/String;)V
    .registers 6

    const-string v0, "service"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "instagram"

    .line 132
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "https://www.instagram.com/accounts/login/"

    if-eqz v0, :cond_12

    const-string p1, "Instagram sign-in"

    goto :goto_21

    :cond_12
    const-string v0, "youtube"

    .line 136
    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    const-string v1, "https://accounts.google.com/ServiceLogin?service=youtube"

    const-string p1, "YouTube sign-in"

    goto :goto_21

    :cond_1f
    const-string p1, "Sign in"

    .line 145
    :goto_21
    new-instance v0, Landroid/content/Intent;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const-class v3, Lcom/ak/grab/LoginActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "url"

    .line 146
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "label"

    .line 147
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "putExtra(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 148
    invoke-virtual {p0, p1, v0}, Lcom/ak/grab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
