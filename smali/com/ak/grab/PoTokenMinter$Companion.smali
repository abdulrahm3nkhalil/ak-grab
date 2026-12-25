.class public final Lcom/ak/grab/PoTokenMinter$Companion;
.super Ljava/lang/Object;
.source "PoTokenMinter.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ak/grab/PoTokenMinter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u000b\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\rR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/ak/grab/PoTokenMinter$Companion;",
        "",
        "()V",
        "GOOGLE_API_KEY",
        "",
        "JS_NAME",
        "REQUEST_KEY",
        "TAG",
        "UA",
        "instance",
        "Lcom/ak/grab/PoTokenMinter;",
        "get",
        "ctx",
        "Landroid/content/Context;",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/ak/grab/PoTokenMinter$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final declared-synchronized get(Landroid/content/Context;)Lcom/ak/grab/PoTokenMinter;
    .registers 4

    monitor-enter p0

    :try_start_1
    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    # getter for: Lcom/ak/grab/PoTokenMinter;->instance:Lcom/ak/grab/PoTokenMinter;
    invoke-static {}, Lcom/ak/grab/PoTokenMinter;->access$getInstance$cp()Lcom/ak/grab/PoTokenMinter;

    move-result-object v0

    if-nez v0, :cond_21

    .line 43
    new-instance v0, Lcom/ak/grab/PoTokenMinter;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getApplicationContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/ak/grab/PoTokenMinter;-><init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 44
    invoke-static {v0}, Lcom/ak/grab/PoTokenMinter;->access$setInstance$cp(Lcom/ak/grab/PoTokenMinter;)V

    .line 45
    # invokes: Lcom/ak/grab/PoTokenMinter;->start()V
    invoke-static {v0}, Lcom/ak/grab/PoTokenMinter;->access$start(Lcom/ak/grab/PoTokenMinter;)V
    :try_end_21
    .catchall {:try_start_1 .. :try_end_21} :catchall_23

    .line 47
    :cond_21
    monitor-exit p0

    return-object v0

    :catchall_23
    move-exception p1

    monitor-exit p0

    throw p1
.end method
