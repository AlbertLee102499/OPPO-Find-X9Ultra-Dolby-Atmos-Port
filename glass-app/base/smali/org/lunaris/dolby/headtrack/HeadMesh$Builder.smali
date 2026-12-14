.class final Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;
.super Ljava/lang/Object;
.source "HeadMesh.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadMesh;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Builder"
.end annotation


# instance fields
.field mat:[B

.field pos:[F

.field tc:I

.field tri:[I

.field vc:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 336
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3c00

    .line 337
    new-array v0, v0, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->pos:[F

    const/16 v0, 0x1400

    .line 338
    new-array v0, v0, [B

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    const v0, 0x9000

    .line 339
    new-array v0, v0, [I

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tri:[I

    return-void
.end method

.method synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadMesh-IA;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;-><init>()V

    return-void
.end method

.method private static accumEdge([F[F[III)V
    .registers 13

    mul-int/lit8 v0, p3, 0x3

    mul-int/lit8 v1, p4, 0x3

    .line 469
    aget v2, p1, v0

    aget v3, p0, v1

    add-float/2addr v2, v3

    aput v2, p1, v0

    add-int/lit8 v2, v0, 0x1

    aget v3, p1, v2

    add-int/lit8 v4, v1, 0x1

    aget v5, p0, v4

    add-float/2addr v3, v5

    aput v3, p1, v2

    add-int/lit8 v3, v0, 0x2

    aget v5, p1, v3

    add-int/lit8 v6, v1, 0x2

    aget v7, p0, v6

    add-float/2addr v5, v7

    aput v5, p1, v3

    aget v5, p2, p3

    add-int/lit8 v5, v5, 0x1

    aput v5, p2, p3

    .line 470
    aget p3, p1, v1

    aget v0, p0, v0

    add-float/2addr p3, v0

    aput p3, p1, v1

    aget p3, p1, v4

    aget v0, p0, v2

    add-float/2addr p3, v0

    aput p3, p1, v4

    aget p3, p1, v6

    aget p0, p0, v3

    add-float/2addr p3, p0

    aput p3, p1, v6

    aget p0, p2, p4

    add-int/lit8 p0, p0, 0x1

    aput p0, p2, p4

    return-void
.end method

.method private static laplacianStep([F[IIII[F[IF)V
    .registers 13

    const/4 v0, 0x0

    .line 439
    invoke-static {p5, v0}, Ljava/util/Arrays;->fill([FF)V

    const/4 v0, 0x0

    .line 440
    invoke-static {p6, v0}, Ljava/util/Arrays;->fill([II)V

    move v1, v0

    :goto_9
    if-ge v1, p3, :cond_2a

    mul-int/lit8 v2, v1, 0x3

    .line 442
    aget v3, p1, v2

    add-int/lit8 v4, v2, 0x1

    aget v4, p1, v4

    add-int/lit8 v2, v2, 0x2

    aget v2, p1, v2

    if-ge v3, p2, :cond_27

    if-ge v4, p2, :cond_27

    if-lt v2, p2, :cond_1e

    goto :goto_27

    .line 444
    :cond_1e
    invoke-static {p0, p5, p6, v3, v4}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->accumEdge([F[F[III)V

    .line 445
    invoke-static {p0, p5, p6, v4, v2}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->accumEdge([F[F[III)V

    .line 446
    invoke-static {p0, p5, p6, v2, v3}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->accumEdge([F[F[III)V

    :cond_27
    :goto_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_2a
    move p1, v0

    :goto_2b
    if-ge p1, p2, :cond_5d

    .line 449
    aget p3, p6, p1

    if-nez p3, :cond_32

    goto :goto_5a

    :cond_32
    mul-int/lit8 v1, p1, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float p3, p3

    div-float/2addr v2, p3

    .line 452
    aget p3, p0, v1

    aget v3, p5, v1

    mul-float/2addr v3, v2

    sub-float/2addr v3, p3

    mul-float/2addr v3, p7

    add-float/2addr p3, v3

    aput p3, p0, v1

    add-int/lit8 p3, v1, 0x1

    .line 453
    aget v3, p0, p3

    aget v4, p5, p3

    mul-float/2addr v4, v2

    sub-float/2addr v4, v3

    mul-float/2addr v4, p7

    add-float/2addr v3, v4

    aput v3, p0, p3

    add-int/lit8 v1, v1, 0x2

    .line 454
    aget p3, p0, v1

    aget v3, p5, v1

    mul-float/2addr v3, v2

    sub-float/2addr v3, p3

    mul-float/2addr v3, p7

    add-float/2addr p3, v3

    aput p3, p0, v1

    :goto_5a
    add-int/lit8 p1, p1, 0x1

    goto :goto_2b

    .line 457
    :cond_5d
    div-int/lit8 p4, p4, 0x2d

    :goto_5f
    if-ge v0, p4, :cond_94

    mul-int/lit8 p1, v0, 0x2d

    mul-int/lit16 p2, v0, 0x87

    add-int/lit8 p1, p1, 0x2c

    mul-int/lit8 p1, p1, 0x3

    .line 461
    aget p3, p0, p2

    aget p5, p0, p1

    add-float/2addr p3, p5

    const/high16 p5, 0x3f000000    # 0.5f

    mul-float/2addr p3, p5

    aput p3, p0, p1

    aput p3, p0, p2

    add-int/lit8 p3, p2, 0x1

    add-int/lit8 p6, p1, 0x1

    .line 462
    aget p7, p0, p3

    aget v1, p0, p6

    add-float/2addr p7, v1

    mul-float/2addr p7, p5

    aput p7, p0, p6

    aput p7, p0, p3

    add-int/lit8 p2, p2, 0x2

    add-int/lit8 p1, p1, 0x2

    .line 463
    aget p3, p0, p2

    aget p6, p0, p1

    add-float/2addr p3, p6

    mul-float/2addr p3, p5

    aput p3, p0, p1

    aput p3, p0, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_5f

    :cond_94
    return-void
.end method

.method private static taubinSmooth([F[IIIIFFI)V
    .registers 18

    mul-int/lit8 v0, p2, 0x3

    .line 429
    new-array v6, v0, [F

    .line 430
    new-array v7, p2, [I

    const/4 v0, 0x0

    move/from16 v9, p7

    :goto_9
    if-ge v0, v9, :cond_1c

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v8, p5

    .line 432
    invoke-static/range {v1 .. v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->laplacianStep([F[IIII[F[IF)V

    move/from16 v8, p6

    .line 433
    invoke-static/range {v1 .. v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->laplacianStep([F[IIII[F[IF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_1c
    return-void
.end method

.method private static weldSeamNormals([F[FI)V
    .registers 15

    .line 410
    div-int/lit8 p2, p2, 0x2d

    const/4 v0, 0x0

    :goto_3
    if-ge v0, p2, :cond_53

    mul-int/lit8 v1, v0, 0x2d

    mul-int/lit16 v2, v0, 0x87

    add-int/lit8 v1, v1, 0x2c

    mul-int/lit8 v1, v1, 0x3

    .line 414
    aget v3, p1, v2

    aget v4, p1, v1

    add-float/2addr v3, v4

    add-int/lit8 v4, v2, 0x1

    aget v5, p1, v4

    add-int/lit8 v6, v1, 0x1

    aget v7, p1, v6

    add-float/2addr v5, v7

    add-int/lit8 v7, v2, 0x2

    aget v8, p1, v7

    add-int/lit8 v9, v1, 0x2

    aget v10, p1, v9

    add-float/2addr v8, v10

    .line 415
    aput v3, p1, v1

    aput v3, p1, v2

    .line 416
    aput v5, p1, v6

    aput v5, p1, v4

    .line 417
    aput v8, p1, v9

    aput v8, p1, v7

    .line 418
    aget v3, p0, v2

    aget v5, p0, v1

    add-float/2addr v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v3, v5

    .line 419
    aget v8, p0, v4

    aget v10, p0, v6

    add-float/2addr v8, v10

    mul-float/2addr v8, v5

    .line 420
    aget v10, p0, v7

    aget v11, p0, v9

    add-float/2addr v10, v11

    mul-float/2addr v10, v5

    .line 421
    aput v3, p0, v1

    aput v3, p0, v2

    .line 422
    aput v8, p0, v6

    aput v8, p0, v4

    .line 423
    aput v10, p0, v9

    aput v10, p0, v7

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_53
    return-void
.end method


# virtual methods
.method addTri(III)V
    .registers 8

    .line 359
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    mul-int/lit8 v1, v0, 0x3

    add-int/lit8 v1, v1, 0x3

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tri:[I

    array-length v3, v2

    if-le v1, v3, :cond_18

    .line 360
    array-length v1, v2

    mul-int/lit8 v1, v1, 0x2

    new-array v1, v1, [I

    mul-int/lit8 v0, v0, 0x3

    const/4 v3, 0x0

    .line 361
    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 362
    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tri:[I

    .line 364
    :cond_18
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    mul-int/lit8 v1, v0, 0x3

    .line 365
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tri:[I

    aput p1, v2, v1

    add-int/lit8 p1, v1, 0x1

    aput p2, v2, p1

    add-int/lit8 v1, v1, 0x2

    aput p3, v2, v1

    add-int/lit8 v0, v0, 0x1

    .line 366
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    return-void
.end method

.method addVertex(FFFI)V
    .registers 10

    .line 343
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    array-length v2, v1

    if-lt v0, v2, :cond_23

    .line 344
    array-length v1, v1

    mul-int/lit8 v2, v1, 0x2

    mul-int/lit8 v1, v1, 0x6

    .line 345
    new-array v1, v1, [F

    .line 346
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->pos:[F

    mul-int/lit8 v0, v0, 0x3

    const/4 v4, 0x0

    invoke-static {v3, v4, v1, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 347
    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->pos:[F

    .line 348
    new-array v0, v2, [B

    .line 349
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    invoke-static {v1, v4, v0, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 350
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    .line 352
    :cond_23
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    mul-int/lit8 v1, v0, 0x3

    .line 353
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->pos:[F

    aput p1, v2, v1

    add-int/lit8 p1, v1, 0x1

    aput p2, v2, p1

    add-int/lit8 v1, v1, 0x2

    aput p3, v2, v1

    .line 354
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    int-to-byte p2, p4

    aput-byte p2, p1, v0

    add-int/lit8 v0, v0, 0x1

    .line 355
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    return-void
.end method

.method finish(II)Lorg/lunaris/dolby/headtrack/HeadMesh;
    .registers 27

    move-object/from16 v0, p0

    .line 370
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    mul-int/lit8 v2, v1, 0x3

    new-array v3, v2, [F

    .line 371
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->pos:[F

    mul-int/lit8 v1, v1, 0x3

    const/4 v11, 0x0

    invoke-static {v2, v11, v3, v11, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 372
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    new-array v2, v1, [B

    .line 373
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->mat:[B

    invoke-static {v4, v11, v2, v11, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 374
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    mul-int/lit8 v4, v1, 0x3

    new-array v4, v4, [I

    .line 375
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tri:[I

    mul-int/lit8 v1, v1, 0x3

    invoke-static {v5, v11, v4, v11, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 378
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    const v9, -0x41570a3d    # -0.33f

    const/4 v10, 0x2

    const v8, 0x3ea3d70a    # 0.32f

    move/from16 v7, p1

    move/from16 v5, p2

    invoke-static/range {v3 .. v10}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->taubinSmooth([F[IIIIFFI)V

    .line 380
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    mul-int/lit8 v1, v1, 0x3

    new-array v5, v1, [F

    move v1, v11

    .line 381
    :goto_3d
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    if-ge v1, v6, :cond_c3

    mul-int/lit8 v6, v1, 0x3

    .line 382
    aget v7, v4, v6

    mul-int/lit8 v7, v7, 0x3

    add-int/lit8 v8, v6, 0x1

    .line 383
    aget v8, v4, v8

    mul-int/lit8 v8, v8, 0x3

    add-int/lit8 v6, v6, 0x2

    .line 384
    aget v6, v4, v6

    mul-int/lit8 v6, v6, 0x3

    .line 385
    aget v9, v3, v8

    aget v10, v3, v7

    sub-float/2addr v9, v10

    add-int/lit8 v12, v8, 0x1

    aget v13, v3, v12

    add-int/lit8 v14, v7, 0x1

    aget v15, v3, v14

    sub-float/2addr v13, v15

    add-int/lit8 v16, v8, 0x2

    aget v17, v3, v16

    add-int/lit8 v18, v7, 0x2

    aget v19, v3, v18

    sub-float v17, v17, v19

    .line 386
    aget v20, v3, v6

    sub-float v20, v20, v10

    add-int/lit8 v10, v6, 0x1

    aget v21, v3, v10

    sub-float v21, v21, v15

    add-int/lit8 v15, v6, 0x2

    aget v22, v3, v15

    sub-float v22, v22, v19

    mul-float v19, v13, v22

    mul-float v23, v17, v21

    sub-float v19, v19, v23

    mul-float v17, v17, v20

    mul-float v22, v22, v9

    sub-float v17, v17, v22

    mul-float v9, v9, v21

    mul-float v13, v13, v20

    sub-float/2addr v9, v13

    .line 390
    aget v13, v5, v7

    add-float v13, v13, v19

    aput v13, v5, v7

    aget v7, v5, v14

    add-float v7, v7, v17

    aput v7, v5, v14

    aget v7, v5, v18

    add-float/2addr v7, v9

    aput v7, v5, v18

    .line 391
    aget v7, v5, v8

    add-float v7, v7, v19

    aput v7, v5, v8

    aget v7, v5, v12

    add-float v7, v7, v17

    aput v7, v5, v12

    aget v7, v5, v16

    add-float/2addr v7, v9

    aput v7, v5, v16

    .line 392
    aget v7, v5, v6

    add-float v7, v7, v19

    aput v7, v5, v6

    aget v6, v5, v10

    add-float v6, v6, v17

    aput v6, v5, v10

    aget v6, v5, v15

    add-float/2addr v6, v9

    aput v6, v5, v15

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3d

    :cond_c3
    move/from16 v7, p1

    .line 394
    invoke-static {v3, v5, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->weldSeamNormals([F[FI)V

    .line 395
    :goto_c8
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    if-ge v11, v1, :cond_102

    mul-int/lit8 v1, v11, 0x3

    .line 397
    aget v6, v5, v1

    mul-float/2addr v6, v6

    add-int/lit8 v7, v1, 0x1

    aget v8, v5, v7

    mul-float/2addr v8, v8

    add-float/2addr v6, v8

    add-int/lit8 v8, v1, 0x2

    aget v9, v5, v8

    mul-float/2addr v9, v9

    add-float/2addr v6, v9

    float-to-double v9, v6

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    double-to-float v6, v9

    const v9, 0x358637bd    # 1.0E-6f

    cmpl-float v9, v6, v9

    const/high16 v10, 0x3f800000    # 1.0f

    if-lez v9, :cond_fd

    div-float/2addr v10, v6

    .line 400
    aget v6, v5, v1

    mul-float/2addr v6, v10

    aput v6, v5, v1

    aget v1, v5, v7

    mul-float/2addr v1, v10

    aput v1, v5, v7

    aget v1, v5, v8

    mul-float/2addr v1, v10

    aput v1, v5, v8

    goto :goto_ff

    .line 402
    :cond_fd
    aput v10, v5, v7

    :goto_ff
    add-int/lit8 v11, v11, 0x1

    goto :goto_c8

    :cond_102
    move-object v7, v4

    move-object v4, v3

    .line 405
    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    iget v9, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->tc:I

    const/4 v10, 0x0

    move-object v6, v2

    invoke-direct/range {v3 .. v10}, Lorg/lunaris/dolby/headtrack/HeadMesh;-><init>([F[F[B[IIILorg/lunaris/dolby/headtrack/HeadMesh-IA;)V

    return-object v3
.end method
