.class public final Lcom/ak/grab/Folders;
.super Ljava/lang/Object;
.source "Folders.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0008\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/ak/grab/Folders;",
        "",
        "()V",
        "APP",
        "",
        "DOWNLOADS",
        "MOVIES",
        "MUSIC",
        "relativeFor",
        "mime",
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
.field public static final APP:Ljava/lang/String; = "AK Grab"

.field public static final DOWNLOADS:Ljava/lang/String; = "Download"

.field public static final INSTANCE:Lcom/ak/grab/Folders;

.field public static final MOVIES:Ljava/lang/String; = "Movies"

.field public static final MUSIC:Ljava/lang/String; = "Music"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ak/grab/Folders;

    invoke-direct {v0}, Lcom/ak/grab/Folders;-><init>()V

    sput-object v0, Lcom/ak/grab/Folders;->INSTANCE:Lcom/ak/grab/Folders;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final relativeFor(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "mime"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "video/"

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 19
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string p1, "Movies/AK Grab"

    goto :goto_20

    :cond_13
    const-string v0, "audio/"

    .line 20
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    const-string p1, "Music/AK Grab"

    goto :goto_20

    :cond_1e
    const-string p1, "Download/AK Grab"

    :goto_20
    return-object p1
.end method
