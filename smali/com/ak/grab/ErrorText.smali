.class public final Lcom/ak/grab/ErrorText;
.super Ljava/lang/Object;
.source "ErrorText.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u0016\u0010\u0006\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\u000b\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\u000c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u000e\u0010\r\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0004J\u0012\u0010\u000e\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0004H\u0002\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/ak/grab/ErrorText;",
        "",
        "()V",
        "appUpdate",
        "",
        "raw",
        "clip",
        "text",
        "max",
        "",
        "engineStart",
        "engineUpdate",
        "mp3",
        "of",
        "usableReason",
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
.field public static final INSTANCE:Lcom/ak/grab/ErrorText;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/ak/grab/ErrorText;

    invoke-direct {v0}, Lcom/ak/grab/ErrorText;-><init>()V

    sput-object v0, Lcom/ak/grab/ErrorText;->INSTANCE:Lcom/ak/grab/ErrorText;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final usableReason(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 20
    invoke-virtual {p0, p1}, Lcom/ak/grab/ErrorText;->of(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "."

    const/4 v1, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 21
    invoke-static {p1, v0, v1, v2, v3}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v4, 0x5a

    if-gt v0, v4, :cond_4a

    .line 22
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const-string v4, "Exception"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x1

    invoke-static {v0, v4, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_4a

    const-string v4, "The engine could not finish"

    .line 23
    invoke-static {p1, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4a

    const-string v4, "Download failed"

    .line 24
    invoke-static {p1, v4, v1, v2, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    const-string v1, "link"

    .line 25
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_4a

    const-string v1, "page"

    .line 26
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v5}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object p1, v3

    :goto_4b
    return-object p1
.end method


# virtual methods
.method public final appUpdate(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0, p1}, Lcom/ak/grab/ErrorText;->usableReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    const-string p1, "Try again in a minute."

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The update download failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final clip(Ljava/lang/String;I)Ljava/lang/String;
    .registers 9

    const-string v0, "text"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, p2, :cond_52

    const/16 v0, 0x8

    if-ge p2, v0, :cond_1a

    goto :goto_52

    :cond_1a
    add-int/lit8 v0, p2, -0x1

    .line 61
    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 62
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/16 v1, 0x20

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v0

    .line 63
    div-int/lit8 p2, p2, 0x2

    if-lt v0, p2, :cond_35

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    .line 64
    :cond_35
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u2026"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_52
    :goto_52
    return-object p1
.end method

.method public final engineStart(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-direct {p0, p1}, Lcom/ak/grab/ErrorText;->usableReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    const-string p1, "Update the engine from OPTIONS and try again."

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The engine did not start. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final engineUpdate(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 32
    invoke-direct {p0, p1}, Lcom/ak/grab/ErrorText;->usableReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    const-string p1, "Try again in a minute."

    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "The engine update failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public final mp3(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    invoke-direct {p0, p1}, Lcom/ak/grab/ErrorText;->usableReason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_21

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not convert that file. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " Your file still plays: use Share or Open."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_23

    :cond_21
    const-string p1, "Could not convert that file. Your file still plays: use Share or Open."

    :goto_23
    return-object p1
.end method

.method public final of(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    const-string v0, "raw"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    check-cast p1, Ljava/lang/CharSequence;

    .line 70
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)^\\s*ERROR:\\s*"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    .line 74
    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "(?i)\\[[a-z0-9_]+\\]\\s*(?:[A-Za-z0-9_-]+:\\s*)?"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 75
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "toLowerCase(...)"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    check-cast v0, Ljava/lang/CharSequence;

    const-string v3, "sign in to confirm"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3db

    const-string v3, "not a bot"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_47

    goto/16 :goto_3db

    :cond_47
    const-string v3, "requested format is not available"

    .line 79
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d8

    const-string v3, "requested format not available"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5d

    goto/16 :goto_3d8

    :cond_5d
    const-string v3, "members-only"

    .line 81
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d5

    const-string v3, "members only"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d5

    const-string v3, "join this channel"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d5

    const-string v3, "channel members"

    .line 82
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_87

    goto/16 :goto_3d5

    :cond_87
    const-string v3, "will begin in"

    .line 84
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d2

    const-string v3, "premiere"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d2

    const-string v3, "live event"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3d2

    const-string v3, "this live event"

    .line 85
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b1

    goto/16 :goto_3d2

    :cond_b1
    const-string v3, "only available to music premium"

    .line 87
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3cf

    const-string v3, "music premium"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c7

    goto/16 :goto_3cf

    :cond_c7
    const-string v3, "requires payment"

    .line 89
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3cc

    const-string v3, "pay to watch"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3cc

    const-string v3, "rental"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e7

    goto/16 :goto_3cc

    :cond_e7
    const-string v3, "confirm your age"

    .line 91
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c9

    const-string v3, "age-restricted"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c9

    const-string v3, "age restricted"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c9

    const-string v3, "inappropriate for some users"

    .line 92
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_111

    goto/16 :goto_3c9

    :cond_111
    const-string v3, "po token"

    .line 94
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c6

    const-string v3, "missing_pot"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_127

    goto/16 :goto_3c6

    :cond_127
    const-string v3, "unsupported url"

    .line 96
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_135

    const-string p1, "This link is not supported."

    goto/16 :goto_3dd

    :cond_135
    const-string v3, "private video"

    .line 97
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c3

    const-string v3, "login required"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c3

    const-string v3, "sign in"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c3

    const-string v3, "requires authentication"

    .line 98
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c3

    const-string v3, "cookies"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_169

    goto/16 :goto_3c3

    :cond_169
    const-string v3, "not available in your country"

    .line 100
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c0

    const-string v3, "geo"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_189

    const-string v3, "blocked"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_189

    goto/16 :goto_3c0

    :cond_189
    const-string v3, "video unavailable"

    .line 102
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bd

    const-string v3, "this video is not available"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bd

    const-string v3, "has been removed"

    .line 103
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bd

    const-string v3, "no longer available"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3bd

    const-string v3, "http error 410"

    .line 104
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1bd

    goto/16 :goto_3bd

    :cond_1bd
    const-string v3, "http error 429"

    .line 106
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3ba

    const-string v3, "too many requests"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3ba

    const-string v3, "rate limit"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3ba

    const-string v3, "rate-limit"

    .line 107
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1e7

    goto/16 :goto_3ba

    :cond_1e7
    const-string v3, "http error 5"

    .line 111
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f5

    const-string p1, "The site is having trouble right now. Try again in a minute."

    goto/16 :goto_3dd

    :cond_1f5
    const-string v3, "no address associated"

    .line 116
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    const-string v7, "Network problem. Check the connection and try again."

    if-nez v3, :cond_3b8

    const-string v3, "name or service not known"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "name resolution"

    .line 117
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "getaddrinfo"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "urlopen error"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "network is unreachable"

    .line 118
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "connection refused"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "connection reset"

    .line 119
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "unable to resolve host"

    move-object v8, v3

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_254

    goto/16 :goto_3b8

    :cond_254
    const-string v8, "unparseable date"

    .line 121
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3b5

    const-string v8, "parse error"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3b5

    const-string v8, "unable to extract"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_274

    goto/16 :goto_3b5

    :cond_274
    const-string v8, "http error 404"

    .line 123
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3b2

    const-string v8, "not found"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_28a

    goto/16 :goto_3b2

    :cond_28a
    const-string v8, "unable to download"

    .line 124
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3af

    const-string v8, "http error 403"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2a0

    goto/16 :goto_3af

    :cond_2a0
    const-string v8, "no space"

    .line 126
    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3ac

    const-string v8, "enospc"

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v0, v8, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2b6

    goto/16 :goto_3ac

    .line 127
    :cond_2b6
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "network"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "timed out"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3b8

    const-string v3, "connection"

    .line 128
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2de

    goto/16 :goto_3b8

    :cond_2de
    const-string v3, "ssl"

    .line 129
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a9

    const-string v3, "certificate"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2f4

    goto/16 :goto_3a9

    :cond_2f4
    const-string v3, "ffmpeg"

    .line 130
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a6

    const-string v3, "merge"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_30a

    goto/16 :goto_3a6

    :cond_30a
    const-string v3, "conversion failed"

    .line 133
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a3

    const-string v3, "postprocessing"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_320

    goto/16 :goto_3a3

    :cond_320
    const-string v3, "file not found"

    .line 135
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32e

    const-string p1, "The download finished but the file was not found."

    goto/16 :goto_3dd

    :cond_32e
    const-string v3, "permission denied"

    .line 136
    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a0

    const-string v3, "eacces"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a0

    const-string v3, "read-only file system"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v0, v3, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34d

    goto :goto_3a0

    .line 138
    :cond_34d
    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_357

    const-string p1, "Download failed for an unknown reason."

    goto/16 :goto_3dd

    :cond_357
    const-string v0, "Exception"

    .line 139
    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39d

    const-string v0, "Error:"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39d

    const-string v0, "Traceback"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0, v4, v5, v6}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_376

    goto :goto_39d

    .line 142
    :cond_376
    new-instance v0, Lkotlin/text/Regex;

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    .line 143
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(?i)^\\[[a-z0-9_]+\\]\\s*(?:[A-Za-z0-9_-]+:\\s*)?"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 144
    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0xc8

    .line 145
    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    goto :goto_3dd

    :cond_39d
    :goto_39d
    const-string p1, "The engine could not finish this link. Try again."

    goto :goto_3dd

    :cond_3a0
    :goto_3a0
    const-string p1, "The app could not save into Downloads. Check the storage permission and try again."

    goto :goto_3dd

    :cond_3a3
    :goto_3a3
    const-string p1, "The file could not be converted on the phone. Try again, or save it as it comes."

    goto :goto_3dd

    :cond_3a6
    :goto_3a6
    const-string p1, "The video and audio could not be joined. Try again, or pick a quality that comes as one file."

    goto :goto_3dd

    :cond_3a9
    :goto_3a9
    const-string p1, "A secure connection failed. Try again."

    goto :goto_3dd

    :cond_3ac
    :goto_3ac
    const-string p1, "The phone is out of space. Free some up and try again."

    goto :goto_3dd

    :cond_3af
    :goto_3af
    const-string p1, "The server refused the download. Update the engine and try again."

    goto :goto_3dd

    :cond_3b2
    :goto_3b2
    const-string p1, "This page is gone."

    goto :goto_3dd

    :cond_3b5
    :goto_3b5
    const-string p1, "The page could not be read. Update the engine and try again."

    goto :goto_3dd

    :cond_3b8
    :goto_3b8
    move-object p1, v7

    goto :goto_3dd

    :cond_3ba
    :goto_3ba
    const-string p1, "The site is rate-limiting. Wait a minute and try again."

    goto :goto_3dd

    :cond_3bd
    :goto_3bd
    const-string p1, "This video is gone or unavailable."

    goto :goto_3dd

    :cond_3c0
    :goto_3c0
    const-string p1, "This video is not available in this region."

    goto :goto_3dd

    :cond_3c3
    :goto_3c3
    const-string p1, "This content needs a sign-in. Sign in from OPTIONS and try again."

    goto :goto_3dd

    :cond_3c6
    :goto_3c6
    const-string p1, "YouTube needed a fresh token. Tap DOWNLOAD again."

    goto :goto_3dd

    :cond_3c9
    :goto_3c9
    const-string p1, "This video is age-restricted. Sign in from OPTIONS and try again."

    goto :goto_3dd

    :cond_3cc
    :goto_3cc
    const-string p1, "This one is paid content. The app cannot fetch it."

    goto :goto_3dd

    :cond_3cf
    :goto_3cf
    const-string p1, "This track is for YouTube Music Premium members."

    goto :goto_3dd

    :cond_3d2
    :goto_3d2
    const-string p1, "This video has not started yet. Try again once it is live."

    goto :goto_3dd

    :cond_3d5
    :goto_3d5
    const-string p1, "This video is for channel members. Sign in from OPTIONS and try again."

    goto :goto_3dd

    :cond_3d8
    :goto_3d8
    const-string p1, "That quality is not offered for this link any more. Pick another quality and try again."

    goto :goto_3dd

    :cond_3db
    :goto_3db
    const-string p1, "YouTube wants a sign-in before it serves this one. Sign in from OPTIONS and try again."

    :goto_3dd
    return-object p1
.end method
