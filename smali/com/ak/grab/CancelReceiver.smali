.class public final Lcom/ak/grab/CancelReceiver;
.super Landroid/content/BroadcastReceiver;
.source "CancelReceiver.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/CancelReceiver$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \t2\u00020\u0001:\u0001\tB\u0005\u00a2\u0006\u0002\u0010\u0002J\u001a\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ak/grab/CancelReceiver;",
        "Landroid/content/BroadcastReceiver;",
        "()V",
        "onReceive",
        "",
        "ctx",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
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
.field public static final ACTION:Ljava/lang/String; = "com.ak.grab.CANCEL"

.field public static final Companion:Lcom/ak/grab/CancelReceiver$Companion;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/CancelReceiver$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ak/grab/CancelReceiver$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ak/grab/CancelReceiver;->Companion:Lcom/ak/grab/CancelReceiver$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p2, :cond_c

    .line 10
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    goto :goto_d

    :cond_c
    const/4 p2, 0x0

    :goto_d
    const-string v0, "com.ak.grab.CANCEL"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_16

    return-void

    .line 11
    :cond_16
    sget-object p2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {p2}, Lcom/ak/grab/Engine;->cancel()V

    .line 12
    sget-object p2, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {p2}, Lcom/ak/grab/Engine;->cancelQueue()V

    .line 13
    sget-object p2, Lcom/ak/grab/DownloadService;->Companion:Lcom/ak/grab/DownloadService$Companion;

    invoke-virtual {p2, p1}, Lcom/ak/grab/DownloadService$Companion;->stop(Landroid/content/Context;)V

    return-void
.end method
