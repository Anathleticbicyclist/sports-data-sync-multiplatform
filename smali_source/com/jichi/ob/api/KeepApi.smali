.class public final Lcom/jichi/ob/api/KeepApi;
.super Ljava/lang/Object;
.source "KeepApi.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jichi/ob/api/KeepApi$Companion;,
        Lcom/jichi/ob/api/KeepApi$LoginResult;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKeepApi.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,785:1\n1#2:786\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000j\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0010\u0013\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u0006\n\u0002\u0008\u0010\u0018\u0000 J2\u00020\u0001:\u0002JKB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\t\u001a\u0004\u0018\u00010\n2\u0006\u0010\u000b\u001a\u00020\u00072\u0006\u0010\u000c\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\rJ\u0016\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u0011J\u0018\u0010\u0012\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0010\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u0011J\u001a\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u00072\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0007J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\nH\u0086@\u00a2\u0006\u0002\u0010\u0016J,\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u00182\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u001bH\u0086@\u00a2\u0006\u0002\u0010\u001dJ\u0010\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020 H\u0002J\u001e\u0010!\u001a\u00020\"2\u0006\u0010\u0010\u001a\u00020\u00072\u0006\u0010#\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\rJ\u0016\u0010$\u001a\u0008\u0012\u0004\u0012\u00020%0\u00182\u0006\u0010&\u001a\u00020\u0007H\u0002J\u0016\u0010\'\u001a\u0008\u0012\u0004\u0012\u00020%0\u00182\u0006\u0010&\u001a\u00020\u0007H\u0002J\u001e\u0010(\u001a\u0008\u0012\u0004\u0012\u00020%0\u00182\u0006\u0010)\u001a\u00020\"2\u0006\u0010*\u001a\u00020\u0007H\u0002J\u0016\u0010+\u001a\u0008\u0012\u0004\u0012\u00020%0\u00182\u0006\u0010,\u001a\u00020\u0007H\u0002J\u0010\u0010-\u001a\u00020\"2\u0006\u0010.\u001a\u00020\u0007H\u0002J\"\u0010/\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u0006\u0010*\u001a\u00020\u0007H\u0002J*\u00101\u001a\u00020\u001b2\u0018\u00102\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u0006\u00103\u001a\u00020 H\u0002J*\u00104\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u0006\u0010*\u001a\u00020\u00072\u0006\u00105\u001a\u00020 H\u0002J*\u00106\u001a\u00020\u001b2\u0018\u00107\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u0006\u00103\u001a\u00020 H\u0002J\u00d8\u0001\u00108\u001a\u00020\"2\u000c\u00109\u001a\u0008\u0012\u0004\u0012\u00020%0\u00182\u0006\u00105\u001a\u00020 2\u0008\u0008\u0002\u0010:\u001a\u00020\u00072\u0008\u0008\u0002\u0010;\u001a\u00020<2\u0008\u0008\u0002\u0010=\u001a\u00020 2\u0008\u0008\u0002\u0010>\u001a\u00020<2\u0008\u0008\u0002\u0010?\u001a\u00020\u001b2\u0008\u0008\u0002\u0010@\u001a\u00020\u001b2\u0008\u0008\u0002\u0010A\u001a\u00020\u00072\u001a\u0008\u0002\u00102\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u001a\u0008\u0002\u0010B\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020 \u0012\u0004\u0012\u00020\u001b000\u00182\u0008\u0008\u0002\u0010C\u001a\u00020<2\u0008\u0008\u0002\u0010D\u001a\u00020 2\u0008\u0008\u0002\u0010E\u001a\u00020<2\u0008\u0008\u0002\u0010F\u001a\u00020<2\u0008\u0008\u0002\u0010G\u001a\u00020\u001b2\u0008\u0008\u0002\u0010H\u001a\u00020<H\u0002J\u0010\u0010I\u001a\u00020\u00072\u0006\u0010\u001f\u001a\u00020 H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006L"
    }
    d2 = {
        "Lcom/jichi/ob/api/KeepApi;",
        "",
        "<init>",
        "()V",
        "client",
        "Lokhttp3/OkHttpClient;",
        "lastMobile",
        "",
        "lastPassword",
        "login",
        "Lcom/jichi/ob/api/KeepApi$LoginResult;",
        "mobile",
        "password",
        "(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "validateToken",
        "",
        "token",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getUsername",
        "restoreCredentials",
        "",
        "reLoginIfNeeded",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getActivities",
        "",
        "Lcom/jichi/ob/model/ActivityRecord;",
        "skip",
        "",
        "limit",
        "(Ljava/lang/String;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "formatTime",
        "ms",
        "",
        "downloadGpx",
        "",
        "runId",
        "decodeGeoPoints",
        "",
        "text",
        "decodeRunmap",
        "decodeRunmapZlib",
        "raw",
        "b64",
        "parsePoints",
        "jsonStr",
        "base64Decode",
        "s",
        "decodeHeartRateCurve",
        "Lkotlin/Pair;",
        "findHrAt",
        "hrCurve",
        "relSeconds",
        "decodeStepPoints",
        "startTimeMs",
        "findCadAt",
        "cadCurve",
        "buildGpx",
        "points",
        "sportType",
        "metaDistance",
        "",
        "metaDuration",
        "metaCalorie",
        "metaAvgHr",
        "metaMaxHr",
        "dataType",
        "cadenceCurve",
        "avgStepFreq",
        "metaSteps",
        "metaUplift",
        "metaClimbDist",
        "metaAvgPace",
        "metaAvgSpeed",
        "formatGpxTime",
        "Companion",
        "LoginResult",
        "app_devRelease"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/jichi/ob/api/KeepApi$Companion;

.field private static final FORM_MEDIA:Ljava/lang/String; = "application/x-www-form-urlencoded;charset=utf-8"

.field private static final KEEP_GEO_IV:[B

.field private static final KEEP_GEO_KEY:[B

.field private static final KEEP_TYPES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LIST_API:Ljava/lang/String; = "https://api.gotokeep.com/pd/v3/stats/detail"

.field private static final LOGIN_URL:Ljava/lang/String; = "https://api.gotokeep.com/v1.1/users/login"

.field private static final LOG_API:Ljava/lang/String; = "https://api.gotokeep.com/pd/v3/runninglog"

.field private static final MAX_PAGES_PER_TYPE:I = 0x3c

.field private static final PAGE_INTERVAL_MS:J = 0x15eL

.field private static final TAG:Ljava/lang/String; = "KeepApi"

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:78.0) Gecko/20100101 Firefox/78.0"


# instance fields
.field private final client:Lokhttp3/OkHttpClient;

.field private lastMobile:Ljava/lang/String;

.field private lastPassword:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/jichi/ob/api/KeepApi$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jichi/ob/api/KeepApi$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jichi/ob/api/KeepApi;->Companion:Lcom/jichi/ob/api/KeepApi$Companion;

    .line 43
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "running"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "cycling"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "hiking"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "training"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/api/KeepApi;->KEEP_TYPES:Ljava/util/Set;

    .line 49
    const-string v0, "56fe59;82g:d873c"

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/jichi/ob/api/KeepApi;->KEEP_GEO_KEY:[B

    .line 50
    const-string v0, "2346892432920300"

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/jichi/ob/api/KeepApi;->KEEP_GEO_IV:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    nop

    .line 53
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    .line 54
    const-wide/16 v1, 0x1e

    sget-object v3, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 55
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x3c

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 56
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 57
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 58
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/jichi/ob/api/KeepApi;->client:Lokhttp3/OkHttpClient;

    .line 33
    return-void
.end method

.method public static final synthetic access$buildGpx(Lcom/jichi/ob/api/KeepApi;Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)[B
    .registers 28
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "points"    # Ljava/util/List;
    .param p2, "startTimeMs"    # J
    .param p4, "sportType"    # Ljava/lang/String;
    .param p5, "metaDistance"    # D
    .param p7, "metaDuration"    # J
    .param p9, "metaCalorie"    # D
    .param p11, "metaAvgHr"    # I
    .param p12, "metaMaxHr"    # I
    .param p13, "dataType"    # Ljava/lang/String;
    .param p14, "hrCurve"    # Ljava/util/List;
    .param p15, "cadenceCurve"    # Ljava/util/List;
    .param p16, "avgStepFreq"    # D
    .param p18, "metaSteps"    # J
    .param p20, "metaUplift"    # D
    .param p22, "metaClimbDist"    # D
    .param p24, "metaAvgPace"    # I
    .param p25, "metaAvgSpeed"    # D

    .line 33
    invoke-direct/range {p0 .. p26}, Lcom/jichi/ob/api/KeepApi;->buildGpx(Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)[B

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$decodeGeoPoints(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "text"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0, p1}, Lcom/jichi/ob/api/KeepApi;->decodeGeoPoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$decodeHeartRateCurve(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "b64"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0, p1}, Lcom/jichi/ob/api/KeepApi;->decodeHeartRateCurve(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$decodeRunmap(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "text"    # Ljava/lang/String;

    .line 33
    invoke-direct {p0, p1}, Lcom/jichi/ob/api/KeepApi;->decodeRunmap(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$decodeStepPoints(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;J)Ljava/util/List;
    .registers 5
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "b64"    # Ljava/lang/String;
    .param p2, "startTimeMs"    # J

    .line 33
    invoke-direct {p0, p1, p2, p3}, Lcom/jichi/ob/api/KeepApi;->decodeStepPoints(Ljava/lang/String;J)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$formatTime(Lcom/jichi/ob/api/KeepApi;J)Ljava/lang/String;
    .registers 4
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "ms"    # J

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi;->formatTime(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$getClient$p(Lcom/jichi/ob/api/KeepApi;)Lokhttp3/OkHttpClient;
    .registers 2
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;

    .line 33
    iget-object v0, p0, Lcom/jichi/ob/api/KeepApi;->client:Lokhttp3/OkHttpClient;

    return-object v0
.end method

.method public static final synthetic access$getKEEP_TYPES$cp()Ljava/util/Set;
    .registers 1

    .line 33
    sget-object v0, Lcom/jichi/ob/api/KeepApi;->KEEP_TYPES:Ljava/util/Set;

    return-object v0
.end method

.method public static final synthetic access$getLastMobile$p(Lcom/jichi/ob/api/KeepApi;)Ljava/lang/String;
    .registers 2
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;

    .line 33
    iget-object v0, p0, Lcom/jichi/ob/api/KeepApi;->lastMobile:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getLastPassword$p(Lcom/jichi/ob/api/KeepApi;)Ljava/lang/String;
    .registers 2
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;

    .line 33
    iget-object v0, p0, Lcom/jichi/ob/api/KeepApi;->lastPassword:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$setLastMobile$p(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)V
    .registers 2
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "<set-?>"    # Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi;->lastMobile:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$setLastPassword$p(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)V
    .registers 2
    .param p0, "$this"    # Lcom/jichi/ob/api/KeepApi;
    .param p1, "<set-?>"    # Ljava/lang/String;

    .line 33
    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi;->lastPassword:Ljava/lang/String;

    return-void
.end method

.method private final base64Decode(Ljava/lang/String;)[B
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 578
    nop

    .line 579
    :try_start_1
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 578
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_17} :catch_18

    goto :goto_1d

    .line 580
    :catch_18
    move-exception v0

    .line 581
    .local v0, "<unused var>":Ljava/lang/Exception;
    const/4 v1, 0x0

    new-array v1, v1, [B

    move-object v0, v1

    .line 582
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_1d
    return-object v0
.end method

.method private final buildGpx(Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)[B
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[D>;J",
            "Ljava/lang/String;",
            "DJDII",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;DJDDID)[B"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p14

    move-object/from16 v2, p15

    .line 662
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<gpx creator=\"jichiOB\" version=\"1.1\" xmlns=\"http://www.topografix.com/GPX/1/1\" xmlns:gpxtpx=\"http://www.garmin.com/xmlschemas/TrackPointExtension/v1\" xmlns:gpxtrkx=\"http://www.garmin.com/xmlschemas/TrackStatsExtension/v1\" xmlns:jichi=\"http://jichi.ob\">\n  <trk><name>from keep - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 665
    move-object/from16 v4, p13

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    move-object/from16 v4, p4

    :cond_0
    check-cast v4, Ljava/lang/String;

    .line 666
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</name><type>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v5, p4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</type><trkseg>\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 667
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    const/4 v6, 0x0

    .line 668
    aget-wide v7, v5, v6

    const/4 v9, 0x1

    aget-wide v10, v5, v9

    const/4 v12, 0x2

    aget-wide v12, v5, v12

    double-to-long v12, v12

    const/4 v14, 0x3

    aget-wide v14, v5, v14

    const-wide/16 v16, 0x0

    cmp-long v5, v12, v16

    const/16 v6, 0x3e8

    if-gtz v5, :cond_1

    move-wide/from16 p5, v10

    move-wide/from16 v12, v16

    goto :goto_2

    :cond_1
    const-wide v18, 0x174876e800L

    cmp-long v5, v12, v18

    if-ltz v5, :cond_2

    move-wide/from16 p5, v10

    goto :goto_2

    :cond_2
    const-wide/32 v18, 0x3b9aca00

    cmp-long v5, v12, v18

    if-ltz v5, :cond_3

    move-wide/from16 p5, v10

    int-to-long v9, v6

    mul-long/2addr v12, v9

    goto :goto_2

    :cond_3
    move-wide/from16 p5, v10

    const-wide/32 v9, 0x5f5e100

    cmp-long v5, v12, v9

    if-ltz v5, :cond_4

    goto :goto_1

    :cond_4
    int-to-long v9, v6

    mul-long/2addr v12, v9

    :goto_1
    add-long v12, p2, v12

    :goto_2
    cmp-long v5, v12, v16

    if-lez v5, :cond_5

    .line 684
    invoke-direct {v0, v12, v13}, Lcom/jichi/ob/api/KeepApi;->formatGpxTime(J)Ljava/lang/String;

    move-result-object v9

    goto :goto_3

    :cond_5
    const-string v9, ""

    :goto_3
    if-lez v5, :cond_6

    sub-long v12, v12, p2

    int-to-long v5, v6

    .line 686
    div-long/2addr v12, v5

    goto :goto_4

    :cond_6
    move-wide/from16 v12, v16

    .line 687
    :goto_4
    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    cmp-long v5, v12, v16

    if-ltz v5, :cond_7

    invoke-direct {v0, v1, v12, v13}, Lcom/jichi/ob/api/KeepApi;->findHrAt(Ljava/util/List;J)I

    move-result v5

    goto :goto_5

    :cond_7
    const/4 v5, 0x0

    .line 688
    :goto_5
    move-object v6, v2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    cmp-long v6, v12, v16

    if-ltz v6, :cond_8

    invoke-direct {v0, v2, v12, v13}, Lcom/jichi/ob/api/KeepApi;->findCadAt(Ljava/util/List;J)I

    move-result v6

    goto :goto_6

    :cond_8
    const/4 v6, 0x0

    .line 689
    :goto_6
    const-string v10, "    <trkpt lat=\""

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-object v11, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v11, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x1

    invoke-static {v7, v8}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%.6f"

    invoke-static {v11, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "format(...)"

    invoke-static {v7, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 690
    const-string v10, "\" lon=\""

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v10, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static/range {p5 .. p6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x1

    invoke-static {v12, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    invoke-static {v10, v8, v12}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "\">"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 691
    move-object v7, v9

    check-cast v7, Ljava/lang/CharSequence;

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_9

    const-string v7, "<time>"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "</time>"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 692
    :cond_9
    invoke-static {v14, v15}, Ljava/lang/Double;->isNaN(D)Z

    move-result v7

    if-nez v7, :cond_a

    const-string v7, "<ele>"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const/4 v13, 0x1

    invoke-static {v9, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%.2f"

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "</ele>"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    if-gtz v5, :cond_b

    if-lez v6, :cond_e

    .line 696
    :cond_b
    const-string v7, "<extensions><gpxtpx:TrackPointExtension>"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v5, :cond_c

    .line 697
    const-string v7, "<gpxtpx:hr>"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "</gpxtpx:hr>"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    if-lez v6, :cond_d

    .line 698
    const-string v5, "<gpxtpx:cad>"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "</gpxtpx:cad>"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 699
    :cond_d
    const-string v5, "</gpxtpx:TrackPointExtension></extensions>"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 701
    :cond_e
    const-string v5, "</trkpt>\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 703
    :cond_f
    const-string v1, "  </trkseg>\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    # r56: 写回 9.7.0 同款统计元数据（gpxtrkx:TrackStatsExtension + <jichi:*>），修复 parseMeta 全 0 根因
    invoke-static/range {p5 .. p26}, Lcom/jichi/ob/FitFallback;->statsBlock(DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  </trk>\n</gpx>\n"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 708
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "getBytes(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method static synthetic buildGpx$default(Lcom/jichi/ob/api/KeepApi;Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDIDILjava/lang/Object;)[B
    .registers 58

    .line 698
    move/from16 v0, p27

    and-int/lit8 v1, v0, 0x4

    if-eqz v1, :cond_a

    .line 699
    const-string v1, "running"

    move-object v6, v1

    goto :goto_c

    .line 698
    :cond_a
    move-object/from16 v6, p4

    :goto_c
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_13

    .line 700
    const-wide/16 v7, 0x0

    goto :goto_15

    .line 698
    :cond_13
    move-wide/from16 v7, p5

    :goto_15
    and-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_1c

    .line 700
    const-wide/16 v9, 0x0

    goto :goto_1e

    .line 698
    :cond_1c
    move-wide/from16 v9, p7

    :goto_1e
    and-int/lit8 v1, v0, 0x20

    if-eqz v1, :cond_25

    .line 701
    const-wide/16 v11, 0x0

    goto :goto_27

    .line 698
    :cond_25
    move-wide/from16 v11, p9

    :goto_27
    and-int/lit8 v1, v0, 0x40

    const/4 v13, 0x0

    if-eqz v1, :cond_2e

    .line 701
    const/4 v1, 0x0

    goto :goto_30

    .line 698
    :cond_2e
    move/from16 v1, p11

    :goto_30
    and-int/lit16 v14, v0, 0x80

    if-eqz v14, :cond_36

    .line 701
    const/4 v14, 0x0

    goto :goto_38

    .line 698
    :cond_36
    move/from16 v14, p12

    :goto_38
    and-int/lit16 v15, v0, 0x100

    if-eqz v15, :cond_3f

    .line 702
    const-string v15, ""

    goto :goto_41

    .line 698
    :cond_3f
    move-object/from16 v15, p13

    :goto_41
    and-int/lit16 v2, v0, 0x200

    if-eqz v2, :cond_4a

    .line 703
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    goto :goto_4c

    .line 698
    :cond_4a
    move-object/from16 v2, p14

    :goto_4c
    and-int/lit16 v3, v0, 0x400

    if-eqz v3, :cond_55

    .line 704
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    goto :goto_57

    .line 698
    :cond_55
    move-object/from16 v3, p15

    :goto_57
    and-int/lit16 v4, v0, 0x800

    if-eqz v4, :cond_5e

    .line 705
    const-wide/16 v18, 0x0

    goto :goto_60

    .line 698
    :cond_5e
    move-wide/from16 v18, p16

    :goto_60
    and-int/lit16 v4, v0, 0x1000

    if-eqz v4, :cond_67

    .line 706
    const-wide/16 v20, 0x0

    goto :goto_69

    .line 698
    :cond_67
    move-wide/from16 v20, p18

    :goto_69
    and-int/lit16 v4, v0, 0x2000

    if-eqz v4, :cond_70

    .line 706
    const-wide/16 v22, 0x0

    goto :goto_72

    .line 698
    :cond_70
    move-wide/from16 v22, p20

    :goto_72
    and-int/lit16 v4, v0, 0x4000

    if-eqz v4, :cond_79

    .line 707
    const-wide/16 v24, 0x0

    goto :goto_7b

    .line 698
    :cond_79
    move-wide/from16 v24, p22

    :goto_7b
    const v4, 0x8000

    and-int/2addr v4, v0

    if-eqz v4, :cond_84

    .line 708
    const/16 v26, 0x0

    goto :goto_86

    .line 698
    :cond_84
    move/from16 v26, p24

    :goto_86
    const/high16 v4, 0x10000

    and-int/2addr v0, v4

    if-eqz v0, :cond_8e

    .line 708
    const-wide/16 v27, 0x0

    goto :goto_90

    .line 698
    :cond_8e
    move-wide/from16 v27, p25

    :goto_90
    move-wide/from16 v4, p2

    move v13, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v28}, Lcom/jichi/ob/api/KeepApi;->buildGpx(Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)[B

    move-result-object v0

    return-object v0
.end method

.method private final decodeGeoPoints(Ljava/lang/String;)Ljava/util/List;
    .registers 13
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[D>;"
        }
    .end annotation

    .line 442
    nop

    .line 443
    :try_start_1
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jichi/ob/api/KeepApi;->base64Decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 444
    .local v0, "raw":[B
    const-string v1, "AES/CBC/PKCS5Padding"

    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 445
    .local v1, "cipher":Ljavax/crypto/Cipher;
    nop

    .line 446
    nop

    .line 447
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    sget-object v3, Lcom/jichi/ob/api/KeepApi;->KEEP_GEO_KEY:[B

    const-string v4, "AES"

    invoke-direct {v2, v3, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    check-cast v2, Ljava/security/Key;

    .line 448
    new-instance v3, Ljavax/crypto/spec/IvParameterSpec;

    sget-object v4, Lcom/jichi/ob/api/KeepApi;->KEEP_GEO_IV:[B

    invoke-direct {v3, v4}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    check-cast v3, Ljava/security/spec/AlgorithmParameterSpec;

    .line 445
    const/4 v4, 0x2

    invoke-virtual {v1, v4, v2, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 450
    invoke-virtual {v1, v0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v2

    .line 453
    .local v2, "pt":[B
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_39} :catch_9c

    .line 454
    .local v3, "out":Ljava/io/ByteArrayOutputStream;
    nop

    .line 455
    const/4 v4, 0x0

    const/16 v5, 0x2000

    :try_start_3d
    new-instance v6, Ljava/util/zip/GZIPInputStream;

    new-instance v7, Ljava/io/ByteArrayInputStream;

    invoke-direct {v7, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v7, Ljava/io/InputStream;

    invoke-direct {v6, v7}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v6, Ljava/io/Closeable;
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_4b} :catch_6a

    :try_start_4b
    move-object v7, v6

    check-cast v7, Ljava/util/zip/GZIPInputStream;

    .local v7, "gzip":Ljava/util/zip/GZIPInputStream;
    const/4 v8, 0x0

    .line 456
    .local v8, "$i$a$-use-KeepApi$decodeGeoPoints$1":I
    new-array v9, v5, [B

    .line 457
    .local v9, "buf":[B
    :goto_51
    invoke-virtual {v7, v9}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v10

    .local v10, "n":I
    if-lez v10, :cond_5b

    invoke-virtual {v3, v9, v4, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .end local v10    # "n":I
    goto :goto_51

    .line 458
    :cond_5b
    nop

    .end local v7    # "gzip":Ljava/util/zip/GZIPInputStream;
    .end local v8    # "$i$a$-use-KeepApi$decodeGeoPoints$1":I
    .end local v9    # "buf":[B
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_63

    .line 455
    const/4 v7, 0x0

    :try_start_5f
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_62} :catch_6a

    goto :goto_8c

    :catchall_63
    move-exception v7

    .end local v0    # "raw":[B
    .end local v1    # "cipher":Ljavax/crypto/Cipher;
    .end local v2    # "pt":[B
    .end local v3    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "text":Ljava/lang/String;
    :try_start_64
    throw v7
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    .restart local v0    # "raw":[B
    .restart local v1    # "cipher":Ljavax/crypto/Cipher;
    .restart local v2    # "pt":[B
    .restart local v3    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "text":Ljava/lang/String;
    :catchall_65
    move-exception v8

    :try_start_66
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "raw":[B
    .end local v1    # "cipher":Ljavax/crypto/Cipher;
    .end local v2    # "pt":[B
    .end local v3    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "text":Ljava/lang/String;
    throw v8
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_6a} :catch_6a

    .line 459
    .restart local v0    # "raw":[B
    .restart local v1    # "cipher":Ljavax/crypto/Cipher;
    .restart local v2    # "pt":[B
    .restart local v3    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "text":Ljava/lang/String;
    :catch_6a
    move-exception v6

    .line 460
    .local v6, "<unused var>":Ljava/lang/Exception;
    :try_start_6b
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 461
    new-instance v7, Ljava/util/zip/Inflater;

    const/4 v8, 0x1

    invoke-direct {v7, v8}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 462
    .local v7, "inflater":Ljava/util/zip/Inflater;
    invoke-virtual {v7, v2}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 463
    new-array v5, v5, [B

    .line 464
    .local v5, "buf":[B
    :goto_79
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->finished()Z

    move-result v8

    if-nez v8, :cond_89

    .line 465
    invoke-virtual {v7, v5}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v8

    .line 466
    .local v8, "n":I
    if-lez v8, :cond_89

    .line 467
    invoke-virtual {v3, v5, v4, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .end local v8    # "n":I
    goto :goto_79

    .line 469
    :cond_89
    invoke-virtual {v7}, Ljava/util/zip/Inflater;->end()V

    .line 471
    .end local v5    # "buf":[B
    .end local v6    # "<unused var>":Ljava/lang/Exception;
    .end local v7    # "inflater":Ljava/util/zip/Inflater;
    :goto_8c
    const-string v4, "UTF-8"

    invoke-virtual {v3, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "toString(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/jichi/ob/api/KeepApi;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_9b} :catch_9c

    .end local v0    # "raw":[B
    .end local v1    # "cipher":Ljavax/crypto/Cipher;
    .end local v2    # "pt":[B
    .end local v3    # "out":Ljava/io/ByteArrayOutputStream;
    goto :goto_bd

    .line 472
    :catch_9c
    move-exception v0

    .line 473
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Keep geoPoints AES \u89e3\u7801\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeepApi"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v4

    .line 442
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_bd
    return-object v4
.end method

.method private final decodeHeartRateCurve(Ljava/lang/String;)Ljava/util/List;
    .registers 15
    .param p1, "b64"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 588
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 589
    :cond_e
    nop

    .line 590
    :try_start_f
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jichi/ob/api/KeepApi;->base64Decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 591
    .local v0, "raw":[B
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v2, Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .local v1, "gz":Ljava/util/zip/GZIPInputStream;
    new-instance v2, Ljava/io/InputStreamReader;

    .line 592
    move-object v3, v1

    check-cast v3, Ljava/io/InputStream;

    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Reader;

    instance-of v3, v2, Ljava/io/BufferedReader;

    if-eqz v3, :cond_3d

    check-cast v2, Ljava/io/BufferedReader;

    goto :goto_45

    :cond_3d
    new-instance v3, Ljava/io/BufferedReader;

    const/16 v4, 0x2000

    invoke-direct {v3, v2, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v2, v3

    :goto_45
    check-cast v2, Ljava/io/Reader;

    invoke-static {v2}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v2

    .line 593
    .local v2, "text":Ljava/lang/String;
    new-instance v3, Lorg/json/JSONArray;

    invoke-direct {v3, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 594
    .local v3, "arr":Lorg/json/JSONArray;
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 595
    .local v4, "result":Ljava/util/ArrayList;
    const/4 v5, 0x0

    .local v5, "i":I
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    :goto_5e
    if-ge v5, v6, :cond_87

    .line 596
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 597
    .local v7, "o":Lorg/json/JSONObject;
    const-string v8, "timestamp"

    const-wide/16 v9, 0x0

    invoke-virtual {v7, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 598
    .local v8, "ts":J
    const-string v10, "beatsPerMinute"

    const/4 v11, 0x0

    invoke-virtual {v7, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    .line 599
    .local v10, "bpm":I
    if-lez v10, :cond_84

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 595
    .end local v7    # "o":Lorg/json/JSONObject;
    .end local v8    # "ts":J
    .end local v10    # "bpm":I
    :cond_84
    add-int/lit8 v5, v5, 0x1

    goto :goto_5e

    .line 601
    .end local v5    # "i":I
    :cond_87
    nop

    .end local v0    # "raw":[B
    .end local v1    # "gz":Ljava/util/zip/GZIPInputStream;
    .end local v2    # "text":Ljava/lang/String;
    .end local v3    # "arr":Lorg/json/JSONArray;
    .end local v4    # "result":Ljava/util/ArrayList;
    move-object v0, v4

    check-cast v0, Ljava/util/List;
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_8b} :catch_8c

    goto :goto_ae

    .line 602
    :catch_8c
    move-exception v0

    .line 603
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5fc3\u7387\u66f2\u7ebf\u89e3\u7801\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeepApi"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    move-object v0, v1

    .line 589
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_ae
    return-object v0
.end method

.method private final decodeRunmap(Ljava/lang/String;)Ljava/util/List;
    .registers 22
    .param p1, "text"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[D>;"
        }
    .end annotation

    .line 480
    move-object/from16 v1, p0

    const-string v2, "toString(...)"

    const-string v3, "UTF-8"

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v5, v0, [Ljava/lang/String;

    const/4 v10, 0x0

    const-string v0, "\n"

    aput-object v0, v5, v10

    const/4 v8, 0x6

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/lang/Iterable;

    const-string v0, ""

    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 482
    .local v4, "b64":Ljava/lang/String;
    invoke-direct {v1, v4}, Lcom/jichi/ob/api/KeepApi;->base64Decode(Ljava/lang/String;)[B

    move-result-object v5

    .line 484
    .local v5, "raw":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v6, v0

    .line 485
    .local v6, "out":Ljava/io/ByteArrayOutputStream;
    nop

    .line 486
    const/16 v7, 0x2000

    const/4 v8, 0x0

    :try_start_4a
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v9, Ljava/io/ByteArrayInputStream;

    invoke-direct {v9, v5}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v9, Ljava/io/InputStream;

    invoke-direct {v0, v9}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v9, v0

    check-cast v9, Ljava/io/Closeable;
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_59} :catch_8d

    :try_start_59
    move-object v0, v9

    check-cast v0, Ljava/util/zip/GZIPInputStream;

    .local v0, "gzip":Ljava/util/zip/GZIPInputStream;
    const/4 v11, 0x0

    .line 487
    .local v11, "$i$a$-use-KeepApi$decodeRunmap$1":I
    new-array v12, v7, [B

    .line 488
    .local v12, "buf":[B
    :goto_5f
    nop

    .line 489
    invoke-virtual {v0, v12}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v13

    .line 490
    .local v13, "n":I
    if-lez v13, :cond_6a

    .line 491
    invoke-virtual {v6, v12, v10, v13}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .end local v13    # "n":I
    goto :goto_5f

    .line 493
    :cond_6a
    nop

    .end local v0    # "gzip":Ljava/util/zip/GZIPInputStream;
    .end local v11    # "$i$a$-use-KeepApi$decodeRunmap$1":I
    .end local v12    # "buf":[B
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6d
    .catchall {:try_start_59 .. :try_end_6d} :catchall_85

    .line 486
    :try_start_6d
    invoke-static {v9, v8}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 494
    invoke-virtual {v6, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lcom/jichi/ob/api/KeepApi;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 495
    .local v0, "pts":Ljava/util/List;
    move-object v9, v0

    check-cast v9, Ljava/util/Collection;

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_82} :catch_8d

    if-nez v9, :cond_8e

    return-object v0

    .line 486
    .end local v0    # "pts":Ljava/util/List;
    :catchall_85
    move-exception v0

    move-object v11, v0

    .end local v4    # "b64":Ljava/lang/String;
    .end local v5    # "raw":[B
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "text":Ljava/lang/String;
    :try_start_87
    throw v11
    :try_end_88
    .catchall {:try_start_87 .. :try_end_88} :catchall_88

    .restart local v4    # "b64":Ljava/lang/String;
    .restart local v5    # "raw":[B
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "text":Ljava/lang/String;
    :catchall_88
    move-exception v0

    :try_start_89
    invoke-static {v9, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "b64":Ljava/lang/String;
    .end local v5    # "raw":[B
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "text":Ljava/lang/String;
    throw v0
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_8d} :catch_8d

    .line 496
    .restart local v4    # "b64":Ljava/lang/String;
    .restart local v5    # "raw":[B
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "text":Ljava/lang/String;
    :catch_8d
    move-exception v0

    .line 499
    :cond_8e
    invoke-direct {v1, v5, v4}, Lcom/jichi/ob/api/KeepApi;->decodeRunmapZlib([BLjava/lang/String;)Ljava/util/List;

    move-result-object v9

    .line 500
    .local v9, "zlibPts":Ljava/util/List;
    move-object v0, v9

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9c

    return-object v9

    .line 502
    :cond_9c
    nop

    .line 503
    :try_start_9d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object v11, v0

    .line 504
    .local v11, "obj":Lorg/json/JSONObject;
    const-string v0, "data"

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    .line 786
    .local v12, "it":Ljava/lang/String;
    const/4 v13, 0x0

    .line 504
    .local v13, "$i$a$-takeIf-KeepApi$decodeRunmap$inner$1":I
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v14, v12

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    .end local v12    # "it":Ljava/lang/String;
    .end local v13    # "$i$a$-takeIf-KeepApi$decodeRunmap$inner$1":I
    if-nez v14, :cond_b8

    goto :goto_b9

    :cond_b8
    move-object v0, v8

    :goto_b9
    move-object v12, v0

    .line 505
    .local v12, "inner":Ljava/lang/String;
    if-eqz v12, :cond_11d

    .line 506
    move-object v0, v12

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/jichi/ob/api/KeepApi;->base64Decode(Ljava/lang/String;)[B

    move-result-object v0

    move-object v13, v0

    .line 507
    .local v13, "innerRaw":[B
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    move-object v14, v0

    .line 508
    .local v14, "innerOut":Ljava/io/ByteArrayOutputStream;
    new-instance v0, Ljava/util/zip/GZIPInputStream;

    new-instance v15, Ljava/io/ByteArrayInputStream;

    invoke-direct {v15, v13}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v15, Ljava/io/InputStream;

    invoke-direct {v0, v15}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_9d .. :try_end_e1} :catch_12b

    :try_start_e1
    move-object v0, v15

    check-cast v0, Ljava/util/zip/GZIPInputStream;

    .local v0, "gz":Ljava/util/zip/GZIPInputStream;
    const/16 v16, 0x0

    .line 509
    .local v16, "$i$a$-use-KeepApi$decodeRunmap$3":I
    new-array v7, v7, [B

    .line 510
    .local v7, "buf":[B
    :goto_e8
    invoke-virtual {v0, v7}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v17

    move/from16 v18, v17

    .local v18, "n":I
    if-lez v18, :cond_f7

    move/from16 v8, v18

    .end local v18    # "n":I
    .local v8, "n":I
    invoke-virtual {v14, v7, v10, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v8, 0x0

    .end local v8    # "n":I
    goto :goto_e8

    .restart local v18    # "n":I
    :cond_f7
    move/from16 v8, v18

    .line 511
    .end local v18    # "n":I
    nop

    .end local v0    # "gz":Ljava/util/zip/GZIPInputStream;
    .end local v7    # "buf":[B
    .end local v16    # "$i$a$-use-KeepApi$decodeRunmap$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_fc
    .catchall {:try_start_e1 .. :try_end_fc} :catchall_115

    .line 508
    const/4 v7, 0x0

    :try_start_fd
    invoke-static {v15, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 512
    invoke-virtual {v14, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0}, Lcom/jichi/ob/api/KeepApi;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 513
    .local v0, "pts":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_fd .. :try_end_112} :catch_12b

    if-nez v2, :cond_11d

    return-object v0

    .line 508
    .end local v0    # "pts":Ljava/util/List;
    :catchall_115
    move-exception v0

    move-object v2, v0

    .end local v4    # "b64":Ljava/lang/String;
    .end local v5    # "raw":[B
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "zlibPts":Ljava/util/List;
    .end local v11    # "obj":Lorg/json/JSONObject;
    .end local v12    # "inner":Ljava/lang/String;
    .end local v13    # "innerRaw":[B
    .end local v14    # "innerOut":Ljava/io/ByteArrayOutputStream;
    .end local p1    # "text":Ljava/lang/String;
    :try_start_117
    throw v2
    :try_end_118
    .catchall {:try_start_117 .. :try_end_118} :catchall_118

    .restart local v4    # "b64":Ljava/lang/String;
    .restart local v5    # "raw":[B
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "zlibPts":Ljava/util/List;
    .restart local v11    # "obj":Lorg/json/JSONObject;
    .restart local v12    # "inner":Ljava/lang/String;
    .restart local v13    # "innerRaw":[B
    .restart local v14    # "innerOut":Ljava/io/ByteArrayOutputStream;
    .restart local p1    # "text":Ljava/lang/String;
    :catchall_118
    move-exception v0

    :try_start_119
    invoke-static {v15, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v4    # "b64":Ljava/lang/String;
    .end local v5    # "raw":[B
    .end local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v9    # "zlibPts":Ljava/util/List;
    .end local p1    # "text":Ljava/lang/String;
    throw v0

    .line 516
    .end local v13    # "innerRaw":[B
    .end local v14    # "innerOut":Ljava/io/ByteArrayOutputStream;
    .restart local v4    # "b64":Ljava/lang/String;
    .restart local v5    # "raw":[B
    .restart local v6    # "out":Ljava/io/ByteArrayOutputStream;
    .restart local v9    # "zlibPts":Ljava/util/List;
    .restart local p1    # "text":Ljava/lang/String;
    :cond_11d
    invoke-direct {v1, v4}, Lcom/jichi/ob/api/KeepApi;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 517
    .local v0, "direct":Ljava/util/List;
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2
    :try_end_128
    .catch Ljava/lang/Exception; {:try_start_119 .. :try_end_128} :catch_12b

    if-nez v2, :cond_12c

    return-object v0

    .line 518
    .end local v0    # "direct":Ljava/util/List;
    .end local v11    # "obj":Lorg/json/JSONObject;
    .end local v12    # "inner":Ljava/lang/String;
    :catch_12b
    move-exception v0

    .line 520
    :cond_12c
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private final decodeRunmapZlib([BLjava/lang/String;)Ljava/util/List;
    .registers 8
    .param p1, "raw"    # [B
    .param p2, "b64"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[D>;"
        }
    .end annotation

    .line 525
    nop

    .line 526
    :try_start_1
    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    .line 527
    .local v0, "inflater":Ljava/util/zip/Inflater;
    invoke-virtual {v0, p1}, Ljava/util/zip/Inflater;->setInput([B)V

    .line 528
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 529
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 530
    .local v2, "buf":[B
    :goto_13
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v3

    if-nez v3, :cond_24

    .line 531
    invoke-virtual {v0, v2}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v3

    .line 532
    .local v3, "n":I
    if-lez v3, :cond_24

    .line 533
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .end local v3    # "n":I
    goto :goto_13

    .line 535
    :cond_24
    invoke-virtual {v0}, Ljava/util/zip/Inflater;->end()V

    .line 536
    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/jichi/ob/api/KeepApi;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_36} :catch_37

    .end local v0    # "inflater":Ljava/util/zip/Inflater;
    .end local v1    # "out":Ljava/io/ByteArrayOutputStream;
    .end local v2    # "buf":[B
    goto :goto_3c

    .line 537
    :catch_37
    move-exception v0

    .line 538
    .local v0, "<unused var>":Ljava/lang/Exception;
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    .line 525
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_3c
    return-object v3
.end method

.method private final decodeStepPoints(Ljava/lang/String;J)Ljava/util/List;
    .registers 23
    .param p1, "b64"    # Ljava/lang/String;
    .param p2, "startTimeMs"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation

    .line 633
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 634
    :cond_f
    nop

    .line 635
    :try_start_10
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-direct {v1, v0}, Lcom/jichi/ob/api/KeepApi;->base64Decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 636
    .local v0, "raw":[B
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    check-cast v3, Ljava/io/InputStream;

    invoke-direct {v2, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    .local v2, "gz":Ljava/util/zip/GZIPInputStream;
    new-instance v3, Ljava/io/InputStreamReader;

    .line 637
    move-object v4, v2

    check-cast v4, Ljava/io/InputStream;

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v4, v3, Ljava/io/BufferedReader;

    if-eqz v4, :cond_41

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_49

    :cond_41
    new-instance v4, Ljava/io/BufferedReader;

    const/16 v5, 0x2000

    invoke-direct {v4, v3, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v4

    :goto_49
    check-cast v3, Ljava/io/Reader;

    invoke-static {v3}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v3

    .line 638
    .local v3, "text":Ljava/lang/String;
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 639
    .local v4, "arr":Lorg/json/JSONArray;
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x2

    if-ge v5, v6, :cond_60

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v5

    return-object v5

    .line 642
    :cond_60
    new-instance v5, Ljava/util/ArrayList;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 643
    .local v5, "pts":Ljava/util/ArrayList;
    const/4 v7, 0x0

    .local v7, "i":I
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    :goto_6e
    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    if-ge v7, v8, :cond_94

    .line 644
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 645
    .local v12, "o":Lorg/json/JSONObject;
    const-string v13, "unixTimestamp"

    invoke-virtual {v12, v13, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    .line 646
    .local v13, "unixTs":J
    const-string v15, "currentTotalSteps"

    invoke-virtual {v12, v15, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 647
    .local v9, "steps":I
    cmp-long v15, v13, v10

    if-lez v15, :cond_91

    if-lez v9, :cond_91

    new-instance v10, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-direct {v10, v13, v14, v9}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;-><init>(JI)V

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 643
    .end local v9    # "steps":I
    .end local v12    # "o":Lorg/json/JSONObject;
    .end local v13    # "unixTs":J
    :cond_91
    add-int/lit8 v7, v7, 0x1

    goto :goto_6e

    .line 649
    .end local v7    # "i":I
    :cond_94
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v6, :cond_9f

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v6

    return-object v6

    .line 651
    :cond_9f
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x1

    sub-int/2addr v7, v8

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 652
    .local v6, "result":Ljava/util/ArrayList;
    const/4 v7, 0x1

    .restart local v7    # "i":I
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v12

    :goto_af
    if-ge v7, v12, :cond_13c

    .line 653
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-virtual {v13}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;->getTs()J

    move-result-wide v13

    add-int/lit8 v15, v7, -0x1

    invoke-virtual {v5, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-virtual {v15}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;->getTs()J

    move-result-wide v15

    sub-long/2addr v13, v15

    .line 654
    .local v13, "dtMs":J
    cmp-long v15, v13, v10

    if-lez v15, :cond_12e

    .line 655
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-virtual {v15}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;->getSteps()I

    move-result v15

    add-int/lit8 v8, v7, -0x1

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-virtual {v8}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;->getSteps()I

    move-result v8
    :try_end_e2
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_e2} :catch_143

    sub-int/2addr v15, v8

    .line 656
    .local v15, "dSteps":I
    if-lez v15, :cond_12b

    .line 657
    int-to-double v9, v15

    const-wide v17, 0x40ed4c0000000000L    # 60000.0

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v17

    move-wide/from16 v17, v9

    long-to-double v8, v13

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    div-double v9, v17, v8

    double-to-int v8, v9

    .line 658
    .local v8, "spm":I
    const/16 v9, 0x1e

    if-gt v9, v8, :cond_103

    const/16 v9, 0xfb

    if-ge v8, v9, :cond_103

    const/4 v9, 0x1

    goto :goto_104

    :cond_103
    const/4 v9, 0x0

    :goto_104
    if-eqz v9, :cond_128

    .line 659
    :try_start_106
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;

    invoke-virtual {v9}, Lcom/jichi/ob/api/KeepApi$decodeStepPoints$Pt;->getTs()J

    move-result-wide v9

    sub-long v9, v9, p2

    const/16 v11, 0x3e8

    move-object/from16 v18, v0

    .end local v0    # "raw":[B
    .local v18, "raw":[B
    int-to-long v0, v11

    div-long/2addr v9, v0

    .line 660
    .local v9, "relSec":J
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .end local v9    # "relSec":J
    goto :goto_130

    .line 658
    .end local v18    # "raw":[B
    .restart local v0    # "raw":[B
    :cond_128
    move-object/from16 v18, v0

    .end local v0    # "raw":[B
    .restart local v18    # "raw":[B
    goto :goto_130

    .line 656
    .end local v8    # "spm":I
    .end local v18    # "raw":[B
    .restart local v0    # "raw":[B
    :cond_12b
    move-object/from16 v18, v0

    .end local v0    # "raw":[B
    .restart local v18    # "raw":[B
    goto :goto_130

    .line 654
    .end local v15    # "dSteps":I
    .end local v18    # "raw":[B
    .restart local v0    # "raw":[B
    :cond_12e
    move-object/from16 v18, v0

    .line 652
    .end local v0    # "raw":[B
    .end local v13    # "dtMs":J
    .restart local v18    # "raw":[B
    :goto_130
    add-int/lit8 v7, v7, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    move-object/from16 v1, p0

    move-object/from16 v0, v18

    goto/16 :goto_af

    .end local v18    # "raw":[B
    .restart local v0    # "raw":[B
    :cond_13c
    move-object/from16 v18, v0

    .line 663
    .end local v0    # "raw":[B
    .end local v7    # "i":I
    .restart local v18    # "raw":[B
    nop

    .end local v2    # "gz":Ljava/util/zip/GZIPInputStream;
    .end local v3    # "text":Ljava/lang/String;
    .end local v4    # "arr":Lorg/json/JSONArray;
    .end local v5    # "pts":Ljava/util/ArrayList;
    .end local v6    # "result":Ljava/util/ArrayList;
    .end local v18    # "raw":[B
    move-object v0, v6

    check-cast v0, Ljava/util/List;
    :try_end_142
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_142} :catch_143

    goto :goto_165

    .line 664
    :catch_143
    move-exception v0

    .line 665
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u6b65\u9891\u66f2\u7ebf\u89e3\u7801\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "KeepApi"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 666
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    move-object v0, v1

    .line 634
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_165
    return-object v0
.end method

.method private final findCadAt(Ljava/util/List;J)I
    .registers 13
    .param p1, "cadCurve"    # Ljava/util/List;
    .param p2, "relSeconds"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;J)I"
        }
    .end annotation

    .line 672
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_71

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gez v2, :cond_d

    goto :goto_71

    .line 673
    :cond_d
    const/4 v0, 0x0

    .local v0, "lo":I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 674
    .local v1, "hi":I
    :goto_14
    if-ge v0, v1, :cond_33

    .line 675
    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    .line 676
    .local v2, "mid":I
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    cmp-long v5, v3, p2

    if-gez v5, :cond_31

    add-int/lit8 v0, v2, 0x1

    goto :goto_14

    :cond_31
    move v1, v2

    .end local v2    # "mid":I
    goto :goto_14

    .line 678
    :cond_33
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    .line 679
    .local v2, "best":Lkotlin/Pair;
    if-lez v0, :cond_66

    .line 680
    add-int/lit8 v3, v0, -0x1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    .line 681
    .local v3, "prev":Lkotlin/Pair;
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    sub-long/2addr v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sub-long/2addr v6, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_66

    .line 682
    move-object v2, v3

    .line 685
    .end local v3    # "prev":Lkotlin/Pair;
    :cond_66
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    return v3

    .line 672
    .end local v0    # "lo":I
    .end local v1    # "hi":I
    .end local v2    # "best":Lkotlin/Pair;
    :cond_71
    :goto_71
    const/4 v0, 0x0

    return v0
.end method

.method private final findHrAt(Ljava/util/List;J)I
    .registers 13
    .param p1, "hrCurve"    # Ljava/util/List;
    .param p2, "relSeconds"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lkotlin/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;J)I"
        }
    .end annotation

    .line 611
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_71

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-gez v2, :cond_d

    goto :goto_71

    .line 613
    :cond_d
    const/4 v0, 0x0

    .local v0, "lo":I
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .line 614
    .local v1, "hi":I
    :goto_14
    if-ge v0, v1, :cond_33

    .line 615
    add-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    .line 616
    .local v2, "mid":I
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    cmp-long v5, v3, p2

    if-gez v5, :cond_31

    add-int/lit8 v0, v2, 0x1

    goto :goto_14

    :cond_31
    move v1, v2

    .end local v2    # "mid":I
    goto :goto_14

    .line 619
    :cond_33
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkotlin/Pair;

    .line 620
    .local v2, "best":Lkotlin/Pair;
    if-lez v0, :cond_66

    .line 621
    add-int/lit8 v3, v0, -0x1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkotlin/Pair;

    .line 622
    .local v3, "prev":Lkotlin/Pair;
    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    sub-long/2addr v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    invoke-virtual {v2}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    sub-long/2addr v6, p2

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_66

    .line 623
    move-object v2, v3

    .line 626
    .end local v3    # "prev":Lkotlin/Pair;
    :cond_66
    invoke-virtual {v2}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    return v3

    .line 611
    .end local v0    # "lo":I
    .end local v1    # "hi":I
    .end local v2    # "best":Lkotlin/Pair;
    :cond_71
    :goto_71
    const/4 v0, 0x0

    return v0
.end method

.method private final formatGpxTime(J)Ljava/lang/String;
    .registers 6
    .param p1, "ms"    # J

    .line 778
    nop

    .line 779
    :try_start_1
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss\'Z\'"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 780
    .local v0, "f":Ljava/text/SimpleDateFormat;
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 781
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 778
    .end local v0    # "f":Ljava/text/SimpleDateFormat;
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1f} :catch_20

    goto :goto_23

    .line 782
    :catch_20
    move-exception v0

    .local v0, "<unused var>":Ljava/lang/Exception;
    const-string v1, ""

    .line 778
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_23
    return-object v1
.end method

.method private final formatTime(J)Ljava/lang/String;
    .registers 7
    .param p1, "ms"    # J

    .line 249
    const-wide/16 v0, 0x0

    const-string v2, ""

    cmp-long v3, p1, v0

    if-gtz v3, :cond_9

    return-object v2

    .line 250
    :cond_9
    nop

    .line 251
    :try_start_a
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd HH:mm:ss"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 252
    .local v0, "f":Ljava/text/SimpleDateFormat;
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    .line 250
    .end local v0    # "f":Ljava/text/SimpleDateFormat;
    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_1f} :catch_21

    move-object v2, v1

    goto :goto_22

    .line 253
    :catch_21
    move-exception v0

    .line 250
    :goto_22
    return-object v2
.end method

.method private final parsePoints(Ljava/lang/String;)Ljava/util/List;
    .registers 19
    .param p1, "jsonStr"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "[D>;"
        }
    .end annotation

    .line 547
    move-object/from16 v1, p1

    const/4 v2, 0x0

    :try_start_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_8} :catch_9

    goto :goto_b

    :catch_9
    move-exception v0

    move-object v0, v2

    :goto_b
    move-object v3, v0

    .line 548
    .local v3, "root":Lorg/json/JSONObject;
    nop

    .line 549
    if-eqz v3, :cond_2e

    .line 550
    const-string v0, "points"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_37

    .line 551
    const-string v0, "data"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 550
    if-nez v0, :cond_37

    .line 552
    const-string v0, "runmap"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 550
    if-nez v0, :cond_37

    .line 553
    const-string v0, "tracks"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_37

    .line 555
    :cond_2e
    :try_start_2e
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_33} :catch_35

    move-object v2, v0

    goto :goto_36

    :catch_35
    move-exception v0

    :goto_36
    move-object v0, v2

    .line 548
    :cond_37
    :goto_37
    if-nez v0, :cond_3e

    .line 556
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 557
    .local v0, "arr":Lorg/json/JSONArray;
    :cond_3e
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 558
    .local v2, "points":Ljava/util/List;
    const/4 v4, 0x0

    .local v4, "i":I
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_4a
    if-ge v4, v5, :cond_e2

    .line 559
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_54

    goto/16 :goto_de

    .line 560
    .local v6, "p":Lorg/json/JSONObject;
    :cond_54
    const-string v7, "lat"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    const-wide/high16 v9, 0x7ff8000000000000L    # Double.NaN

    if-eqz v8, :cond_69

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_69

    invoke-virtual {v6, v7, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    goto :goto_6f

    .line 561
    :cond_69
    const-string v7, "latitude"

    invoke-virtual {v6, v7, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    .line 560
    :goto_6f
    nop

    .line 562
    .local v7, "lat":D
    const-string v11, "lon"

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_83

    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_83

    invoke-virtual {v6, v11, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    goto :goto_89

    .line 563
    :cond_83
    const-string v11, "longitude"

    invoke-virtual {v6, v11, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v11

    .line 562
    :goto_89
    nop

    .line 564
    .local v11, "lon":D
    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    move-result v13

    if-nez v13, :cond_de

    invoke-static {v11, v12}, Ljava/lang/Double;->isNaN(D)Z

    move-result v13

    if-eqz v13, :cond_97

    goto :goto_de

    .line 566
    :cond_97
    const-string v13, "unixTimestamp"

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_ad

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_ad

    .line 567
    const-wide/16 v14, 0x0

    invoke-virtual {v6, v13, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    long-to-double v13, v13

    goto :goto_b5

    .line 569
    :cond_ad
    const-string v13, "timestamp"

    const-wide/16 v14, 0x0

    invoke-virtual {v6, v13, v14, v15}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v13

    .line 566
    :goto_b5
    nop

    .line 571
    .local v13, "ts":D
    const-string v15, "altitude"

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_c8

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_c8

    invoke-virtual {v6, v15, v9, v10}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v9

    .line 572
    .local v9, "alt":D
    :cond_c8
    const/4 v15, 0x4

    new-array v15, v15, [D

    const/16 v16, 0x0

    aput-wide v7, v15, v16

    const/16 v16, 0x1

    aput-wide v11, v15, v16

    const/16 v16, 0x2

    aput-wide v13, v15, v16

    const/16 v16, 0x3

    aput-wide v9, v15, v16

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 558
    .end local v6    # "p":Lorg/json/JSONObject;
    .end local v7    # "lat":D
    .end local v9    # "alt":D
    .end local v11    # "lon":D
    .end local v13    # "ts":D
    :cond_de
    :goto_de
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4a

    .line 574
    .end local v4    # "i":I
    :cond_e2
    return-object v2
.end method


# virtual methods
.method public final downloadGpx(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "runId"    # Ljava/lang/String;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 261
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;

    const/4 v2, 0x0

    invoke-direct {v1, p2, p1, p0, v2}, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 431
    return-object v0
.end method

.method public final getActivities(Ljava/lang/String;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 12
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "skip"    # I
    .param p3, "limit"    # I
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/util/List<",
            "Lcom/jichi/ob/model/ActivityRecord;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 148
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;

    const/4 v6, 0x0

    move-object v3, p0

    move-object v2, p1

    move v4, p2

    move v5, p3

    .end local p1    # "token":Ljava/lang/String;
    .end local p2    # "skip":I
    .end local p3    # "limit":I
    .local v2, "token":Ljava/lang/String;
    .local v4, "skip":I
    .local v5, "limit":I
    invoke-direct/range {v1 .. v6}, Lcom/jichi/ob/api/KeepApi$getActivities$2;-><init>(Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;IILkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .line 246
    return-object p1
.end method

.method public final getUsername(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 118
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$getUsername$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lcom/jichi/ob/api/KeepApi$getUsername$2;-><init>(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 120
    return-object v0
.end method

.method public final login(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .param p1, "mobile"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jichi/ob/api/KeepApi$LoginResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 66
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$login$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/jichi/ob/api/KeepApi$login$2;-><init>(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 96
    return-object v0
.end method

.method public final reLoginIfNeeded(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jichi/ob/api/KeepApi$LoginResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 129
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$reLoginIfNeeded$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/jichi/ob/api/KeepApi$reLoginIfNeeded$2;-><init>(Lcom/jichi/ob/api/KeepApi;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 133
    return-object v0
.end method

.method public final restoreCredentials(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .param p1, "mobile"    # Ljava/lang/String;
    .param p2, "password"    # Ljava/lang/String;

    .line 124
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_10

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_e

    goto :goto_10

    :cond_e
    const/4 v0, 0x0

    goto :goto_11

    :cond_10
    :goto_10
    const/4 v0, 0x1

    :goto_11
    if-nez v0, :cond_15

    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi;->lastMobile:Ljava/lang/String;

    .line 125
    :cond_15
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_21

    :cond_20
    const/4 v1, 0x1

    :cond_21
    if-nez v1, :cond_25

    iput-object p2, p0, Lcom/jichi/ob/api/KeepApi;->lastPassword:Ljava/lang/String;

    .line 126
    :cond_25
    return-void
.end method

.method public final validateToken(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .param p1, "token"    # Ljava/lang/String;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 99
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/jichi/ob/api/KeepApi$validateToken$2;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v2}, Lcom/jichi/ob/api/KeepApi$validateToken$2;-><init>(Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    .line 115
    return-object v0
.end method
