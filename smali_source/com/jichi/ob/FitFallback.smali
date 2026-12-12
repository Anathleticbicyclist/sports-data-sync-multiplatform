.class public final Lcom/jichi/ob/FitFallback;
.super Ljava/lang/Object;
.source "FitFallback.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jichi/ob/FitFallback$Pt;
    }
.end annotation


# static fields
.field private static final CAD_RE:Ljava/util/regex/Pattern;

.field private static final CRC_TABLE:[I

.field private static final ELE_RE:Ljava/util/regex/Pattern;

.field private static final FIT_EPOCH_OFFSET:J = 0x259d4c00L

.field private static final HR_RE:Ljava/util/regex/Pattern;

.field private static final META_CAL_RE:Ljava/util/regex/Pattern;

.field private static final META_DIST_RE:Ljava/util/regex/Pattern;

.field private static final META_DUR_RE:Ljava/util/regex/Pattern;

.field private static final NAME_RE:Ljava/util/regex/Pattern;

.field private static final POWER_RE:Ljava/util/regex/Pattern;

.field private static final TIME_RE:Ljava/util/regex/Pattern;

.field private static final TRKPT_RE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 32
    const-string v0, "<trkpt\\s+(?:lat=\"([-\\d.]+)\"\\s+lon=\"([-\\d.]+)\"|lon=\"([-\\d.]+)\"\\s+lat=\"([-\\d.]+)\")[^>]*>(.*?)</trkpt>"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->TRKPT_RE:Ljava/util/regex/Pattern;

    .line 35
    const-string v0, "<ele>([-\\d.]+)</ele>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->ELE_RE:Ljava/util/regex/Pattern;

    .line 36
    const-string v0, "<time>([^<]+)</time>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->TIME_RE:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "<gpxtpx:hr>(\\d+)</gpxtpx:hr>|<hr>(\\d+)</hr>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->HR_RE:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "<gpxtpx:cad>(\\d+)</gpxtpx:cad>|<cadence>(\\d+)</cadence>|<cad>(\\d+)</cad>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->CAD_RE:Ljava/util/regex/Pattern;

    .line 39
    const-string v0, "<gpxtpx:power>(\\d+)</gpxtpx:power>|<power>(\\d+)</power>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->POWER_RE:Ljava/util/regex/Pattern;

    .line 40
    const-string v0, "<name>([^<]+)</name>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->NAME_RE:Ljava/util/regex/Pattern;

    .line 41
    const-string v0, "<jichi:distance>([\\d.]+)</jichi:distance>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->META_DIST_RE:Ljava/util/regex/Pattern;

    .line 42
    const-string v0, "<jichi:duration>(\\d+)</jichi:duration>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->META_DUR_RE:Ljava/util/regex/Pattern;

    .line 43
    const-string v0, "<jichi:calorie>(\\d+)</jichi:calorie>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/jichi/ob/FitFallback;->META_CAL_RE:Ljava/util/regex/Pattern;

    .line 45
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_5c

    sput-object v0, Lcom/jichi/ob/FitFallback;->CRC_TABLE:[I

    return-void

    :array_5c
    .array-data 4
        0x0
        0xcc01
        0xd801
        0x1400
        0xf001
        0x3c00
        0x2800
        0xe401
        0xa001
        0x6c00
        0x7800
        0xb401
        0x5000
        0x9c01
        0x8801
        0x4400
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    return-void
.end method

.method private static buildFitFile([B)[B
    .registers 11

    .line 581
    const/16 v0, 0xe

    new-array v1, v0, [B

    .line 582
    const/4 v2, 0x0

    aput-byte v0, v1, v2

    .line 583
    const/4 v3, 0x1

    const/16 v4, 0x10

    aput-byte v4, v1, v3

    .line 584
    const/4 v5, 0x2

    const/16 v6, 0x54

    aput-byte v6, v1, v5

    .line 585
    const/4 v7, 0x3

    const/16 v8, 0x8

    aput-byte v8, v1, v7

    .line 586
    array-length v7, p0

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/4 v9, 0x4

    aput-byte v7, v1, v9

    .line 587
    array-length v7, p0

    shr-int/2addr v7, v8

    and-int/lit16 v7, v7, 0xff

    int-to-byte v7, v7

    const/4 v9, 0x5

    aput-byte v7, v1, v9

    .line 588
    array-length v7, p0

    shr-int/lit8 v4, v7, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v7, 0x6

    aput-byte v4, v1, v7

    .line 589
    array-length v4, p0

    shr-int/lit8 v4, v4, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/4 v7, 0x7

    aput-byte v4, v1, v7

    .line 590
    const/16 v4, 0x2e

    aput-byte v4, v1, v8

    .line 591
    const/16 v4, 0x9

    const/16 v7, 0x46

    aput-byte v7, v1, v4

    .line 592
    const/16 v4, 0xa

    const/16 v7, 0x49

    aput-byte v7, v1, v4

    .line 593
    const/16 v4, 0xb

    aput-byte v6, v1, v4

    .line 594
    const/16 v4, 0xc

    invoke-static {v1, v2, v4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v6

    invoke-static {v6}, Lcom/jichi/ob/FitFallback;->fitCrc([B)I

    move-result v6

    .line 595
    and-int/lit16 v7, v6, 0xff

    int-to-byte v7, v7

    aput-byte v7, v1, v4

    .line 596
    shr-int/lit8 v4, v6, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/16 v6, 0xd

    aput-byte v4, v1, v6

    .line 597
    array-length v4, p0

    add-int/2addr v4, v0

    add-int/2addr v4, v5

    new-array v5, v4, [B

    .line 598
    invoke-static {v1, v2, v5, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 599
    array-length v1, p0

    invoke-static {p0, v2, v5, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 600
    invoke-static {p0}, Lcom/jichi/ob/FitFallback;->fitCrc([B)I

    move-result p0

    .line 601
    add-int/lit8 v0, v4, -0x2

    and-int/lit16 v1, p0, 0xff

    int-to-byte v1, v1

    aput-byte v1, v5, v0

    .line 602
    sub-int/2addr v4, v3

    shr-int/2addr p0, v8

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    aput-byte p0, v5, v4

    .line 603
    return-object v5
.end method

.method private static buildFullFit(Ljava/util/List;Ljava/lang/String;Ljava/lang/Long;Z)[B
    .registers 98
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jichi/ob/FitFallback$Pt;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            "Z)[B"
        }
    .end annotation

    .line 302
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 303
    nop

    .line 304
    const/4 v3, 0x0

    move v4, v3

    :goto_b
    const-wide/16 v5, 0x0

    if-ge v4, v2, :cond_27

    .line 305
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v7, v7, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v7, v7, v5

    if-lez v7, :cond_24

    .line 306
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v7, v4, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    .line 307
    goto :goto_28

    .line 304
    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_27
    move-wide v7, v5

    .line 310
    :goto_28
    cmp-long v4, v7, v5

    const-wide/16 v9, 0x3e8

    if-gtz v4, :cond_43

    .line 311
    if-eqz p2, :cond_3d

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-lez v4, :cond_3d

    .line 312
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    goto :goto_42

    .line 313
    :cond_3d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    div-long/2addr v7, v9

    :goto_42
    nop

    .line 316
    :cond_43
    const/4 v12, 0x1

    if-eqz p3, :cond_4a

    .line 317
    nop

    .line 318
    const/4 v13, 0x7

    const/4 v14, 0x2

    goto :goto_57

    .line 320
    :cond_4a
    invoke-static {v1}, Lcom/jichi/ob/FitFallback;->detectSport(Ljava/lang/String;)[I

    move-result-object v13

    .line 321
    aget v14, v13, v3

    .line 322
    aget v13, v13, v12

    .line 323
    if-gtz v14, :cond_57

    .line 324
    nop

    .line 325
    move v13, v3

    const/4 v14, 0x2

    .line 328
    :cond_57
    :goto_57
    sget-object v15, Lcom/jichi/ob/FitFallback;->META_DIST_RE:Ljava/util/regex/Pattern;

    move-wide/from16 v16, v9

    const-wide/16 v9, 0x0

    invoke-static {v1, v15, v9, v10}, Lcom/jichi/ob/FitFallback;->metaDouble(Ljava/lang/String;Ljava/util/regex/Pattern;D)D

    move-result-wide v18

    .line 329
    sget-object v15, Lcom/jichi/ob/FitFallback;->META_DUR_RE:Ljava/util/regex/Pattern;

    invoke-static {v1, v15, v5, v6}, Lcom/jichi/ob/FitFallback;->metaLong(Ljava/lang/String;Ljava/util/regex/Pattern;J)J

    move-result-wide v20

    .line 331
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    move-wide/from16 v22, v5

    iget-wide v5, v1, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v1, v5, v22

    if-lez v1, :cond_85

    add-int/lit8 v1, v2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v5, v1, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v1, v5, v22

    if-lez v1, :cond_85

    move v1, v12

    goto :goto_86

    :cond_85
    move v1, v3

    .line 332
    :goto_86
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v5, v5, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v5, v5, v22

    if-lez v5, :cond_9b

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v5, v5, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    goto :goto_9c

    :cond_9b
    move-wide v5, v7

    .line 333
    :goto_9c
    add-int/lit8 v15, v2, -0x1

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-wide/from16 p2, v9

    move-object/from16 v9, v24

    check-cast v9, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v9, v9, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v9, v9, v22

    if-lez v9, :cond_b7

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v9, v9, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    goto :goto_bd

    :cond_b7
    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-long v9, v9

    add-long/2addr v9, v7

    .line 334
    :goto_bd
    move-wide/from16 v25, v5

    const-wide/16 v4, 0x1

    if-eqz v1, :cond_dc

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v11, v1, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    move-wide/from16 v27, v7

    iget-wide v6, v1, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    sub-long/2addr v11, v6

    invoke-static {v4, v5, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    const/4 v1, 0x1

    goto :goto_e4

    :cond_dc
    move-wide/from16 v27, v7

    const/4 v1, 0x1

    invoke-static {v1, v15}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-long v6, v6

    .line 335
    :goto_e4
    if-ne v2, v1, :cond_e8

    const/4 v1, 0x1

    goto :goto_e9

    :cond_e8
    move v1, v3

    .line 336
    :goto_e9
    if-eqz v1, :cond_f2

    cmp-long v8, v20, v22

    if-lez v8, :cond_f2

    move-wide/from16 v7, v20

    goto :goto_f3

    .line 338
    :cond_f2
    move-wide v7, v6

    :goto_f3
    nop

    .line 339
    nop

    .line 340
    nop

    .line 341
    nop

    .line 342
    nop

    .line 343
    nop

    .line 344
    nop

    .line 345
    move-wide/from16 v11, p2

    move-wide/from16 v29, v11

    move-wide/from16 v31, v29

    move-wide/from16 v20, v4

    const/4 v6, 0x1

    move-wide/from16 v3, v31

    :goto_105
    if-ge v6, v2, :cond_15e

    .line 346
    add-int/lit8 v5, v6, -0x1

    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/jichi/ob/FitFallback$Pt;

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v33

    move-object/from16 v15, v33

    check-cast v15, Lcom/jichi/ob/FitFallback$Pt;

    .line 347
    move-wide/from16 v43, v9

    iget-wide v9, v5, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    move-wide/from16 v35, v9

    iget-wide v9, v5, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    move-wide/from16 v37, v9

    iget-wide v9, v15, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    move-wide/from16 v39, v9

    iget-wide v9, v15, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    move-wide/from16 v41, v9

    invoke-static/range {v35 .. v42}, Lcom/jichi/ob/FitFallback;->haversine(DDDD)D

    move-result-wide v9

    .line 348
    add-double/2addr v11, v9

    .line 349
    move-wide/from16 v35, v9

    iget-wide v9, v15, Lcom/jichi/ob/FitFallback$Pt;->ele:D

    move-wide/from16 v37, v9

    iget-wide v9, v5, Lcom/jichi/ob/FitFallback$Pt;->ele:D

    sub-double v9, v37, v9

    .line 350
    cmpl-double v33, v9, p2

    if-lez v33, :cond_13e

    add-double/2addr v3, v9

    goto :goto_143

    .line 351
    :cond_13e
    neg-double v9, v9

    add-double v9, v29, v9

    move-wide/from16 v29, v9

    .line 352
    :goto_143
    iget-wide v9, v15, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    move-wide/from16 v37, v3

    iget-wide v3, v5, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    sub-long/2addr v9, v3

    .line 353
    cmp-long v3, v9, v22

    if-lez v3, :cond_157

    .line 354
    long-to-double v3, v9

    div-double v9, v35, v3

    .line 355
    cmpl-double v3, v9, v31

    if-lez v3, :cond_157

    move-wide/from16 v31, v9

    .line 345
    :cond_157
    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v3, v37

    move-wide/from16 v9, v43

    goto :goto_105

    .line 358
    :cond_15e
    move-wide/from16 v43, v9

    if-eqz v1, :cond_174

    cmpl-double v1, v18, p2

    if-lez v1, :cond_174

    .line 359
    nop

    .line 360
    cmp-long v1, v7, v22

    if-lez v1, :cond_171

    long-to-double v5, v7

    div-double v5, v18, v5

    move-wide/from16 v31, v5

    goto :goto_176

    :cond_171
    move-wide/from16 v31, p2

    goto :goto_176

    .line 362
    :cond_174
    move-wide/from16 v18, v11

    :goto_176
    move-wide/from16 v10, v22

    move-wide/from16 v35, v10

    move-wide/from16 v37, v35

    move-wide/from16 v39, v37

    move-wide/from16 v41, v39

    move-wide/from16 v45, v41

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x0

    const/4 v15, 0x0

    :goto_186
    if-ge v15, v2, :cond_1d1

    .line 363
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jichi/ob/FitFallback$Pt;

    .line 364
    iget v12, v6, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    if-lez v12, :cond_1a2

    .line 365
    iget v12, v6, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    move-wide/from16 v47, v10

    int-to-long v10, v12

    add-long v35, v35, v10

    .line 366
    add-long v10, v47, v20

    .line 367
    iget v12, v6, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    if-le v12, v1, :cond_1a4

    iget v1, v6, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    goto :goto_1a4

    .line 364
    :cond_1a2
    move-wide/from16 v47, v10

    .line 369
    :cond_1a4
    :goto_1a4
    iget v12, v6, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    if-lez v12, :cond_1b8

    .line 370
    iget v12, v6, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    move-wide/from16 v47, v10

    int-to-long v10, v12

    add-long v39, v39, v10

    .line 371
    add-long v37, v37, v20

    .line 372
    iget v10, v6, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    if-le v10, v5, :cond_1ba

    iget v5, v6, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    goto :goto_1ba

    .line 369
    :cond_1b8
    move-wide/from16 v47, v10

    .line 374
    :cond_1ba
    :goto_1ba
    iget v10, v6, Lcom/jichi/ob/FitFallback$Pt;->power:I

    if-lez v10, :cond_1cc

    .line 375
    iget v10, v6, Lcom/jichi/ob/FitFallback$Pt;->power:I

    int-to-long v10, v10

    add-long v41, v41, v10

    .line 376
    add-long v45, v45, v20

    .line 377
    iget v10, v6, Lcom/jichi/ob/FitFallback$Pt;->power:I

    if-le v10, v9, :cond_1cc

    iget v6, v6, Lcom/jichi/ob/FitFallback$Pt;->power:I

    move v9, v6

    .line 362
    :cond_1cc
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v10, v47

    goto :goto_186

    .line 380
    :cond_1d1
    move-wide/from16 v47, v10

    cmp-long v6, v47, v22

    if-lez v6, :cond_1dc

    div-long v10, v35, v47

    long-to-int v15, v10

    move v10, v15

    goto :goto_1dd

    :cond_1dc
    const/4 v10, 0x0

    .line 381
    :goto_1dd
    cmp-long v6, v37, v22

    if-lez v6, :cond_1e6

    div-long v11, v39, v37

    long-to-int v15, v11

    move v11, v15

    goto :goto_1e7

    :cond_1e6
    const/4 v11, 0x0

    .line 382
    :goto_1e7
    cmp-long v6, v45, v22

    if-lez v6, :cond_1f3

    move v12, v2

    move-wide/from16 v20, v3

    div-long v2, v41, v45

    long-to-int v15, v2

    move v2, v15

    goto :goto_1f7

    :cond_1f3
    move v12, v2

    move-wide/from16 v20, v3

    const/4 v2, 0x0

    .line 383
    :goto_1f7
    if-lez v2, :cond_215

    const-wide v35, 0x408f400000000000L    # 1000.0

    int-to-double v3, v2

    move-wide/from16 v37, v3

    long-to-double v3, v7

    const-wide v39, 0x40ac200000000000L    # 3600.0

    div-double v3, v3, v39

    mul-double v3, v3, v37

    const-wide v37, 0x400ccccccccccccdL    # 3.6

    mul-double v3, v3, v37

    double-to-int v15, v3

    move v3, v15

    goto :goto_227

    .line 384
    :cond_215
    const-wide v35, 0x408f400000000000L    # 1000.0

    const/4 v3, 0x1

    if-ne v14, v3, :cond_226

    div-double v3, v18, v35

    const-wide/high16 v37, 0x404e000000000000L    # 60.0

    mul-double v3, v3, v37

    double-to-int v15, v3

    move v3, v15

    goto :goto_227

    :cond_226
    const/4 v3, 0x0

    .line 385
    :goto_227
    cmp-long v4, v7, v22

    if-lez v4, :cond_231

    move/from16 v33, v5

    long-to-double v4, v7

    div-double v4, v18, v4

    goto :goto_235

    :cond_231
    move/from16 v33, v5

    move-wide/from16 v4, p2

    .line 387
    :goto_235
    new-instance v15, Ljava/io/ByteArrayOutputStream;

    const/high16 v6, 0x10000

    invoke-direct {v15, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 390
    move-wide/from16 v37, v4

    const/4 v4, 0x0

    const/4 v6, 0x1

    filled-new-array {v4, v6, v4}, [I

    move-result-object v5

    const/16 v4, 0x84

    move-wide/from16 v39, v7

    const/4 v7, 0x2

    filled-new-array {v6, v7, v4}, [I

    move-result-object v8

    filled-new-array {v7, v7, v4}, [I

    move-result-object v6

    move-object v7, v6

    const/4 v6, 0x4

    const/16 v4, 0x86

    move/from16 v42, v12

    filled-new-array {v6, v6, v4}, [I

    move-result-object v12

    filled-new-array {v5, v8, v7, v12}, [[I

    move-result-object v5

    const/4 v7, 0x0

    invoke-static {v15, v7, v7, v5}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 391
    invoke-static {v15, v7}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 392
    move-object v5, v15

    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 393
    const/16 v7, 0xff

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 394
    const/4 v7, 0x1

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 395
    const-wide/32 v45, 0x259d4c00

    sub-long v7, v25, v45

    long-to-int v7, v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 398
    const/4 v15, 0x0

    filled-new-array {v15, v6, v4}, [I

    move-result-object v8

    const/4 v12, 0x1

    filled-new-array {v12, v12, v15}, [I

    move-result-object v4

    move/from16 v34, v9

    const/4 v6, 0x2

    filled-new-array {v6, v12, v15}, [I

    move-result-object v9

    const/4 v15, 0x3

    move/from16 p1, v2

    filled-new-array {v15, v12, v6}, [I

    move-result-object v2

    filled-new-array {v8, v4, v9, v2}, [[I

    move-result-object v2

    const/16 v4, 0x15

    invoke-static {v5, v12, v4, v2}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 399
    invoke-static {v5, v12}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 400
    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 401
    const/4 v2, 0x0

    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 402
    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 403
    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 406
    filled-new-array {v2, v12, v2}, [I

    move-result-object v8

    const/16 v2, 0x84

    const/4 v6, 0x2

    filled-new-array {v12, v6, v2}, [I

    move-result-object v9

    const/16 v2, 0xfd

    const/4 v4, 0x4

    const/16 v12, 0x86

    filled-new-array {v2, v4, v12}, [I

    move-result-object v15

    filled-new-array {v8, v9, v15}, [[I

    move-result-object v4

    const/16 v8, 0x17

    invoke-static {v5, v6, v8, v4}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 407
    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 408
    const/16 v4, 0xff

    invoke-static {v5, v4}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 409
    const/4 v12, 0x1

    invoke-static {v5, v12}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 410
    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 413
    const/16 v4, 0x86

    const/4 v8, 0x4

    filled-new-array {v2, v8, v4}, [I

    move-result-object v49

    filled-new-array {v6, v8, v4}, [I

    move-result-object v50

    const/16 v9, 0x85

    const/4 v15, 0x3

    filled-new-array {v15, v8, v9}, [I

    move-result-object v51

    filled-new-array {v8, v8, v9}, [I

    move-result-object v52

    const/4 v15, 0x5

    const/4 v6, 0x0

    filled-new-array {v15, v12, v6}, [I

    move-result-object v47

    const/4 v15, 0x6

    filled-new-array {v15, v12, v6}, [I

    move-result-object v54

    const/4 v6, 0x7

    filled-new-array {v6, v8, v4}, [I

    move-result-object v55

    const/16 v6, 0x8

    filled-new-array {v6, v8, v4}, [I

    move-result-object v56

    const/16 v6, 0x9

    filled-new-array {v6, v8, v4}, [I

    move-result-object v57

    const/16 v4, 0xb

    const/16 v6, 0x84

    const/4 v8, 0x2

    filled-new-array {v4, v8, v6}, [I

    move-result-object v58

    const/16 v4, 0xe

    filled-new-array {v4, v8, v6}, [I

    move-result-object v59

    const/16 v4, 0xf

    filled-new-array {v4, v8, v6}, [I

    move-result-object v60

    const/16 v4, 0x10

    const/4 v12, 0x1

    filled-new-array {v4, v12, v8}, [I

    move-result-object v61

    const/16 v4, 0x11

    filled-new-array {v4, v12, v8}, [I

    move-result-object v62

    const/16 v4, 0x12

    filled-new-array {v4, v12, v8}, [I

    move-result-object v63

    const/16 v15, 0x13

    filled-new-array {v15, v12, v8}, [I

    move-result-object v64

    const/16 v15, 0x14

    filled-new-array {v15, v8, v6}, [I

    move-result-object v65

    const/16 v15, 0x15

    filled-new-array {v15, v8, v6}, [I

    move-result-object v66

    const/16 v15, 0x16

    filled-new-array {v15, v8, v6}, [I

    move-result-object v67

    const/16 v15, 0x17

    filled-new-array {v15, v8, v6}, [I

    move-result-object v68

    const/16 v15, 0x1a

    filled-new-array {v15, v12, v8}, [I

    move-result-object v69

    const/16 v15, 0x21

    filled-new-array {v15, v12, v8}, [I

    move-result-object v70

    const/16 v12, 0x7c

    filled-new-array {v12, v8, v6}, [I

    move-result-object v71

    const/16 v12, 0x7d

    filled-new-array {v12, v8, v6}, [I

    move-result-object v72

    move-object/from16 v53, v47

    filled-new-array/range {v49 .. v72}, [[I

    move-result-object v8

    const/4 v15, 0x3

    invoke-static {v5, v15, v4, v8}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 418
    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 419
    move v8, v10

    sub-long v9, v43, v45

    long-to-int v9, v9

    invoke-static {v5, v9}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 420
    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 421
    const/4 v15, 0x0

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/jichi/ob/FitFallback$Pt;

    move/from16 v43, v7

    iget-wide v6, v10, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    invoke-static {v6, v7}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v6

    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 422
    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v6, v6, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    invoke-static {v6, v7}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v6

    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 423
    invoke-static {v5, v14}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 424
    invoke-static {v5, v13}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 425
    mul-long v6, v39, v16

    long-to-int v6, v6

    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 426
    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 427
    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    mul-double v13, v13, v18

    double-to-int v7, v13

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 428
    const v10, 0xffff

    invoke-static {v10, v3}, Ljava/lang/Math;->min(II)I

    move-result v10

    const/4 v15, 0x0

    invoke-static {v15, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 429
    mul-double v13, v37, v35

    double-to-int v10, v13

    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 430
    mul-double v13, v31, v35

    double-to-int v13, v13

    invoke-static {v5, v13}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 431
    invoke-static {v5, v8}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 432
    invoke-static {v5, v1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 433
    invoke-static {v5, v11}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 434
    move/from16 v14, v33

    invoke-static {v5, v14}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 435
    move/from16 v12, p1

    invoke-static {v5, v12}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 436
    move/from16 v15, v34

    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 437
    move/from16 v17, v3

    move-wide/from16 v2, v20

    double-to-int v2, v2

    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 438
    move/from16 v18, v2

    move-wide/from16 v2, v29

    double-to-int v2, v2

    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 439
    const/4 v3, 0x1

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 440
    const/4 v3, 0x0

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 441
    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 442
    invoke-static {v5, v13}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 445
    move/from16 v20, v2

    const/4 v2, 0x4

    const/16 v3, 0xfd

    const/16 v4, 0x86

    filled-new-array {v3, v2, v4}, [I

    move-result-object v73

    const/4 v3, 0x2

    filled-new-array {v3, v2, v4}, [I

    move-result-object v74

    const/16 v3, 0x85

    const/4 v4, 0x3

    filled-new-array {v4, v2, v3}, [I

    move-result-object v75

    filled-new-array {v2, v2, v3}, [I

    move-result-object v76

    const/4 v3, 0x7

    const/16 v4, 0x86

    filled-new-array {v3, v2, v4}, [I

    move-result-object v77

    const/16 v3, 0x8

    filled-new-array {v3, v2, v4}, [I

    move-result-object v78

    const/16 v3, 0x9

    filled-new-array {v3, v2, v4}, [I

    move-result-object v79

    const/16 v2, 0xb

    const/16 v3, 0x84

    const/4 v4, 0x2

    filled-new-array {v2, v4, v3}, [I

    move-result-object v80

    const/16 v2, 0xd

    filled-new-array {v2, v4, v3}, [I

    move-result-object v81

    const/16 v2, 0xe

    filled-new-array {v2, v4, v3}, [I

    move-result-object v82

    const/16 v2, 0xf

    const/4 v3, 0x1

    filled-new-array {v2, v3, v4}, [I

    move-result-object v83

    const/16 v2, 0x10

    filled-new-array {v2, v3, v4}, [I

    move-result-object v84

    const/16 v2, 0x11

    filled-new-array {v2, v3, v4}, [I

    move-result-object v85

    const/16 v2, 0x12

    filled-new-array {v2, v3, v4}, [I

    move-result-object v86

    const/16 v2, 0x13

    const/16 v3, 0x84

    filled-new-array {v2, v4, v3}, [I

    move-result-object v87

    const/16 v2, 0x14

    filled-new-array {v2, v4, v3}, [I

    move-result-object v88

    const/16 v2, 0x15

    filled-new-array {v2, v4, v3}, [I

    move-result-object v89

    const/16 v2, 0x16

    filled-new-array {v2, v4, v3}, [I

    move-result-object v90

    const/16 v2, 0x20

    const/4 v3, 0x1

    filled-new-array {v2, v3, v4}, [I

    move-result-object v91

    const/16 v2, 0x6e

    const/16 v3, 0x84

    filled-new-array {v2, v4, v3}, [I

    move-result-object v92

    const/16 v2, 0x6f

    filled-new-array {v2, v4, v3}, [I

    move-result-object v93

    filled-new-array/range {v73 .. v93}, [[I

    move-result-object v2

    const/16 v3, 0x13

    const/4 v4, 0x4

    invoke-static {v5, v4, v3, v2}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 450
    invoke-static {v5, v4}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 451
    invoke-static {v5, v9}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 452
    move/from16 v2, v43

    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 453
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v3, v4, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    invoke-static {v3, v4}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v3

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 454
    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v3, v4, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    invoke-static {v3, v4}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v3

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 455
    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 456
    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 457
    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 458
    const v3, 0xffff

    move/from16 v4, v17

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 459
    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 460
    invoke-static {v5, v13}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 461
    invoke-static {v5, v8}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 462
    invoke-static {v5, v1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 463
    invoke-static {v5, v11}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 464
    invoke-static {v5, v14}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 465
    invoke-static {v5, v12}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 466
    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 467
    move/from16 v1, v18

    invoke-static {v5, v1}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 468
    move/from16 v1, v20

    invoke-static {v5, v1}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 469
    const/4 v3, 0x1

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 470
    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 471
    invoke-static {v5, v13}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 474
    const/16 v1, 0xfd

    const/16 v4, 0x86

    const/4 v8, 0x4

    filled-new-array {v1, v8, v4}, [I

    move-result-object v54

    const/4 v15, 0x0

    filled-new-array {v15, v8, v4}, [I

    move-result-object v55

    const/16 v1, 0x84

    const/4 v7, 0x2

    filled-new-array {v3, v7, v1}, [I

    move-result-object v56

    filled-new-array {v7, v3, v15}, [I

    move-result-object v57

    const/4 v1, 0x3

    filled-new-array {v1, v3, v15}, [I

    move-result-object v58

    filled-new-array {v8, v3, v15}, [I

    move-result-object v59

    const/4 v1, 0x5

    filled-new-array {v1, v8, v4}, [I

    move-result-object v60

    filled-new-array/range {v54 .. v60}, [[I

    move-result-object v3

    const/16 v4, 0x22

    invoke-static {v5, v1, v4, v3}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 475
    invoke-static {v5, v1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 476
    invoke-static {v5, v9}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 477
    invoke-static {v5, v6}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 478
    const/4 v3, 0x1

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 479
    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 480
    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 481
    const/4 v15, 0x0

    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 482
    invoke-static {v5, v2}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 485
    const/16 v1, 0xfd

    const/16 v4, 0x86

    const/4 v8, 0x4

    filled-new-array {v1, v8, v4}, [I

    move-result-object v54

    const/16 v12, 0x85

    filled-new-array {v15, v8, v12}, [I

    move-result-object v55

    filled-new-array {v3, v8, v12}, [I

    move-result-object v56

    const/16 v1, 0x84

    const/4 v6, 0x2

    filled-new-array {v6, v6, v1}, [I

    move-result-object v57

    const/4 v2, 0x3

    filled-new-array {v2, v3, v6}, [I

    move-result-object v58

    filled-new-array {v8, v3, v6}, [I

    move-result-object v59

    const/4 v2, 0x5

    filled-new-array {v2, v8, v4}, [I

    move-result-object v60

    const/4 v2, 0x6

    filled-new-array {v2, v6, v1}, [I

    move-result-object v61

    const/4 v3, 0x7

    filled-new-array {v3, v6, v1}, [I

    move-result-object v62

    filled-new-array/range {v54 .. v62}, [[I

    move-result-object v1

    const/16 v3, 0x14

    invoke-static {v5, v2, v3, v1}, Lcom/jichi/ob/FitFallback;->defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V

    .line 488
    nop

    .line 489
    const/4 v15, 0x0

    invoke-interface {v0, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    .line 490
    move-wide/from16 v3, p2

    const/4 v2, 0x0

    :goto_59f
    move/from16 v12, v42

    if-ge v2, v12, :cond_66e

    .line 491
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/jichi/ob/FitFallback$Pt;

    .line 492
    if-lez v2, :cond_5c4

    iget-wide v7, v1, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    iget-wide v10, v1, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    iget-wide v13, v6, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    move-wide/from16 v16, v3

    iget-wide v3, v6, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    move-wide/from16 v43, v3

    move-wide/from16 v37, v7

    move-wide/from16 v39, v10

    move-wide/from16 v41, v13

    invoke-static/range {v37 .. v44}, Lcom/jichi/ob/FitFallback;->haversine(DDDD)D

    move-result-wide v3

    add-double v3, v16, v3

    goto :goto_5c6

    :cond_5c4
    move-wide/from16 v16, v3

    .line 493
    :goto_5c6
    nop

    .line 494
    iget-wide v7, v6, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v1, v7, v22

    if-lez v1, :cond_5d0

    iget-wide v7, v6, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    goto :goto_5d3

    :cond_5d0
    int-to-long v7, v2

    add-long v7, v27, v7

    .line 495
    :goto_5d3
    nop

    .line 496
    if-lez v2, :cond_61c

    iget-wide v10, v6, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v1, v10, v22

    if-lez v1, :cond_61c

    add-int/lit8 v1, v2, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v10, v10, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    cmp-long v10, v10, v22

    if-lez v10, :cond_61c

    .line 497
    iget-wide v10, v6, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v13, v13, Lcom/jichi/ob/FitFallback$Pt;->ts:J

    sub-long/2addr v10, v13

    .line 498
    cmp-long v13, v10, v22

    if-lez v13, :cond_61c

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v13, v13, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jichi/ob/FitFallback$Pt;

    iget-wide v0, v1, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    move-wide/from16 v39, v0

    iget-wide v0, v6, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    move-wide/from16 v41, v0

    iget-wide v0, v6, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    move-wide/from16 v43, v0

    move-wide/from16 v37, v13

    invoke-static/range {v37 .. v44}, Lcom/jichi/ob/FitFallback;->haversine(DDDD)D

    move-result-wide v0

    long-to-double v10, v10

    div-double/2addr v0, v10

    goto :goto_61e

    .line 500
    :cond_61c
    move-wide/from16 v0, p2

    :goto_61e
    const/4 v10, 0x6

    invoke-static {v5, v10}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 501
    sub-long v7, v7, v45

    long-to-int v7, v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 502
    iget-wide v7, v6, Lcom/jichi/ob/FitFallback$Pt;->lat:D

    invoke-static {v7, v8}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 503
    iget-wide v7, v6, Lcom/jichi/ob/FitFallback$Pt;->lon:D

    invoke-static {v7, v8}, Lcom/jichi/ob/FitFallback;->degToSemi(D)I

    move-result v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 504
    iget-wide v7, v6, Lcom/jichi/ob/FitFallback$Pt;->ele:D

    const-wide v13, 0x407f400000000000L    # 500.0

    add-double/2addr v7, v13

    const-wide/high16 v13, 0x4014000000000000L    # 5.0

    mul-double/2addr v7, v13

    double-to-int v7, v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 505
    iget v7, v6, Lcom/jichi/ob/FitFallback$Pt;->hr:I

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 506
    iget v7, v6, Lcom/jichi/ob/FitFallback$Pt;->cad:I

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 507
    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v3

    double-to-int v7, v7

    invoke-static {v5, v7}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 508
    mul-double v0, v0, v35

    double-to-int v0, v0

    invoke-static {v5, v0}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 509
    iget v0, v6, Lcom/jichi/ob/FitFallback$Pt;->power:I

    invoke-static {v5, v0}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 490
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move-object v1, v6

    move/from16 v42, v12

    goto/16 :goto_59f

    .line 513
    :cond_66e
    const/4 v3, 0x1

    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 514
    invoke-static {v5, v9}, Lcom/jichi/ob/FitFallback;->u32(Ljava/io/ByteArrayOutputStream;I)V

    .line 515
    const/4 v15, 0x0

    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 516
    invoke-static {v5, v3}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 517
    invoke-static {v5, v15}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 519
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/jichi/ob/FitFallback;->buildFitFile([B)[B

    move-result-object v0

    return-object v0
.end method

.method private static clampU16(I)I
    .registers 2

    .line 613
    const v0, 0xffff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static clampU8(I)I
    .registers 2

    .line 609
    const/16 v0, 0xff

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static convertMinimalDerived([BLjava/lang/Long;)[B
    .registers 3

    .line 119
    sget-object v0, Lcom/jichi/ob/GpxToFitConverter;->INSTANCE:Lcom/jichi/ob/GpxToFitConverter;

    invoke-virtual {v0, p0, p1}, Lcom/jichi/ob/GpxToFitConverter;->convertMinimal([BLjava/lang/Long;)[B

    move-result-object p0

    return-object p0
.end method

.method public static convertSafe([BLjava/lang/Long;Z)[B
    .registers 7

    .line 62
    const/4 v0, 0x0

    if-nez p0, :cond_6

    :try_start_3
    const-string v1, ""

    goto :goto_d

    :cond_6
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 63
    :goto_d
    invoke-static {v1}, Lcom/jichi/ob/FitFallback;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 64
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4a

    .line 65
    sget-object p2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 66
    const-string v1, "training"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "workout"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_38

    const-string v1, "fitness"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_36

    goto :goto_38

    :cond_36
    move p2, v0

    goto :goto_39

    :cond_38
    :goto_38
    const/4 p2, 0x1

    .line 67
    :goto_39
    if-eqz p2, :cond_42

    .line 72
    sget-object p2, Lcom/jichi/ob/GpxToFitConverter;->INSTANCE:Lcom/jichi/ob/GpxToFitConverter;

    invoke-virtual {p2, p0, p1}, Lcom/jichi/ob/GpxToFitConverter;->convertMinimal([BLjava/lang/Long;)[B

    move-result-object p0

    return-object p0

    .line 68
    :cond_42
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "\u65e0\u6709\u6548\u8f68\u8ff9\u70b9\u4e14\u975etraining\uff0c\u62d2\u7edd\u6700\u5c0fFIT/GPX\u5192\u5145"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 74
    :cond_4a
    invoke-static {v2, v1, p1, p2}, Lcom/jichi/ob/FitFallback;->buildFullFit(Ljava/util/List;Ljava/lang/String;Ljava/lang/Long;Z)[B

    move-result-object p0
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_4e} :catch_4f

    return-object p0

    .line 75
    :catch_4f
    move-exception p1

    .line 76
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FitFallback\u8f6c\u6362\u5931\u8d25["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 77
    invoke-virtual {p1}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " (GPX "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez p0, :cond_84

    goto :goto_85

    :cond_84
    array-length v0, p0

    :goto_85
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "B)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public static convertSafeForRecord([BLcom/jichi/ob/model/ActivityRecord;Z)[B
    .registers 5

    .line 83
    nop

    .line 85
    const/4 v0, 0x0

    if-eqz p1, :cond_1f

    .line 86
    :try_start_4
    invoke-virtual {p1}, Lcom/jichi/ob/model/ActivityRecord;->getStartTime()Ljava/lang/String;

    move-result-object p1

    .line 87
    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1f

    .line 88
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1c} :catch_1d

    goto :goto_1f

    .line 91
    :catch_1d
    move-exception p1

    .line 92
    goto :goto_20

    .line 93
    :cond_1f
    :goto_1f
    nop

    .line 94
    :goto_20
    invoke-static {p0, v0, p2}, Lcom/jichi/ob/FitFallback;->convertSafe([BLjava/lang/Long;Z)[B

    move-result-object p0

    return-object p0
.end method

.method public static countTrackPoints([B)I
    .registers 3

    .line 110
    if-nez p0, :cond_5

    :try_start_2
    const-string p0, ""

    goto :goto_d

    :cond_5
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object p0, v0

    .line 111
    :goto_d
    invoke-static {p0}, Lcom/jichi/ob/FitFallback;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_16

    return p0

    .line 112
    :catch_16
    move-exception p0

    .line 113
    const/4 p0, 0x0

    return p0
.end method

.method private static defMsg(Ljava/io/ByteArrayOutputStream;II[[I)V
    .registers 6

    .line 525
    or-int/lit8 p1, p1, 0x40

    invoke-static {p0, p1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 526
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 527
    invoke-static {p0, p1}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 528
    invoke-static {p0, p2}, Lcom/jichi/ob/FitFallback;->u16(Ljava/io/ByteArrayOutputStream;I)V

    .line 529
    array-length p2, p3

    invoke-static {p0, p2}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 530
    move p2, p1

    :goto_14
    array-length v0, p3

    if-ge p2, v0, :cond_31

    .line 531
    aget-object v0, p3, p2

    aget v0, v0, p1

    invoke-static {p0, v0}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 532
    aget-object v0, p3, p2

    const/4 v1, 0x1

    aget v0, v0, v1

    invoke-static {p0, v0}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 533
    aget-object v0, p3, p2

    const/4 v1, 0x2

    aget v0, v0, v1

    invoke-static {p0, v0}, Lcom/jichi/ob/FitFallback;->u8(Ljava/io/ByteArrayOutputStream;I)V

    .line 530
    add-int/lit8 p2, p2, 0x1

    goto :goto_14

    .line 535
    :cond_31
    return-void
.end method

.method private static degToSemi(D)I
    .registers 4

    .line 554
    const-wide v0, 0x4166c16c16c16c17L    # 1.1930464711111112E7

    mul-double/2addr p0, v0

    double-to-int p0, p0

    return p0
.end method

.method private static detectSport(Ljava/lang/String;)[I
    .registers 45

    :try_start_0
    .line 276
    sget-object v0, Lcom/jichi/ob/FitFallback;->NAME_RE:Ljava/util/regex/Pattern;

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 277
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-nez v1, :cond_15

    filled-new-array {v2, v3}, [I

    move-result-object v0

    return-object v0

    .line 278
    :cond_15
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 279
    const/16 v4, 0x1a

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "indoorcycling"

    aput-object v6, v5, v3

    const-string v6, "spinning"

    aput-object v6, v5, v1

    const-string v6, "cycling"

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const-string v6, "riding"

    const/4 v8, 0x3

    aput-object v6, v5, v8

    const/4 v6, 0x4

    const-string v9, "bike"

    aput-object v9, v5, v6

    const-string v6, "ebike"

    const/4 v9, 0x5

    aput-object v6, v5, v9

    const-string v6, "indoorrunning"

    const/4 v10, 0x6

    aput-object v6, v5, v10

    const-string v6, "treadmill"

    const/4 v11, 0x7

    aput-object v6, v5, v11

    const/16 v6, 0x8

    const-string v12, "running"

    aput-object v12, v5, v6

    const/16 v6, 0x9

    const-string v12, "run"

    aput-object v12, v5, v6

    const-string v6, "mountaineering"

    const/16 v12, 0xa

    aput-object v6, v5, v12

    const-string v6, "mountaineer"

    const/16 v13, 0xb

    aput-object v6, v5, v13

    const/16 v6, 0xc

    const-string v14, "hiking"

    aput-object v14, v5, v6

    const/16 v6, 0xd

    const-string v14, "hike"

    aput-object v14, v5, v6

    const-string v6, "trail"

    const/16 v14, 0xe

    aput-object v6, v5, v14

    const/16 v6, 0xf

    const-string v15, "indoorwalking"

    aput-object v15, v5, v6

    const-string v6, "walking"

    const/16 v15, 0x10

    aput-object v6, v5, v15

    const-string v6, "walk"

    const/16 v2, 0x11

    aput-object v6, v5, v2

    const-string v6, "indoorswimming"

    const/16 v4, 0x12

    aput-object v6, v5, v4

    const/16 v6, 0x13

    const-string v16, "swimming"

    aput-object v16, v5, v6

    const/16 v6, 0x14

    const-string v16, "swim"

    aput-object v16, v5, v6

    const-string v6, "triathlon"

    const/16 v12, 0x15

    aput-object v6, v5, v12

    const/16 v6, 0x16

    const-string v17, "multisport"

    aput-object v17, v5, v6

    const/16 v6, 0x17

    const-string v17, "fitness"

    aput-object v17, v5, v6

    const/16 v6, 0x18

    const-string v17, "workout"

    aput-object v17, v5, v6

    const/16 v6, 0x19

    const-string v17, "training"

    aput-object v17, v5, v6

    .line 285
    filled-new-array {v7, v10}, [I

    move-result-object v18

    filled-new-array {v7, v10}, [I

    move-result-object v19

    filled-new-array {v7, v11}, [I

    move-result-object v20

    filled-new-array {v7, v11}, [I

    move-result-object v21

    filled-new-array {v7, v11}, [I

    move-result-object v22

    filled-new-array {v7, v11}, [I

    move-result-object v23

    filled-new-array {v1, v14}, [I

    move-result-object v24

    filled-new-array {v1, v14}, [I

    move-result-object v25

    filled-new-array {v1, v7}, [I

    move-result-object v26

    filled-new-array {v1, v7}, [I

    move-result-object v27

    filled-new-array {v15, v3}, [I

    move-result-object v28

    filled-new-array {v15, v3}, [I

    move-result-object v29

    filled-new-array {v2, v8}, [I

    move-result-object v30

    filled-new-array {v2, v8}, [I

    move-result-object v31

    filled-new-array {v2, v8}, [I

    move-result-object v32

    filled-new-array {v13, v15}, [I

    move-result-object v33

    filled-new-array {v13, v7}, [I

    move-result-object v34

    filled-new-array {v13, v7}, [I

    move-result-object v35

    filled-new-array {v9, v12}, [I

    move-result-object v36

    const/16 v1, 0x1e

    filled-new-array {v9, v1}, [I

    move-result-object v37

    filled-new-array {v9, v1}, [I

    move-result-object v38

    filled-new-array {v4, v3}, [I

    move-result-object v39

    filled-new-array {v4, v3}, [I

    move-result-object v40

    const/16 v1, 0xa

    filled-new-array {v1, v3}, [I

    move-result-object v41

    filled-new-array {v1, v3}, [I

    move-result-object v42

    filled-new-array {v1, v3}, [I

    move-result-object v43

    filled-new-array/range {v18 .. v43}, [[I

    move-result-object v1

    .line 291
    move v2, v3

    :goto_127
    const/16 v4, 0x1a

    if-ge v2, v4, :cond_139

    .line 292
    aget-object v6, v5, v2

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_136

    aget-object v0, v1, v2

    return-object v0

    .line 291
    :cond_136
    add-int/lit8 v2, v2, 0x1

    goto :goto_127

    .line 294
    :cond_139
    const/4 v0, -0x1

    filled-new-array {v0, v3}, [I

    move-result-object v0

    return-object v0

    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    # r61: 异常兜底——解析异常时按未识别运动 [-1,0] 返回，不向上抛
    :catch_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    filled-new-array {v0, v1}, [I

    move-result-object v0

    return-object v0
.end method

.method private static fitCrc([B)I
    .registers 6

    .line 567
    nop

    .line 568
    const/4 v0, 0x0

    move v1, v0

    :goto_3
    array-length v2, p0

    if-ge v0, v2, :cond_33

    .line 569
    aget-byte v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    .line 570
    sget-object v3, Lcom/jichi/ob/FitFallback;->CRC_TABLE:[I

    and-int/lit8 v4, v1, 0xf

    aget v3, v3, v4

    .line 571
    shr-int/lit8 v1, v1, 0x4

    and-int/lit16 v1, v1, 0xfff

    .line 572
    xor-int/2addr v1, v3

    sget-object v3, Lcom/jichi/ob/FitFallback;->CRC_TABLE:[I

    and-int/lit8 v4, v2, 0xf

    aget v3, v3, v4

    xor-int/2addr v1, v3

    .line 573
    sget-object v3, Lcom/jichi/ob/FitFallback;->CRC_TABLE:[I

    and-int/lit8 v4, v1, 0xf

    aget v3, v3, v4

    .line 574
    shr-int/lit8 v1, v1, 0x4

    and-int/lit16 v1, v1, 0xfff

    .line 575
    xor-int/2addr v1, v3

    sget-object v3, Lcom/jichi/ob/FitFallback;->CRC_TABLE:[I

    shr-int/lit8 v2, v2, 0x4

    and-int/lit8 v2, v2, 0xf

    aget v2, v3, v2

    xor-int/2addr v1, v2

    .line 568
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 577
    :cond_33
    const p0, 0xffff

    and-int/2addr p0, v1

    return p0
.end method

.method private static fmt0(D)Ljava/lang/String;
    .registers 3

    .line 621
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.0f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmt1(D)Ljava/lang/String;
    .registers 3

    .line 617
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static hasTrackPoints([B)Z
    .registers 3

    .line 100
    if-nez p0, :cond_5

    :try_start_2
    const-string p0, ""

    goto :goto_d

    :cond_5
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object p0, v0

    .line 101
    :goto_d
    invoke-static {p0}, Lcom/jichi/ob/FitFallback;->parsePoints(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_15} :catch_18

    xor-int/lit8 p0, p0, 0x1

    return p0

    .line 102
    :catch_18
    move-exception p0

    .line 103
    const/4 p0, 0x0

    return p0
.end method

.method private static haversine(DDDD)D
    .registers 12

    .line 558
    nop

    .line 559
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    .line 560
    sub-double/2addr p4, p0

    invoke-static {p4, p5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    sub-double/2addr p6, p2

    invoke-static {p6, p7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p2

    .line 561
    const-wide/high16 p4, 0x4000000000000000L    # 2.0

    div-double/2addr p0, p4

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p6

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double/2addr p6, p0

    .line 562
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double/2addr p0, v0

    div-double/2addr p2, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p4

    mul-double/2addr p0, p4

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double/2addr p0, p2

    add-double/2addr p6, p0

    .line 563
    invoke-static {p6, p7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->asin(D)D

    move-result-wide p0

    const-wide p2, 0x41684dae00000000L    # 1.2742E7

    mul-double/2addr p2, p0

    return-wide p2
.end method

.method private static metaDouble(Ljava/lang/String;Ljava/util/regex/Pattern;D)D
    .registers 4

    .line 262
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 263
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 265
    const/4 p1, 0x1

    :try_start_b
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_13} :catch_14

    return-wide p0

    .line 266
    :catch_14
    move-exception p0

    .line 269
    :cond_15
    return-wide p2
.end method

.method private static metaLong(Ljava/lang/String;Ljava/util/regex/Pattern;J)J
    .registers 4

    .line 251
    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 252
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_15

    .line 254
    const/4 p1, 0x1

    :try_start_b
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_13} :catch_14

    return-wide p0

    .line 255
    :catch_14
    move-exception p0

    .line 258
    :cond_15
    return-wide p2
.end method

.method private static parseIntGroup(Ljava/util/regex/Matcher;)I
    .registers 3

    .line 224
    const/4 v0, 0x1

    :goto_1
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->groupCount()I

    move-result v1

    if-gt v0, v1, :cond_16

    .line 225
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    .line 226
    if-eqz v1, :cond_13

    .line 228
    :try_start_d
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_11} :catch_12

    return p0

    .line 229
    :catch_12
    move-exception v1

    .line 224
    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 233
    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private static parsePoints(Ljava/lang/String;)Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/jichi/ob/FitFallback$Pt;",
            ">;"
        }
    .end annotation

    .line 180
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 181
    sget-object v0, Lcom/jichi/ob/FitFallback;->TRKPT_RE:Ljava/util/regex/Pattern;

    move-object/from16 v2, p0

    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    .line 182
    :cond_d
    :goto_d
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_101

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    const v3, 0xc350

    if-ge v0, v3, :cond_101

    .line 185
    const/4 v3, 0x1

    :try_start_1d
    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    invoke-virtual {v2, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2d

    :cond_28
    const/4 v0, 0x4

    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    .line 186
    :goto_2d
    const/4 v4, 0x2

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_39

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_3e

    :cond_39
    const/4 v4, 0x3

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 187
    :goto_3e
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v6

    .line 188
    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v8
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_46} :catch_fe

    .line 191
    nop

    .line 192
    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v10, 0x4056800000000000L    # 90.0

    cmpl-double v0, v4, v10

    if-gtz v0, :cond_d

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v10, 0x4066800000000000L    # 180.0

    cmpl-double v0, v4, v10

    if-lez v0, :cond_6e

    .line 193
    goto :goto_d

    .line 195
    :cond_6e
    const/4 v0, 0x5

    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    .line 196
    nop

    .line 197
    sget-object v0, Lcom/jichi/ob/FitFallback;->ELE_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    const-wide/16 v10, 0x0

    if-eqz v5, :cond_95

    .line 200
    :try_start_82
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v12
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_82 .. :try_end_8a} :catch_8b

    .line 203
    goto :goto_8d

    .line 201
    :catch_8b
    move-exception v0

    .line 202
    move-wide v12, v10

    .line 204
    :goto_8d
    invoke-static {v12, v13}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_94

    goto :goto_95

    :cond_94
    move-wide v10, v12

    .line 206
    :cond_95
    :goto_95
    nop

    .line 207
    sget-object v0, Lcom/jichi/ob/FitFallback;->TIME_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 208
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_af

    .line 209
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jichi/ob/FitFallback;->parseUtcSeconds(Ljava/lang/String;)J

    move-result-wide v12

    goto :goto_b1

    .line 208
    :cond_af
    const-wide/16 v12, 0x0

    .line 211
    :goto_b1
    nop

    .line 212
    sget-object v0, Lcom/jichi/ob/FitFallback;->HR_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_c4

    invoke-static {v0}, Lcom/jichi/ob/FitFallback;->parseIntGroup(Ljava/util/regex/Matcher;)I

    move-result v0

    goto :goto_c5

    :cond_c4
    move v0, v5

    .line 214
    :goto_c5
    sget-object v3, Lcom/jichi/ob/FitFallback;->CAD_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v3, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v3

    .line 215
    invoke-virtual {v3}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_d6

    invoke-static {v3}, Lcom/jichi/ob/FitFallback;->parseIntGroup(Ljava/util/regex/Matcher;)I

    move-result v3

    goto :goto_d7

    :cond_d6
    move v3, v5

    .line 216
    :goto_d7
    sget-object v14, Lcom/jichi/ob/FitFallback;->POWER_RE:Ljava/util/regex/Pattern;

    invoke-virtual {v14, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 217
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_e7

    invoke-static {v4}, Lcom/jichi/ob/FitFallback;->parseIntGroup(Ljava/util/regex/Matcher;)I

    move-result v5

    .line 218
    :cond_e7
    move v4, v5

    new-instance v5, Lcom/jichi/ob/FitFallback$Pt;

    invoke-static {v0}, Lcom/jichi/ob/FitFallback;->clampU8(I)I

    move-result v14

    invoke-static {v3}, Lcom/jichi/ob/FitFallback;->clampU8(I)I

    move-result v15

    invoke-static {v4}, Lcom/jichi/ob/FitFallback;->clampU16(I)I

    move-result v16

    invoke-direct/range {v5 .. v16}, Lcom/jichi/ob/FitFallback$Pt;-><init>(DDDJIII)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 219
    goto/16 :goto_d

    .line 189
    :catch_fe
    move-exception v0

    .line 190
    goto/16 :goto_d

    .line 220
    :cond_101
    return-object v1
.end method

.method private static parseUtcSeconds(Ljava/lang/String;)J
    .registers 5

    .line 238
    const-string v0, "Z"

    const/16 v1, 0x20

    const/16 v2, 0x54

    :try_start_6
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 239
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_21

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 240
    :cond_21
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x13

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 241
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd\'T\'HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 242
    const-string v1, "UTC"

    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 243
    invoke-virtual {v0, p0}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object p0

    .line 244
    invoke-virtual {p0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_4d} :catch_4e

    return-wide v0

    .line 245
    :catch_4e
    move-exception p0

    .line 246
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static statsBlock(DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)Ljava/lang/String;
    .registers 38

    .line 133
    move-wide/from16 v0, p2

    move-wide/from16 v2, p4

    move/from16 v4, p6

    move/from16 v5, p7

    move-wide/from16 v6, p13

    move/from16 v8, p19

    const-wide/16 v9, 0x0

    cmpl-double v11, p0, v9

    const-wide/16 v12, 0x0

    if-gtz v11, :cond_1b

    cmp-long v14, v0, v12

    if-gtz v14, :cond_1b

    .line 134
    const-string v0, ""

    return-object v0

    .line 136
    :cond_1b
    new-instance v14, Ljava/lang/StringBuilder;

    const/16 v15, 0x1a4

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 137
    const-string v15, "  <extensions>"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    const-string v15, "<gpxtrkx:TrackStatsExtension>"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    if-lez v11, :cond_41

    const-string v11, "<gpxtrkx:Distance>"

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-static/range {p0 .. p1}, Lcom/jichi/ob/FitFallback;->fmt1(D)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "</gpxtrkx:Distance>"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    :cond_41
    cmp-long v11, v0, v12

    if-lez v11, :cond_54

    const-string v11, "<gpxtrkx:TotalTime>"

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v15, "</gpxtrkx:TotalTime>"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    :cond_54
    cmpl-double v11, v2, v9

    if-lez v11, :cond_6b

    const-string v15, "<gpxtrkx:Calories>"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    move-wide/from16 p8, v9

    double-to-int v9, v2

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "</gpxtrkx:Calories>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6d

    :cond_6b
    move-wide/from16 p8, v9

    .line 142
    :goto_6d
    if-lez v4, :cond_7e

    const-string v9, "<gpxtrkx:AvgHeartRate>"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "</gpxtrkx:AvgHeartRate>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    :cond_7e
    if-lez v5, :cond_8f

    const-string v9, "<gpxtrkx:MaxHeartRate>"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "</gpxtrkx:MaxHeartRate>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 144
    :cond_8f
    const-string v9, "</gpxtrkx:TrackStatsExtension>"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    const-string v9, "<jichi:distance>"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static/range {p0 .. p1}, Lcom/jichi/ob/FitFallback;->fmt1(D)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "</jichi:distance>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 146
    const-string v10, "<jichi:duration>"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:duration>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 147
    if-lez v11, :cond_c9

    const-string v0, "<jichi:calorie>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    double-to-int v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:calorie>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 148
    :cond_c9
    if-lez v4, :cond_da

    const-string v0, "<jichi:avgHr>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:avgHr>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    :cond_da
    if-lez v5, :cond_eb

    const-string v0, "<jichi:maxHr>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:maxHr>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    :cond_eb
    cmpl-double v0, p11, p8

    if-lez v0, :cond_102

    const-string v0, "<jichi:avgCadence>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p11 .. p12}, Lcom/jichi/ob/FitFallback;->fmt0(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:avgCadence>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 151
    :cond_102
    cmp-long v0, v6, v12

    if-lez v0, :cond_115

    const-string v0, "<jichi:steps>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:steps>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    :cond_115
    cmpl-double v0, p15, p8

    if-lez v0, :cond_12c

    const-string v0, "<jichi:totalAscent>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p15 .. p16}, Lcom/jichi/ob/FitFallback;->fmt1(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:totalAscent>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :cond_12c
    cmpl-double v0, p17, p8

    if-lez v0, :cond_143

    const-string v0, "<jichi:totalClimbDistance>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p17 .. p18}, Lcom/jichi/ob/FitFallback;->fmt1(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:totalClimbDistance>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    :cond_143
    if-lez v8, :cond_154

    const-string v0, "<jichi:avgPaceSecPerKm>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:avgPaceSecPerKm>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    :cond_154
    cmpl-double v0, p20, p8

    if-lez v0, :cond_177

    const-string v0, "<jichi:avgSpeedKph>"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static/range {p20 .. p21}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.2f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</jichi:avgSpeedKph>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    :cond_177
    const-string v0, "</extensions>\n"

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static u16(Ljava/io/ByteArrayOutputStream;I)V
    .registers 3

    .line 542
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 543
    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 544
    return-void
.end method

.method private static u32(Ljava/io/ByteArrayOutputStream;I)V
    .registers 3

    .line 547
    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 548
    shr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 549
    shr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 550
    shr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 551
    return-void
.end method

.method private static u8(Ljava/io/ByteArrayOutputStream;I)V
    .registers 2

    .line 538
    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 539
    return-void
.end method
