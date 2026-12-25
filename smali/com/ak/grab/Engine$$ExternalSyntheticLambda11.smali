.class public final synthetic Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;->f$0:Landroid/content/Context;

    iput-object p2, p0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;->f$1:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;->f$0:Landroid/content/Context;

    iget-object v1, p0, Lcom/ak/grab/Engine$$ExternalSyntheticLambda11;->f$1:Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lcom/ak/grab/Engine;->$r8$lambda$CM3NuAhppixPMNhEwQ3IqoGGJjc(Landroid/content/Context;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method
