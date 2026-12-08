.class public final Lcom/jichi/ob/api/FitFakerCore;
.super Ljava/lang/Object;
.source "FitFakerCore.java"


# static fields
.field private static final CRC_TABLE:[I

.field public static final GARMIN_EDGE_830:I = 0xc32

.field public static final GARMIN_FORERUNNER_945:I = 0xb97

.field public static final GARMIN_MANUFACTURER:I = 0x1

.field private static final mFieldNum:[[I

.field private static final mFieldOff:[[I

.field private static final mNum:[I

.field private static final mTotal:[I

.field private static final mTs:[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x10

    .line 15
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcom/jichi/ob/api/FitFakerCore;->CRC_TABLE:[I

    .line 20
    new-array v1, v0, [I

    sput-object v1, Lcom/jichi/ob/api/FitFakerCore;->mTotal:[I

    .line 21
    new-array v1, v0, [I

    sput-object v1, Lcom/jichi/ob/api/FitFakerCore;->mTs:[I

    .line 22
    new-array v1, v0, [I

    sput-object v1, Lcom/jichi/ob/api/FitFakerCore;->mNum:[I

    .line 23
    new-array v1, v0, [[I

    sput-object v1, Lcom/jichi/ob/api/FitFakerCore;->mFieldNum:[[I

    .line 24
    new-array v0, v0, [[I

    sput-object v0, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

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

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dataEnd([BI)I
    .locals 6

    .line 49
    array-length v0, p0

    const/16 v1, 0x8

    if-lt v0, v1, :cond_0

    const/4 v0, 0x4

    .line 50
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v2, v0

    const/4 v0, 0x5

    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    int-to-long v4, v0

    shl-long v0, v4, v1

    or-long/2addr v0, v2

    const/4 v2, 0x6

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x10

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    const/4 v2, 0x7

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    int-to-long v2, v2

    const/16 v4, 0x18

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, p1

    add-long/2addr v2, v0

    const-wide/16 v0, 0x0

    cmp-long p1, v2, v0

    if-lez p1, :cond_0

    .line 53
    array-length p1, p0

    int-to-long v0, p1

    cmp-long p1, v2, v0

    if-gtz p1, :cond_0

    long-to-int p0, v2

    return p0

    .line 57
    :cond_0
    array-length p0, p0

    add-int/lit8 p0, p0, -0x2

    return p0
.end method

.method public static dataStart([B)I
    .locals 2

    .line 39
    array-length v0, p0

    const/16 v1, 0xc

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 40
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    if-lt v0, v1, :cond_0

    .line 41
    array-length p0, p0

    if-gt v0, p0, :cond_0

    return v0

    :cond_0
    const/16 p0, 0xe

    return p0
.end method

.method public static fake([BZI)[B
    .locals 2

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    const/16 p2, 0xc32

    goto :goto_0

    :cond_1
    const/16 p2, 0xb97

    .line 217
    :goto_0
    array-length p1, p0

    invoke-static {p0, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    const/4 p1, 0x1

    .line 218
    new-array v0, p1, [Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 219
    invoke-static {p0, p1, p2, p1, v0}, Lcom/jichi/ob/api/FitFakerCore;->walk([BIIZ[Z)[I

    .line 220
    invoke-static {p0}, Lcom/jichi/ob/api/FitFakerCore;->dataStart([B)I

    move-result p1

    .line 221
    invoke-static {p0, p1}, Lcom/jichi/ob/api/FitFakerCore;->dataEnd([BI)I

    move-result p1

    .line 222
    invoke-static {p0, v1, p1}, Lcom/jichi/ob/api/FitFakerCore;->fitCrc([BII)I

    move-result p2

    add-int/lit8 v0, p1, 0x1

    .line 223
    array-length v1, p0

    if-ge v0, v1, :cond_2

    .line 224
    invoke-static {p0, p1, p2}, Lcom/jichi/ob/api/FitFakerCore;->w16([BII)V

    :cond_2
    return-object p0
.end method

.method public static fileId([B)[I
    .locals 4

    const/4 v0, 0x1

    .line 236
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 237
    array-length v3, p0

    invoke-static {p0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-static {p0, v0, v0, v2, v1}, Lcom/jichi/ob/api/FitFakerCore;->walk([BIIZ[Z)[I

    move-result-object p0

    return-object p0
.end method

.method public static fitCrc([BII)I
    .locals 5

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    .line 63
    aget-byte v1, p0, p1

    and-int/lit16 v2, v1, 0xff

    .line 64
    sget-object v3, Lcom/jichi/ob/api/FitFakerCore;->CRC_TABLE:[I

    and-int/lit8 v4, v0, 0xf

    aget v4, v3, v4

    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v4

    and-int/lit8 v1, v1, 0xf

    .line 66
    aget v1, v3, v1

    xor-int/2addr v0, v1

    and-int/lit8 v1, v0, 0xf

    .line 67
    aget v1, v3, v1

    shr-int/lit8 v0, v0, 0x4

    and-int/lit16 v0, v0, 0xfff

    xor-int/2addr v0, v1

    shr-int/lit8 v1, v2, 0x4

    and-int/lit8 v1, v1, 0xf

    .line 69
    aget v1, v3, v1

    xor-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static isAlreadyGarmin([B)Z
    .locals 4

    const/4 v0, 0x1

    .line 230
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 231
    array-length v3, p0

    invoke-static {p0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0

    invoke-static {p0, v0, v0, v2, v1}, Lcom/jichi/ob/api/FitFakerCore;->walk([BIIZ[Z)[I

    move-result-object p0

    .line 232
    aget p0, p0, v2

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    return v0
.end method

.method private static parseDef([BIII)I
    .locals 15

    move-object v0, p0

    move/from16 v1, p2

    add-int/lit8 v2, p1, 0x6

    const/4 v3, -0x1

    if-le v2, v1, :cond_0

    return v3

    :cond_0
    add-int/lit8 v4, p1, 0x2

    .line 79
    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x1

    if-eqz v4, :cond_1

    if-eq v4, v5, :cond_1

    return v3

    :cond_1
    add-int/lit8 v4, p1, 0x3

    .line 83
    invoke-static {p0, v4}, Lcom/jichi/ob/api/FitFakerCore;->u16([BI)I

    move-result v4

    add-int/lit8 v6, p1, 0x5

    .line 84
    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    .line 88
    new-array v7, v6, [I

    .line 89
    new-array v8, v6, [I

    const/4 v9, 0x0

    move v10, v9

    move v11, v10

    :goto_0
    if-ge v9, v6, :cond_4

    add-int/lit8 v12, v2, 0x3

    if-le v12, v1, :cond_2

    return v3

    :cond_2
    add-int/lit8 v13, v2, 0x1

    .line 94
    aget-byte v13, v0, v13

    and-int/lit16 v13, v13, 0xff

    add-int/lit8 v2, v2, 0x2

    .line 95
    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    .line 96
    aput v13, v7, v9

    .line 97
    aput v10, v8, v9

    add-int/2addr v10, v2

    const/16 v14, 0xfd

    if-ne v13, v14, :cond_3

    move v11, v2

    :cond_3
    add-int/lit8 v9, v9, 0x1

    move v2, v12

    goto :goto_0

    .line 104
    :cond_4
    aget-byte v6, v0, p1

    and-int/lit8 v6, v6, 0x20

    if-eqz v6, :cond_6

    add-int/lit8 v6, v2, 0x1

    if-le v6, v1, :cond_5

    return v3

    .line 108
    :cond_5
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x3

    add-int/2addr v0, v5

    add-int/2addr v2, v0

    if-le v2, v1, :cond_6

    return v3

    .line 114
    :cond_6
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mTotal:[I

    aput v10, v0, p3

    .line 115
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mTs:[I

    aput v11, v0, p3

    .line 116
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mNum:[I

    aput v4, v0, p3

    .line 117
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mFieldNum:[[I

    aput-object v7, v0, p3

    .line 118
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

    aput-object v8, v0, p3

    return v2
.end method

.method private static patchRecord([BIIII)Z
    .locals 7

    .line 123
    sget-object v0, Lcom/jichi/ob/api/FitFakerCore;->mFieldNum:[[I

    aget-object v0, v0, p2

    .line 124
    sget-object v1, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

    aget-object p2, v1, p2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v2, v1

    .line 129
    :goto_0
    array-length v3, v0

    if-ge v1, v3, :cond_3

    .line 130
    aget v3, v0, v1

    .line 131
    aget v4, p2, v1

    add-int/2addr v4, p1

    const/4 v5, 0x1

    if-ne v3, v5, :cond_1

    add-int/lit8 v3, v4, 0x1

    .line 133
    array-length v6, p0

    if-ge v3, v6, :cond_2

    aget-byte v3, p0, v4

    and-int/lit16 v3, v3, 0xff

    and-int/lit16 v6, p3, 0xff

    if-eq v3, v6, :cond_2

    .line 134
    invoke-static {p0, v4, p3}, Lcom/jichi/ob/api/FitFakerCore;->w16([BII)V

    :goto_1
    move v2, v5

    goto :goto_2

    :cond_1
    const/4 v6, 0x2

    if-ne v3, v6, :cond_2

    add-int/lit8 v3, v4, 0x1

    .line 138
    array-length v6, p0

    if-ge v3, v6, :cond_2

    invoke-static {p0, v4}, Lcom/jichi/ob/api/FitFakerCore;->u16([BI)I

    move-result v3

    if-eq v3, p4, :cond_2

    .line 139
    invoke-static {p0, v4, p4}, Lcom/jichi/ob/api/FitFakerCore;->w16([BII)V

    goto :goto_1

    :cond_2
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v2
.end method

.method private static u16([BI)I
    .locals 1

    .line 30
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static w16([BII)V
    .locals 1

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    .line 34
    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 35
    aput-byte p2, p0, p1

    return-void
.end method

.method private static declared-synchronized walk([BIIZ[Z)[I
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const-class v3, Lcom/jichi/ob/api/FitFakerCore;

    monitor-enter v3

    .line 150
    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/jichi/ob/api/FitFakerCore;->dataStart([B)I

    move-result v4

    .line 151
    invoke-static {v0, v4}, Lcom/jichi/ob/api/FitFakerCore;->dataEnd([BI)I

    move-result v5

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/16 v8, 0x10

    const/4 v9, -0x1

    if-ge v7, v8, :cond_0

    .line 153
    sget-object v8, Lcom/jichi/ob/api/FitFakerCore;->mTotal:[I

    aput v6, v8, v7

    .line 154
    sget-object v8, Lcom/jichi/ob/api/FitFakerCore;->mTs:[I

    aput v6, v8, v7

    .line 155
    sget-object v8, Lcom/jichi/ob/api/FitFakerCore;->mNum:[I

    aput v9, v8, v7

    .line 156
    sget-object v8, Lcom/jichi/ob/api/FitFakerCore;->mFieldNum:[[I

    const/4 v9, 0x0

    aput-object v9, v8, v7

    .line 157
    sget-object v8, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

    aput-object v9, v8, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_0
    move v7, v9

    :cond_1
    :goto_1
    if-ge v4, v5, :cond_b

    .line 163
    aget-byte v8, v0, v4

    and-int/lit16 v10, v8, 0xff

    and-int/lit16 v11, v8, 0x80

    if-eqz v11, :cond_3

    shr-int/lit8 v8, v10, 0x5

    and-int/lit8 v8, v8, 0x3

    .line 166
    sget-object v10, Lcom/jichi/ob/api/FitFakerCore;->mTotal:[I

    aget v10, v10, v8

    sget-object v11, Lcom/jichi/ob/api/FitFakerCore;->mTs:[I

    aget v8, v11, v8

    sub-int/2addr v10, v8

    if-ltz v10, :cond_b

    add-int/lit8 v8, v4, 0x1

    add-int/2addr v8, v10

    if-le v8, v5, :cond_2

    goto/16 :goto_5

    :cond_2
    :goto_2
    add-int/lit8 v10, v10, 0x1

    add-int/2addr v4, v10

    goto :goto_1

    :cond_3
    and-int/lit8 v10, v8, 0x40

    if-eqz v10, :cond_4

    and-int/lit8 v8, v8, 0xf

    .line 175
    invoke-static {v0, v4, v5, v8}, Lcom/jichi/ob/api/FitFakerCore;->parseDef([BIII)I

    move-result v4

    if-gez v4, :cond_1

    goto :goto_5

    :cond_4
    and-int/lit8 v8, v8, 0xf

    .line 183
    sget-object v10, Lcom/jichi/ob/api/FitFakerCore;->mTotal:[I

    aget v10, v10, v8

    if-lez v10, :cond_b

    add-int/lit8 v11, v4, 0x1

    add-int v12, v11, v10

    if-le v12, v5, :cond_5

    goto :goto_5

    .line 188
    :cond_5
    sget-object v12, Lcom/jichi/ob/api/FitFakerCore;->mNum:[I

    aget v12, v12, v8

    const/4 v13, 0x1

    if-nez v12, :cond_a

    if-gez v9, :cond_8

    .line 191
    sget-object v12, Lcom/jichi/ob/api/FitFakerCore;->mFieldNum:[[I

    aget-object v12, v12, v8

    move v14, v6

    :goto_3
    if-eqz v12, :cond_8

    .line 192
    array-length v15, v12

    if-ge v14, v15, :cond_8

    .line 193
    aget v15, v12, v14

    if-ne v15, v13, :cond_6

    .line 194
    sget-object v9, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

    aget-object v9, v9, v8

    aget v9, v9, v14

    add-int/2addr v9, v11

    invoke-static {v0, v9}, Lcom/jichi/ob/api/FitFakerCore;->u16([BI)I

    move-result v9

    goto :goto_4

    :cond_6
    const/4 v6, 0x2

    if-ne v15, v6, :cond_7

    .line 196
    sget-object v6, Lcom/jichi/ob/api/FitFakerCore;->mFieldOff:[[I

    aget-object v6, v6, v8

    aget v6, v6, v14

    add-int/2addr v6, v11

    invoke-static {v0, v6}, Lcom/jichi/ob/api/FitFakerCore;->u16([BI)I

    move-result v7

    :cond_7
    :goto_4
    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    goto :goto_3

    :cond_8
    if-eqz p3, :cond_9

    .line 200
    invoke-static {v0, v11, v8, v1, v2}, Lcom/jichi/ob/api/FitFakerCore;->patchRecord([BIIII)Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x0

    .line 201
    aput-boolean v13, p4, v6

    :cond_9
    const/4 v6, 0x0

    goto :goto_2

    :cond_a
    const/16 v6, 0x17

    if-ne v12, v6, :cond_9

    if-eqz p3, :cond_9

    .line 204
    invoke-static {v0, v11, v8, v1, v2}, Lcom/jichi/ob/api/FitFakerCore;->patchRecord([BIIII)Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x0

    .line 205
    aput-boolean v13, p4, v6

    goto :goto_2

    .line 210
    :cond_b
    :goto_5
    filled-new-array {v9, v7}, [I

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0
.end method
