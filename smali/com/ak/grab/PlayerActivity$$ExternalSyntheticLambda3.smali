.class public final synthetic Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# instance fields
.field public final synthetic f$0:Lcom/ak/grab/PlayerActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/ak/grab/PlayerActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda3;->f$0:Lcom/ak/grab/PlayerActivity;

    return-void
.end method


# virtual methods
.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/PlayerActivity$$ExternalSyntheticLambda3;->f$0:Lcom/ak/grab/PlayerActivity;

    invoke-static {v0, p1}, Lcom/ak/grab/PlayerActivity;->$r8$lambda$FsjxrSQfRUhVGmZ1TBGZxvQS0ZY(Lcom/ak/grab/PlayerActivity;Landroid/media/MediaPlayer;)V

    return-void
.end method
