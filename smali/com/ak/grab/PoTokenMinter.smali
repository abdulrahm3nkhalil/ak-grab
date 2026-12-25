.class public final Lcom/ak/grab/PoTokenMinter;
.super Ljava/lang/Object;
.source "PoTokenMinter.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ak/grab/PoTokenMinter$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPoTokenMinter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PoTokenMinter.kt\ncom/ak/grab/PoTokenMinter\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,330:1\n1#2:331\n766#3:332\n857#3,2:333\n1549#3:335\n1620#3,3:336\n*S KotlinDebug\n*F\n+ 1 PoTokenMinter.kt\ncom/ak/grab/PoTokenMinter\n*L\n277#1:332\n277#1:333,2\n277#1:335\n277#1:336,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000V\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u001a\u0018\u0000 =2\u00020\u0001:\u0001=B\u000f\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\u001b\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\u0006J\u0010\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u0008H\u0002J\u0010\u0010 \u001a\u00020\u00082\u0006\u0010!\u001a\u00020\u0008H\u0002J\u0010\u0010\"\u001a\u00020\u00082\u0006\u0010\u001f\u001a\u00020\u0008H\u0002J\u0008\u0010#\u001a\u00020$H\u0007J\u0010\u0010%\u001a\u00020$2\u0006\u0010&\u001a\u00020\u0008H\u0002J\u0008\u0010\'\u001a\u00020$H\u0002J\u0006\u0010(\u001a\u00020\u0014J\u0010\u0010)\u001a\u0004\u0018\u00010\u00082\u0006\u0010*\u001a\u00020\u0008J\u0010\u0010+\u001a\u00020$2\u0006\u0010,\u001a\u00020\u0008H\u0007J\u0018\u0010-\u001a\u00020$2\u0006\u0010.\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0008H\u0007J\u0018\u00100\u001a\u00020$2\u0006\u0010.\u001a\u00020\u00082\u0006\u0010,\u001a\u00020\u0008H\u0007J\u0010\u00101\u001a\u00020$2\u0006\u00102\u001a\u00020\u0008H\u0007J\u0010\u00103\u001a\u00020\u00082\u0006\u00104\u001a\u00020\u0008H\u0002J\u0018\u00105\u001a\u00020\u00082\u0006\u00106\u001a\u00020\u00082\u0006\u00107\u001a\u00020\u0008H\u0002J\u0008\u00108\u001a\u00020$H\u0002J\u0010\u00109\u001a\u00020\u00082\u0006\u0010:\u001a\u00020\u0008H\u0002J\u0010\u0010;\u001a\u00020\u00082\u0006\u0010/\u001a\u00020\u0008H\u0002J\u0008\u0010<\u001a\u0004\u0018\u00010\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\"\u0010\t\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0010\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00120\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0016\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00080\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\"\u0010\u0017\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u000bR\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006>"
    }
    d2 = {
        "Lcom/ak/grab/PoTokenMinter;",
        "",
        "app",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "expiryMs",
        "",
        "<set-?>",
        "",
        "lastError",
        "getLastError",
        "()Ljava/lang/String;",
        "main",
        "Landroid/os/Handler;",
        "nextId",
        "Ljava/util/concurrent/atomic/AtomicLong;",
        "pending",
        "Ljava/util/concurrent/ConcurrentHashMap;",
        "Ljava/util/concurrent/CountDownLatch;",
        "ready",
        "",
        "readyLatch",
        "results",
        "visitorData",
        "getVisitorData",
        "web",
        "Landroid/webkit/WebView;",
        "awaitReady",
        "timeoutSeconds",
        "b64ToBytes",
        "",
        "s",
        "base64ToU8",
        "b64",
        "descramble",
        "downloadAndRunBotguard",
        "",
        "fail",
        "msg",
        "fetchVisitorData",
        "isReady",
        "mint",
        "identifier",
        "onJsError",
        "error",
        "onMint",
        "requestId",
        "csv",
        "onMintError",
        "onRunBotguardResult",
        "botguardResponse",
        "parseChallenge",
        "raw",
        "post",
        "url",
        "body",
        "start",
        "stringToU8",
        "value",
        "u8ToBase64",
        "visitor",
        "Companion",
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
.field public static final Companion:Lcom/ak/grab/PoTokenMinter$Companion;

.field private static final GOOGLE_API_KEY:Ljava/lang/String; = "AIzaSyDyT5W0Jh49F30Pqqtyfdf7pDLFKLJoAnw"

.field private static final JS_NAME:Ljava/lang/String; = "PoTokenWebView"

.field private static final REQUEST_KEY:Ljava/lang/String; = "O43z0dpjhgX20SCx4KAo"

.field private static final TAG:Ljava/lang/String; = "AKPoToken"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.3"

.field private static volatile instance:Lcom/ak/grab/PoTokenMinter;


# instance fields
.field private final app:Landroid/content/Context;

.field private volatile expiryMs:J

.field private volatile lastError:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private final nextId:Ljava/util/concurrent/atomic/AtomicLong;

.field private final pending:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/concurrent/CountDownLatch;",
            ">;"
        }
    .end annotation
.end field

.field private volatile ready:Z

.field private final readyLatch:Ljava/util/concurrent/CountDownLatch;

.field private final results:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile visitorData:Ljava/lang/String;

.field private volatile web:Landroid/webkit/WebView;


# direct methods
.method public static synthetic $r8$lambda$4Prvf6e732_gIVbAdocSBIuI0dQ(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PoTokenMinter;->onRunBotguardResult$lambda$6(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$BXVVOP__XyDOswJi8reLwKURvNc(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/ak/grab/PoTokenMinter;->onRunBotguardResult$lambda$6$lambda$5(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V

    return-void
.end method

.method public static synthetic $r8$lambda$R4lvqaW13dNkg__DtLRAGSNwyVw(Lcom/ak/grab/PoTokenMinter;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/PoTokenMinter;->downloadAndRunBotguard$lambda$4(Lcom/ak/grab/PoTokenMinter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RZAfKVUfC1k-kCN7yzRrcGjlF-0(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/ak/grab/PoTokenMinter;->downloadAndRunBotguard$lambda$4$lambda$3(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$cEkOD4WN_WTut5naZl7A8FTj8b4(Lcom/ak/grab/PoTokenMinter;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/PoTokenMinter;->start$lambda$1(Lcom/ak/grab/PoTokenMinter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hB7Te469MyZ0HULyTRZO3g2WMcA(Lcom/ak/grab/PoTokenMinter;)V
    .registers 1

    invoke-static {p0}, Lcom/ak/grab/PoTokenMinter;->start$lambda$2(Lcom/ak/grab/PoTokenMinter;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uhTVY6ybV92516LRSSdP0jAd2Jg(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/ak/grab/PoTokenMinter;->mint$lambda$7(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/ak/grab/PoTokenMinter$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/ak/grab/PoTokenMinter$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/ak/grab/PoTokenMinter;->Companion:Lcom/ak/grab/PoTokenMinter$Companion;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->app:Landroid/content/Context;

    .line 51
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->main:Landroid/os/Handler;

    .line 52
    new-instance p1, Ljava/util/concurrent/CountDownLatch;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->readyLatch:Ljava/util/concurrent/CountDownLatch;

    .line 53
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->pending:Ljava/util/concurrent/ConcurrentHashMap;

    .line 54
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->results:Ljava/util/concurrent/ConcurrentHashMap;

    .line 55
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->nextId:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/ak/grab/PoTokenMinter;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/ak/grab/PoTokenMinter;
    .registers 1

    sget-object v0, Lcom/ak/grab/PoTokenMinter;->instance:Lcom/ak/grab/PoTokenMinter;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/ak/grab/PoTokenMinter;)V
    .registers 1

    sput-object p0, Lcom/ak/grab/PoTokenMinter;->instance:Lcom/ak/grab/PoTokenMinter;

    return-void
.end method

.method public static final synthetic access$start(Lcom/ak/grab/PoTokenMinter;)V
    .registers 1

    .line 27
    invoke-direct {p0}, Lcom/ak/grab/PoTokenMinter;->start()V

    return-void
.end method

.method private final b64ToBytes(Ljava/lang/String;)[B
    .registers 14

    const/16 v1, 0x2d

    const/16 v2, 0x2b

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    move-object v0, p1

    .line 299
    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0x5f

    const/16 v8, 0x2f

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    const/16 v2, 0x3d

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 300
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    const-string v0, "decode(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final base64ToU8(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 304
    invoke-direct {p0, p1}, Lcom/ak/grab/PoTokenMinter;->b64ToBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "new Uint8Array(["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 306
    array-length v1, p1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_20

    if-lez v2, :cond_16

    const/16 v3, 0x2c

    .line 307
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 308
    :cond_16
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_20
    const-string p1, "])"

    .line 310
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final descramble(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 292
    invoke-direct {p0, p1}, Lcom/ak/grab/PoTokenMinter;->b64ToBytes(Ljava/lang/String;)[B

    move-result-object p1

    .line 293
    array-length v0, p1

    new-array v0, v0, [B

    .line 294
    array-length v1, p1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    aget-byte v3, p1, v2

    add-int/lit8 v3, v3, 0x61

    and-int/lit16 v3, v3, 0xff

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_17
    new-instance p1, Ljava/lang/String;

    .line 295
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method

.method private static final downloadAndRunBotguard$lambda$4(Lcom/ak/grab/PoTokenMinter;)V
    .registers 5

    const-string v0, "\n                    try {\n                        data = "

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_7
    const-string v1, "https://www.youtube.com/api/jnn/v1/Create"

    .line 99
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "O43z0dpjhgX20SCx4KAo"

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/ak/grab/PoTokenMinter;->post(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 100
    invoke-direct {p0, v1}, Lcom/ak/grab/PoTokenMinter;->parseChallenge(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";\n                        runBotGuard(data).then(function (r) {\n                            window.webPoSignalOutput = r.webPoSignalOutput;\n                            PoTokenWebView.onRunBotguardResult(r.botguardResponse);\n                        }, function (e) {\n                            PoTokenWebView.onJsError(\'\' + e + \'\\n\' + (e && e.stack));\n                        });\n                    } catch (e) {\n                        PoTokenWebView.onJsError(\'\' + e + \'\\n\' + (e && e.stack));\n                    }\n                "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 113
    invoke-static {v0}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 114
    iget-object v1, p0, Lcom/ak/grab/PoTokenMinter;->main:Landroid/os/Handler;

    new-instance v2, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v0}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda5;-><init>(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_46
    .catchall {:try_start_7 .. :try_end_46} :catchall_47

    goto :goto_64

    :catchall_47
    move-exception v0

    .line 116
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_52

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_52
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "create: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ak/grab/PoTokenMinter;->fail(Ljava/lang/String;)V

    :goto_64
    return-void
.end method

.method private static final downloadAndRunBotguard$lambda$4$lambda$3(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;)V
    .registers 3

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$js"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 114
    iget-object p0, p0, Lcom/ak/grab/PoTokenMinter;->web:Landroid/webkit/WebView;

    if-eqz p0, :cond_12

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_12
    return-void
.end method

.method private final fail(Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/ak/grab/PoTokenMinter;->lastError:Ljava/lang/String;

    const-string v0, "AKPoToken"

    .line 89
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/ak/grab/PoTokenMinter;->readyLatch:Ljava/util/concurrent/CountDownLatch;

    .line 90
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private final fetchVisitorData()V
    .registers 8

    const-string v0, "AKPoToken"

    const-string v1, "visitor data: "

    .line 212
    :try_start_4
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://www.youtube.com/"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x3a98

    .line 213
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 214
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.3"

    .line 215
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Accept-Language"

    const-string v4, "en-US,en;q=0.9"

    .line 216
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const-string v4, "getInputStream(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v5, Ljava/io/Reader;

    instance-of v3, v5, Ljava/io/BufferedReader;

    if-eqz v3, :cond_45

    check-cast v5, Ljava/io/BufferedReader;

    goto :goto_4d

    :cond_45
    new-instance v3, Ljava/io/BufferedReader;

    const/16 v4, 0x2000

    invoke-direct {v3, v5, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v5, v3

    :goto_4d
    check-cast v5, Ljava/io/Closeable;
    :try_end_4f
    .catchall {:try_start_4 .. :try_end_4f} :catchall_ac

    :try_start_4f
    move-object v3, v5

    check-cast v3, Ljava/io/BufferedReader;

    check-cast v3, Ljava/io/Reader;

    invoke-static {v3}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3
    :try_end_58
    .catchall {:try_start_4f .. :try_end_58} :catchall_a5

    const/4 v4, 0x0

    :try_start_59
    invoke-static {v5, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 218
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 219
    new-instance v2, Lkotlin/text/Regex;

    const-string v5, "\"VISITOR_DATA\":\"([^\"]+)\""

    invoke-direct {v2, v5}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-static {v2, v3, v5, v6, v4}, Lkotlin/text/Regex;->find$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/text/MatchResult;

    move-result-object v2

    if-eqz v2, :cond_9f

    .line 221
    invoke-interface {v2}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lcom/ak/grab/PoTokenMinter;->visitorData:Ljava/lang/String;

    iget-object v2, p0, Lcom/ak/grab/PoTokenMinter;->visitorData:Ljava/lang/String;

    .line 222
    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v3, 0x18

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "..."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b2

    :cond_9f
    const-string v1, "visitor data not found in homepage"

    .line 224
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a4
    .catchall {:try_start_59 .. :try_end_a4} :catchall_ac

    goto :goto_b2

    :catchall_a5
    move-exception v1

    .line 217
    :try_start_a6
    throw v1
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a7

    :catchall_a7
    move-exception v2

    :try_start_a8
    invoke-static {v5, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_ac
    .catchall {:try_start_a8 .. :try_end_ac} :catchall_ac

    :catchall_ac
    move-exception v1

    const-string v2, "visitor data failed"

    .line 227
    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_b2
    return-void
.end method

.method private static final mint$lambda$7(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V
    .registers 6

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$u8"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 185
    iget-object p0, p0, Lcom/ak/grab/PoTokenMinter;->web:Landroid/webkit/WebView;

    if-eqz p0, :cond_3f

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n                try {\n                    var out = obtainPoToken(window.webPoSignalOutput, window.integrityToken, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ");\n                    PoTokenWebView.onMint(\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\', Array.prototype.join.call(out, \',\'));\n                } catch (e) {\n                    PoTokenWebView.onMintError(\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\', \'\' + e);\n                }\n                "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 193
    invoke-static {p1}, Lkotlin/text/StringsKt;->trimIndent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 185
    invoke-virtual {p0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_3f
    return-void
.end method

.method private static final onRunBotguardResult$lambda$6(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V
    .registers 10

    const-string v0, "$botguardResponse"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    :try_start_a
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    const-string v1, "O43z0dpjhgX20SCx4KAo"

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-virtual {p0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "toString(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "https://www.youtube.com/api/jnn/v1/GenerateIT"

    .line 131
    invoke-direct {p1, v0, p0}, Lcom/ak/grab/PoTokenMinter;->post(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 132
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 133
    invoke-virtual {v0, p0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    const-wide/16 v2, 0xe10

    .line 134
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONArray;->optLong(IJ)J

    move-result-wide v0

    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0x258

    sub-long v4, v0, v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    add-long/2addr v2, v4

    iput-wide v2, p1, Lcom/ak/grab/PoTokenMinter;->expiryMs:J

    .line 136
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p1, p0}, Lcom/ak/grab/PoTokenMinter;->base64ToU8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 137
    iget-object v2, p1, Lcom/ak/grab/PoTokenMinter;->main:Landroid/os/Handler;

    new-instance v3, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;

    invoke-direct {v3, p1, p0, v0, v1}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda6;-><init>(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_58
    .catchall {:try_start_a .. :try_end_58} :catchall_59

    goto :goto_76

    :catchall_59
    move-exception p0

    .line 144
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_64

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_64
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "integrity: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lcom/ak/grab/PoTokenMinter;->fail(Ljava/lang/String;)V

    :goto_76
    return-void
.end method

.method private static final onRunBotguardResult$lambda$6$lambda$5(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V
    .registers 7

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$u8"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_27

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.integrityToken = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ";"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_27
    const/4 p1, 0x1

    .line 139
    iput-boolean p1, p0, Lcom/ak/grab/PoTokenMinter;->ready:Z

    .line 140
    iget-object p0, p0, Lcom/ak/grab/PoTokenMinter;->readyLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 141
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "integrity token ready, ttl="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "s"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AKPoToken"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private final parseChallenge(Ljava/lang/String;)Ljava/lang/String;
    .registers 19

    .line 252
    new-instance v0, Lorg/json/JSONArray;

    move-object/from16 v1, p1

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 253
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    const-string v3, ""

    const/4 v4, 0x1

    if-le v1, v4, :cond_2e

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/String;

    if-eqz v1, :cond_2e

    .line 254
    new-instance v1, Lorg/json/JSONArray;

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "optString(...)"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v5, p0

    invoke-direct {v5, v0}, Lcom/ak/grab/PoTokenMinter;->descramble(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    goto :goto_36

    :cond_2e
    move-object/from16 v5, p0

    .line 256
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_15f

    .line 259
    :goto_36
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4f

    .line 262
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    move v7, v2

    :goto_41
    if-ge v7, v6, :cond_4f

    .line 263
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v8

    .line 264
    instance-of v9, v8, Ljava/lang/String;

    if-eqz v9, :cond_4c

    goto :goto_50

    :cond_4c
    add-int/lit8 v7, v7, 0x1

    goto :goto_41

    :cond_4f
    const/4 v8, 0x0

    .line 270
    :goto_50
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x3

    .line 271
    invoke-virtual {v1, v6, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x4

    .line 272
    invoke-virtual {v1, v9, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x5

    .line 273
    invoke-virtual {v1, v11, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-array v9, v9, [Lkotlin/Pair;

    const-string v12, "messageId"

    .line 275
    invoke-static {v12, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v9, v2

    const-string v2, "interpreterHash"

    invoke-static {v2, v7}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    aput-object v13, v9, v4

    const/4 v13, 0x2

    const-string v14, "program"

    .line 276
    invoke-static {v14, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    aput-object v15, v9, v13

    const-string v13, "globalName"

    invoke-static {v13, v11}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    aput-object v15, v9, v6

    .line 274
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .line 332
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .line 333
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_97
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_bd

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Lkotlin/Pair;

    .line 277
    invoke-virtual/range {v16 .. v16}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "<get-second>(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-nez v4, :cond_b9

    .line 333
    invoke-interface {v9, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_b9
    move-object/from16 v5, p0

    const/4 v4, 0x1

    goto :goto_97

    .line 334
    :cond_bd
    check-cast v9, Ljava/util/List;

    .line 332
    check-cast v9, Ljava/lang/Iterable;

    .line 335
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v9, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 336
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_d2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 337
    check-cast v6, Lkotlin/Pair;

    .line 277
    invoke-virtual {v6}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 337
    invoke-interface {v4, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d2

    .line 338
    :cond_e8
    check-cast v4, Ljava/util/List;

    .line 278
    move-object v5, v4

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    xor-int/2addr v5, v6

    if-nez v5, :cond_136

    .line 281
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 282
    invoke-virtual {v4, v12, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    check-cast v8, Ljava/lang/String;

    if-nez v8, :cond_108

    sget-object v8, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_108
    const-string v5, "privateDoNotAccessOrElseSafeScriptWrappedValue"

    invoke-virtual {v0, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v5, "interpreterJavascript"

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 284
    invoke-virtual {v4, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    invoke-virtual {v4, v14, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 286
    invoke-virtual {v4, v13, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v2, 0x7

    if-le v0, v2, :cond_127

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_127
    const-string v0, "clientExperimentsStateBlob"

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 288
    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "toString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 279
    :cond_136
    new-instance v0, Ljava/lang/IllegalStateException;

    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    const-string v1, ", "

    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0x3e

    const/4 v13, 0x0

    invoke-static/range {v5 .. v13}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "botguard challenge changed: missing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 257
    :cond_15f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "botguard challenge changed: no challenge array in the answer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private final post(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 232
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/net/HttpURLConnection;

    const-string v0, "POST"

    .line 233
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0x4e20

    .line 234
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 235
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 236
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.3"

    .line 237
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Accept"

    const-string v1, "application/json"

    .line 238
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "Content-Type"

    const-string v1, "application/json+protobuf"

    .line 239
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "x-goog-api-key"

    const-string v1, "AIzaSyDyT5W0Jh49F30Pqqtyfdf7pDLFKLJoAnw"

    .line 240
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "x-user-agent"

    const-string v1, "grpc-web-javascript/0.1"

    .line 241
    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    check-cast v0, Ljava/io/Closeable;

    :try_start_4a
    move-object v1, v0

    check-cast v1, Ljava/io/OutputStream;

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    const-string v2, "getBytes(...)"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/io/OutputStream;->write([B)V

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5d
    .catchall {:try_start_4a .. :try_end_5d} :catchall_d5

    const/4 p2, 0x0

    invoke-static {v0, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 243
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0x12c

    const/16 v2, 0xc8

    if-gt v2, v0, :cond_72

    if-ge v0, v1, :cond_72

    .line 244
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    goto :goto_76

    :cond_72
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v3

    :goto_76
    if-eqz v3, :cond_a8

    .line 245
    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v5, Ljava/io/Reader;

    instance-of v3, v5, Ljava/io/BufferedReader;

    if-eqz v3, :cond_88

    check-cast v5, Ljava/io/BufferedReader;

    goto :goto_90

    :cond_88
    new-instance v3, Ljava/io/BufferedReader;

    const/16 v4, 0x2000

    invoke-direct {v3, v5, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v5, v3

    :goto_90
    check-cast v5, Ljava/io/Closeable;

    :try_start_92
    move-object v3, v5

    check-cast v3, Ljava/io/BufferedReader;

    check-cast v3, Ljava/io/Reader;

    invoke-static {v3}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3
    :try_end_9b
    .catchall {:try_start_92 .. :try_end_9b} :catchall_a1

    invoke-static {v5, p2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-nez v3, :cond_aa

    goto :goto_a8

    :catchall_a1
    move-exception p1

    :try_start_a2
    throw p1
    :try_end_a3
    .catchall {:try_start_a2 .. :try_end_a3} :catchall_a3

    :catchall_a3
    move-exception p2

    invoke-static {v5, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2

    :cond_a8
    :goto_a8
    const-string v3, ""

    .line 246
    :cond_aa
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    if-gt v2, v0, :cond_b2

    if-ge v0, v1, :cond_b2

    return-object v3

    .line 247
    :cond_b2
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-static {v3, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_d5
    move-exception p1

    .line 242
    :try_start_d6
    throw p1
    :try_end_d7
    .catchall {:try_start_d6 .. :try_end_d7} :catchall_d7

    :catchall_d7
    move-exception p2

    invoke-static {v0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p2
.end method

.method private final start()V
    .registers 3

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->main:Landroid/os/Handler;

    .line 66
    new-instance v1, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda3;-><init>(Lcom/ak/grab/PoTokenMinter;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 84
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda4;-><init>(Lcom/ak/grab/PoTokenMinter;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static final start$lambda$1(Lcom/ak/grab/PoTokenMinter;)V
    .registers 11

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    :try_start_5
    new-instance v1, Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->app:Landroid/content/Context;

    invoke-direct {v1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 70
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.3"

    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 71
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBlockNetworkLoads(Z)V

    .line 72
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 73
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    const-string v0, "PoTokenWebView"

    .line 74
    invoke-virtual {v1, p0, v0}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    iput-object v1, p0, Lcom/ak/grab/PoTokenMinter;->web:Landroid/webkit/WebView;

    .line 76
    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "po_token.html"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "open(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_5b

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_63

    :cond_5b
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_63
    check-cast v3, Ljava/io/Closeable;
    :try_end_65
    .catchall {:try_start_5 .. :try_end_65} :catchall_96

    :try_start_65
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    check-cast v0, Ljava/io/Reader;

    invoke-static {v0}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v4
    :try_end_6e
    .catchall {:try_start_65 .. :try_end_6e} :catchall_8f

    const/4 v0, 0x0

    :try_start_6f
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v5, "</script>"

    const-string v6, "\nPoTokenWebView.downloadAndRunBotguard();</script>"

    const/4 v7, 0x0

    const/4 v8, 0x4

    const/4 v9, 0x0

    .line 77
    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->replaceFirst$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v2, "https://www.youtube.com"

    const-string v4, "text/html"

    const-string v5, "utf-8"

    const/4 v6, 0x0

    .line 78
    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "AKPoToken"

    const-string v1, "webview created, loading botguard page"

    .line 79
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8e
    .catchall {:try_start_6f .. :try_end_8e} :catchall_96

    goto :goto_b3

    :catchall_8f
    move-exception v0

    .line 76
    :try_start_90
    throw v0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_91

    :catchall_91
    move-exception v1

    :try_start_92
    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_96
    .catchall {:try_start_92 .. :try_end_96} :catchall_96

    :catchall_96
    move-exception v0

    .line 81
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_a1

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_a1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "webview: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/ak/grab/PoTokenMinter;->fail(Ljava/lang/String;)V

    :goto_b3
    return-void
.end method

.method private static final start$lambda$2(Lcom/ak/grab/PoTokenMinter;)V
    .registers 2

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    invoke-direct {p0}, Lcom/ak/grab/PoTokenMinter;->fetchVisitorData()V

    return-void
.end method

.method private final stringToU8(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 314
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v0, "getBytes(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 315
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "new Uint8Array(["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 316
    array-length v1, p1

    const/4 v2, 0x0

    :goto_14
    if-ge v2, v1, :cond_27

    if-lez v2, :cond_1d

    const/16 v3, 0x2c

    .line 317
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 318
    :cond_1d
    aget-byte v3, p1, v2

    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_27
    const-string p1, "])"

    .line 320
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "toString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method private final u8ToBase64(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 324
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v1, p1, [C

    const/16 p1, 0x2c

    const/4 v6, 0x0

    aput-char p1, v1, v6

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[CZIILjava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 325
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [B

    .line 326
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    :goto_1d
    if-ge v6, v1, :cond_3b

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v0, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_1d

    :cond_3b
    const/16 p1, 0xb

    .line 327
    invoke-static {v0, p1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    const-string v0, "encodeToString(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public final awaitReady(J)Z
    .registers 5

    .line 172
    invoke-virtual {p0}, Lcom/ak/grab/PoTokenMinter;->isReady()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->readyLatch:Ljava/util/concurrent/CountDownLatch;

    .line 173
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1, p2, v1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 174
    invoke-virtual {p0}, Lcom/ak/grab/PoTokenMinter;->isReady()Z

    move-result p1

    return p1
.end method

.method public final downloadAndRunBotguard()V
    .registers 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 97
    new-instance v0, Ljava/lang/Thread;

    .line 118
    new-instance v1, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda2;-><init>(Lcom/ak/grab/PoTokenMinter;)V

    .line 97
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 118
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final getLastError()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->lastError:Ljava/lang/String;

    return-object v0
.end method

.method public final getVisitorData()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->visitorData:Ljava/lang/String;

    return-object v0
.end method

.method public final isReady()Z
    .registers 5

    iget-boolean v0, p0, Lcom/ak/grab/PoTokenMinter;->ready:Z

    if-eqz v0, :cond_10

    .line 169
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/ak/grab/PoTokenMinter;->expiryMs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public final mint(Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "identifier"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v0, 0x19

    .line 179
    invoke-virtual {p0, v0, v1}, Lcom/ak/grab/PoTokenMinter;->awaitReady(J)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    return-object v1

    :cond_f
    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->nextId:Ljava/util/concurrent/atomic/AtomicLong;

    .line 180
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v2

    .line 181
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v4, 0x1

    invoke-direct {v0, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget-object v5, p0, Lcom/ak/grab/PoTokenMinter;->pending:Ljava/util/concurrent/ConcurrentHashMap;

    .line 182
    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    invoke-direct {p0, p1}, Lcom/ak/grab/PoTokenMinter;->stringToU8(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v4, p0, Lcom/ak/grab/PoTokenMinter;->main:Landroid/os/Handler;

    .line 184
    new-instance v5, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, p1, v2, v3}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda0;-><init>(Lcom/ak/grab/PoTokenMinter;Ljava/lang/String;J)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-wide/16 v4, 0x14

    .line 196
    sget-object p1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v4, v5, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p1

    if-nez p1, :cond_48

    iget-object p1, p0, Lcom/ak/grab/PoTokenMinter;->pending:Ljava/util/concurrent/ConcurrentHashMap;

    .line 197
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_48
    iget-object p1, p0, Lcom/ak/grab/PoTokenMinter;->results:Ljava/util/concurrent/ConcurrentHashMap;

    .line 200
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public final onJsError(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "error"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x190

    .line 123
    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "js: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/ak/grab/PoTokenMinter;->fail(Ljava/lang/String;)V

    return-void
.end method

.method public final onMint(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "requestId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "csv"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 152
    :try_start_a
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-object v1, p0, Lcom/ak/grab/PoTokenMinter;->results:Ljava/util/concurrent/ConcurrentHashMap;

    .line 153
    check-cast v1, Ljava/util/Map;

    invoke-direct {p0, p2}, Lcom/ak/grab/PoTokenMinter;->u8ToBase64(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_1e

    goto :goto_26

    :catchall_1e
    move-exception p2

    const-string v0, "AKPoToken"

    const-string v1, "mint parse failed"

    .line 155
    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_26
    iget-object p2, p0, Lcom/ak/grab/PoTokenMinter;->pending:Ljava/util/concurrent/ConcurrentHashMap;

    .line 157
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_3b
    return-void
.end method

.method public final onMintError(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "requestId"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "error"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mint error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AKPoToken"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x12c

    .line 163
    invoke-static {p2, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/ak/grab/PoTokenMinter;->lastError:Ljava/lang/String;

    iget-object p2, p0, Lcom/ak/grab/PoTokenMinter;->pending:Ljava/util/concurrent/ConcurrentHashMap;

    .line 164
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/concurrent/CountDownLatch;

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_3b
    return-void
.end method

.method public final onRunBotguardResult(Ljava/lang/String;)V
    .registers 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    const-string v0, "botguardResponse"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    new-instance v0, Ljava/lang/Thread;

    .line 146
    new-instance v1, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p0}, Lcom/ak/grab/PoTokenMinter$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lcom/ak/grab/PoTokenMinter;)V

    .line 128
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 146
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final visitor()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->visitorData:Ljava/lang/String;

    if-nez v0, :cond_7

    .line 204
    invoke-direct {p0}, Lcom/ak/grab/PoTokenMinter;->fetchVisitorData()V

    :cond_7
    iget-object v0, p0, Lcom/ak/grab/PoTokenMinter;->visitorData:Ljava/lang/String;

    return-object v0
.end method
