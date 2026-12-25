.class public final synthetic Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ak/grab/MainActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/ak/grab/MainActivity;

    iput-object p2, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;->f$0:Lcom/ak/grab/MainActivity;

    iget-object v1, p0, Lcom/ak/grab/MainActivity$$ExternalSyntheticLambda1;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/ak/grab/MainActivity;->$r8$lambda$VXptdViZAupd8_UHGEPXokl0XVQ(Lcom/ak/grab/MainActivity;Ljava/lang/String;)V

    return-void
.end method
