.class public final synthetic Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/ak/grab/PanelBridge;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;->f$0:Lcom/ak/grab/PanelBridge;

    iput-object p2, p0, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;->f$0:Lcom/ak/grab/PanelBridge;

    iget-object v1, p0, Lcom/ak/grab/PanelBridge$$ExternalSyntheticLambda0;->f$1:Lorg/json/JSONObject;

    invoke-static {v0, v1}, Lcom/ak/grab/PanelBridge;->$r8$lambda$PeTMdAPGatHTbW1SgRPKk0Dtf1M(Lcom/ak/grab/PanelBridge;Lorg/json/JSONObject;)V

    return-void
.end method
