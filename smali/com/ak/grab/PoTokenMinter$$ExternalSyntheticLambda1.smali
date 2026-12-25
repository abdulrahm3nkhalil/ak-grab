.class public final synthetic Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/ak/grab/PoTokenMinter;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;->f$1:Lcom/ak/grab/PoTokenMinter;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;->f$1:Lcom/ak/grab/PoTokenMinter;

    invoke-static {v0, v1}, Lcom/ak/grab/PoTokenMinter;->$r8$lambda$4Prvf6e732_gIVbAdocSBIuI0dQ(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V

    return-void
.end method
