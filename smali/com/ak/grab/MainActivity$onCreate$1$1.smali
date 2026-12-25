.class public final Lcom/ak/grab/MainActivity$onCreate$1$1;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ak/grab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001c\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/ak/grab/MainActivity$onCreate$1$1",
        "Landroid/webkit/WebViewClient;",
        "onPageFinished",
        "",
        "view",
        "Landroid/webkit/WebView;",
        "url",
        "",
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
.field final synthetic this$0:Lcom/ak/grab/MainActivity;


# direct methods
.method constructor <init>(Lcom/ak/grab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    .line 45
    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    .line 47
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    const/4 p2, 0x1

    .line 48
    invoke-static {p1, p2}, Lcom/ak/grab/MainActivity;->access$setPageReady$p(Lcom/ak/grab/MainActivity;Z)V

    iget-object p1, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    .line 49
    # getter for: Lcom/ak/grab/MainActivity;->pendingLink:Ljava/lang/String;
    invoke-static {p1}, Lcom/ak/grab/MainActivity;->access$getPendingLink$p(Lcom/ak/grab/MainActivity;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    .line 50
    # getter for: Lcom/ak/grab/MainActivity;->pendingFile:Ljava/lang/String;
    invoke-static {p2}, Lcom/ak/grab/MainActivity;->access$getPendingFile$p(Lcom/ak/grab/MainActivity;)Ljava/lang/String;

    move-result-object p2

    if-eqz p1, :cond_21

    iget-object p2, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    .line 52
    # getter for: Lcom/ak/grab/MainActivity;->pendingAuto:Z
    invoke-static {p2}, Lcom/ak/grab/MainActivity;->access$getPendingAuto$p(Lcom/ak/grab/MainActivity;)Z

    move-result v0

    # invokes: Lcom/ak/grab/MainActivity;->pushLink(Ljava/lang/String;Z)V
    invoke-static {p2, p1, v0}, Lcom/ak/grab/MainActivity;->access$pushLink(Lcom/ak/grab/MainActivity;Ljava/lang/String;Z)V

    goto :goto_28

    :cond_21
    if-eqz p2, :cond_28

    iget-object p1, p0, Lcom/ak/grab/MainActivity$onCreate$1$1;->this$0:Lcom/ak/grab/MainActivity;

    .line 53
    # invokes: Lcom/ak/grab/MainActivity;->pushLibrary(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/ak/grab/MainActivity;->access$pushLibrary(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V

    :cond_28
    :goto_28
    return-void
.end method
