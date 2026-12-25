.class final Lcom/ak/grab/Engine$downloadNow$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Engine.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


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
        "Lkotlin/jvm/functions/Function3<",
        "Ljava/lang/Float;",
        "Ljava/lang/Long;",
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Engine.kt\ncom/ak/grab/Engine$downloadNow$3\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1917:1\n1#2:1918\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\n\u00a2\u0006\u0002\u0008\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "progress",
        "",
        "eta",
        "",
        "line",
        "",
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
.field final synthetic $dest:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $out:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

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
.method constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lorg/json/JSONObject;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/ak/grab/Engine$downloadNow$3;->$out:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/ak/grab/Engine$downloadNow$3;->$dest:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p3, p0, Lcom/ak/grab/Engine$downloadNow$3;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 406
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p3, Ljava/lang/String;

    invoke-virtual {p0, p1, v0, v1, p3}, Lcom/ak/grab/Engine$downloadNow$3;->invoke(FJLjava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke(FJLjava/lang/String;)V
    .registers 16

    const-string v0, "line"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 407
    check-cast p4, Ljava/lang/CharSequence;

    invoke-static {p4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_13

    const-string p4, ""

    .line 408
    :cond_13
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    # invokes: Lcom/ak/grab/Engine;->parseDest(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, p4}, Lcom/ak/grab/Engine;->access$parseDest(Lcom/ak/grab/Engine;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v1, p0, Lcom/ak/grab/Engine$downloadNow$3;->$dest:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lcom/ak/grab/Engine$downloadNow$3;->$title:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object v0, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getName(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 409
    :cond_31
    move-object v0, p4

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_55

    iget-object v0, p0, Lcom/ak/grab/Engine$downloadNow$3;->$out:Lkotlin/jvm/functions/Function1;

    sget-object v1, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    const-string v2, "log"

    const/16 v3, 0x190

    invoke-static {p4, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/ak/grab/Engine;->ev$default(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;ILjava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_55
    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_91

    .line 411
    sget-object v0, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    # invokes: Lcom/ak/grab/Engine;->speedOf(Ljava/lang/String;)J
    invoke-static {v0, p4}, Lcom/ak/grab/Engine;->access$speedOf(Lcom/ak/grab/Engine;Ljava/lang/String;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/ak/grab/Engine$downloadNow$3;->$out:Lkotlin/jvm/functions/Function1;

    .line 412
    sget-object v3, Lcom/ak/grab/Engine;->INSTANCE:Lcom/ak/grab/Engine;

    float-to-double v6, p1

    const-wide/16 v4, 0x0

    cmp-long p1, p2, v4

    if-lez p1, :cond_6c

    goto :goto_6e

    :cond_6c
    const-wide/16 p2, -0x1

    :goto_6e
    move-wide v8, p2

    const/16 p1, 0xc8

    .line 414
    invoke-static {p4, p1}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    cmp-long p2, v0, v4

    if-lez p2, :cond_85

    .line 415
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    const-string p3, "speed"

    invoke-virtual {p2, p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p2

    goto :goto_86

    :cond_85
    const/4 p2, 0x0

    :goto_86
    move-object v10, p2

    const-string v4, "progress"

    move-object v5, p1

    .line 412
    # invokes: Lcom/ak/grab/Engine;->ev(Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;
    invoke-static/range {v3 .. v10}, Lcom/ak/grab/Engine;->access$ev(Lcom/ak/grab/Engine;Ljava/lang/String;Ljava/lang/String;DJLorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-interface {v2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_91
    return-void
.end method
