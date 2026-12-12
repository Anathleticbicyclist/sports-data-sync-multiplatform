.class public final Lcom/jichi/ob/SyncTally;
.super Ljava/lang/Object;
.source "SyncTally.java"


# static fields
.field private static pending:I


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method public static declared-synchronized hitPending()V
    .registers 2

    const-class v0, Lcom/jichi/ob/SyncTally;

    monitor-enter v0

    .line 21
    :try_start_3
    sget v1, Lcom/jichi/ob/SyncTally;->pending:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/jichi/ob/SyncTally;->pending:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    .line 22
    monitor-exit v0

    return-void

    .line 20
    :catchall_b
    move-exception v1

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static declared-synchronized plusPending(I)I
    .registers 3

    const-class v0, Lcom/jichi/ob/SyncTally;

    monitor-enter v0

    .line 26
    :try_start_3
    sget v1, Lcom/jichi/ob/SyncTally;->pending:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_8

    add-int/2addr p0, v1

    monitor-exit v0

    return p0

    .line 26
    :catchall_8
    move-exception p0

    :try_start_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p0
.end method

.method public static declared-synchronized reset()V
    .registers 2

    const-class v0, Lcom/jichi/ob/SyncTally;

    monitor-enter v0

    .line 16
    const/4 v1, 0x0

    :try_start_4
    sput v1, Lcom/jichi/ob/SyncTally;->pending:I
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_8

    .line 17
    monitor-exit v0

    return-void

    .line 15
    :catchall_8
    move-exception v1

    :try_start_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw v1
.end method
