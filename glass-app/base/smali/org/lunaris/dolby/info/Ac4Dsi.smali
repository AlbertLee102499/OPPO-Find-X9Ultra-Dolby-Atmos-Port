.class public final Lorg/lunaris/dolby/info/Ac4Dsi;
.super Ljava/lang/Object;
.source "Ac4Dsi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/Ac4Dsi$In;,
        Lorg/lunaris/dolby/info/Ac4Dsi$Scan;,
        Lorg/lunaris/dolby/info/Ac4Dsi$Info;,
        Lorg/lunaris/dolby/info/Ac4Dsi$Bits;,
        Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;
    }
.end annotation


# static fields
.field private static final MAX_MOOV:I = 0x800000

.field private static final PATH:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 91
    const-string v0, "stbl"

    const-string v1, "stsd"

    const-string v2, "trak"

    const-string v3, "mdia"

    const-string v4, "minf"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/Ac4Dsi;->PATH:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static boxAt([BII)[I
    .registers 9

    const/4 v0, 0x0

    if-ltz p1, :cond_4f

    .line 61
    array-length v1, p0

    if-gt p2, v1, :cond_4f

    add-int/lit8 v1, p1, 0x8

    if-le v1, p2, :cond_b

    goto :goto_4f

    .line 62
    :cond_b
    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    cmp-long v4, v2, v4

    if-nez v4, :cond_2c

    add-int/lit8 v2, p1, 0x10

    if-le v2, p2, :cond_1a

    return-object v0

    .line 66
    :cond_1a
    invoke-static {p0, v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    add-int/lit8 v3, p1, 0xc

    invoke-static {p0, v3}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v3

    or-long v2, v1, v3

    const/16 p0, 0x10

    goto :goto_38

    :cond_2c
    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    const/16 v1, 0x8

    if-nez p0, :cond_37

    sub-int p0, p2, p1

    int-to-long v2, p0

    :cond_37
    move p0, v1

    :goto_38
    int-to-long v4, p0

    cmp-long v1, v2, v4

    if-ltz v1, :cond_4f

    sub-int/2addr p2, p1

    int-to-long v4, p2

    cmp-long p2, v2, v4

    if-lez p2, :cond_44

    goto :goto_4f

    :cond_44
    add-int/lit8 p2, p1, 0x4

    add-int/2addr p0, p1

    int-to-long v0, p1

    add-long/2addr v0, v2

    long-to-int p1, v0

    .line 72
    filled-new-array {p2, p0, p1}, [I

    move-result-object p0

    return-object p0

    :cond_4f
    :goto_4f
    return-object v0
.end method

.method private static conclude(Ljava/util/List;)Lorg/lunaris/dolby/info/Ac4Dsi$Info;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;",
            ">;)",
            "Lorg/lunaris/dolby/info/Ac4Dsi$Info;"
        }
    .end annotation

    .line 232
    new-instance v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Info;-><init>()V

    .line 233
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 234
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    .line 235
    iget-boolean v3, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->enabled:Z

    if-nez v3, :cond_1f

    goto :goto_e

    .line 236
    :cond_1f
    invoke-virtual {v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->imsShape()Z

    move-result v3

    if-eqz v3, :cond_2a

    iget-boolean v3, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->ajoc:Z

    if-eqz v3, :cond_2a

    goto :goto_e

    .line 237
    :cond_2a
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 239
    :cond_2e
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_54

    .line 240
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    .line 241
    invoke-virtual {p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->imsShape()Z

    move-result v1

    if-eqz v1, :cond_45

    iput-boolean v3, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ims:Z

    return-object v0

    .line 242
    :cond_45
    iget-boolean v1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->ajoc:Z

    if-eqz v1, :cond_8d

    .line 243
    iput-boolean v3, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ajoc:Z

    .line 244
    iget v1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->substreams:I

    if-ne v1, v3, :cond_51

    iget v2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->objects:I

    :cond_51
    iput v2, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->objects:I

    return-object v0

    .line 248
    :cond_54
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v4, 0x2

    if-ne p0, v4, :cond_8d

    .line 249
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    .line 251
    iget v2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->version:I

    if-ne v2, v4, :cond_8d

    iget v2, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->version:I

    if-ne v2, v3, :cond_8d

    invoke-virtual {p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->imsShape()Z

    move-result v2

    if-eqz v2, :cond_8d

    iget-boolean v2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->ajoc:Z

    if-nez v2, :cond_8d

    iget v2, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->group:I

    iget p0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->group:I

    if-ne v2, p0, :cond_8d

    iget p0, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    if-ne p0, v3, :cond_8d

    iget-boolean p0, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->preVirtualized:Z

    if-nez p0, :cond_8d

    iget-boolean p0, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->ajoc:Z

    if-nez p0, :cond_8d

    .line 253
    iput-boolean v3, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ims:Z

    :cond_8d
    return-object v0
.end method

.method public static dec3Joc([B)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p0, :cond_53

    .line 348
    array-length v1, p0

    const/4 v2, 0x5

    if-ge v1, v2, :cond_8

    goto :goto_53

    :cond_8
    const/4 v1, 0x1

    .line 349
    aget-byte v2, p0, v1

    and-int/lit8 v2, v2, 0x7

    add-int/2addr v2, v1

    const/4 v3, 0x2

    move v4, v0

    :goto_10
    const/16 v5, 0x10

    if-ge v4, v2, :cond_3d

    add-int/lit8 v6, v3, 0x3

    .line 352
    array-length v7, p0

    if-le v6, v7, :cond_1a

    return v0

    .line 353
    :cond_1a
    aget-byte v6, p0, v3

    and-int/lit16 v7, v6, 0xff

    shr-int/lit8 v7, v7, 0x6

    shr-int/2addr v6, v1

    and-int/lit8 v6, v6, 0x1f

    const/4 v8, 0x3

    if-eq v7, v8, :cond_3c

    if-gt v6, v5, :cond_3c

    if-nez v6, :cond_2b

    goto :goto_3c

    :cond_2b
    add-int/lit8 v5, v3, 0x2

    .line 356
    aget-byte v5, p0, v5

    shr-int/2addr v5, v1

    and-int/lit8 v5, v5, 0xf

    if-eqz v5, :cond_36

    move v5, v1

    goto :goto_37

    :cond_36
    move v5, v0

    :goto_37
    add-int/2addr v5, v8

    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    :cond_3c
    :goto_3c
    return v0

    :cond_3d
    add-int/lit8 v2, v3, 0x2

    .line 359
    array-length v4, p0

    if-le v2, v4, :cond_43

    return v0

    .line 360
    :cond_43
    aget-byte v2, p0, v3

    and-int/2addr v2, v1

    if-eq v2, v1, :cond_49

    return v0

    :cond_49
    add-int/2addr v3, v1

    .line 361
    aget-byte p0, p0, v3

    and-int/lit16 p0, p0, 0xff

    if-lt p0, v1, :cond_53

    if-gt p0, v5, :cond_53

    return v1

    :cond_53
    :goto_53
    return v0
.end method

.method public static find(Lorg/lunaris/dolby/info/Ac4Dsi$In;JLjava/lang/String;Ljava/lang/String;)[B
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x10

    .line 33
    new-array v4, v0, [B

    const-wide/16 v7, 0x0

    const/16 v1, 0x2000

    move-wide v2, v7

    :goto_9
    sub-long v9, p1, v2

    const-wide/16 v11, 0x8

    cmp-long v5, v9, v11

    const/4 v13, 0x0

    if-ltz v5, :cond_ab

    add-int/lit8 v14, v1, -0x1

    if-lez v1, :cond_ab

    const/4 v5, 0x0

    const/16 v6, 0x8

    move-object/from16 v1, p0

    .line 37
    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/info/Ac4Dsi;->full(Lorg/lunaris/dolby/info/Ac4Dsi$In;J[BII)Z

    move-result v5

    move-wide v15, v2

    if-nez v5, :cond_23

    return-object v13

    :cond_23
    const/4 v1, 0x0

    .line 38
    invoke-static {v4, v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v1

    const-wide/16 v5, 0x1

    cmp-long v3, v1, v5

    const/16 v5, 0x8

    if-nez v3, :cond_51

    add-long v2, v15, v11

    move v1, v5

    const/16 v5, 0x8

    const/16 v6, 0x8

    move v11, v1

    move-object/from16 v1, p0

    .line 41
    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/info/Ac4Dsi;->full(Lorg/lunaris/dolby/info/Ac4Dsi$In;J[BII)Z

    move-result v2

    if-nez v2, :cond_41

    return-object v13

    .line 42
    :cond_41
    invoke-static {v4, v11}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    const/16 v3, 0xc

    invoke-static {v4, v3}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v5

    or-long/2addr v1, v5

    move v5, v0

    goto :goto_58

    :cond_51
    move v11, v5

    cmp-long v3, v1, v7

    if-nez v3, :cond_57

    move-wide v1, v9

    :cond_57
    move v5, v11

    :goto_58
    int-to-long v5, v5

    cmp-long v3, v1, v5

    if-ltz v3, :cond_ab

    cmp-long v3, v1, v9

    if-lez v3, :cond_62

    goto :goto_ab

    :cond_62
    const/4 v3, 0x4

    .line 48
    aget-byte v3, v4, v3

    const/16 v9, 0x6d

    if-ne v3, v9, :cond_a2

    const/4 v3, 0x5

    aget-byte v3, v4, v3

    const/16 v9, 0x6f

    if-ne v3, v9, :cond_a2

    const/4 v3, 0x6

    aget-byte v3, v4, v3

    if-ne v3, v9, :cond_a2

    const/4 v3, 0x7

    aget-byte v3, v4, v3

    const/16 v9, 0x76

    if-ne v3, v9, :cond_a2

    sub-long/2addr v1, v5

    const-wide/32 v3, 0x800000

    cmp-long v0, v1, v3

    if-lez v0, :cond_85

    return-object v13

    :cond_85
    long-to-int v0, v1

    .line 50
    new-array v1, v0, [B

    add-long v16, v15, v5

    const/16 v19, 0x0

    move-object/from16 v15, p0

    move/from16 v20, v0

    move-object/from16 v18, v1

    .line 51
    invoke-static/range {v15 .. v20}, Lorg/lunaris/dolby/info/Ac4Dsi;->full(Lorg/lunaris/dolby/info/Ac4Dsi$In;J[BII)Z

    move-result v0

    if-nez v0, :cond_99

    return-object v13

    :cond_99
    move-object/from16 v3, p3

    move-object/from16 v5, p4

    .line 52
    invoke-static {v1, v3, v5}, Lorg/lunaris/dolby/info/Ac4Dsi;->scanMoov([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    return-object v0

    :cond_a2
    move-object/from16 v3, p3

    move-object/from16 v5, p4

    add-long/2addr v1, v15

    move-wide v2, v1

    move v1, v14

    goto/16 :goto_9

    :cond_ab
    :goto_ab
    return-object v13
.end method

.method private static full(Lorg/lunaris/dolby/info/Ac4Dsi$In;J[BII)Z
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p5, :cond_18

    int-to-long v2, v1

    add-long v5, p1, v2

    add-int v8, p4, v1

    sub-int v9, p5, v1

    move-object v4, p0

    move-object v7, p3

    .line 368
    invoke-interface/range {v4 .. v9}, Lorg/lunaris/dolby/info/Ac4Dsi$In;->read(J[BII)I

    move-result p0

    if-gtz p0, :cond_14

    return v0

    :cond_14
    add-int/2addr v1, p0

    move-object p0, v4

    move-object p3, v7

    goto :goto_2

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private static group(Lorg/lunaris/dolby/info/Ac4Dsi$Bits;Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;)V
    .registers 10

    const/4 v0, 0x1

    .line 312
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 313
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 314
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v1

    const/16 v2, 0x8

    .line 315
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v3

    if-eqz v3, :cond_7b

    const/16 v4, 0x40

    if-gt v3, v4, :cond_7b

    .line 317
    iget v4, p1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->substreams:I

    add-int/2addr v4, v3

    iput v4, p1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->substreams:I

    const/4 v4, 0x0

    :goto_1d
    const/4 v5, 0x6

    const/4 v6, 0x2

    if-ge v4, v3, :cond_55

    .line 319
    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 320
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    if-ne v6, v0, :cond_2e

    const/4 v6, 0x5

    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    :cond_2e
    if-ne v1, v0, :cond_36

    const/16 v5, 0x18

    .line 322
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    goto :goto_52

    .line 324
    :cond_36
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    const/4 v7, 0x4

    if-ne v6, v0, :cond_4f

    .line 325
    iput-boolean v0, p1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->ajoc:Z

    .line 326
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    if-nez v6, :cond_48

    invoke-virtual {p0, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 327
    :cond_48
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v5

    add-int/2addr v5, v0

    iput v5, p1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->objects:I

    .line 329
    :cond_4f
    invoke-virtual {p0, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    :goto_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d

    .line 332
    :cond_55
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result p1

    if-ne p1, v0, :cond_7a

    const/4 p1, 0x3

    .line 333
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 334
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result p1

    if-ne p1, v0, :cond_7a

    .line 335
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result p1

    if-lt p1, v6, :cond_74

    const/16 v0, 0x2a

    if-ge p1, v0, :cond_74

    mul-int/2addr p1, v2

    .line 337
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    return-void

    .line 336
    :cond_74
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_7a
    return-void

    .line 316
    :cond_7b
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method public static ims([B)Z
    .registers 1

    .line 178
    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4Dsi;->parse([B)Lorg/lunaris/dolby/info/Ac4Dsi$Info;

    move-result-object p0

    iget-boolean p0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ims:Z

    return p0
.end method

.method public static parse([B)Lorg/lunaris/dolby/info/Ac4Dsi$Info;
    .registers 14

    .line 198
    new-instance v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Info;-><init>()V

    if-eqz p0, :cond_99

    .line 199
    array-length v1, p0

    const/4 v2, 0x3

    if-ge v1, v2, :cond_d

    goto/16 :goto_99

    .line 200
    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 202
    :try_start_12
    new-instance v3, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;

    invoke-direct {v3, p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;-><init>([B)V

    .line 203
    invoke-virtual {v3, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    const/4 v4, 0x7

    .line 204
    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v4

    const/4 v5, 0x1

    .line 205
    invoke-virtual {v3, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/4 v6, 0x4

    invoke-virtual {v3, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/16 v6, 0x9

    .line 206
    invoke-virtual {v3, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    if-ne v2, v5, :cond_99

    if-lt v6, v5, :cond_99

    const/4 v2, 0x2

    if-le v6, v2, :cond_36

    goto :goto_99

    :cond_36
    const/16 v7, 0x10

    if-le v4, v5, :cond_4e

    .line 208
    invoke-virtual {v3, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v4

    if-ne v4, v5, :cond_4e

    .line 209
    invoke-virtual {v3, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 210
    invoke-virtual {v3, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v4

    if-ne v4, v5, :cond_4e

    const/16 v4, 0x80

    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    .line 212
    :cond_4e
    invoke-virtual {v3, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/16 v4, 0x20

    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    .line 213
    invoke-virtual {v3}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->align()V

    const/4 v4, 0x0

    :goto_5d
    if-ge v4, v6, :cond_94

    const/16 v8, 0x8

    .line 215
    invoke-virtual {v3, v8}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v9

    invoke-virtual {v3, v8}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v10

    const/16 v11, 0xff

    if-ne v10, v11, :cond_72

    .line 216
    invoke-virtual {v3, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v11

    add-int/2addr v10, v11

    :cond_72
    if-eq v9, v5, :cond_77

    if-eq v9, v2, :cond_77

    goto :goto_99

    .line 218
    :cond_77
    iget v11, v3, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    mul-int/2addr v10, v8

    add-int/2addr v10, v11

    .line 219
    array-length v12, p0

    mul-int/2addr v12, v8

    if-le v10, v12, :cond_80

    goto :goto_99

    .line 220
    :cond_80
    new-instance v8, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;

    invoke-direct {v8, p0, v11, v10}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;-><init>([BII)V

    invoke-static {v8, v9}, Lorg/lunaris/dolby/info/Ac4Dsi;->presentation(Lorg/lunaris/dolby/info/Ac4Dsi$Bits;I)Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    move-result-object v8

    if-nez v8, :cond_8c

    goto :goto_99

    .line 222
    :cond_8c
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    iput v10, v3, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I
    :try_end_91
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_12 .. :try_end_91} :catch_99

    add-int/lit8 v4, v4, 0x1

    goto :goto_5d

    .line 228
    :cond_94
    invoke-static {v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->conclude(Ljava/util/List;)Lorg/lunaris/dolby/info/Ac4Dsi$Info;

    move-result-object p0

    return-object p0

    :catch_99
    :cond_99
    :goto_99
    return-object v0
.end method

.method private static presentation(Lorg/lunaris/dolby/info/Ac4Dsi$Bits;I)Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;
    .registers 14

    const/4 v0, 0x0

    .line 262
    :try_start_1
    new-instance v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;

    invoke-direct {v1, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;-><init>(Lorg/lunaris/dolby/info/Ac4Dsi-IA;)V

    .line 263
    iput p1, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->version:I

    const/4 p1, 0x5

    .line 264
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    const/4 v3, 0x6

    if-eq v2, v3, :cond_f7

    const/16 v3, 0x1f

    if-le v2, p1, :cond_18

    if-eq v2, v3, :cond_18

    goto/16 :goto_f7

    :cond_18
    const/4 v4, 0x3

    .line 266
    invoke-virtual {p0, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/4 v5, 0x1

    .line 267
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    if-ne v6, v5, :cond_29

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v6

    iput v6, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->group:I

    :cond_29
    const/4 v6, 0x2

    .line 268
    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 269
    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 270
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/16 v7, 0xa

    invoke-virtual {p0, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 271
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    const/16 v9, 0xb

    if-ne v8, v5, :cond_5b

    .line 272
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    iput v8, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    .line 273
    iget v8, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    if-lt v8, v9, :cond_56

    iget v8, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    const/16 v10, 0xe

    if-gt v8, v10, :cond_56

    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    :cond_56
    const/16 v8, 0x18

    .line 274
    invoke-virtual {p0, v8}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 276
    :cond_5b
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    if-ne v8, v5, :cond_6a

    .line 277
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    if-ne v8, v5, :cond_6a

    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    .line 279
    :cond_6a
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    const/16 v10, 0x8

    const/4 v11, 0x0

    if-ne v8, v5, :cond_86

    .line 280
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    if-ne v8, v5, :cond_7b

    move v8, v5

    goto :goto_7c

    :cond_7b
    move v8, v11

    :goto_7c
    iput-boolean v8, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->enabled:Z

    .line 281
    invoke-virtual {p0, v10}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v8

    mul-int/2addr v8, v10

    invoke-virtual {p0, v8}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    :cond_86
    if-ne v2, v3, :cond_8c

    .line 284
    invoke-static {p0, v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->group(Lorg/lunaris/dolby/info/Ac4Dsi$Bits;Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;)V

    goto :goto_a6

    .line 286
    :cond_8c
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    if-gt v2, v6, :cond_93

    move v4, v6

    goto :goto_9d

    :cond_93
    const/4 v3, 0x4

    if-gt v2, v3, :cond_97

    goto :goto_9d

    .line 287
    :cond_97
    invoke-virtual {p0, v4}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    add-int/lit8 v4, v2, 0x2

    :goto_9d
    move v2, v11

    :goto_9e
    if-ge v2, v4, :cond_a6

    .line 288
    invoke-static {p0, v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->group(Lorg/lunaris/dolby/info/Ac4Dsi$Bits;Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_9e

    .line 290
    :cond_a6
    :goto_a6
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    if-ne v2, v5, :cond_ae

    move v2, v5

    goto :goto_af

    :cond_ae
    move v2, v11

    :goto_af
    iput-boolean v2, v1, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->preVirtualized:Z

    .line 291
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    if-ne v2, v5, :cond_c7

    const/4 v2, 0x7

    .line 292
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    :goto_bc
    if-ge v11, v2, :cond_c7

    .line 293
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    invoke-virtual {p0, v7}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    add-int/lit8 v11, v11, 0x1

    goto :goto_bc

    .line 295
    :cond_c7
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    if-ne v2, v5, :cond_d8

    .line 296
    invoke-virtual {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    const/16 v2, 0x20

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    .line 298
    :cond_d8
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    if-ne v2, v5, :cond_f3

    .line 299
    invoke-virtual {p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->align()V

    const/16 v2, 0x10

    .line 300
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result v2

    mul-int/2addr v2, v10

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    .line 301
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->r(I)I

    move-result p1

    mul-int/2addr p1, v9

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->skip(I)V

    .line 303
    :cond_f3
    invoke-virtual {p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->align()V
    :try_end_f6
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1 .. :try_end_f6} :catch_f7

    return-object v1

    :catch_f7
    :cond_f7
    :goto_f7
    return-object v0
.end method

.method private static scanMoov([BLjava/lang/String;Ljava/lang/String;)[B
    .registers 5

    .line 98
    new-instance v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;

    invoke-direct {v0, p1, p2}, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    array-length p1, p0

    const/4 p2, 0x0

    invoke-static {p0, p2, p1, p2, v0}, Lorg/lunaris/dolby/info/Ac4Dsi;->walk([BIIILorg/lunaris/dolby/info/Ac4Dsi$Scan;)V

    .line 100
    iget-boolean p1, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    if-nez p1, :cond_25

    iget p1, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->targets:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_25

    iget p1, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    if-gez p1, :cond_18

    goto :goto_25

    .line 101
    :cond_18
    iget p1, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->hi:I

    iget v1, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    sub-int/2addr p1, v1

    new-array v1, p1, [B

    .line 102
    iget v0, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    invoke-static {p0, v0, v1, p2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :cond_25
    :goto_25
    const/4 p0, 0x0

    return-object p0
.end method

.method private static scanStsd([BIILorg/lunaris/dolby/info/Ac4Dsi$Scan;)V
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    add-int/lit8 v3, p1, 0x8

    const/4 v4, 0x1

    if-gt v3, v1, :cond_f8

    .line 135
    aget-byte v5, v0, p1

    if-eqz v5, :cond_11

    goto/16 :goto_f8

    :cond_11
    add-int/lit8 v5, p1, 0x4

    .line 136
    invoke-static {v0, v5}, Lorg/lunaris/dolby/info/Ac4Dsi;->u32([BI)J

    move-result-wide v5

    const-wide/16 v7, 0x1

    cmp-long v9, v5, v7

    if-ltz v9, :cond_f4

    const-wide/16 v9, 0x40

    cmp-long v9, v5, v9

    if-lez v9, :cond_25

    goto/16 :goto_f4

    :cond_25
    const/4 v9, 0x0

    const/4 v10, -0x1

    const-wide/16 v11, 0x0

    move v13, v9

    move v14, v13

    move v15, v14

    :goto_2c
    cmp-long v16, v11, v5

    if-gez v16, :cond_df

    .line 141
    invoke-static {v0, v3, v1}, Lorg/lunaris/dolby/info/Ac4Dsi;->boxAt([BII)[I

    move-result-object v3

    if-eqz v3, :cond_db

    move-wide/from16 v16, v7

    .line 142
    iget v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    sub-int/2addr v7, v4

    iput v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    if-gez v7, :cond_41

    goto/16 :goto_db

    :cond_41
    const/4 v7, 0x2

    .line 143
    aget v8, v3, v7

    add-int/lit8 v14, v14, 0x1

    move/from16 p1, v7

    .line 145
    aget v7, v3, v9

    invoke-static {v0, v7}, Lorg/lunaris/dolby/info/Ac4Dsi;->type4([BI)Ljava/lang/String;

    move-result-object v7

    move/from16 v18, v9

    iget-object v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->entry:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5b

    move v9, v4

    goto/16 :goto_ca

    :cond_5b
    add-int/lit8 v13, v13, 0x1

    .line 147
    iget v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->targets:I

    add-int/2addr v7, v4

    iput v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->targets:I

    .line 148
    aget v7, v3, v4

    aget v3, v3, p1

    sub-int v9, v3, v7

    move/from16 v19, v4

    const/16 v4, 0x1c

    if-lt v9, v4, :cond_d6

    add-int/lit8 v4, v7, 0x8

    .line 149
    aget-byte v4, v0, v4

    if-nez v4, :cond_d6

    add-int/lit8 v4, v7, 0x9

    aget-byte v4, v0, v4

    if-eqz v4, :cond_7b

    goto :goto_d6

    :cond_7b
    add-int/lit8 v7, v7, 0x1c

    move/from16 v4, v18

    :goto_7f
    sub-int v9, v3, v7

    move/from16 v20, v4

    const/16 v4, 0x8

    if-lt v9, v4, :cond_c3

    .line 153
    invoke-static {v0, v7, v3}, Lorg/lunaris/dolby/info/Ac4Dsi;->boxAt([BII)[I

    move-result-object v4

    if-eqz v4, :cond_be

    .line 154
    iget v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    add-int/lit8 v7, v7, -0x1

    iput v7, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    if-gez v7, :cond_96

    goto :goto_be

    .line 155
    :cond_96
    aget v7, v4, p1

    .line 156
    aget v9, v4, v18

    invoke-static {v0, v9}, Lorg/lunaris/dolby/info/Ac4Dsi;->type4([BI)Ljava/lang/String;

    move-result-object v9

    iget-object v0, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->config:Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab

    move-object/from16 v0, p0

    move/from16 v4, v20

    goto :goto_7f

    :cond_ab
    add-int/lit8 v0, v20, 0x1

    move/from16 v9, v19

    if-le v0, v9, :cond_b4

    .line 158
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    .line 159
    :cond_b4
    aget v10, v4, v9

    .line 160
    aget v15, v4, p1

    move v4, v0

    move/from16 v19, v9

    move-object/from16 v0, p0

    goto :goto_7f

    :cond_be
    :goto_be
    move/from16 v9, v19

    .line 154
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_c3
    move/from16 v9, v19

    if-eq v7, v3, :cond_ca

    .line 162
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_ca
    :goto_ca
    add-long v11, v11, v16

    move-object/from16 v0, p0

    move v3, v8

    move v4, v9

    move-wide/from16 v7, v16

    move/from16 v9, v18

    goto/16 :goto_2c

    :cond_d6
    :goto_d6
    move/from16 v9, v19

    .line 149
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_db
    :goto_db
    move v9, v4

    .line 142
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_df
    move v9, v4

    if-eq v3, v1, :cond_e5

    .line 164
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_e5
    if-lez v13, :cond_f3

    if-ne v14, v13, :cond_f3

    if-ltz v10, :cond_f3

    .line 165
    iget v0, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    if-gez v0, :cond_f3

    .line 166
    iput v10, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    .line 167
    iput v15, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->hi:I

    :cond_f3
    return-void

    :cond_f4
    :goto_f4
    move v9, v4

    .line 137
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_f8
    :goto_f8
    move v9, v4

    .line 135
    iput-boolean v9, v2, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void
.end method

.method private static type4([BI)Ljava/lang/String;
    .registers 8

    .line 76
    new-instance v0, Ljava/lang/String;

    aget-byte v1, p0, p1

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    add-int/lit8 v3, p1, 0x2

    aget-byte v3, p0, v3

    const/4 v4, 0x3

    add-int/2addr p1, v4

    aget-byte p0, p0, p1

    const/4 p1, 0x4

    new-array p1, p1, [B

    const/4 v5, 0x0

    aput-byte v1, p1, v5

    const/4 v1, 0x1

    aput-byte v2, p1, v1

    const/4 v1, 0x2

    aput-byte v3, p1, v1

    aput-byte p0, p1, v4

    sget-object p0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, p0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static u32([BI)J
    .registers 9

    .line 376
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x18

    shl-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static walk([BIIILorg/lunaris/dolby/info/Ac4Dsi$Scan;)V
    .registers 12

    .line 112
    sget-object v0, Lorg/lunaris/dolby/info/Ac4Dsi;->PATH:[Ljava/lang/String;

    aget-object v0, v0, p3

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    sub-int v3, p2, p1

    const/16 v4, 0x8

    const/4 v5, 0x1

    if-lt v3, v4, :cond_54

    .line 115
    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/info/Ac4Dsi;->boxAt([BII)[I

    move-result-object p1

    if-eqz p1, :cond_51

    .line 116
    iget v3, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    sub-int/2addr v3, v5

    iput v3, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    if-gez v3, :cond_1b

    goto :goto_51

    :cond_1b
    const/4 v3, 0x2

    .line 117
    aget v4, p1, v3

    .line 118
    aget v6, p1, v1

    invoke-static {p0, v6}, Lorg/lunaris/dolby/info/Ac4Dsi;->type4([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2c

    :cond_2a
    move p1, v4

    goto :goto_6

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    if-le v2, v5, :cond_35

    if-lez p3, :cond_35

    .line 120
    iput-boolean v5, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    .line 121
    :cond_35
    sget-object v6, Lorg/lunaris/dolby/info/Ac4Dsi;->PATH:[Ljava/lang/String;

    array-length v6, v6

    sub-int/2addr v6, v5

    if-ne p3, v6, :cond_43

    aget v5, p1, v5

    aget p1, p1, v3

    invoke-static {p0, v5, p1, p4}, Lorg/lunaris/dolby/info/Ac4Dsi;->scanStsd([BIILorg/lunaris/dolby/info/Ac4Dsi$Scan;)V

    goto :goto_4c

    .line 122
    :cond_43
    aget v5, p1, v5

    aget p1, p1, v3

    add-int/lit8 v3, p3, 0x1

    invoke-static {p0, v5, p1, v3, p4}, Lorg/lunaris/dolby/info/Ac4Dsi;->walk([BIIILorg/lunaris/dolby/info/Ac4Dsi$Scan;)V

    .line 123
    :goto_4c
    iget-boolean p1, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    if-eqz p1, :cond_2a

    goto :goto_58

    .line 116
    :cond_51
    :goto_51
    iput-boolean v5, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    return-void

    :cond_54
    if-eq p1, p2, :cond_58

    .line 125
    iput-boolean v5, p4, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->invalid:Z

    :cond_58
    :goto_58
    return-void
.end method
