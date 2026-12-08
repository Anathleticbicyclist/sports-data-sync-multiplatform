.class public Lcom/jichi/ob/ObApp;
.super Landroid/app/Application;
.source "ObApp.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method public static fallbackWrite(Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/jichi/ob/ObCrashHandler;->writeText(Ljava/io/File;Ljava/lang/String;)Z

    .line 52
    return-void
.end method

.method private install()V
    .locals 13

    .line 17
    const-string v0, "crash"

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/io/File;

    .line 19
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/File;

    sget-object v5, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v5}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    const-string v6, "\u9e21\u7fc5\u5e78\u54f2\u8fc8\u8fdbOB/crash"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v4, v2, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 20
    :catchall_0
    move-exception v4

    :goto_0
    nop

    .line 22
    const/4 v4, 0x1

    :try_start_1
    invoke-virtual {p0, v0}, Lcom/jichi/ob/ObApp;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    aput-object v5, v2, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 23
    :catchall_1
    move-exception v5

    :goto_1
    nop

    .line 24
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lcom/jichi/ob/ObApp;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-direct {v5, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v6, 0x2

    aput-object v5, v2, v6

    .line 25
    new-instance v5, Ljava/io/File;

    invoke-virtual {p0}, Lcom/jichi/ob/ObApp;->getCacheDir()Ljava/io/File;

    move-result-object v7

    invoke-direct {v5, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v0, 0x3

    aput-object v5, v2, v0

    .line 27
    new-array v5, v0, [Ljava/io/File;

    .line 28
    nop

    .line 29
    const-string v7, "internal"

    const-string v8, "cache"

    const-string v9, "download"

    const-string v10, "external"

    filled-new-array {v9, v10, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    .line 30
    move v8, v3

    move v9, v8

    :goto_2
    const-string v10, "crash_last.txt"

    if-ge v8, v1, :cond_1

    if-ge v9, v0, :cond_1

    .line 31
    aget-object v11, v2, v8

    aget-object v12, v7, v8

    invoke-static {v11, v12}, Lcom/jichi/ob/ObCrashHandler;->probeDir(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 32
    if-eqz v11, :cond_0

    .line 33
    new-instance v12, Ljava/io/File;

    invoke-direct {v12, v11, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v12, v5, v9

    .line 34
    add-int/lit8 v9, v9, 0x1

    .line 30
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 37
    :cond_1
    if-nez v9, :cond_2

    .line 38
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/jichi/ob/ObApp;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v0, v5, v3

    .line 39
    move v9, v4

    .line 41
    :cond_2
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 42
    new-instance v1, Lcom/jichi/ob/ObCrashHandler;

    aget-object v2, v5, v3

    aget-object v4, v5, v4

    aget-object v7, v5, v6

    invoke-direct {v1, v2, v4, v7, v0}, Lcom/jichi/ob/ObCrashHandler;-><init>(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 44
    :try_start_2
    aget-object v0, v5, v3

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    .line 45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handler installed\npath="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget-object v2, v5, v3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 46
    new-instance v2, Ljava/io/File;

    const-string v3, "handler_ok.txt"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v1}, Lcom/jichi/ob/ObCrashHandler;->writeText(Ljava/io/File;Ljava/lang/String;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_4

    .line 47
    :catchall_2
    move-exception v0

    :goto_4
    nop

    .line 48
    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 1

    .line 9
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 11
    :try_start_0
    invoke-direct {p0}, Lcom/jichi/ob/ObApp;->install()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    goto :goto_0

    .line 12
    :catchall_0
    move-exception v0

    .line 14
    :goto_0
    return-void
.end method
