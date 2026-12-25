.class public final Lcom/ak/grab/Engine$probe$1$Try;
.super Ljava/lang/Object;
.source "Engine.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ak/grab/Engine;->probe(Landroid/content/Context;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Try"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\u008a\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0007J\u000b\u0010\r\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003J\t\u0010\u000e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J.\u0010\u0010\u001a\u00020\u00002\n\u0008\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0011J\u0013\u0010\u0012\u001a\u00020\u00052\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000b\u00a8\u0006\u0017"
    }
    d2 = {
        "com/ak/grab/Engine$probe$1$Try",
        "",
        "client",
        "",
        "lenient",
        "",
        "flat",
        "(Ljava/lang/String;ZZ)V",
        "getClient",
        "()Ljava/lang/String;",
        "getFlat",
        "()Z",
        "getLenient",
        "component1",
        "component2",
        "component3",
        "copy",
        "(Ljava/lang/String;ZZ)Lcom/ak/grab/Engine$probe$1$Try;",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final client:Ljava/lang/String;

.field private final flat:Z

.field private final lenient:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZZ)V
    .registers 4

    .line 873
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    iput-boolean p3, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/ak/grab/Engine$probe$1$Try;Ljava/lang/String;ZZILjava/lang/Object;)Lcom/ak/grab/Engine$probe$1$Try;
    .registers 6

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_6

    iget-object p1, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    :cond_6
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_c

    iget-boolean p2, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    :cond_c
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_12

    iget-boolean p3, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    :cond_12
    invoke-virtual {p0, p1, p2, p3}, Lcom/ak/grab/Engine$probe$1$Try;->copy(Ljava/lang/String;ZZ)Lcom/ak/grab/Engine$probe$1$Try;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    return v0
.end method

.method public final component3()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;ZZ)Lcom/ak/grab/Engine$probe$1$Try;
    .registers 5

    new-instance v0, Lcom/ak/grab/Engine$probe$1$Try;

    invoke-direct {v0, p1, p2, p3}, Lcom/ak/grab/Engine$probe$1$Try;-><init>(Ljava/lang/String;ZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/ak/grab/Engine$probe$1$Try;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/ak/grab/Engine$probe$1$Try;

    iget-object v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    iget-object v3, p1, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-boolean v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    iget-boolean v3, p1, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    if-eq v1, v3, :cond_1e

    return v2

    :cond_1e
    iget-boolean v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    iget-boolean p1, p1, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    if-eq v1, p1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public final getClient()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    return-object v0
.end method

.method public final getFlat()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    return v0
.end method

.method public final getLenient()Z
    .registers 2

    iget-boolean v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    return v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_a
    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lcom/ak/grab/Engine$probe$1$Try;->client:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/ak/grab/Engine$probe$1$Try;->lenient:Z

    iget-boolean v2, p0, Lcom/ak/grab/Engine$probe$1$Try;->flat:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Try(client="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", lenient="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
