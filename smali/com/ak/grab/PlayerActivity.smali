.class public final Lcom/ak/grab/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/PlayerActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlayerActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlayerActivity.kt\ncom/ak/grab/PlayerActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,163:1\n1#2:164\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\t\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u000f\u001a\u00020\u000c2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H\u0002J\u0012\u0010\u0014\u001a\u00020\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0016H\u0014J\u0008\u0010\u0017\u001a\u00020\u0013H\u0014J\u0008\u0010\u0018\u001a\u00020\u0013H\u0014J\u0008\u0010\u0019\u001a\u00020\u0013H\u0014J\u0008\u0010\u001a\u001a\u00020\u0013H\u0002J\u0008\u0010\u001b\u001a\u00020\u0013H\u0002J\u0010\u0010\u001c\u001a\u00020\u000c2\u0006\u0010\u001d\u001a\u00020\u0011H\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/ak/grab/PlayerActivity;",
        "Landroid/app/Activity;",
        "()V",
        "play",
        "Landroid/widget/Button;",
        "restoring",
        "",
        "seek",
        "Landroid/widget/SeekBar;",
        "time",
        "Landroid/widget/TextView;",
        "uri",
        "",
        "video",
        "Landroid/widget/VideoView;",
        "clock",
        "ms",
        "",
        "enterPip",
        "",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onDestroy",
        "onPause",
        "onUserLeaveHint",
        "paintTime",
        "tick",
        "two",
        "v",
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
.field public static final Companion:Lcom/ak/grab/PlayerActivity$Companion;

.field private static final PREFS:Ljava/lang/String; = "akgrab.playpos"


# instance fields
.field private play:Landroid/widget/Button;

.field private restoring:Z

.field private seek:Landroid/widget/SeekBar;

.field private time:Landroid/widget/TextView;

.field private uri:Ljava/lang/String;

.field private video:Landroid/widget/VideoView;


# direct methods
.method public static synthetic $r8$lambda$FsjxrSQfRUhVGmZ1TBGZxvQS0ZY(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PlayerActivity;->onCreate$lambda$3$lambda$2(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LbIHLA1mc9GrM6hVFU6ojMZh0_8(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PlayerActivity;->onCreate$lambda$4(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MxG-pUYB1PDTXgQespryxjuNZWE(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PlayerActivity;->onCreate$lambda$3$lambda$1(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z3HGWzDslIU0FvN3puBaFQM5mOg(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PlayerActivity;->onCreate$lambda$5(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$igCXC2-yZ28cogcv8XFuA0yl8us(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PlayerActivity;->onCreate$lambda$0(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kWPWTUyIUSfSqMlk7_vadqTtD-w(Lcom/ak/grab/PlayerActivity;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/PlayerActivity;->tick$lambda$7(Lcom/ak/grab/PlayerActivity;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/PlayerActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ak/grab/PlayerActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ak/grab/PlayerActivity;->Companion:Lcom/ak/grab/PlayerActivity$Companion;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getVideo$p(Lcom/ak/grab/PlayerActivity;)Landroid/widget/VideoView;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    return-object p0
.end method

.method public static final synthetic access$paintTime(Lcom/ak/grab/PlayerActivity;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->paintTime()V

    return-void
.end method

.method private final clock(I)Ljava/lang/String;
    .registers 6

    .line 102
    div-int/lit16 p1, p1, 0x3e8

    .line 103
    div-int/lit16 v0, p1, 0xe10

    .line 104
    rem-int/lit16 v1, p1, 0xe10

    div-int/lit8 v1, v1, 0x3c

    .line 105
    rem-int/lit8 p1, p1, 0x3c

    const-string v2, ":"

    if-lez v0, :cond_28

    .line 106
    invoke-direct {p0, v1}, Lcom/ak/grab/PlayerActivity;->two(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/ak/grab/PlayerActivity;->two(I)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    goto :goto_35

    :cond_28
    invoke-direct {p0, p1}, Lcom/ak/grab/PlayerActivity;->two(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    :goto_35
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private final enterPip()V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_7

    return-void

    .line 118
    :cond_7
    :try_start_7
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/PlayerActivity;

    .line 119
    new-instance v0, Landroid/app/PictureInPictureParams$Builder;

    invoke-direct {v0}, Landroid/app/PictureInPictureParams$Builder;-><init>()V

    .line 120
    new-instance v1, Landroid/util/Rational;

    const/16 v2, 0x10

    const/16 v3, 0x9

    invoke-direct {v1, v2, v3}, Landroid/util/Rational;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/app/PictureInPictureParams$Builder;->setAspectRatio(Landroid/util/Rational;)Landroid/app/PictureInPictureParams$Builder;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Landroid/app/PictureInPictureParams$Builder;->build()Landroid/app/PictureInPictureParams;

    move-result-object v0

    .line 122
    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->enterPictureInPictureMode(Landroid/app/PictureInPictureParams;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 118
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_7 .. :try_end_2d} :catchall_2e

    goto :goto_38

    :catchall_2e
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_38
    return-void
.end method

.method private static final onCreate$lambda$0(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0}, Lcom/ak/grab/PlayerActivity;->finish()V

    return-void
.end method

.method private static final onCreate$lambda$3$lambda$1(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V
    .registers 8

    const-string v0, "$this_runCatching"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    sget-object v0, Lcom/ak/grab/PlayerActivity;->Companion:Lcom/ak/grab/PlayerActivity$Companion;

    .line 51
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/ak/grab/PlayerActivity$Companion;->positionOf(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x5dc

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-lez v2, :cond_37

    .line 52
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    add-int/lit16 v2, v2, -0xbb8

    int-to-long v4, v2

    cmp-long v2, v0, v4

    if-gez v2, :cond_37

    const/4 v2, 0x1

    .line 53
    iput-boolean v2, p0, Lcom/ak/grab/PlayerActivity;->restoring:Z

    .line 54
    iget-object v2, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v2, :cond_33

    const-string v2, "video"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_33
    long-to-int v0, v0

    invoke-virtual {v2, v0}, Landroid/widget/VideoView;->seekTo(I)V

    .line 56
    :cond_37
    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->seek:Landroid/widget/SeekBar;

    if-nez v0, :cond_41

    const-string v0, "seek"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_42

    :cond_41
    move-object v3, v0

    :goto_42
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    invoke-virtual {v3, p1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 57
    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->paintTime()V

    return-void
.end method

.method private static final onCreate$lambda$3$lambda$2(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V
    .registers 2

    const-string p1, "$this_runCatching"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    iget-object p0, p0, Lcom/ak/grab/PlayerActivity;->play:Landroid/widget/Button;

    if-nez p0, :cond_f

    const-string p0, "play"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_f
    const-string p1, "PLAY"

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static final onCreate$lambda$4(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 5

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    iget-object p1, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    const-string v0, "video"

    const/4 v1, 0x0

    if-nez p1, :cond_10

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_10
    invoke-virtual {p1}, Landroid/widget/VideoView;->isPlaying()Z

    move-result p1

    const-string v2, "play"

    if-eqz p1, :cond_34

    .line 65
    iget-object p1, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez p1, :cond_20

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_20
    invoke-virtual {p1}, Landroid/widget/VideoView;->pause()V

    .line 66
    iget-object p0, p0, Lcom/ak/grab/PlayerActivity;->play:Landroid/widget/Button;

    if-nez p0, :cond_2b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2c

    :cond_2b
    move-object v1, p0

    :goto_2c
    const-string p0, "PLAY"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4f

    .line 68
    :cond_34
    iget-object p1, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez p1, :cond_3c

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v1

    :cond_3c
    invoke-virtual {p1}, Landroid/widget/VideoView;->start()V

    .line 69
    iget-object p0, p0, Lcom/ak/grab/PlayerActivity;->play:Landroid/widget/Button;

    if-nez p0, :cond_47

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_48

    :cond_47
    move-object v1, p0

    :goto_48
    const-string p0, "PAUSE"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v1, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    :goto_4f
    return-void
.end method

.method private static final onCreate$lambda$5(Lcom/ak/grab/PlayerActivity;Landroid/view/View;)V
    .registers 2

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->enterPip()V

    return-void
.end method

.method private final paintTime()V
    .registers 8

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    const-string v1, "video"

    const/4 v2, 0x0

    if-nez v0, :cond_b

    .line 95
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_b
    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v0

    iget-object v3, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v3, :cond_17

    .line 96
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_17
    invoke-virtual {v3}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    iget-object v3, p0, Lcom/ak/grab/PlayerActivity;->time:Landroid/widget/TextView;

    if-nez v3, :cond_2a

    const-string v3, "time"

    .line 97
    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    :cond_2a
    invoke-direct {p0, v0}, Lcom/ak/grab/PlayerActivity;->clock(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v1}, Lcom/ak/grab/PlayerActivity;->clock(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " / "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v3, p0, Lcom/ak/grab/PlayerActivity;->restoring:Z

    if-eqz v3, :cond_54

    if-lez v1, :cond_62

    :cond_54
    iget-object v1, p0, Lcom/ak/grab/PlayerActivity;->seek:Landroid/widget/SeekBar;

    if-nez v1, :cond_5e

    const-string v1, "seek"

    .line 98
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5f

    :cond_5e
    move-object v2, v1

    :goto_5f
    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_62
    return-void
.end method

.method private final tick()V
    .registers 5

    .line 112
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/PlayerActivity;

    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->paintTime()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_e

    goto :goto_18

    :catchall_e
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_18
    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_22

    const-string v0, "video"

    .line 113
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_22
    new-instance v1, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ak/grab/PlayerActivity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/VideoView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static final tick$lambda$7(Lcom/ak/grab/PlayerActivity;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-virtual {p0}, Lcom/ak/grab/PlayerActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->tick()V

    :cond_e
    return-void
.end method

.method private final two(I)Ljava/lang/String;
    .registers 4

    const/16 v0, 0xa

    if-ge p1, v0, :cond_14

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_18

    :cond_14
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    :goto_18
    return-object p1
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    sget p1, Lcom/ak/grab/R$layout;->activity_player:I

    invoke-virtual {p0, p1}, Lcom/ak/grab/PlayerActivity;->setContentView(I)V

    .line 33
    invoke-virtual {p0}, Lcom/ak/grab/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "uri"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_16

    const-string p1, ""

    :cond_16
    iput-object p1, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    .line 34
    invoke-virtual {p0}, Lcom/ak/grab/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_26

    const-string p1, "AK Grab"

    :cond_26
    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    .line 35
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 36
    invoke-virtual {p0}, Lcom/ak/grab/PlayerActivity;->finish()V

    return-void

    .line 40
    :cond_34
    sget v0, Lcom/ak/grab/R$id;->video:I

    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "findViewById(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/VideoView;

    iput-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    .line 41
    sget v0, Lcom/ak/grab/R$id;->playerSeek:I

    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/ak/grab/PlayerActivity;->seek:Landroid/widget/SeekBar;

    .line 42
    sget v0, Lcom/ak/grab/R$id;->playerTime:I

    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/ak/grab/PlayerActivity;->time:Landroid/widget/TextView;

    .line 43
    sget v0, Lcom/ak/grab/R$id;->playerPlay:I

    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/ak/grab/PlayerActivity;->play:Landroid/widget/Button;

    .line 44
    sget v0, Lcom/ak/grab/R$id;->playerTitle:I

    invoke-virtual {p0, v0}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 45
    sget p1, Lcom/ak/grab/R$id;->playerClose:I

    invoke-virtual {p0, p1}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    new-instance v0, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ak/grab/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 47
    :try_start_88
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/PlayerActivity;

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;
    :try_end_8f
    .catchall {:try_start_88 .. :try_end_8f} :catchall_d1

    const-string v1, "video"

    if-nez v0, :cond_97

    .line 48
    :try_start_93
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_97
    iget-object v2, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_a8

    .line 49
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_a8
    new-instance v2, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ak/grab/PlayerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_b8

    .line 59
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_b8
    new-instance v2, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ak/grab/PlayerActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_c8

    .line 60
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_c8
    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 61
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 47
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d0
    .catchall {:try_start_93 .. :try_end_d0} :catchall_d1

    goto :goto_db

    :catchall_d1
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_db
    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->play:Landroid/widget/Button;

    if-nez v0, :cond_e5

    const-string v0, "play"

    .line 63
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p1

    :cond_e5
    new-instance v1, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ak/grab/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->seek:Landroid/widget/SeekBar;

    if-nez v0, :cond_f7

    const-string v0, "seek"

    .line 73
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_f8

    :cond_f7
    move-object p1, v0

    :goto_f8
    new-instance v0, Lcom/ak/grab/PlayerActivity$onCreate$4;

    invoke-direct {v0, p0}, Lcom/ak/grab/PlayerActivity$onCreate$4;-><init>(Lcom/ak/grab/PlayerActivity;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 87
    sget p1, Lcom/ak/grab/R$id;->playerPip:I

    invoke-virtual {p0, p1}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    new-instance v0, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/ak/grab/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-ge p1, v0, :cond_125

    .line 89
    sget p1, Lcom/ak/grab/R$id;->playerPip:I

    invoke-virtual {p0, p1}, Lcom/ak/grab/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 91
    :cond_125
    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->tick()V

    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 137
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/ak/grab/PlayerActivity;

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_f

    const-string v0, "video"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_f
    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_17
    .catchall {:try_start_0 .. :try_end_17} :catchall_18

    goto :goto_22

    :catchall_18
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    :goto_22
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onPause()V
    .registers 5

    sget-object v0, Lcom/ak/grab/PlayerActivity;->Companion:Lcom/ak/grab/PlayerActivity$Companion;

    .line 132
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/ak/grab/PlayerActivity;->uri:Ljava/lang/String;

    iget-object v3, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v3, :cond_11

    const-string v3, "video"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_11
    invoke-virtual {v3}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/ak/grab/PlayerActivity$Companion;->remember(Landroid/content/Context;Ljava/lang/String;I)V

    .line 133
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onUserLeaveHint()V
    .registers 2

    .line 127
    invoke-super {p0}, Landroid/app/Activity;->onUserLeaveHint()V

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez v0, :cond_d

    const-string v0, "video"

    .line 128
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_d
    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/ak/grab/PlayerActivity;->enterPip()V

    :cond_16
    return-void
.end method
