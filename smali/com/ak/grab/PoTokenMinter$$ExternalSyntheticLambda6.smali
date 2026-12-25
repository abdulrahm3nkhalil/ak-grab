.class public final synthetic Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ak/grab/PoTokenMinter;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$0:Lcom/ak/grab/PoTokenMinter;

    iput-object p2, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$2:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$0:Lcom/ak/grab/PoTokenMinter;

    iget-object v1, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;->f$2:J

    invoke-static {v0, v1, v2, v3}, Lcom/ak/grab/PoTokenMinter;->$r8$lambda$BXVVOP__XyDOswJi8reLwKURvNc(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V

    return-void
.end method
