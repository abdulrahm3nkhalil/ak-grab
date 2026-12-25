.class public final Lcom/ak/grab/Net;
.super Ljava/lang/Object;
.source "Net.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J\u000e\u0010\t\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0008R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ak/grab/Net;",
        "",
        "()V",
        "WIFI_ONLY_MESSAGE",
        "",
        "blocked",
        "",
        "ctx",
        "Landroid/content/Context;",
        "kind",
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
.field public static final INSTANCE:Lcom/ak/grab/Net;

.field public static final WIFI_ONLY_MESSAGE:Ljava/lang/String; = "Wi-Fi only is on. Connect to Wi-Fi, or turn the switch off."


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ak/grab/Net;

    invoke-direct {v0}, Lcom/ak/grab/Net;-><init>()V

    sput-object v0, Lcom/ak/grab/Net;->INSTANCE:Lcom/ak/grab/Net;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final blocked(Landroid/content/Context;)Z
    .registers 3

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    sget-object v0, Lcom/ak/grab/Settings;->INSTANCE:Lcom/ak/grab/Settings;

    invoke-virtual {v0, p1}, Lcom/ak/grab/Settings;->wifiOnly(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0, p1}, Lcom/ak/grab/Net;->kind(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "mobile"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1b

    const/4 p1, 0x1

    goto :goto_1c

    :cond_1b
    const/4 p1, 0x0

    :goto_1c
    return p1
.end method

.method public final kind(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    const-string v0, "other"

    const-string v1, "ctx"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_7
    const-string v1, "connectivity"

    .line 19
    invoke-virtual {p1, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "null cannot be cast to non-null type android.net.ConnectivityManager"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 20
    invoke-virtual {p1}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_41

    const-string v2, "none"

    if-nez v1, :cond_1d

    return-object v2

    .line 21
    :cond_1d
    :try_start_1d
    invoke-virtual {p1, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p1

    if-nez p1, :cond_24

    return-object v2

    :cond_24
    const/4 v1, 0x1

    .line 23
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1
    :try_end_29
    .catchall {:try_start_1d .. :try_end_29} :catchall_41

    const-string v2, "wifi"

    if-eqz v1, :cond_2f

    :goto_2d
    move-object v0, v2

    goto :goto_41

    :cond_2f
    const/4 v1, 0x3

    .line 24
    :try_start_30
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_37

    goto :goto_2d

    :cond_37
    const/4 v1, 0x0

    .line 25
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p1

    if-eqz p1, :cond_41

    const-string p1, "mobile"
    :try_end_40
    .catchall {:try_start_30 .. :try_end_40} :catchall_41

    move-object v0, p1

    :catchall_41
    :cond_41
    :goto_41
    return-object v0
.end method
