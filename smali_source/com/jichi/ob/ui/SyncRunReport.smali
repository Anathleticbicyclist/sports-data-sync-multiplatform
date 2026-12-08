.class public final Lcom/jichi/ob/ui/SyncRunReport;
.super Ljava/lang/Object;
.source "SyncRunReport.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final ENTRIES:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final INSTANCE:Lcom/jichi/ob/ui/SyncRunReport;

.field private static final MAX_SUMMARY_ITEMS:I = 0x50

.field public static final ST_FAIL:Ljava/lang/String; = "fail"

.field public static final ST_OK:Ljava/lang/String; = "ok"

.field public static final ST_SKIP:Ljava/lang/String; = "skip"

.field private static activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static currentRecord:Lcom/jichi/ob/model/ActivityRecord;

.field private static currentTarget:Lcom/jichi/ob/model/DataSource;

.field private static lastDownloadDetail:Ljava/lang/String;

.field private static pendingToast:Ljava/lang/String;

.field private static retryIndex:I

.field private static retryMessage:Ljava/lang/String;

.field private static retryStatus:Ljava/lang/String;

.field private static retrying:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jichi/ob/ui/SyncRunReport;

    invoke-direct {v0}, Lcom/jichi/ob/ui/SyncRunReport;-><init>()V

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->INSTANCE:Lcom/jichi/ob/ui/SyncRunReport;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->activityRef:Ljava/lang/ref/WeakReference;

    const/4 v0, -0x1

    sput v0, Lcom/jichi/ob/ui/SyncRunReport;->retryIndex:I

    const-string v0, ""

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->retryStatus:Ljava/lang/String;

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->pendingToast:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attach(Landroid/app/Activity;)V
    .locals 1

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->activityRef:Ljava/lang/ref/WeakReference;

    :cond_0
    return-void
.end method

.method public static declared-synchronized begin()V
    .locals 2

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    const/4 v1, 0x0

    sput-object v1, Lcom/jichi/ob/ui/SyncRunReport;->currentRecord:Lcom/jichi/ob/model/ActivityRecord;

    sput-object v1, Lcom/jichi/ob/ui/SyncRunReport;->currentTarget:Lcom/jichi/ob/model/DataSource;

    sput-object v1, Lcom/jichi/ob/ui/SyncRunReport;->lastDownloadDetail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized beginRecord(Lcom/jichi/ob/model/ActivityRecord;)V
    .locals 1

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/jichi/ob/ui/SyncRunReport;->currentRecord:Lcom/jichi/ob/model/ActivityRecord;

    const/4 p0, 0x0

    sput-object p0, Lcom/jichi/ob/ui/SyncRunReport;->currentTarget:Lcom/jichi/ob/model/DataSource;

    sput-object p0, Lcom/jichi/ob/ui/SyncRunReport;->lastDownloadDetail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized beginTarget(Lcom/jichi/ob/model/DataSource;)V
    .locals 1

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/jichi/ob/ui/SyncRunReport;->currentTarget:Lcom/jichi/ob/model/DataSource;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static classify(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string/jumbo v0, "\u672a\u77e5"

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string/jumbo v1, "\u8d85\u65f6"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string/jumbo v1, "timeout"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_14

    const-string/jumbo v1, "timed out"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_9

    :cond_1
    const-string v1, "401"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "403"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "\u767b\u5f55"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "token"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "\u8ba4\u8bc1"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "\u51ed\u8bc1"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "\u672a\u767b\u5f55"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "expired"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string/jumbo v1, "unauthorized"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_13

    const-string v1, "forbidden"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_8

    :cond_2
    const-string/jumbo v1, "\u98ce\u63a7"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string/jumbo v1, "\u51b7\u5374"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string/jumbo v1, "\u9650\u6d41"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string v1, "429"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string/jumbo v1, "\u4eba\u673a"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_12

    const-string/jumbo v1, "\u9891\u7e41"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_7

    :cond_3
    const-string/jumbo v1, "\u4e0d\u652f\u6301"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string/jumbo v1, "\u672a\u5f00\u653e"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_11

    const-string/jumbo v1, "\u4e0d\u53ef\u7528"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto/16 :goto_6

    :cond_4
    const-string/jumbo v1, "\u89e3\u6790"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string/jumbo v1, "\u6587\u4ef6\u6570\u636e\u65e0\u6548"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string/jumbo v1, "\u683c\u5f0f"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "invalid"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "magic"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    const-string v1, "fit"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto/16 :goto_5

    :cond_5
    const-string/jumbo v1, "\u5df2\u5b58\u5728"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string/jumbo v1, "\u91cd\u590d"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    const-string v1, "duplicate"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto/16 :goto_4

    :cond_6
    const-string/jumbo v1, "\u78c1\u76d8"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string/jumbo v1, "\u5b58\u50a8"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string/jumbo v1, "\u7a7a\u95f4"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string v1, "enospc"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string/jumbo v1, "write failed"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_e

    const-string/jumbo v1, "\u5199\u5165"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto/16 :goto_3

    :cond_7
    const-string v1, "500"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "502"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "503"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "504"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "server"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_2

    :cond_8
    const-string/jumbo v1, "\u8fde\u63a5"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "connect"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string/jumbo v1, "\u7f51\u7edc"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string/jumbo v1, "socket"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string/jumbo v1, "ssl"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "handshake"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string/jumbo v1, "unknownhost"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "eof"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_1

    :cond_9
    const-string/jumbo v1, "\u6743\u9650"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "permission"

    invoke-static {p0, v1}, Lcom/jichi/ob/ui/SyncRunReport;->contains(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    goto :goto_0

    :cond_a
    return-object v0

    :cond_b
    :goto_0
    const-string/jumbo p0, "\u6743\u9650\u4e0d\u8db3"

    return-object p0

    :cond_c
    :goto_1
    const-string/jumbo p0, "\u8fde\u63a5\u5931\u8d25"

    return-object p0

    :cond_d
    :goto_2
    const-string/jumbo p0, "\u5e73\u53f0\u670d\u52a1\u5f02\u5e38"

    return-object p0

    :cond_e
    :goto_3
    const-string/jumbo p0, "\u78c1\u76d8/\u5b58\u50a8"

    return-object p0

    :cond_f
    :goto_4
    const-string/jumbo p0, "\u91cd\u590d\u8bb0\u5f55"

    return-object p0

    :cond_10
    :goto_5
    const-string/jumbo p0, "\u6587\u4ef6\u65e0\u6548/\u89e3\u6790\u5931\u8d25"

    return-object p0

    :cond_11
    :goto_6
    const-string/jumbo p0, "\u5e73\u53f0\u4e0d\u652f\u6301\u4e0a\u4f20"

    return-object p0

    :cond_12
    :goto_7
    const-string/jumbo p0, "\u98ce\u63a7/\u9650\u6d41"

    return-object p0

    :cond_13
    :goto_8
    const-string/jumbo p0, "\u767b\u5f55\u6001\u5931\u6548"

    return-object p0

    :cond_14
    :goto_9
    const-string/jumbo p0, "\u7f51\u7edc\u8d85\u65f6"

    return-object p0
.end method

.method public static declared-synchronized clear()V
    .locals 2

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/jichi/ob/ui/SyncRunReport;->begin()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static clip(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_1

    return-object p0

    :cond_1
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static colorFor(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    :try_start_0
    const-string v0, "ok"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0

    :cond_0
    const-string/jumbo v0, "skip"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0

    :cond_1
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const p0, -0x777778

    return p0
.end method

.method static colorSecondary(Landroid/content/Context;)I
    .locals 1

    const/4 v0, 0x5

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const p0, -0x777778

    return p0
.end method

.method private static contains(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static declared-synchronized count(Ljava/lang/String;)I
    .locals 6

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    nop

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    :try_start_0
    sget-object v4, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v2, v5, :cond_1

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    if-eqz v4, :cond_0

    if-eqz p0, :cond_0

    aget-object v4, v4, v1

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    monitor-exit v0

    return v3

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized entryAt(I)[Ljava/lang/Object;
    .locals 3

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    if-ltz p0, :cond_1

    :try_start_0
    sget-object v1, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt p0, v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static declared-synchronized finishRetry(ILjava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-boolean v1, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z

    const/4 v2, -0x1

    sput v2, Lcom/jichi/ob/ui/SyncRunReport;->retryIndex:I

    if-nez p1, :cond_0

    const-string p1, "fail"

    :cond_0
    sput-object p1, Lcom/jichi/ob/ui/SyncRunReport;->retryStatus:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    move-object p1, p2

    :goto_0
    sput-object p1, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->entryAt(I)[Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_3

    sget-object p1, Lcom/jichi/ob/ui/SyncRunReport;->retryStatus:Ljava/lang/String;

    aput-object p1, p0, v1

    invoke-static {p2}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    aput-object p1, p0, v1

    const-string p1, "fail"

    sget-object v1, Lcom/jichi/ob/ui/SyncRunReport;->retryStatus:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x6

    const/4 v2, 0x5

    if-eqz p1, :cond_2

    invoke-static {p2}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, v2

    invoke-static {p2}, Lcom/jichi/ob/ui/SyncRunReport;->classify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, v1

    goto :goto_1

    :cond_2
    const-string p1, ""

    aput-object p1, p0, v2

    const-string p1, ""

    aput-object p1, p0, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    :goto_1
    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    :try_start_2
    invoke-static {}, Lcom/jichi/ob/ui/SyncRunReport;->getActivity()Landroid/app/Activity;

    move-result-object p0

    instance-of p1, p0, Lcom/jichi/ob/MainActivity;

    if-eqz p1, :cond_4

    sget-object p1, Lcom/jichi/ob/ui/SyncRunReport;->INSTANCE:Lcom/jichi/ob/ui/SyncRunReport;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_4
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized formatSummary()Ljava/lang/String;
    .locals 11

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6210\u529f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ok"

    invoke-static {v3}, Lcom/jichi/ob/ui/SyncRunReport;->count(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u8df3\u8fc7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "skip"

    invoke-static {v3}, Lcom/jichi/ob/ui/SyncRunReport;->count(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 \u5931\u8d25 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "fail"

    invoke-static {v3}, Lcom/jichi/ob/ui/SyncRunReport;->count(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    nop

    const/4 v2, 0x0

    move v4, v2

    move v5, v4

    :goto_0
    sget-object v6, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_5

    const/16 v7, 0x50

    if-ge v5, v7, :cond_5

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Object;

    if-eqz v6, :cond_4

    aget-object v7, v6, v2

    if-nez v7, :cond_1

    goto/16 :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    const-string v8, "ok"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-eqz v7, :cond_2

    const-string/jumbo v7, "\u2705 "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v9, v6, v9

    invoke-static {v9}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u2192 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v6, v6, v8

    invoke-static {v6}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_1

    :cond_2
    const-string/jumbo v7, "skip"

    aget-object v10, v6, v2

    invoke-virtual {v7, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v10, 0x6

    if-eqz v7, :cond_3

    const-string/jumbo v7, "\u23ed "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v9, v6, v9

    invoke-static {v9}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u2192 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v6, v8

    invoke-static {v8}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string/jumbo v8, "\uff08"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v6, v6, v10

    invoke-static {v6}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string/jumbo v7, "\uff09\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    const-string/jumbo v7, "\u274c "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v9, v6, v9

    invoke-static {v9}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u2192 "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v6, v8

    invoke-static {v8}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v7, "   \u539f\u56e0["

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    aget-object v8, v6, v10

    invoke-static {v8}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "]\uff1a"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const/4 v8, 0x5

    aget-object v6, v6, v8

    invoke-static {v6}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v8, 0xa0

    invoke-static {v6, v8}, Lcom/jichi/ob/ui/SyncRunReport;->clip(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v5, :cond_6

    const-string/jumbo v2, "\u2026 \u5176\u4f59 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u6761\u7565\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v1, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getActivity()Landroid/app/Activity;
    .locals 1

    sget-object v0, Lcom/jichi/ob/ui/SyncRunReport;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    return-object v0
.end method

.method public static declared-synchronized isRetrying()Z
    .locals 2

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized lastRetryIndex()I
    .locals 2

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/jichi/ob/ui/SyncRunReport;->retryIndex:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static newEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jichi/ob/model/ActivityRecord;Lcom/jichi/ob/model/DataSource;Lcom/jichi/ob/model/DataSource;)[Ljava/lang/Object;
    .locals 2

    const/16 v0, 0xc

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    const/4 p0, 0x2

    aput-object p2, v0, p0

    const/4 p0, 0x3

    aput-object p3, v0, p0

    const/4 p0, 0x4

    invoke-static {p4}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    const/4 p0, 0x5

    invoke-static {p5}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    const/4 p0, 0x6

    invoke-static {p6}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, p0

    new-instance p0, Ljava/text/SimpleDateFormat;

    const-string p1, "HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance p1, Ljava/util/Date;

    invoke-direct {p1}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x7

    aput-object p0, v0, p1

    const/16 p0, 0x8

    aput-object p7, v0, p0

    const/16 p0, 0x9

    aput-object p9, v0, p0

    const/16 p0, 0xa

    aput-object p8, v0, p0

    if-nez p7, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p7}, Lcom/jichi/ob/model/ActivityRecord;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    const/16 p1, 0xb

    aput-object p0, v0, p1

    return-object v0
.end method

.method public static declared-synchronized note(Lcom/jichi/ob/model/DataSource;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget-object v8, Lcom/jichi/ob/ui/SyncRunReport;->currentRecord:Lcom/jichi/ob/model/ActivityRecord;

    if-eqz v8, :cond_15

    if-eqz p0, :cond_15

    if-nez p1, :cond_0

    goto/16 :goto_a

    :cond_0
    const-string v1, "dl"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sput-object p1, Lcom/jichi/ob/ui/SyncRunReport;->lastDownloadDetail:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :cond_1
    :try_start_1
    sget-boolean v1, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    :try_start_2
    invoke-virtual {p0}, Lcom/jichi/ob/model/DataSource;->getShortName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8}, Lcom/jichi/ob/model/ActivityRecord;->getSource()Lcom/jichi/ob/model/DataSource;

    move-result-object v9

    const/4 v2, 0x0

    if-nez v9, :cond_3

    move-object v3, v2

    goto :goto_0

    :cond_3
    invoke-virtual {v9}, Lcom/jichi/ob/model/DataSource;->getShortName()Ljava/lang/String;

    move-result-object v3

    :goto_0
    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    if-eqz v3, :cond_4

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v1, v4

    goto :goto_1

    :cond_4
    move v1, v5

    :goto_1
    const-string/jumbo v3, "\u4e0a\u4f20"

    invoke-static {p1, v3}, Lcom/jichi/ob/ui/SyncRunReport;->startsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string/jumbo v3, "\u91cd\u8bd5\u4e0a\u4f20"

    invoke-static {p1, v3}, Lcom/jichi/ob/ui/SyncRunReport;->startsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string/jumbo v3, "\u5df2\u4e0a\u4f20"

    invoke-static {p1, v3}, Lcom/jichi/ob/ui/SyncRunReport;->startsWith(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    move v4, v5

    goto :goto_3

    :cond_6
    :goto_2
    nop

    :goto_3
    if-eqz v1, :cond_7

    const-string v3, "ok"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_7

    if-nez v4, :cond_7

    monitor-exit v0

    return-void

    :cond_7
    :try_start_3
    const-string v3, "ok"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string p2, "ok"

    const-string v3, ""

    move-object v7, v3

    goto :goto_5

    :cond_8
    const-string/jumbo v3, "skip"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const-string/jumbo p2, "skip"

    if-eqz v1, :cond_9

    const-string/jumbo v3, "\u5df2\u540c\u6b65(\u8bb0\u5fc6)"

    goto :goto_4

    :cond_9
    const-string/jumbo v3, "\u5e73\u53f0\u5df2\u5b58\u5728"

    :goto_4
    move-object v7, v3

    goto :goto_5

    :cond_a
    const-string v3, "pending"

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    const-string/jumbo p2, "skip"

    const-string/jumbo v3, "\u5e73\u53f0\u5904\u7406\u4e2d"

    move-object v7, v3

    goto :goto_5

    :cond_b
    const-string p2, "fail"

    invoke-static {p1}, Lcom/jichi/ob/ui/SyncRunReport;->classify(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v7, v3

    :goto_5
    nop

    if-eqz v4, :cond_e

    if-nez v1, :cond_c

    move-object v2, p0

    :cond_c
    if-nez v2, :cond_d

    sget-object v2, Lcom/jichi/ob/ui/SyncRunReport;->currentTarget:Lcom/jichi/ob/model/DataSource;

    move-object v10, v2

    goto :goto_6

    :cond_d
    move-object v10, v2

    goto :goto_6

    :cond_e
    if-nez v1, :cond_f

    move-object v10, p0

    goto :goto_6

    :cond_f
    move-object v10, v2

    :goto_6
    if-eqz v10, :cond_10

    invoke-virtual {v10}, Lcom/jichi/ob/model/DataSource;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    move-object v4, p0

    goto :goto_7

    :cond_10
    if-eqz v1, :cond_11

    const-string v2, "fail"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    const-string/jumbo p0, "\uff08\u4e0b\u8f7d\u9636\u6bb5\uff09"

    move-object v4, p0

    goto :goto_7

    :cond_11
    if-eqz v1, :cond_12

    const-string/jumbo p0, "\uff08\u540c\u6b65\u8bb0\u5fc6\uff09"

    move-object v4, p0

    goto :goto_7

    :cond_12
    invoke-virtual {p0}, Lcom/jichi/ob/model/DataSource;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    move-object v4, p0

    :goto_7
    invoke-virtual {v8}, Lcom/jichi/ob/model/ActivityRecord;->getTitle()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-nez v9, :cond_13

    const-string p0, ""

    goto :goto_8

    :cond_13
    invoke-virtual {v9}, Lcom/jichi/ob/model/DataSource;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->safe(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_8
    move-object v3, p0

    const-string p0, "fail"

    invoke-virtual {p0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    move-object v6, p1

    goto :goto_9

    :cond_14
    const-string p0, ""

    move-object v6, p0

    :goto_9
    sget-object p0, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    move-object v1, p2

    move-object v5, p1

    invoke-static/range {v1 .. v10}, Lcom/jichi/ob/ui/SyncRunReport;->newEntry(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/jichi/ob/model/ActivityRecord;Lcom/jichi/ob/model/DataSource;Lcom/jichi/ob/model/DataSource;)[Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_b

    :cond_15
    :goto_a
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :goto_b
    monitor-exit v0

    return-void
.end method

.method public static openDialog(Ljava/lang/String;)V
    .locals 1

    invoke-static {}, Lcom/jichi/ob/ui/SyncRunReport;->getActivity()Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p0, :cond_1

    const-string p0, "all"

    :cond_1
    invoke-static {v0, p0}, Lcom/jichi/ob/ui/SyncRunDetailDialog;->show(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static prepareCacheFile(Lcom/jichi/ob/MainActivity;[BLcom/jichi/ob/model/DataSource;Lcom/jichi/ob/model/ActivityRecord;)Ljava/io/File;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    if-nez p3, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Lcom/jichi/ob/MainActivity;->access$isFit(Lcom/jichi/ob/MainActivity;[B)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "fit"

    goto :goto_0

    :cond_1
    const-string v1, "gpx"

    :goto_0
    sget-object v2, Lcom/jichi/ob/util/FileNameGenerator;->INSTANCE:Lcom/jichi/ob/util/FileNameGenerator;

    invoke-virtual {v2, p2, p3, v1}, Lcom/jichi/ob/util/FileNameGenerator;->generate(Lcom/jichi/ob/model/DataSource;Lcom/jichi/ob/model/ActivityRecord;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/jichi/ob/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {p3, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    nop

    return-object p3

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p0

    return-object v0

    :cond_2
    :goto_1
    return-object v0
.end method

.method public static declared-synchronized retry(I)V
    .locals 8

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/jichi/ob/ui/SyncRunReport;->getActivity()Landroid/app/Activity;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    :try_start_1
    sget-boolean v2, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z

    if-eqz v2, :cond_1

    const-string/jumbo p0, "\u540c\u6b65/\u91cd\u8bd5\u8fdb\u884c\u4e2d\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {v1, p0}, Lcom/jichi/ob/ui/SyncRunReport;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/jichi/ob/ui/SyncRunReport;->entryAt(I)[Ljava/lang/Object;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    :try_start_3
    const-string v3, "fail"

    const/4 v4, 0x0

    aget-object v5, v2, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string/jumbo p0, "\u4ec5\u300c\u5931\u8d25\u300d\u8bb0\u5f55\u652f\u6301\u5355\u6761\u91cd\u8bd5"

    invoke-static {v1, p0}, Lcom/jichi/ob/ui/SyncRunReport;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    monitor-exit v0

    return-void

    :cond_3
    const/16 v3, 0x8

    :try_start_4
    aget-object v3, v2, v3

    instance-of v5, v3, Lcom/jichi/ob/model/ActivityRecord;

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    check-cast v3, Lcom/jichi/ob/model/ActivityRecord;

    goto :goto_0

    :cond_4
    move-object v3, v6

    :goto_0
    const/16 v5, 0xa

    aget-object v5, v2, v5

    instance-of v7, v5, Lcom/jichi/ob/model/DataSource;

    if-eqz v7, :cond_5

    check-cast v5, Lcom/jichi/ob/model/DataSource;

    goto :goto_1

    :cond_5
    move-object v5, v6

    :goto_1
    const/16 v7, 0x9

    aget-object v2, v2, v7

    instance-of v7, v2, Lcom/jichi/ob/model/DataSource;

    if-eqz v7, :cond_6

    move-object v6, v2

    check-cast v6, Lcom/jichi/ob/model/DataSource;

    :cond_6
    if-eqz v3, :cond_9

    if-nez v6, :cond_7

    goto :goto_3

    :cond_7
    instance-of v2, v1, Lcom/jichi/ob/MainActivity;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-nez v2, :cond_8

    monitor-exit v0

    return-void

    :cond_8
    const/4 v2, 0x1

    :try_start_5
    sput-boolean v2, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z

    sput p0, Lcom/jichi/ob/ui/SyncRunReport;->retryIndex:I

    const-string v2, ""

    sput-object v2, Lcom/jichi/ob/ui/SyncRunReport;->retryStatus:Ljava/lang/String;

    const-string v2, ""

    sput-object v2, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    check-cast v1, Lcom/jichi/ob/MainActivity;

    move-object v2, v1

    invoke-static {v2, p0, v3, v5, v6}, Lcom/jichi/ob/ui/SyncRunRetry;->start(Lcom/jichi/ob/MainActivity;ILcom/jichi/ob/model/ActivityRecord;Lcom/jichi/ob/model/DataSource;Lcom/jichi/ob/model/DataSource;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_7
    sput-boolean v4, Lcom/jichi/ob/ui/SyncRunReport;->retrying:Z

    const/4 v2, -0x1

    sput v2, Lcom/jichi/ob/ui/SyncRunReport;->retryIndex:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u91cd\u8bd5\u542f\u52a8\u5931\u8d25: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/jichi/ob/ui/SyncRunReport;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :goto_2
    monitor-exit v0

    return-void

    :cond_9
    :goto_3
    :try_start_8
    const-string/jumbo p0, "\u8be5\u6761\u4e3a\u4e0b\u8f7d\u9636\u6bb5\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u5f00\u59cb\u4e00\u6b21\u540c\u6b65"

    invoke-static {v1, p0}, Lcom/jichi/ob/ui/SyncRunReport;->toast(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private static safe(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static declared-synchronized size()I
    .locals 2

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized snapshot()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Lcom/jichi/ob/ui/SyncRunReport;->ENTRIES:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static startsWith(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    const-class v0, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sput-object p1, Lcom/jichi/ob/ui/SyncRunReport;->pendingToast:Ljava/lang/String;

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    sget-object p1, Lcom/jichi/ob/ui/SyncRunReport;->INSTANCE:Lcom/jichi/ob/ui/SyncRunReport;

    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Ljava/lang/Integer;

    if-eqz v0, :cond_1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/jichi/ob/ui/SyncRunReport;->retry(I)V

    goto :goto_0

    :cond_1
    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_2

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lcom/jichi/ob/ui/SyncRunReport;->openDialog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p1

    :goto_1
    return-void
.end method

.method public run()V
    .locals 6

    :try_start_0
    invoke-static {}, Lcom/jichi/ob/ui/SyncRunReport;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const-class v1, Lcom/jichi/ob/ui/SyncRunReport;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sget-object v2, Lcom/jichi/ob/ui/SyncRunReport;->pendingToast:Ljava/lang/String;

    const-string v3, ""

    sput-object v3, Lcom/jichi/ob/ui/SyncRunReport;->pendingToast:Ljava/lang/String;

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    if-eqz v0, :cond_0

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void

    :cond_1
    instance-of v2, v0, Lcom/jichi/ob/MainActivity;

    if-nez v2, :cond_2

    return-void

    :cond_2
    check-cast v0, Lcom/jichi/ob/MainActivity;

    move-object v2, v0

    invoke-static {v2}, Lcom/jichi/ob/MainActivity;->access$getSyncFragment$p(Lcom/jichi/ob/MainActivity;)Lcom/jichi/ob/ui/SyncFragment;

    move-result-object v3

    invoke-static {v2}, Lcom/jichi/ob/MainActivity;->access$getPrefs$p(Lcom/jichi/ob/MainActivity;)Lcom/jichi/ob/util/PrefsManager;

    move-result-object v2

    if-eqz v3, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/jichi/ob/util/PrefsManager;->getStatOk()I

    move-result v4

    invoke-virtual {v2}, Lcom/jichi/ob/util/PrefsManager;->getStatSkip()I

    move-result v5

    invoke-virtual {v2}, Lcom/jichi/ob/util/PrefsManager;->getStatFail()I

    move-result v2

    invoke-virtual {v3, v4, v5, v2}, Lcom/jichi/ob/ui/SyncFragment;->setStats(III)V

    :cond_3
    sget-object v2, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4

    sget-object v2, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_4
    const-string v0, ""

    sput-object v0, Lcom/jichi/ob/ui/SyncRunReport;->retryMessage:Ljava/lang/String;

    invoke-static {}, Lcom/jichi/ob/ui/SyncRunDetailDialog;->reopen()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    :goto_0
    return-void
.end method
