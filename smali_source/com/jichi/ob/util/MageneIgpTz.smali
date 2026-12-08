.class public final Lcom/jichi/ob/util/MageneIgpTz;
.super Ljava/lang/Object;
.source "MageneIgpTz.java"


# static fields
.field private static final CRC_TABLE:[I

.field private static final H8:I = 0x7080


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 341
    const/16 v0, 0x10

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/jichi/ob/util/MageneIgpTz;->CRC_TABLE:[I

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

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    return-void
.end method

.method public static apply(Landroid/content/Context;[BLcom/jichi/ob/model/ActivityRecord;)[B
    .locals 6

    .line 32
    if-eqz p1, :cond_3

    array-length v0, p1

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 33
    :cond_0
    invoke-static {p1}, Lcom/jichi/ob/util/MageneIgpTz;->isFit([B)Z

    move-result v0

    if-nez v0, :cond_1

    return-object p1

    .line 35
    :cond_1
    invoke-static {p0, p2}, Lcom/jichi/ob/util/MageneIgpTz;->readMode(Landroid/content/Context;Lcom/jichi/ob/model/ActivityRecord;)I

    move-result p0

    .line 36
    invoke-static {p1}, Lcom/jichi/ob/util/MageneIgpTz;->detectState([B)I

    move-result p2

    .line 37
    invoke-static {p0, p2}, Lcom/jichi/ob/util/MageneIgpTz;->computeDelta(II)I

    move-result v0

    .line 39
    const-string v1, ")"

    const-string v2, ",state="

    const-string v3, "UploadEngine"

    if-nez v0, :cond_2

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u8fc8\u91d1iGP\u65f6\u533a\uff1a\u65e0\u9700\u6539\u5199(mode="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    return-object p1

    .line 43
    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u8fc8\u91d1iGP\u65f6\u533a\uff1a\u6539\u5199 delta="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "s (mode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    invoke-static {p1, v0}, Lcom/jichi/ob/util/MageneIgpTz;->rewrite([BI)[B

    move-result-object p0

    return-object p0

    .line 32
    :cond_3
    :goto_0
    return-object p1
.end method

.method private static be16([BI)I
    .locals 1

    .line 333
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method public static computeDelta(II)I
    .locals 3

    .line 76
    const/4 v0, 0x1

    const/16 v1, 0x7080

    const/4 v2, 0x0

    if-ne p0, v0, :cond_1

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    sub-int/2addr v1, p1

    return v1

    .line 77
    :cond_1
    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    if-lez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    rsub-int p0, p1, -0x7080

    return p0

    .line 78
    :cond_3
    if-nez p1, :cond_4

    return v1

    .line 79
    :cond_4
    return v2
.end method

.method private static crc16([BII)I
    .locals 4

    .line 347
    nop

    .line 348
    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    .line 349
    aget-byte v1, p0, p1

    and-int/lit16 v1, v1, 0xff

    .line 350
    sget-object v2, Lcom/jichi/ob/util/MageneIgpTz;->CRC_TABLE:[I

    and-int/lit8 v3, v0, 0xf

    aget v2, v2, v3

    .line 351
    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v2

    .line 352
    sget-object v2, Lcom/jichi/ob/util/MageneIgpTz;->CRC_TABLE:[I

    and-int/lit8 v3, v1, 0xf

    aget v2, v2, v3

    .line 353
    xor-int/2addr v0, v2

    .line 354
    sget-object v2, Lcom/jichi/ob/util/MageneIgpTz;->CRC_TABLE:[I

    and-int/lit8 v3, v0, 0xf

    aget v2, v2, v3

    .line 355
    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v2

    .line 356
    sget-object v2, Lcom/jichi/ob/util/MageneIgpTz;->CRC_TABLE:[I

    shr-int/lit8 v1, v1, 0x4

    and-int/lit8 v1, v1, 0xf

    aget v1, v2, v1

    .line 357
    xor-int/2addr v0, v1

    .line 348
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 359
    :cond_0
    const p0, 0xffff

    and-int/2addr p0, v0

    return p0
.end method

.method public static detectState([B)I
    .locals 4

    .line 84
    invoke-static {p0}, Lcom/jichi/ob/util/MageneIgpTz;->findMeta([B)[I

    move-result-object p0

    .line 85
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 86
    :cond_0
    aget v1, p0, v0

    .line 87
    const/4 v2, 0x1

    aget v2, p0, v2

    .line 88
    const/4 v3, 0x2

    aget p0, p0, v3

    .line 89
    if-nez p0, :cond_1

    return v0

    .line 90
    :cond_1
    const/16 v0, 0x7080

    if-lez v1, :cond_3

    add-int/lit16 v3, v1, 0x7080

    if-eq p0, v3, :cond_2

    if-ne p0, v1, :cond_3

    :cond_2
    return v0

    .line 91
    :cond_3
    if-lez v2, :cond_5

    add-int/lit16 v1, v2, 0x7080

    if-eq p0, v1, :cond_4

    if-ne p0, v2, :cond_5

    :cond_4
    return v0

    .line 92
    :cond_5
    const/4 p0, -0x1

    return p0
.end method

.method private static findMeta([B)[I
    .locals 29

    .line 97
    move-object/from16 v0, p0

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit8 v2, v2, 0xf

    .line 98
    const/16 v3, 0xc

    if-ge v2, v3, :cond_0

    const/16 v2, 0xc

    .line 99
    :cond_0
    add-int/lit8 v3, v2, 0x2

    array-length v4, v0

    const/4 v5, 0x0

    if-le v3, v4, :cond_1

    return-object v5

    .line 100
    :cond_1
    const/4 v3, 0x4

    invoke-static {v0, v3}, Lcom/jichi/ob/util/MageneIgpTz;->le32([BI)I

    move-result v4

    .line 101
    if-gtz v4, :cond_2

    return-object v5

    .line 102
    :cond_2
    add-int/2addr v4, v2

    .line 103
    array-length v6, v0

    const/4 v7, 0x2

    sub-int/2addr v6, v7

    if-le v4, v6, :cond_3

    array-length v4, v0

    sub-int/2addr v4, v7

    .line 105
    :cond_3
    const/16 v6, 0x10

    new-array v8, v6, [I

    .line 106
    new-array v9, v6, [I

    .line 107
    new-array v10, v6, [[I

    .line 108
    new-array v11, v6, [[I

    .line 109
    new-array v12, v6, [Z

    .line 110
    const/4 v13, 0x0

    :goto_0
    const/4 v14, -0x1

    if-ge v13, v6, :cond_4

    aput v14, v8, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 112
    :cond_4
    nop

    .line 113
    nop

    .line 114
    const/4 v6, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    .line 115
    :goto_1
    const/16 v17, 0x0

    const/4 v1, 0x1

    if-ge v2, v4, :cond_1a

    .line 116
    aget-byte v5, v0, v2

    and-int/lit16 v5, v5, 0xff

    .line 117
    const/16 v18, 0x2

    and-int/lit16 v7, v5, 0x80

    if-eqz v7, :cond_6

    .line 118
    and-int/lit8 v5, v5, 0xf

    .line 119
    aget v5, v9, v5

    .line 120
    if-ge v5, v3, :cond_5

    move/from16 v24, v6

    const/16 v19, 0x1

    goto/16 :goto_d

    .line 121
    :cond_5
    add-int/lit8 v5, v5, -0x4

    add-int/2addr v5, v1

    add-int/2addr v2, v5

    .line 122
    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x2

    goto :goto_1

    .line 124
    :cond_6
    and-int/lit8 v7, v5, 0x40

    if-eqz v7, :cond_10

    .line 125
    and-int/lit8 v7, v5, 0xf

    .line 126
    add-int/lit8 v2, v2, 0x1

    .line 127
    add-int/lit8 v14, v2, 0x5

    array-length v3, v0

    if-le v14, v3, :cond_7

    move/from16 v24, v6

    const/16 v19, 0x1

    goto/16 :goto_d

    .line 128
    :cond_7
    add-int/lit8 v3, v2, 0x1

    aget-byte v3, v0, v3

    and-int/lit16 v3, v3, 0xff

    if-ne v3, v1, :cond_8

    const/4 v3, 0x1

    goto :goto_2

    :cond_8
    const/4 v3, 0x0

    .line 129
    :goto_2
    if-eqz v3, :cond_9

    const/16 v19, 0x1

    add-int/lit8 v1, v2, 0x2

    invoke-static {v0, v1}, Lcom/jichi/ob/util/MageneIgpTz;->be16([BI)I

    move-result v1

    goto :goto_3

    :cond_9
    const/16 v19, 0x1

    add-int/lit8 v1, v2, 0x2

    invoke-static {v0, v1}, Lcom/jichi/ob/util/MageneIgpTz;->le16([BI)I

    move-result v1

    .line 130
    :goto_3
    add-int/lit8 v2, v2, 0x4

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    .line 131
    nop

    .line 132
    mul-int/lit8 v20, v2, 0x3

    move/from16 v21, v1

    add-int v1, v14, v20

    move/from16 v20, v3

    array-length v3, v0

    if-le v1, v3, :cond_a

    move/from16 v24, v6

    goto/16 :goto_d

    .line 133
    :cond_a
    new-array v3, v2, [I

    .line 134
    move/from16 v22, v1

    new-array v1, v2, [I

    .line 135
    nop

    .line 136
    move-object/from16 v23, v1

    const/4 v1, 0x0

    const/16 v24, 0x0

    :goto_4
    if-ge v1, v2, :cond_b

    .line 137
    mul-int/lit8 v25, v1, 0x3

    add-int v25, v14, v25

    move/from16 v26, v1

    aget-byte v1, v0, v25

    and-int/lit16 v1, v1, 0xff

    aput v1, v3, v26

    .line 138
    add-int/lit8 v25, v25, 0x1

    aget-byte v1, v0, v25

    and-int/lit16 v1, v1, 0xff

    aput v1, v23, v26

    .line 139
    aget v1, v23, v26

    add-int v24, v24, v1

    .line 136
    add-int/lit8 v1, v26, 0x1

    goto :goto_4

    .line 141
    :cond_b
    nop

    .line 142
    and-int/lit8 v1, v5, 0x20

    if-eqz v1, :cond_f

    .line 143
    add-int/lit8 v1, v22, 0x1

    array-length v2, v0

    if-le v1, v2, :cond_c

    move/from16 v24, v6

    goto/16 :goto_d

    .line 144
    :cond_c
    aget-byte v2, v0, v22

    and-int/lit16 v2, v2, 0xff

    .line 145
    nop

    .line 146
    mul-int/lit8 v5, v2, 0x3

    add-int/2addr v5, v1

    array-length v14, v0

    if-le v5, v14, :cond_d

    move/from16 v24, v6

    goto/16 :goto_d

    .line 147
    :cond_d
    const/4 v5, 0x0

    :goto_5
    if-ge v5, v2, :cond_e

    .line 148
    add-int/lit8 v14, v1, 0x1

    aget-byte v14, v0, v14

    and-int/lit16 v14, v14, 0xff

    add-int v24, v24, v14

    .line 149
    add-int/lit8 v1, v1, 0x3

    .line 147
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_e
    move v2, v1

    goto :goto_6

    .line 142
    :cond_f
    move/from16 v2, v22

    .line 152
    :goto_6
    aput-object v3, v10, v7

    .line 153
    aput-object v23, v11, v7

    .line 154
    aput v24, v9, v7

    .line 155
    aput v21, v8, v7

    .line 156
    aput-boolean v20, v12, v7

    .line 157
    nop

    .line 158
    const/4 v1, 0x0

    const/4 v3, 0x4

    const/4 v5, 0x0

    const/4 v7, 0x2

    const/4 v14, -0x1

    goto/16 :goto_1

    .line 161
    :cond_10
    const/16 v19, 0x1

    and-int/lit8 v1, v5, 0xf

    .line 162
    aget v3, v8, v1

    .line 163
    if-gez v3, :cond_11

    move/from16 v24, v6

    goto/16 :goto_d

    .line 164
    :cond_11
    aget-object v5, v10, v1

    .line 165
    aget-object v7, v11, v1

    .line 166
    aget-boolean v14, v12, v1

    .line 167
    nop

    .line 168
    add-int/lit8 v20, v2, 0x1

    .line 169
    move/from16 v21, v1

    move/from16 v22, v2

    move/from16 v23, v4

    move/from16 v24, v6

    move-object/from16 v25, v7

    const/4 v1, 0x0

    const/4 v2, -0x1

    const/4 v4, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x0

    :goto_7
    move-object/from16 v26, v8

    array-length v8, v5

    if-ge v1, v8, :cond_14

    .line 170
    aget v8, v5, v1

    .line 171
    aget v27, v25, v1

    .line 172
    move/from16 v28, v1

    const/16 v1, 0xfd

    if-ne v8, v1, :cond_12

    move/from16 v2, v20

    move/from16 v4, v27

    goto :goto_8

    .line 173
    :cond_12
    const/4 v1, 0x5

    if-ne v8, v1, :cond_13

    move/from16 v6, v20

    move/from16 v7, v27

    .line 174
    :cond_13
    :goto_8
    add-int v20, v20, v27

    .line 169
    add-int/lit8 v1, v28, 0x1

    move-object/from16 v8, v26

    goto :goto_7

    .line 176
    :cond_14
    const/16 v1, 0x12

    if-ne v3, v1, :cond_15

    if-ltz v2, :cond_15

    const/4 v1, 0x4

    if-ne v4, v1, :cond_15

    .line 177
    invoke-static {v0, v2, v14}, Lcom/jichi/ob/util/MageneIgpTz;->readI([BIZ)I

    move-result v1

    goto :goto_9

    .line 179
    :cond_15
    move/from16 v1, v24

    :goto_9
    const/16 v5, 0x22

    if-ne v3, v5, :cond_19

    .line 180
    if-ltz v2, :cond_16

    const/4 v3, 0x4

    if-ne v4, v3, :cond_16

    invoke-static {v0, v2, v14}, Lcom/jichi/ob/util/MageneIgpTz;->readI([BIZ)I

    move-result v2

    move v13, v2

    goto :goto_a

    :cond_16
    const/4 v13, 0x0

    .line 181
    :goto_a
    if-ltz v6, :cond_17

    const/4 v3, 0x4

    if-ne v7, v3, :cond_18

    invoke-static {v0, v6, v14}, Lcom/jichi/ob/util/MageneIgpTz;->readI([BIZ)I

    move-result v2

    move v15, v2

    goto :goto_b

    :cond_17
    const/4 v3, 0x4

    :cond_18
    const/4 v15, 0x0

    .line 182
    :goto_b
    const/16 v16, 0x1

    goto :goto_c

    .line 179
    :cond_19
    const/4 v3, 0x4

    .line 184
    :goto_c
    aget v2, v9, v21

    add-int/lit8 v2, v2, 0x1

    add-int v2, v22, v2

    .line 185
    move v6, v1

    move/from16 v4, v23

    move-object/from16 v8, v26

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x2

    const/4 v14, -0x1

    goto/16 :goto_1

    .line 115
    :cond_1a
    move/from16 v24, v6

    const/16 v18, 0x2

    const/16 v19, 0x1

    .line 186
    :goto_d
    if-eqz v16, :cond_1b

    const/4 v0, 0x3

    new-array v5, v0, [I

    aput v24, v5, v17

    aput v13, v5, v19

    aput v15, v5, v18

    goto :goto_e

    :cond_1b
    const/4 v5, 0x0

    :goto_e
    return-object v5
.end method

.method private static isFit([B)Z
    .locals 3

    .line 71
    array-length v0, p0

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 72
    :cond_0
    const/16 v0, 0x8

    aget-byte v0, p0, v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_1

    const/16 v0, 0x9

    aget-byte v0, p0, v0

    const/16 v1, 0x46

    if-ne v0, v1, :cond_1

    const/16 v0, 0xa

    aget-byte v0, p0, v0

    const/16 v1, 0x49

    if-ne v0, v1, :cond_1

    const/16 v0, 0xb

    aget-byte p0, p0, v0

    const/16 v0, 0x54

    if-ne p0, v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private static keyName(Lcom/jichi/ob/model/ActivityRecord;)Ljava/lang/String;
    .locals 5

    .line 58
    nop

    .line 59
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 60
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 61
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    .line 62
    invoke-virtual {p0}, Lcom/jichi/ob/model/ActivityRecord;->getStartTimeMs()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 63
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v2, p0}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-ne v3, v4, :cond_0

    .line 64
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v4

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v4, v3, :cond_0

    .line 65
    const/4 v3, 0x5

    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 67
    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    const-string p0, "MAGENE_same_day"

    goto :goto_1

    :cond_2
    const-string p0, "MAGENE_history"

    :goto_1
    return-object p0
.end method

.method private static le16([BI)I
    .locals 1

    .line 329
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

    .line 337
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

.method private static readI([BIZ)I
    .locals 1

    .line 309
    if-eqz p2, :cond_0

    .line 310
    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x18

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, p2

    goto :goto_0

    .line 311
    :cond_0
    aget-byte p2, p0, p1

    and-int/lit16 p2, p2, 0xff

    add-int/lit8 v0, p1, 0x1

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, p2

    .line 309
    :goto_0
    return p0
.end method

.method private static readMode(Landroid/content/Context;Lcom/jichi/ob/model/ActivityRecord;)I
    .locals 2

    .line 49
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, Lcom/jichi/ob/util/MageneIgpTz;->keyName(Lcom/jichi/ob/model/ActivityRecord;)Ljava/lang/String;

    move-result-object p1

    .line 50
    const-string v1, "jichi_ob_prefs"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 51
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    return v0
.end method

.method public static rewrite([BI)[B
    .locals 29

    .line 195
    move-object/from16 v0, p0

    if-eqz v0, :cond_25

    array-length v1, v0

    const/16 v2, 0x10

    if-ge v1, v2, :cond_0

    goto/16 :goto_e

    .line 196
    :cond_0
    if-nez p1, :cond_1

    return-object v0

    .line 197
    :cond_1
    const/4 v1, 0x0

    aget-byte v3, v0, v1

    and-int/lit8 v3, v3, 0xf

    .line 198
    const/16 v4, 0xc

    if-ge v3, v4, :cond_2

    const/16 v3, 0xc

    .line 199
    :cond_2
    add-int/lit8 v4, v3, 0x2

    array-length v5, v0

    if-le v4, v5, :cond_3

    return-object v0

    .line 200
    :cond_3
    const/4 v4, 0x4

    invoke-static {v0, v4}, Lcom/jichi/ob/util/MageneIgpTz;->le32([BI)I

    move-result v5

    .line 201
    if-gtz v5, :cond_4

    return-object v0

    .line 202
    :cond_4
    add-int/2addr v5, v3

    .line 203
    array-length v6, v0

    const/4 v7, 0x2

    sub-int/2addr v6, v7

    if-le v5, v6, :cond_5

    array-length v5, v0

    sub-int/2addr v5, v7

    .line 205
    :cond_5
    array-length v6, v0

    new-array v8, v6, [B

    .line 206
    array-length v9, v0

    invoke-static {v0, v1, v8, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 208
    new-array v0, v2, [I

    .line 209
    new-array v9, v2, [I

    .line 210
    new-array v10, v2, [[I

    .line 211
    new-array v11, v2, [[I

    .line 212
    new-array v12, v2, [Z

    .line 213
    const/4 v13, 0x0

    :goto_0
    const/4 v14, -0x1

    if-ge v13, v2, :cond_6

    aput v14, v0, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_0

    .line 215
    :cond_6
    nop

    .line 216
    const/4 v2, -0x1

    const/4 v13, -0x1

    const/4 v15, -0x1

    .line 217
    :goto_1
    const/4 v14, 0x1

    if-ge v3, v5, :cond_24

    .line 218
    aget-byte v1, v8, v3

    and-int/lit16 v1, v1, 0xff

    .line 219
    and-int/lit16 v7, v1, 0x80

    if-eqz v7, :cond_8

    .line 220
    and-int/lit8 v1, v1, 0xf

    .line 221
    aget v1, v9, v1

    .line 222
    if-ge v1, v4, :cond_7

    move/from16 v23, v6

    const/16 v16, 0x1

    goto/16 :goto_d

    .line 223
    :cond_7
    add-int/lit8 v1, v1, -0x4

    add-int/2addr v1, v14

    add-int/2addr v3, v1

    .line 224
    const/4 v1, 0x0

    const/4 v7, 0x2

    const/4 v14, -0x1

    goto :goto_1

    .line 226
    :cond_8
    and-int/lit8 v7, v1, 0x40

    if-eqz v7, :cond_12

    .line 227
    and-int/lit8 v7, v1, 0xf

    .line 228
    add-int/lit8 v3, v3, 0x1

    .line 229
    add-int/lit8 v4, v3, 0x5

    if-le v4, v6, :cond_9

    move/from16 v23, v6

    const/16 v16, 0x1

    goto/16 :goto_d

    .line 230
    :cond_9
    add-int/lit8 v16, v3, 0x1

    move-object/from16 v17, v0

    aget-byte v0, v8, v16

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v14, :cond_a

    const/4 v0, 0x1

    goto :goto_2

    :cond_a
    const/4 v0, 0x0

    .line 231
    :goto_2
    if-eqz v0, :cond_b

    const/16 v16, 0x1

    add-int/lit8 v14, v3, 0x2

    invoke-static {v8, v14}, Lcom/jichi/ob/util/MageneIgpTz;->be16([BI)I

    move-result v14

    goto :goto_3

    :cond_b
    const/16 v16, 0x1

    add-int/lit8 v14, v3, 0x2

    invoke-static {v8, v14}, Lcom/jichi/ob/util/MageneIgpTz;->le16([BI)I

    move-result v14

    .line 232
    :goto_3
    add-int/lit8 v3, v3, 0x4

    aget-byte v3, v8, v3

    and-int/lit16 v3, v3, 0xff

    .line 233
    nop

    .line 234
    mul-int/lit8 v18, v3, 0x3

    move/from16 v19, v0

    add-int v0, v4, v18

    if-le v0, v6, :cond_c

    move/from16 v23, v6

    goto/16 :goto_d

    .line 235
    :cond_c
    move/from16 v18, v0

    new-array v0, v3, [I

    .line 236
    move-object/from16 v20, v0

    new-array v0, v3, [I

    .line 237
    nop

    .line 238
    move-object/from16 v21, v0

    const/4 v0, 0x0

    const/16 v22, 0x0

    :goto_4
    if-ge v0, v3, :cond_d

    .line 239
    mul-int/lit8 v23, v0, 0x3

    add-int v23, v4, v23

    move/from16 v24, v0

    aget-byte v0, v8, v23

    and-int/lit16 v0, v0, 0xff

    aput v0, v20, v24

    .line 240
    add-int/lit8 v23, v23, 0x1

    aget-byte v0, v8, v23

    and-int/lit16 v0, v0, 0xff

    aput v0, v21, v24

    .line 241
    aget v0, v21, v24

    add-int v22, v22, v0

    .line 238
    add-int/lit8 v0, v24, 0x1

    goto :goto_4

    .line 243
    :cond_d
    nop

    .line 244
    and-int/lit8 v0, v1, 0x20

    if-eqz v0, :cond_11

    .line 245
    add-int/lit8 v0, v18, 0x1

    if-le v0, v6, :cond_e

    move/from16 v23, v6

    goto/16 :goto_d

    .line 246
    :cond_e
    aget-byte v1, v8, v18

    and-int/lit16 v1, v1, 0xff

    .line 247
    nop

    .line 248
    mul-int/lit8 v3, v1, 0x3

    add-int/2addr v3, v0

    if-le v3, v6, :cond_f

    move/from16 v23, v6

    goto/16 :goto_d

    .line 249
    :cond_f
    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_10

    .line 250
    add-int/lit8 v4, v0, 0x1

    aget-byte v4, v8, v4

    and-int/lit16 v4, v4, 0xff

    add-int v22, v22, v4

    .line 251
    add-int/lit8 v0, v0, 0x3

    .line 249
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_10
    move v3, v0

    goto :goto_6

    .line 244
    :cond_11
    move/from16 v3, v18

    .line 254
    :goto_6
    aput-object v20, v10, v7

    .line 255
    aput-object v21, v11, v7

    .line 256
    aput v22, v9, v7

    .line 257
    aput v14, v17, v7

    .line 258
    aput-boolean v19, v12, v7

    .line 259
    nop

    .line 260
    move-object/from16 v0, v17

    const/4 v1, 0x0

    const/4 v4, 0x4

    const/4 v7, 0x2

    const/4 v14, -0x1

    goto/16 :goto_1

    .line 263
    :cond_12
    move-object/from16 v17, v0

    const/16 v16, 0x1

    and-int/lit8 v0, v1, 0xf

    .line 264
    aget v1, v17, v0

    .line 265
    if-gez v1, :cond_13

    move/from16 v23, v6

    goto/16 :goto_d

    .line 266
    :cond_13
    aget-object v4, v10, v0

    .line 267
    aget-object v7, v11, v0

    .line 268
    aget-boolean v14, v12, v0

    .line 269
    nop

    .line 270
    add-int/lit8 v18, v3, 0x1

    .line 271
    move/from16 v19, v0

    move/from16 v20, v2

    move/from16 v21, v3

    move/from16 v22, v5

    move/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v25, v9

    const/4 v0, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x0

    const/4 v5, -0x1

    const/4 v6, 0x0

    const/4 v7, -0x1

    const/4 v9, 0x0

    :goto_7
    move-object/from16 v26, v10

    array-length v10, v4

    if-ge v0, v10, :cond_17

    .line 272
    aget v10, v4, v0

    .line 273
    aget v27, v24, v0

    .line 274
    move/from16 v28, v0

    const/16 v0, 0xfd

    if-ne v10, v0, :cond_14

    move/from16 v2, v18

    move/from16 v3, v27

    goto :goto_8

    .line 275
    :cond_14
    const/4 v0, 0x2

    if-ne v10, v0, :cond_15

    move/from16 v5, v18

    move/from16 v6, v27

    goto :goto_8

    .line 276
    :cond_15
    const/4 v0, 0x5

    if-ne v10, v0, :cond_16

    move/from16 v7, v18

    move/from16 v9, v27

    .line 277
    :cond_16
    :goto_8
    add-int v18, v18, v27

    .line 271
    add-int/lit8 v0, v28, 0x1

    move-object/from16 v10, v26

    goto :goto_7

    .line 280
    :cond_17
    const/16 v0, 0x13

    const/16 v4, 0x12

    if-ltz v2, :cond_1d

    const/4 v10, 0x4

    if-ne v3, v10, :cond_1d

    const/16 v3, 0x14

    if-eq v1, v4, :cond_18

    if-eq v1, v0, :cond_18

    if-eq v1, v3, :cond_18

    const/16 v10, 0x15

    if-eq v1, v10, :cond_18

    const/16 v10, 0x22

    if-ne v1, v10, :cond_1d

    .line 282
    :cond_18
    invoke-static {v8, v2, v14}, Lcom/jichi/ob/util/MageneIgpTz;->readI([BIZ)I

    move-result v10

    .line 283
    if-nez v10, :cond_19

    const/4 v0, 0x0

    goto :goto_9

    :cond_19
    add-int v24, v10, p1

    move/from16 v0, v24

    .line 284
    :goto_9
    if-eqz v10, :cond_1a

    invoke-static {v8, v2, v0, v14}, Lcom/jichi/ob/util/MageneIgpTz;->writeI([BIIZ)V

    .line 285
    :cond_1a
    if-ne v1, v4, :cond_1b

    move v2, v0

    goto :goto_a

    .line 286
    :cond_1b
    const/16 v10, 0x22

    if-ne v1, v10, :cond_1c

    move v13, v0

    move/from16 v2, v20

    goto :goto_a

    .line 287
    :cond_1c
    if-ne v1, v3, :cond_1d

    move v15, v0

    move/from16 v2, v20

    goto :goto_a

    .line 289
    :cond_1d
    move/from16 v2, v20

    :goto_a
    if-ltz v5, :cond_1f

    const/4 v10, 0x4

    if-ne v6, v10, :cond_1f

    if-eq v1, v4, :cond_1e

    const/16 v0, 0x13

    if-ne v1, v0, :cond_1f

    .line 290
    :cond_1e
    invoke-static {v8, v5, v14}, Lcom/jichi/ob/util/MageneIgpTz;->readI([BIZ)I

    move-result v0

    .line 291
    if-eqz v0, :cond_1f

    add-int v0, v0, p1

    invoke-static {v8, v5, v0, v14}, Lcom/jichi/ob/util/MageneIgpTz;->writeI([BIIZ)V

    .line 293
    :cond_1f
    const/16 v10, 0x22

    if-ne v1, v10, :cond_22

    if-ltz v7, :cond_22

    const/4 v10, 0x4

    if-ne v9, v10, :cond_23

    .line 294
    nop

    .line 295
    if-gtz v13, :cond_20

    move v0, v2

    goto :goto_b

    :cond_20
    move v0, v13

    .line 296
    :goto_b
    if-gtz v0, :cond_21

    move v0, v15

    .line 297
    :cond_21
    if-lez v0, :cond_23

    invoke-static {v8, v7, v0, v14}, Lcom/jichi/ob/util/MageneIgpTz;->writeI([BIIZ)V

    goto :goto_c

    .line 293
    :cond_22
    const/4 v10, 0x4

    .line 299
    :cond_23
    :goto_c
    aget v0, v25, v19

    add-int/lit8 v0, v0, 0x1

    add-int v3, v21, v0

    .line 300
    move-object/from16 v0, v17

    move/from16 v5, v22

    move/from16 v6, v23

    move-object/from16 v9, v25

    move-object/from16 v10, v26

    const/4 v1, 0x0

    const/4 v4, 0x4

    const/4 v7, 0x2

    const/4 v14, -0x1

    goto/16 :goto_1

    .line 217
    :cond_24
    move/from16 v23, v6

    const/16 v16, 0x1

    .line 302
    :goto_d
    add-int/lit8 v6, v23, -0x2

    const/4 v0, 0x0

    invoke-static {v8, v0, v6}, Lcom/jichi/ob/util/MageneIgpTz;->crc16([BII)I

    move-result v0

    .line 303
    and-int/lit16 v1, v0, 0xff

    int-to-byte v1, v1

    aput-byte v1, v8, v6

    .line 304
    add-int/lit8 v6, v23, -0x1

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, v8, v6

    .line 305
    return-object v8

    .line 195
    :cond_25
    :goto_e
    return-object v0
.end method

.method private static writeI([BIIZ)V
    .locals 1

    .line 315
    if-eqz p3, :cond_0

    .line 316
    shr-int/lit8 p3, p2, 0x18

    and-int/lit16 p3, p3, 0xff

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    .line 317
    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p3

    .line 318
    add-int/lit8 p3, p1, 0x2

    shr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p3

    .line 319
    add-int/lit8 p1, p1, 0x3

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    goto :goto_0

    .line 321
    :cond_0
    and-int/lit16 p3, p2, 0xff

    int-to-byte p3, p3

    aput-byte p3, p0, p1

    .line 322
    add-int/lit8 p3, p1, 0x1

    shr-int/lit8 v0, p2, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p3

    .line 323
    add-int/lit8 p3, p1, 0x2

    shr-int/lit8 v0, p2, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p3

    .line 324
    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 326
    :goto_0
    return-void
.end method
