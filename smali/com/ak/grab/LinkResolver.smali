.class public final Lcom/ak/grab/LinkResolver;
.super Ljava/lang/Object;
.source "LinkResolver.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/LinkResolver$Hop;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u0013B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J \u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bJ\u000e\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0006J\u000e\u0010\u000f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u0006J$\u0010\u0010\u001a\u0010\u0012\u0004\u0012\u00020\u0006\u0012\u0006\u0012\u0004\u0018\u00010\u00060\u00112\u0006\u0010\u0012\u001a\u00020\u00062\u0006\u0010\n\u001a\u00020\u000bR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/ak/grab/LinkResolver;",
        "",
        "()V",
        "SHORT",
        "Lkotlin/text/Regex;",
        "follow",
        "",
        "start",
        "maxHops",
        "",
        "hop",
        "Lcom/ak/grab/LinkResolver$Hop;",
        "isBareHome",
        "",
        "u",
        "isShortLink",
        "resolve",
        "Lkotlin/Pair;",
        "raw",
        "Hop",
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
.field public static final INSTANCE:Lcom/ak/grab/LinkResolver;

.field private static final SHORT:Lkotlin/text/Regex;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/LinkResolver;

    invoke-direct {v0}, Lcom/ak/grab/LinkResolver;-><init>()V

    sput-object v0, Lcom/ak/grab/LinkResolver;->INSTANCE:Lcom/ak/grab/LinkResolver;

    .line 17
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)^https?://(pin\\.it|www\\.pin\\.it|bit\\.ly|t\\.co|tinyurl\\.com|goo\\.gl)/"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/ak/grab/LinkResolver;->SHORT:Lkotlin/text/Regex;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic follow$default(Lcom/ak/grab/LinkResolver;Ljava/lang/String;ILcom/ak/grab/LinkResolver$Hop;ILjava/lang/Object;)Ljava/lang/String;
    .registers 6

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_5

    const/4 p2, 0x6

    .line 25
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lcom/ak/grab/LinkResolver;->follow(Ljava/lang/String;ILcom/ak/grab/LinkResolver$Hop;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final follow(Ljava/lang/String;ILcom/ak/grab/LinkResolver$Hop;)Ljava/lang/String;
    .registers 10

    const-string v0, "start"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hop"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_16
    if-ge v1, p2, :cond_66

    .line 29
    :try_start_18
    invoke-interface {p3, p1}, Lcom/ak/grab/LinkResolver$Hop;->open(Ljava/lang/String;)Lkotlin/Pair;

    move-result-object v2
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_63

    .line 33
    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 34
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v4, 0x12c

    if-gt v4, v3, :cond_62

    const/16 v4, 0x190

    if-ge v3, v4, :cond_62

    .line 35
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    if-eqz v3, :cond_62

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_62

    :cond_40
    const/4 v3, 0x2

    const/4 v4, 0x0

    const-string v5, "http"

    .line 36
    invoke-static {v2, v5, v0, v3, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4c

    move-object p1, v2

    goto :goto_5f

    :cond_4c
    new-instance v3, Ljava/net/URL;

    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4, v2}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "toString(...)"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_62
    :goto_62
    return-object p1

    .line 31
    :catchall_63
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_66
    return-object p1
.end method

.method public final isBareHome(Ljava/lang/String;)Z
    .registers 4

    const-string v0, "u"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^https?://[^/]+/?$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public final isShortLink(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "u"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/ak/grab/LinkResolver;->SHORT:Lkotlin/text/Regex;

    .line 22
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-virtual {v0, p1}, Lkotlin/text/Regex;->containsMatchIn(Ljava/lang/CharSequence;)Z

    move-result p1

    return p1
.end method

.method public final resolve(Ljava/lang/String;Lcom/ak/grab/LinkResolver$Hop;)Lkotlin/Pair;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/ak/grab/LinkResolver$Hop;",
            ")",
            "Lkotlin/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hop"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 50
    invoke-virtual {p0, p1}, Lcom/ak/grab/LinkResolver;->isShortLink(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2d

    .line 51
    invoke-virtual {p0, p1}, Lcom/ak/grab/LinkResolver;->isBareHome(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_28

    const-string p2, "This link only opens the site\'s home page, not a post. Share the post itself."

    invoke-static {p1, p2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    goto :goto_2c

    .line 52
    :cond_28
    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    :goto_2c
    return-object p1

    :cond_2d
    const/4 v0, 0x6

    .line 54
    invoke-virtual {p0, p1, v0, p2}, Lcom/ak/grab/LinkResolver;->follow(Ljava/lang/String;ILcom/ak/grab/LinkResolver$Hop;)Ljava/lang/String;

    move-result-object p1

    .line 56
    invoke-virtual {p0, p1}, Lcom/ak/grab/LinkResolver;->isBareHome(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3b

    const-string v1, "That short link no longer points at a post. Share the post itself."

    goto :goto_43

    .line 57
    :cond_3b
    invoke-virtual {p0, p1}, Lcom/ak/grab/LinkResolver;->isShortLink(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_43

    const-string v1, "That short link could not be opened. Share the post itself."

    .line 60
    :cond_43
    :goto_43
    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object p1

    return-object p1
.end method
