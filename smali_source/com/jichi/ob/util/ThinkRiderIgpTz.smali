.class public final Lcom/jichi/ob/util/ThinkRiderIgpTz;
.super Ljava/lang/Object;
.source "ThinkRiderIgpTz.java"


# static fields
.field private static final CRC_TABLE:[I

.field private static final FIELD_LOCAL_TIMESTAMP:I = 0x5

.field private static final FIELD_TIMESTAMP:I = 0xfd

.field private static final H8:I = 0x7080

.field private static final MESG_ACTIVITY:I = 0x22

.field private static final PREFS:Ljava/lang/String; = "jichi_ob_prefs"

.field private static final TAG:Ljava/lang/String; = "ThinkRiderIgpTz"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x10

    .line 323
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/jichi/ob/util/ThinkRiderIgpTz;->CRC_TABLE:[I

    return-void

    :array_0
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
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Landroid/content/Context;[BLcom/jichi/ob/model/ActivityRecord;)[B
    .locals 5

    .line 45
    const-string v0, "ThinkRiderIgpTz"

    .line 0
    const-string v1, "iGP\u65f6\u533a\u8865\u5199\u8df3\u8fc7\uff08\u5df2\u6709local_timestamp\u6216\u7ed3\u6784\u4e0d\u9002\u7528\uff09delta="

    const-string v2, "iGP\u65f6\u533a\u8865\u5199\u5b8c\u6210\uff08\u667a\u9a91\uff09delta="

    if-eqz p1, :cond_4

    .line 45
    :try_start_0
    array-length v3, p1

    const/16 v4, 0x10

    if-ge v3, v4, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    invoke-static {p1}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->isFit([B)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    .line 51
    :cond_1
    invoke-static {p0, p2}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->readDelta(Landroid/content/Context;Lcom/jichi/ob/model/ActivityRecord;)I

    move-result p0

    if-nez p0, :cond_2

    .line 53
    const-string p0, "iGP\u65f6\u533a\u8865\u5199\u8df3\u8fc7\uff08\u6863\u4f4d=\u4e0d\u8c03\u6574\uff09"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 56
    :cond_2
    invoke-static {p1, p0}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->ensureLocalTimestamp([BI)[B

    move-result-object p2

    if-nez p2, :cond_3

    .line 58
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 61
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    :catchall_0
    move-exception p0

    .line 64
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "iGP\u65f6\u533a\u8865\u5199\u5f02\u5e38\uff0c\u56de\u9000\u539f\u6587\u4ef6: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_0
    return-object p1
.end method

.method private static be16([BI)I
    .locals 1

    .line 314
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static crc16([BII)I
    .locals 6

    const/4 v0, 0x0

    move v1, p1

    :goto_0
    add-int v2, p1, p2

    if-ge v1, v2, :cond_0

    .line 331
    aget-byte v2, p0, v1

    and-int/lit16 v3, v2, 0xff

    .line 332
    sget-object v4, Lcom/jichi/ob/util/ThinkRiderIgpTz;->CRC_TABLE:[I

    and-int/lit8 v5, v0, 0xf

    aget v5, v4, v5

    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v5

    and-int/lit8 v2, v2, 0xf

    .line 335
    aget v2, v4, v2

    xor-int/2addr v0, v2

    and-int/lit8 v2, v0, 0xf

    .line 336
    aget v2, v4, v2

    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v2

    shr-int/lit8 v2, v3, 0x4

    and-int/lit8 v2, v2, 0xf

    .line 339
    aget v2, v4, v2

    xor-int/2addr v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const p0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static ensureLocalTimestamp([BI)[B
    .locals 30

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 113
    :try_start_0
    aget-byte v3, v0, v2

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0xe

    const/16 v5, 0xc

    if-eq v3, v5, :cond_0

    if-eq v3, v4, :cond_0

    return-object v1

    :cond_0
    const/4 v6, 0x4

    .line 117
    invoke-static {v0, v6}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->le32([BI)I

    move-result v7

    add-int v8, v3, v7

    if-lez v7, :cond_1d

    add-int/lit8 v9, v8, 0x2

    .line 120
    array-length v10, v0

    if-le v9, v10, :cond_1

    goto/16 :goto_f

    :cond_1
    const/16 v9, 0x10

    .line 125
    new-array v10, v9, [I

    .line 126
    new-array v11, v9, [I

    .line 127
    new-array v12, v9, [[I

    .line 128
    new-array v13, v9, [[I

    move v14, v2

    :goto_0
    const/4 v15, -0x1

    if-ge v14, v9, :cond_2

    .line 130
    aput v15, v10, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    :cond_2
    const/16 v9, 0x40

    .line 140
    new-array v14, v9, [I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object/from16 v16, v1

    .line 141
    :try_start_1
    new-array v1, v9, [I

    move v5, v3

    move v4, v15

    move/from16 v17, v4

    move/from16 v18, v17

    move-object/from16 v9, v16

    move-object/from16 v19, v9

    :goto_1
    if-ge v5, v8, :cond_16

    .line 146
    aget-byte v15, v0, v5

    and-int/lit16 v6, v15, 0x80

    if-eqz v6, :cond_4

    and-int/lit8 v6, v15, 0xf

    if-ne v6, v4, :cond_3

    if-ltz v4, :cond_3

    return-object v16

    :cond_3
    add-int/lit8 v5, v5, 0x4

    :goto_2
    const/4 v6, 0x4

    const/4 v15, -0x1

    goto :goto_1

    :cond_4
    and-int/lit8 v6, v15, 0x40

    move-object/from16 v22, v1

    if-eqz v6, :cond_d

    and-int/lit8 v6, v15, 0xf

    and-int/lit8 v15, v15, 0x20

    if-eqz v15, :cond_5

    const/4 v15, 0x1

    goto :goto_3

    :cond_5
    const/4 v15, 0x0

    :goto_3
    const/16 v23, -0x2

    add-int/lit8 v1, v5, 0x6

    if-le v1, v8, :cond_6

    return-object v16

    :cond_6
    add-int/lit8 v24, v5, 0x2

    move/from16 v25, v1

    .line 163
    aget-byte v1, v0, v24

    and-int/lit16 v1, v1, 0xff

    move/from16 v24, v5

    const/4 v5, 0x1

    if-ne v1, v5, :cond_7

    add-int/lit8 v5, v24, 0x3

    .line 164
    invoke-static {v0, v5}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->be16([BI)I

    move-result v1

    goto :goto_4

    :cond_7
    add-int/lit8 v5, v24, 0x3

    invoke-static {v0, v5}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->le16([BI)I

    move-result v1

    :goto_4
    add-int/lit8 v5, v24, 0x5

    move/from16 v21, v5

    .line 165
    aget-byte v5, v0, v21

    and-int/lit16 v5, v5, 0xff

    mul-int/lit8 v24, v5, 0x3

    move/from16 v26, v6

    add-int v6, v25, v24

    if-le v6, v8, :cond_8

    return-object v16

    :cond_8
    if-eqz v15, :cond_a

    if-ge v6, v8, :cond_9

    .line 172
    aget-byte v1, v0, v6

    and-int/lit16 v1, v1, 0xff

    goto :goto_5

    :cond_9
    const/4 v1, 0x0

    .line 173
    :goto_5
    aput v23, v10, v26

    add-int/lit8 v6, v6, 0x1

    mul-int/lit8 v1, v1, 0x3

    add-int v5, v6, v1

    move-object/from16 v1, v22

    goto :goto_2

    .line 177
    :cond_a
    new-array v15, v5, [I

    move/from16 v24, v6

    .line 178
    new-array v6, v5, [I

    move-object/from16 v23, v6

    const/4 v6, 0x0

    const/16 v27, 0x0

    :goto_6
    if-ge v6, v5, :cond_b

    mul-int/lit8 v28, v6, 0x3

    add-int v28, v25, v28

    move/from16 v29, v5

    .line 181
    aget-byte v5, v0, v28

    and-int/lit16 v5, v5, 0xff

    aput v5, v15, v6

    add-int/lit8 v28, v28, 0x1

    .line 182
    aget-byte v5, v0, v28

    and-int/lit16 v5, v5, 0xff

    aput v5, v23, v6

    add-int v27, v27, v5

    add-int/lit8 v6, v6, 0x1

    move/from16 v5, v29

    goto :goto_6

    .line 185
    :cond_b
    aput v1, v10, v26

    .line 186
    aput v27, v11, v26

    .line 187
    aput-object v15, v12, v26

    .line 188
    aput-object v23, v13, v26

    const/16 v5, 0x22

    if-ne v1, v5, :cond_c

    move-object v9, v15

    move/from16 v18, v21

    move-object/from16 v19, v23

    move/from16 v17, v24

    move/from16 v4, v26

    :cond_c
    move-object/from16 v1, v22

    move/from16 v5, v24

    goto/16 :goto_2

    :cond_d
    move/from16 v24, v5

    const/16 v23, -0x2

    and-int/lit8 v1, v15, 0xf

    .line 202
    aget v5, v11, v1

    .line 203
    aget v6, v10, v1

    const/4 v15, -0x1

    if-eq v6, v15, :cond_15

    move/from16 v15, v23

    if-eq v6, v15, :cond_15

    if-gtz v5, :cond_e

    goto :goto_b

    :cond_e
    if-ne v1, v4, :cond_14

    if-ltz v4, :cond_14

    add-int/lit8 v1, v24, 0x1

    move v15, v1

    move/from16 v23, v15

    const/4 v6, 0x0

    .line 211
    :goto_7
    array-length v1, v9

    if-ge v6, v1, :cond_10

    .line 212
    aget v1, v9, v6

    move/from16 v25, v4

    const/16 v4, 0xfd

    if-ne v1, v4, :cond_f

    aget v1, v19, v6

    const/4 v4, 0x4

    if-ne v1, v4, :cond_f

    .line 213
    invoke-static {v0, v15}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->le32([BI)I

    move-result v1

    const/16 v21, 0x1

    goto :goto_8

    .line 217
    :cond_f
    aget v1, v19, v6

    add-int/2addr v15, v1

    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v25

    goto :goto_7

    :cond_10
    move/from16 v25, v4

    const/4 v1, 0x0

    const/16 v21, 0x0

    :goto_8
    if-eqz v21, :cond_13

    if-eqz v1, :cond_13

    const/4 v15, -0x1

    if-ne v1, v15, :cond_11

    goto :goto_9

    :cond_11
    const/16 v4, 0x40

    if-lt v2, v4, :cond_12

    return-object v16

    :cond_12
    add-int v6, v23, v5

    .line 225
    aput v6, v14, v2

    .line 226
    aput v1, v22, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_13
    :goto_9
    return-object v16

    :cond_14
    move/from16 v25, v4

    const/16 v4, 0x40

    const/4 v15, -0x1

    :goto_a
    add-int/lit8 v5, v5, 0x1

    add-int v5, v24, v5

    move-object/from16 v1, v22

    move/from16 v4, v25

    const/4 v6, 0x4

    goto/16 :goto_1

    :cond_15
    :goto_b
    return-object v16

    :cond_16
    move-object/from16 v22, v1

    move/from16 v25, v4

    if-ltz v25, :cond_1c

    if-nez v2, :cond_17

    goto/16 :goto_e

    :cond_17
    const/4 v1, 0x0

    .line 236
    :goto_c
    array-length v4, v9

    const/4 v5, 0x5

    if-ge v1, v4, :cond_19

    .line 237
    aget v4, v9, v1

    if-ne v4, v5, :cond_18

    return-object v16

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_19
    mul-int/lit8 v1, v2, 0x4

    .line 245
    array-length v4, v0

    add-int/lit8 v4, v4, 0x3

    add-int/2addr v4, v1

    new-array v6, v4, [B

    const/4 v9, 0x0

    .line 247
    invoke-static {v0, v9, v6, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int v9, v17, v3

    .line 253
    invoke-static {v0, v3, v6, v3, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v3

    .line 256
    aput-byte v5, v6, v9

    add-int/lit8 v10, v9, 0x1

    const/16 v20, 0x4

    .line 257
    aput-byte v20, v6, v10

    add-int/lit8 v10, v9, 0x2

    const/16 v11, -0x7a

    .line 258
    aput-byte v11, v6, v10

    add-int/lit8 v9, v9, 0x3

    .line 261
    aget-byte v10, v0, v18

    and-int/lit16 v10, v10, 0xff

    const/16 v21, 0x1

    add-int/lit8 v10, v10, 0x1

    and-int/lit16 v10, v10, 0xff

    int-to-byte v10, v10

    aput-byte v10, v6, v18

    const/4 v10, 0x0

    :goto_d
    move/from16 v11, v17

    if-ge v10, v2, :cond_1a

    .line 266
    aget v17, v14, v10

    sub-int v12, v17, v11

    .line 268
    invoke-static {v0, v11, v6, v9, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v12

    .line 270
    aget v11, v22, v10

    add-int v11, v11, p1

    and-int/lit16 v12, v11, 0xff

    int-to-byte v12, v12

    .line 271
    aput-byte v12, v6, v9

    add-int/lit8 v12, v9, 0x1

    shr-int/lit8 v13, v11, 0x8

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 272
    aput-byte v13, v6, v12

    add-int/lit8 v12, v9, 0x2

    shr-int/lit8 v13, v11, 0x10

    and-int/lit16 v13, v13, 0xff

    int-to-byte v13, v13

    .line 273
    aput-byte v13, v6, v12

    add-int/lit8 v12, v9, 0x3

    shr-int/lit8 v11, v11, 0x18

    and-int/lit16 v11, v11, 0xff

    int-to-byte v11, v11

    .line 274
    aput-byte v11, v6, v12

    add-int/lit8 v9, v9, 0x4

    add-int/lit8 v10, v10, 0x1

    goto :goto_d

    :cond_1a
    sub-int v2, v8, v11

    .line 280
    invoke-static {v0, v11, v6, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v9, v2

    .line 283
    array-length v2, v0

    sub-int/2addr v2, v8

    invoke-static {v0, v8, v6, v9, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v7, v7, 0x3

    add-int/2addr v7, v1

    and-int/lit16 v0, v7, 0xff

    int-to-byte v0, v0

    const/16 v20, 0x4

    .line 287
    aput-byte v0, v6, v20

    shr-int/lit8 v0, v7, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 288
    aput-byte v0, v6, v5

    shr-int/lit8 v0, v7, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x6

    .line 289
    aput-byte v0, v6, v1

    shr-int/lit8 v0, v7, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x7

    .line 290
    aput-byte v0, v6, v1

    const/16 v0, 0xe

    if-ne v3, v0, :cond_1b

    const/16 v0, 0xc

    const/4 v9, 0x0

    .line 294
    invoke-static {v6, v9, v0}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->crc16([BII)I

    move-result v1

    and-int/lit16 v2, v1, 0xff

    int-to-byte v2, v2

    .line 295
    aput-byte v2, v6, v0

    shr-int/lit8 v0, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/16 v1, 0xd

    .line 296
    aput-byte v0, v6, v1

    :cond_1b
    add-int/lit8 v0, v4, -0x2

    const/4 v9, 0x0

    .line 300
    invoke-static {v6, v9, v0}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->crc16([BII)I

    move-result v1

    and-int/lit16 v2, v1, 0xff

    int-to-byte v2, v2

    .line 301
    aput-byte v2, v6, v0

    const/16 v21, 0x1

    add-int/lit8 v4, v4, -0x1

    shr-int/lit8 v0, v1, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 302
    aput-byte v0, v6, v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object v6

    :cond_1c
    :goto_e
    return-object v16

    :cond_1d
    :goto_f
    move-object/from16 v16, v1

    return-object v16

    :catchall_0
    move-object/from16 v16, v1

    :catchall_1
    return-object v16
.end method

.method static isFit([B)Z
    .locals 2

    .line 103
    array-length v0, p0

    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    const/16 v0, 0x8

    aget-byte v0, p0, v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_0

    const/16 v0, 0x9

    aget-byte v0, p0, v0

    const/16 v1, 0x46

    if-ne v0, v1, :cond_0

    const/16 v0, 0xa

    aget-byte v0, p0, v0

    const/16 v1, 0x49

    if-ne v0, v1, :cond_0

    const/16 v0, 0xb

    aget-byte p0, p0, v0

    const/16 v0, 0x54

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static keyName(Lcom/jichi/ob/model/ActivityRecord;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_0

    .line 91
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    .line 92
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 93
    invoke-virtual {p0}, Lcom/jichi/ob/model/ActivityRecord;->getStartTimeMs()J

    move-result-wide v2

    .line 94
    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 p0, 0x1

    .line 95
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    if-ne v2, p0, :cond_0

    const/4 p0, 0x2

    .line 96
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    if-ne v2, p0, :cond_0

    const/4 p0, 0x5

    .line 97
    invoke-virtual {v0, p0}, Ljava/util/Calendar;->get(I)I

    move-result v0

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result p0

    if-ne v0, p0, :cond_0

    .line 99
    const-string p0, "THINKRIDER_same_day"

    return-object p0

    :cond_0
    const-string p0, "THINKRIDER_history"

    return-object p0
.end method

.method private static le16([BI)I
    .locals 1

    .line 310
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static le32([BI)I
    .locals 2

    .line 318
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method static readDelta(Landroid/content/Context;Lcom/jichi/ob/model/ActivityRecord;)I
    .locals 3

    const/16 v0, 0x7080

    .line 72
    :try_start_0
    invoke-static {p1}, Lcom/jichi/ob/util/ThinkRiderIgpTz;->keyName(Lcom/jichi/ob/model/ActivityRecord;)Ljava/lang/String;

    move-result-object p1

    .line 73
    const-string v1, "jichi_ob_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v1, 0x1

    .line 74
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne p0, v1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x2

    if-ne p0, p1, :cond_1

    const/16 p0, -0x7080

    return p0

    :cond_1
    return v2

    :catchall_0
    return v0
.end method
