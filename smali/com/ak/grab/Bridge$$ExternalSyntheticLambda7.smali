.class public final synthetic Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$1:Lcom/ak/grab/Bridge;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$BooleanRef;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ak/grab/Bridge;Lkotlin/jvm/internal/Ref$BooleanRef;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$1:Lcom/ak/grab/Bridge;

    iput-object p3, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$2:Lkotlin/jvm/internal/Ref$BooleanRef;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$0:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v1, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$1:Lcom/ak/grab/Bridge;

    iget-object v2, p0, Lcom/ak/grab/Bridge$$ExternalSyntheticLambda7;->f$2:Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-static {v0, v1, v2}, Lcom/ak/grab/Bridge;->$r8$lambda$X1olxeMYhWE6cyQnNvsmbaYLEdc(Lkotlin/jvm/internal/Ref$BooleanRef;Lcom/ak/grab/Bridge;Lkotlin/jvm/internal/Ref$BooleanRef;)V

    return-void
.end method
