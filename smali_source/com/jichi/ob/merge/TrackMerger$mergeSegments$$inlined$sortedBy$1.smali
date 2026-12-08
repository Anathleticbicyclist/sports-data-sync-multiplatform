.class public final Lcom/jichi/ob/merge/TrackMerger$mergeSegments$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jichi/ob/merge/TrackMerger;->mergeSegments(Ljava/util/List;I)Lcom/jichi/ob/merge/TrackMerger$MergedResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 TrackMerger.kt\ncom/jichi/ob/merge/TrackMerger\n*L\n1#1,328:1\n83#2:329\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    check-cast p1, Lcom/jichi/ob/merge/TrackMerger$Segment;

    # 保留原始段引用，供时间相同时的次级键使用
    move-object v4, p1

    .line 329
    invoke-virtual {p1}, Lcom/jichi/ob/merge/TrackMerger$Segment;->getPoints()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jichi/ob/GpxToFitConverter$TrackPoint;

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/jichi/ob/GpxToFitConverter$TrackPoint;->getTs()J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide v2, v0

    :goto_0
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    .line 102
    check-cast p1, Ljava/lang/Comparable;

    check-cast p2, Lcom/jichi/ob/merge/TrackMerger$Segment;

    # 保留原始段引用，供时间相同时的次级键使用
    move-object v5, p2

    .line 329
    invoke-virtual {p2}, Lcom/jichi/ob/merge/TrackMerger$Segment;->getPoints()Ljava/util/List;

    move-result-object p2

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/jichi/ob/GpxToFitConverter$TrackPoint;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Lcom/jichi/ob/GpxToFitConverter$TrackPoint;->getTs()J

    move-result-wide v0

    :cond_1
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    .line 102
    check-cast p2, Ljava/lang/Comparable;

    invoke-static {p1, p2}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    # 次级键：首点时间相同时按段名稳定排序（compareValues 语义：null 最小、双 null 返回 0、双非空真比较；2026-12-09 修正标签配对）
    if-nez p1, :cond_2

    invoke-virtual {v4}, Lcom/jichi/ob/merge/TrackMerger$Segment;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5}, Lcom/jichi/ob/merge/TrackMerger$Segment;->getName()Ljava/lang/String;

    move-result-object p2

    if-nez p1, :cond_a

    # name1 == null
    if-eqz p2, :cond_c

    const/4 p1, -0x1

    goto :goto_1

    :cond_a
    # name1 != null
    if-eqz p2, :cond_b

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    goto :goto_1

    :cond_c
    # 双 null
    const/4 p1, 0x0

    goto :goto_1

    :cond_b
    # name1 != null, name2 == null
    const/4 p1, 0x1

    :goto_1
    :cond_2
    return p1
.end method
