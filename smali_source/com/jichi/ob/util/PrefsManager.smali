.class public Lcom/jichi/ob/util/PrefsManager;
.super Ljava/lang/Object;
.source "PrefsManager.java"


# instance fields
.field private final ctx:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jichi/ob/util/PrefsManager;->ctx:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getDarkMode()Ljava/lang/String;
    .locals 1

    .line 6
    const-string v0, "system"

    return-object v0
.end method
