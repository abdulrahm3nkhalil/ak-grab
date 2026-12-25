.class public final Lcom/ak/grab/CookieDates;
.super Ljava/lang/Object;
.source "CookieDates.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0017\u0010\u0006\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0002\u0010\tJ\u0012\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0005R\u0014\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00050\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/ak/grab/CookieDates;",
        "",
        "()V",
        "PATTERNS",
        "",
        "",
        "epochSeconds",
        "",
        "raw",
        "(Ljava/lang/String;)Ljava/lang/Long;",
        "parse",
        "Ljava/util/Date;",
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


# static fields
.field public static final INSTANCE:Lcom/ak/grab/CookieDates;

.field private static final PATTERNS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/ak/grab/CookieDates;

    invoke-direct {v0}, Lcom/ak/grab/CookieDates;-><init>()V

    sput-object v0, Lcom/ak/grab/CookieDates;->INSTANCE:Lcom/ak/grab/CookieDates;

    const-string v1, "EEE, dd MMM yyyy HH:mm:ss zzz"

    const-string v2, "EEE, dd-MMM-yyyy HH:mm:ss zzz"

    const-string v3, "EEE, dd MMM yyyy HH:mm:ss z"

    const-string v4, "EEE dd MMM yyyy HH:mm:ss zzz"

    const-string v5, "EEEE, dd-MMM-yy HH:mm:ss zzz"

    const-string v6, "EEE MMM d HH:mm:ss yyyy"

    const-string v7, "EEE, dd MMM yyyy HH:mm:ss Z"

    const-string v8, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    .line 23
    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    .line 15
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/ak/grab/CookieDates;->PATTERNS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final epochSeconds(Ljava/lang/String;)Ljava/lang/Long;
    .registers 6

    .line 45
    invoke-virtual {p0, p1}, Lcom/ak/grab/CookieDates;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    return-object p1
.end method

.method public final parse(Ljava/lang/String;)Ljava/util/Date;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_e

    .line 28
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_e
    move-object p1, v0

    :goto_f
    if-nez p1, :cond_13

    const-string p1, ""

    .line 29
    :cond_13
    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_1d

    return-object v0

    :cond_1d
    sget-object v1, Lcom/ak/grab/CookieDates;->PATTERNS:Ljava/util/List;

    .line 30
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_23
    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 32
    :try_start_2f
    new-instance v3, Ljava/text/SimpleDateFormat;

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v3, v2, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    const/4 v2, 0x1

    .line 33
    invoke-virtual {v3, v2}, Ljava/text/SimpleDateFormat;->setLenient(Z)V

    .line 34
    new-instance v2, Ljava/text/ParsePosition;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Ljava/text/ParsePosition;-><init>(I)V

    .line 35
    invoke-virtual {v3, p1, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;Ljava/text/ParsePosition;)Ljava/util/Date;

    move-result-object v3

    if-eqz v3, :cond_23

    .line 36
    invoke-virtual {v2}, Ljava/text/ParsePosition;->getIndex()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4
    :try_end_4e
    .catchall {:try_start_2f .. :try_end_4e} :catchall_23

    if-ne v2, v4, :cond_23

    return-object v3

    :cond_51
    return-object v0
.end method
