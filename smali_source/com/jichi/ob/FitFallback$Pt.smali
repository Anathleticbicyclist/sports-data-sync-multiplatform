.class final Lcom/jichi/ob/FitFallback$Pt;
.super Ljava/lang/Object;
.source "FitFallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jichi/ob/FitFallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pt"
.end annotation


# instance fields
.field cad:I

.field ele:D

.field hr:I

.field lat:D

.field lon:D

.field power:I

.field ts:J


# direct methods
.method constructor <init>(DDDJIII)V
    .registers 12

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-wide p1, p0, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    .line 169
    iput-wide p3, p0, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    .line 170
    iput-wide p5, p0, Lcom/jichi/ob/FitFallback$Pt;->ele:D

    .line 171
    iput-wide p7, p0, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    .line 172
    iput p9, p0, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    .line 173
    iput p10, p0, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    .line 174
    iput p11, p0, Lcom/jichi/ob/FitFallback$Pt;->power:I

    .line 175
    return-void
.end method
