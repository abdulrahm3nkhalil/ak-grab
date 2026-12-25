.class public final Lcom/ak/grab/PlayerActivity$onCreate$4;
.super Ljava/lang/Object;
.source "PlayerActivity.kt"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ak/grab/PlayerActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/ak/grab/PlayerActivity$onCreate$4",
        "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
        "onProgressChanged",
        "",
        "sb",
        "Landroid/widget/SeekBar;",
        "progress",
        "",
        "fromUser",
        "",
        "onStartTrackingTouch",
        "onStopTrackingTouch",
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
.field final synthetic this$0:Lcom/ak/grab/PlayerActivity;


# direct methods
.method constructor <init>(Lcom/ak/grab/PlayerActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/ak/grab/PlayerActivity$onCreate$4;->this$0:Lcom/ak/grab/PlayerActivity;

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .registers 4

    if-eqz p3, :cond_7

    iget-object p1, p0, Lcom/ak/grab/PlayerActivity$onCreate$4;->this$0:Lcom/ak/grab/PlayerActivity;

    .line 75
    # invokes: Lcom/ak/grab/PlayerActivity;->paintTime()V
    invoke-static {p1}, Lcom/ak/grab/PlayerActivity;->access$paintTime(Lcom/ak/grab/PlayerActivity;)V

    :cond_7
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .registers 3

    if-eqz p1, :cond_1c

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity$onCreate$4;->this$0:Lcom/ak/grab/PlayerActivity;

    .line 81
    # getter for: Lcom/ak/grab/PlayerActivity;->video:Landroid/widget/VideoView;
    invoke-static {v0}, Lcom/ak/grab/PlayerActivity;->access$getVideo$p(Lcom/ak/grab/PlayerActivity;)Landroid/widget/VideoView;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "video"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_10
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    iget-object p1, p0, Lcom/ak/grab/PlayerActivity$onCreate$4;->this$0:Lcom/ak/grab/PlayerActivity;

    .line 82
    # invokes: Lcom/ak/grab/PlayerActivity;->paintTime()V
    invoke-static {p1}, Lcom/ak/grab/PlayerActivity;->access$paintTime(Lcom/ak/grab/PlayerActivity;)V

    :cond_1c
    return-void
.end method
