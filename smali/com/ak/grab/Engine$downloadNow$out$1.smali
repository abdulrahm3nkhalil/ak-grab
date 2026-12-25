.class final Lcom/ak/grab/Engine$downloadNow$out$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Engine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ak/grab/Engine;->downloadNow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;ZLkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lorg/json/JSONObject;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Engine.kt\ncom/ak/grab/Engine$downloadNow$out$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1917:1\n1#2:1918\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "o",
        "Lorg/json/JSONObject;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $emit:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $job:Lcom/ak/grab/Job;

.field final synthetic $jobId:Ljava/lang/String;

.field final synthetic $title:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/lang/String;Lcom/ak/grab/Job;Lkotlin/jvm/functions/Function1;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/ak/grab/Job;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$jobId:Ljava/lang/String;

    iput-object p3, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    iput-object p4, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$emit:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 287
    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p0, p1}, Lcom/ak/grab/Engine$downloadNow$out$1;->invoke(Lorg/json/JSONObject;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(Lorg/json/JSONObject;)V
    .registers 11

    const-string v0, "o"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "kind"

    .line 288
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 289
    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_27

    const-string v1, "jobId"

    iget-object v2, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$jobId:Ljava/lang/String;

    .line 290
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 291
    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    const-string v2, "title"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_27
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    const-string v2, "error"

    const-string v3, "optString(...)"

    const-string v4, "msg"

    const-string v5, "done"

    if-eqz v1, :cond_ab

    iget-object v6, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    .line 294
    iget-object v6, v6, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v1, v6}, Lcom/ak/grab/Job;->setTitle(Ljava/lang/String;)V

    if-eqz v0, :cond_ab

    .line 295
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_164

    goto :goto_ab

    :sswitch_46
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d

    goto :goto_ab

    :cond_4d
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    const-string v6, "failed"

    .line 299
    invoke-virtual {v1, v6}, Lcom/ak/grab/Job;->setState(Ljava/lang/String;)V

    goto :goto_ab

    .line 295
    :sswitch_55
    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5c

    goto :goto_ab

    :cond_5c
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    .line 298
    invoke-virtual {v1, v5}, Lcom/ak/grab/Job;->setState(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    const/16 v6, 0x64

    invoke-virtual {v1, v6}, Lcom/ak/grab/Job;->setPct(I)V

    goto :goto_ab

    :sswitch_69
    const-string v1, "log"

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_72

    goto :goto_ab

    :cond_72
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    .line 297
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v7, 0x50

    invoke-static {v6, v7}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/ak/grab/Job;->setMsg(Ljava/lang/String;)V

    goto :goto_ab

    :sswitch_85
    const-string v1, "canceled"

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8e

    goto :goto_ab

    :cond_8e
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    const-string v6, "stopped"

    .line 300
    invoke-virtual {v1, v6}, Lcom/ak/grab/Job;->setState(Ljava/lang/String;)V

    goto :goto_ab

    :sswitch_96
    const-string v1, "progress"

    .line 295
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9f

    goto :goto_ab

    :cond_9f
    iget-object v6, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$job:Lcom/ak/grab/Job;

    const-wide/16 v7, 0x0

    .line 296
    invoke-virtual {p1, v1, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-int v1, v7

    invoke-virtual {v6, v1}, Lcom/ak/grab/Job;->setPct(I)V

    :cond_ab
    :goto_ab
    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$emit:Lkotlin/jvm/functions/Function1;

    .line 303
    invoke-interface {v1, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v1}, Lcom/ak/grab/Engine;->getSink()Lkotlin/jvm/functions/Function1;

    move-result-object v1

    if-eqz v1, :cond_d3

    iget-object v6, p0, Lcom/ak/grab/Engine$downloadNow$out$1;->$emit:Lkotlin/jvm/functions/Function1;

    if-eq v1, v6, :cond_d3

    .line 305
    sget-object v6, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    :try_start_be
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-interface {v1, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c8
    .catchall {:try_start_be .. :try_end_c8} :catchall_c9

    goto :goto_d3

    :catchall_c9
    move-exception v1

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    :cond_d3
    :goto_d3
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v1}, Lcom/ak/grab/Engine;->getNotify()Lkotlin/jvm/functions/Function1;

    move-result-object v1

    if-eqz v1, :cond_f6

    .line 307
    sget-object v6, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    :try_start_dd
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {v6}, Lcom/ak/grab/Engine;->summary()Lorg/json/JSONObject;

    move-result-object v6

    invoke-interface {v1, v6}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_eb
    .catchall {:try_start_dd .. :try_end_eb} :catchall_ec

    goto :goto_f6

    :catchall_ec
    move-exception v1

    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    :cond_f6
    :goto_f6
    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_136

    .line 309
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v1}, Lcom/ak/grab/Engine;->getOnSaved()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    if-eqz v1, :cond_136

    .line 311
    sget-object v5, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    :try_start_106
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "data"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_11e

    const-string v7, "folder"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_11f

    :cond_11e
    const/4 v6, 0x0

    :goto_11f
    if-nez v6, :cond_123

    const-string v6, ""

    :cond_123
    invoke-interface {v1, v5, v6}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_12b
    .catchall {:try_start_106 .. :try_end_12b} :catchall_12c

    goto :goto_136

    :catchall_12c
    move-exception v1

    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    :cond_136
    :goto_136
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_162

    .line 315
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    invoke-virtual {v0}, Lcom/ak/grab/Engine;->getOnFailed()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    if-eqz v0, :cond_162

    .line 316
    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    :try_start_146
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_157
    .catchall {:try_start_146 .. :try_end_157} :catchall_158

    goto :goto_162

    :catchall_158
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_162
    :goto_162
    return-void

    nop

    :sswitch_data_164
    .sparse-switch
        -0x3bab3dd3 -> :sswitch_96
        -0x7577b67 -> :sswitch_85
        0x1a344 -> :sswitch_69
        0x2f2382 -> :sswitch_55
        0x5c4d208 -> :sswitch_46
    .end sparse-switch
.end method
