.class public final Lcom/jichi/ob/FitBridge;
.super Ljava/lang/Object;
.source "FitBridge.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cycling([BLjava/lang/Long;)[B
    .registers 3

    .line 18
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/jichi/ob/FitFallback;->convertSafe([BLjava/lang/Long;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static fullTrackOrNull([BLjava/lang/Long;)[B
    .registers 3

    .line 10
    invoke-static {p0}, Lcom/jichi/ob/FitFallback;->hasTrackPoints([B)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 11
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/jichi/ob/FitFallback;->convertSafe([BLjava/lang/Long;Z)[B

    move-result-object p0

    return-object p0

    .line 13
    :cond_c
    const/4 p0, 0x0

    return-object p0
.end method

.method public static passthrough([BLjava/lang/Long;)[B
    .registers 3

    .line 23
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/jichi/ob/FitFallback;->convertSafe([BLjava/lang/Long;Z)[B

    move-result-object p0

    return-object p0
.end method
