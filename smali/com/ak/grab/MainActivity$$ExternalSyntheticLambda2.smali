.class public final synthetic Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ak/grab/MainActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/ak/grab/MainActivity;ZI)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/ak/grab/MainActivity;

    iput-boolean p2, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$1:Z

    iput p3, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$0:Lcom/ak/grab/MainActivity;

    iget-boolean v1, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$1:Z

    iget v2, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda2;->f$2:I

    invoke-static {v0, v1, v2}, Lcom/ak/grab/MainActivity;->$r8$lambda$893nJNm8KIHd90rr2mj2hJO1AqU(Lcom/ak/grab/MainActivity;ZI)V

    return-void
.end method
