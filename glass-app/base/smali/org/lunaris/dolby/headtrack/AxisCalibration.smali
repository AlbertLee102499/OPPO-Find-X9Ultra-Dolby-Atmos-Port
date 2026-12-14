.class public final Lorg/lunaris/dolby/headtrack/AxisCalibration;
.super Ljava/lang/Object;
.source "AxisCalibration.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;,
        Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;,
        Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;
    }
.end annotation


# static fields
.field public static final ERR_HANDEDNESS:I = 0x8

.field public static final ERR_NOT_ORTHOGONAL:I = 0x7

.field public static final ERR_OK:I = 0x0

.field public static final ERR_PITCH_NOISY:I = 0x5

.field public static final ERR_PITCH_TOO_SMALL:I = 0x2

.field public static final ERR_ROLL_NOISY:I = 0x6

.field public static final ERR_ROLL_TOO_SMALL:I = 0x3

.field public static final ERR_YAW_NOISY:I = 0x4

.field public static final ERR_YAW_TOO_SMALL:I = 0x1

.field private static final MIN_LINEARITY:F = 0.8f

.field public static final MIN_PITCH_DEG:F = 12.0f

.field public static final MIN_ROLL_DEG:F = 10.0f

.field private static final MIN_TRIPLE_PROD:F = 0.35f

.field public static final MIN_YAW_DEG:F = 14.0f

.field private static final ORTHO_MAX_DEG:F = 120.0f

.field private static final ORTHO_MIN_DEG:F = 60.0f

.field private static final SAMPLE_MIN_RAD:F

.field public static final TARGET_PITCH_DEG:F = 20.0f

.field public static final TARGET_ROLL_DEG:F = 16.0f

.field public static final TARGET_YAW_DEG:F = 26.0f


# direct methods
.method static bridge synthetic -$$Nest$sfgetSAMPLE_MIN_RAD()F
    .registers 1

    sget v0, Lorg/lunaris/dolby/headtrack/AxisCalibration;->SAMPLE_MIN_RAD:F

    return v0
.end method

.method static constructor <clinit>()V
    .registers 2

    const-wide/high16 v0, 0x4012000000000000L    # 4.5

    .line 40
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lorg/lunaris/dolby/headtrack/AxisCalibration;->SAMPLE_MIN_RAD:F

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static angleBetweenUnitDeg([F[F)F
    .registers 5

    const/4 v0, 0x0

    .line 334
    aget v1, p0, v0

    aget v0, p1, v0

    mul-float/2addr v1, v0

    const/4 v0, 0x1

    aget v2, p0, v0

    aget v0, p1, v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    const/4 v0, 0x2

    aget p0, p0, v0

    aget p1, p1, v0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    const/high16 p0, -0x40800000    # -1.0f

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    float-to-double p0, p0

    .line 335
    invoke-static {p0, p1}, Ljava/lang/Math;->acos(D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static decode(Ljava/lang/String;)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
    .registers 21

    const/4 v0, 0x0

    if-eqz p0, :cond_ce

    .line 663
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto/16 :goto_ce

    .line 664
    :cond_b
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 665
    array-length v2, v1

    const/4 v3, 0x4

    if-ge v2, v3, :cond_1a

    return-object v0

    :cond_1a
    const/4 v2, 0x0

    .line 667
    :try_start_1b
    aget-object v4, v1, v2

    .line 668
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v5, 0x1

    aget-object v6, v1, v5

    .line 669
    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v7, 0x2

    aget-object v8, v1, v7

    .line 670
    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    const/4 v9, 0x3

    aget-object v10, v1, v9

    .line 671
    invoke-static {v10}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v10

    new-array v13, v3, [F

    aput v4, v13, v2

    aput v6, v13, v5

    aput v8, v13, v7

    aput v10, v13, v9

    move v4, v2

    :goto_41
    if-ge v4, v3, :cond_56

    .line 673
    aget v6, v13, v4

    .line 674
    invoke-static {v6}, Ljava/lang/Float;->isNaN(F)Z

    move-result v8

    if-nez v8, :cond_55

    invoke-static {v6}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-eqz v6, :cond_52

    goto :goto_55

    :cond_52
    add-int/lit8 v4, v4, 0x1

    goto :goto_41

    :cond_55
    :goto_55
    return-object v0

    .line 676
    :cond_56
    aget v2, v13, v2

    mul-float/2addr v2, v2

    aget v4, v13, v5

    mul-float/2addr v4, v4

    add-float/2addr v2, v4

    aget v4, v13, v7

    mul-float/2addr v4, v4

    add-float/2addr v2, v4

    aget v4, v13, v9

    mul-float/2addr v4, v4

    add-float/2addr v2, v4

    const/high16 v4, 0x3f000000    # 0.5f

    cmpg-float v4, v2, v4

    if-ltz v4, :cond_ce

    const/high16 v4, 0x3fc00000    # 1.5f

    cmpl-float v2, v2, v4

    if-lez v2, :cond_72

    goto :goto_ce

    .line 678
    :cond_72
    invoke-static {v13}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    .line 679
    array-length v2, v1

    const/high16 v4, 0x42b40000    # 90.0f

    const/4 v5, 0x5

    if-lt v2, v5, :cond_82

    aget-object v2, v1, v3

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    goto :goto_83

    :cond_82
    move v2, v4

    .line 680
    :goto_83
    invoke-static {v2}, Ljava/lang/Float;->isNaN(F)Z

    move-result v6

    if-nez v6, :cond_92

    invoke-static {v2}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v6

    if-eqz v6, :cond_90

    goto :goto_92

    :cond_90
    move v15, v2

    goto :goto_93

    :cond_92
    :goto_92
    move v15, v4

    .line 681
    :goto_93
    array-length v2, v1

    const/4 v4, 0x6

    const/4 v6, 0x0

    if-lt v2, v4, :cond_9f

    aget-object v1, v1, v5

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    goto :goto_a0

    :cond_9f
    move v1, v6

    .line 682
    :goto_a0
    invoke-static {v1}, Ljava/lang/Float;->isNaN(F)Z

    move-result v2

    if-nez v2, :cond_b0

    invoke-static {v1}, Ljava/lang/Float;->isInfinite(F)Z

    move-result v2

    if-eqz v2, :cond_ad

    goto :goto_b0

    :cond_ad
    move/from16 v16, v1

    goto :goto_b2

    :cond_b0
    :goto_b0
    move/from16 v16, v6

    .line 683
    :goto_b2
    new-array v1, v3, [F

    fill-array-data v1, :array_d0

    .line 684
    invoke-static {v1, v13}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    double-to-float v14, v1

    .line 685
    new-instance v11, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v12, 0x0

    const/16 v17, 0x0

    invoke-direct/range {v11 .. v19}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;-><init>(I[FFFFFFF)V
    :try_end_cd
    .catch Ljava/lang/NumberFormatException; {:try_start_1b .. :try_end_cd} :catch_ce

    return-object v11

    :catch_ce
    :cond_ce
    :goto_ce
    return-object v0

    nop

    :array_d0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public static encode(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)Ljava/lang/String;
    .registers 9

    if-eqz p0, :cond_50

    .line 656
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    if-eqz v0, :cond_50

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    array-length v0, v0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_13

    goto :goto_50

    .line 657
    :cond_13
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    const/4 v2, 0x0

    aget v1, v1, v2

    .line 658
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    const/4 v4, 0x2

    aget v1, v1, v4

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    const/4 v5, 0x3

    aget v1, v1, v5

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->orthoDeg:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->residualDeg:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [Ljava/lang/Object;

    move-result-object p0

    .line 657
    const-string v1, "%.6f,%.6f,%.6f,%.6f,%.2f,%.2f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 656
    :cond_50
    :goto_50
    const-string p0, ""

    return-object p0
.end method

.method static jacobi3x3(DDDDDD[D[D)V
    .registers 38

    const/4 v0, 0x3

    .line 606
    new-array v1, v0, [D

    const/4 v2, 0x0

    aput-wide p0, v1, v2

    const/4 v3, 0x1

    aput-wide p2, v1, v3

    const/4 v4, 0x2

    aput-wide p4, v1, v4

    new-array v5, v0, [D

    aput-wide p2, v5, v2

    aput-wide p6, v5, v3

    aput-wide p8, v5, v4

    new-array v6, v0, [D

    aput-wide p4, v6, v2

    aput-wide p8, v6, v3

    aput-wide p10, v6, v4

    filled-new-array {v1, v5, v6}, [[D

    move-result-object v1

    .line 611
    new-array v5, v0, [D

    fill-array-data v5, :array_144

    new-array v6, v0, [D

    fill-array-data v6, :array_154

    new-array v7, v0, [D

    fill-array-data v7, :array_164

    filled-new-array {v5, v6, v7}, [[D

    move-result-object v5

    move v6, v2

    :goto_34
    const/16 v7, 0x18

    if-ge v6, v7, :cond_115

    .line 618
    aget-object v7, v1, v2

    aget-wide v7, v7, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    .line 619
    aget-object v9, v1, v2

    aget-wide v9, v9, v4

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    cmpl-double v9, v9, v7

    if-lez v9, :cond_56

    aget-object v7, v1, v2

    aget-wide v7, v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    move v9, v4

    goto :goto_57

    :cond_56
    move v9, v3

    .line 620
    :goto_57
    aget-object v10, v1, v3

    aget-wide v10, v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    cmpl-double v10, v10, v7

    if-lez v10, :cond_6e

    aget-object v7, v1, v3

    aget-wide v7, v7, v4

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    move v10, v3

    move v9, v4

    goto :goto_6f

    :cond_6e
    move v10, v2

    :goto_6f
    const-wide v11, 0x3d719799812dea11L    # 1.0E-12

    cmpg-double v7, v7, v11

    if-gez v7, :cond_7a

    goto/16 :goto_115

    .line 623
    :cond_7a
    aget-object v7, v1, v10

    aget-wide v11, v7, v10

    aget-object v8, v1, v9

    aget-wide v13, v8, v9

    aget-wide v7, v7, v9

    sub-double v15, v13, v11

    const-wide/high16 v17, 0x4000000000000000L    # 2.0

    mul-double v17, v17, v7

    move/from16 v19, v2

    move/from16 p0, v3

    div-double v2, v15, v17

    const-wide/16 v15, 0x0

    cmpl-double v17, v2, v15

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    if-ltz v17, :cond_a9

    mul-double v17, v2, v2

    add-double v17, v17, v20

    .line 626
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v17

    add-double v2, v2, v17

    div-double v2, v20, v2

    move/from16 p1, v4

    move-object/from16 p2, v5

    goto :goto_b9

    :cond_a9
    move/from16 p1, v4

    move-object/from16 p2, v5

    neg-double v4, v2

    mul-double/2addr v2, v2

    add-double v2, v2, v20

    .line 627
    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    add-double/2addr v4, v2

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    div-double/2addr v2, v4

    :goto_b9
    mul-double v4, v2, v2

    add-double v4, v4, v20

    .line 628
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    div-double v20, v20, v4

    mul-double v4, v2, v20

    .line 631
    aget-object v17, v1, v10

    mul-double/2addr v2, v7

    sub-double/2addr v11, v2

    aput-wide v11, v17, v10

    .line 632
    aget-object v7, v1, v9

    add-double/2addr v13, v2

    aput-wide v13, v7, v9

    .line 633
    aput-wide v15, v7, v10

    aput-wide v15, v17, v9

    rsub-int/lit8 v2, v10, 0x3

    sub-int/2addr v2, v9

    .line 636
    aget-object v3, v1, v2

    aget-wide v11, v3, v10

    aget-wide v13, v3, v9

    mul-double v15, v20, v11

    mul-double v22, v4, v13

    sub-double v15, v15, v22

    .line 637
    aput-wide v15, v17, v2

    aput-wide v15, v3, v10

    mul-double/2addr v11, v4

    mul-double v13, v13, v20

    add-double/2addr v11, v13

    .line 638
    aput-wide v11, v7, v2

    aput-wide v11, v3, v9

    move/from16 v2, v19

    :goto_f1
    if-ge v2, v0, :cond_109

    .line 641
    aget-object v3, p2, v2

    aget-wide v7, v3, v10

    aget-wide v11, v3, v9

    mul-double v13, v20, v7

    mul-double v15, v4, v11

    sub-double/2addr v13, v15

    .line 642
    aput-wide v13, v3, v10

    mul-double/2addr v7, v4

    mul-double v11, v11, v20

    add-double/2addr v7, v11

    .line 643
    aput-wide v7, v3, v9

    add-int/lit8 v2, v2, 0x1

    goto :goto_f1

    :cond_109
    add-int/lit8 v6, v6, 0x1

    move/from16 v3, p0

    move/from16 v4, p1

    move-object/from16 v5, p2

    move/from16 v2, v19

    goto/16 :goto_34

    :cond_115
    :goto_115
    move/from16 v19, v2

    move/from16 p0, v3

    move/from16 p1, v4

    move-object/from16 p2, v5

    move/from16 v2, v19

    :goto_11f
    if-ge v2, v0, :cond_142

    .line 647
    aget-object v3, v1, v2

    aget-wide v3, v3, v2

    aput-wide v3, p12, v2

    mul-int/lit8 v3, v2, 0x3

    .line 648
    aget-object v4, p2, v19

    aget-wide v4, v4, v2

    aput-wide v4, p13, v3

    add-int/lit8 v4, v3, 0x1

    .line 649
    aget-object v5, p2, p0

    aget-wide v5, v5, v2

    aput-wide v5, p13, v4

    add-int/lit8 v3, v3, 0x2

    .line 650
    aget-object v4, p2, p1

    aget-wide v4, v4, v2

    aput-wide v4, p13, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_11f

    :cond_142
    return-void

    nop

    :array_144
    .array-data 8
        0x3ff0000000000000L    # 1.0
        0x0
        0x0
    .end array-data

    :array_154
    .array-data 8
        0x0
        0x3ff0000000000000L    # 1.0
        0x0
    .end array-data

    :array_164
    .array-data 8
        0x0
        0x0
        0x3ff0000000000000L    # 1.0
    .end array-data
.end method

.method public static solve(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
    .registers 55

    .line 216
    invoke-virtual/range {p0 .. p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getSpanDeg()F

    move-result v6

    .line 217
    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getSpanDeg()F

    move-result v7

    .line 218
    invoke-virtual/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getSpanDeg()F

    move-result v8

    .line 220
    invoke-virtual/range {p0 .. p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    const/high16 v1, 0x41600000    # 14.0f

    cmpg-float v0, v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ltz v0, :cond_3cf

    invoke-virtual/range {p0 .. p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_3cf

    .line 221
    invoke-virtual/range {p0 .. p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_3cf

    invoke-virtual/range {p0 .. p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result v0

    if-ge v0, v1, :cond_31

    move v0, v3

    move v4, v6

    goto/16 :goto_3d1

    .line 224
    :cond_31
    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    const/high16 v4, 0x41400000    # 12.0f

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_3c9

    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_3c9

    .line 225
    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result v0

    if-lt v0, v1, :cond_3c9

    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result v0

    if-ge v0, v1, :cond_51

    goto/16 :goto_3c9

    .line 228
    :cond_51
    invoke-virtual/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    const/high16 v4, 0x41200000    # 10.0f

    cmpg-float v0, v0, v4

    const/4 v5, 0x3

    if-ltz v0, :cond_3c2

    invoke-virtual/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpg-float v0, v0, v4

    if-ltz v0, :cond_3c2

    .line 229
    invoke-virtual/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result v0

    if-lt v0, v1, :cond_3c2

    invoke-virtual/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result v0

    if-ge v0, v1, :cond_74

    move v1, v5

    move v4, v6

    goto/16 :goto_3c4

    .line 233
    :cond_74
    new-array v0, v5, [F

    .line 234
    new-array v4, v5, [F

    .line 235
    new-array v9, v5, [F

    move-object/from16 v10, p0

    .line 236
    invoke-virtual {v10, v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->fitAxis([F)F

    move-result v10

    move-object/from16 v11, p1

    .line 237
    invoke-virtual {v11, v4}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->fitAxis([F)F

    move-result v11

    move-object/from16 v12, p2

    .line 238
    invoke-virtual {v12, v9}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->fitAxis([F)F

    move-result v12

    const v13, 0x3f4ccccd    # 0.8f

    cmpg-float v14, v10, v13

    const/4 v15, 0x4

    if-gez v14, :cond_99

    .line 240
    invoke-static {v15, v2, v6, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_99
    cmpg-float v14, v11, v13

    move/from16 p0, v13

    const/4 v13, 0x5

    if-gez v14, :cond_a5

    .line 241
    invoke-static {v13, v2, v6, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_a5
    cmpg-float v14, v12, p0

    move/from16 p0, v13

    const/4 v13, 0x6

    if-gez v14, :cond_b1

    .line 242
    invoke-static {v13, v2, v6, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_b1
    const/4 v2, 0x0

    .line 245
    aget v14, v4, v2

    neg-float v14, v14

    move/from16 p1, v2

    aget v2, v4, v3

    neg-float v2, v2

    aget v4, v4, v1

    neg-float v4, v4

    move/from16 v16, v3

    new-array v3, v5, [F

    aput v14, v3, p1

    aput v2, v3, v16

    aput v4, v3, v1

    .line 248
    invoke-static {v3, v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->angleBetweenUnitDeg([F[F)F

    move-result v2

    .line 249
    invoke-static {v0, v9}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->angleBetweenUnitDeg([F[F)F

    move-result v4

    .line 250
    invoke-static {v9, v3}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->angleBetweenUnitDeg([F[F)F

    move-result v14

    const/high16 v17, 0x42b40000    # 90.0f

    sub-float v18, v4, v17

    .line 252
    invoke-static/range {v18 .. v18}, Ljava/lang/Math;->abs(F)F

    move-result v18

    sub-float v19, v2, v17

    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(F)F

    move-result v19

    cmpl-float v18, v18, v19

    if-lez v18, :cond_e8

    move/from16 v18, v4

    goto :goto_ea

    :cond_e8
    move/from16 v18, v2

    :goto_ea
    sub-float v19, v14, v17

    .line 253
    invoke-static/range {v19 .. v19}, Ljava/lang/Math;->abs(F)F

    move-result v19

    sub-float v17, v18, v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v17

    cmpl-float v17, v19, v17

    move/from16 p2, v15

    if-lez v17, :cond_fe

    move v15, v14

    goto :goto_100

    :cond_fe
    move/from16 v15, v18

    :goto_100
    const/high16 v17, 0x42700000    # 60.0f

    cmpg-float v18, v2, v17

    move/from16 v19, v1

    if-ltz v18, :cond_3ba

    const/high16 v18, 0x42f00000    # 120.0f

    cmpl-float v2, v2, v18

    if-gtz v2, :cond_3ba

    cmpg-float v2, v4, v17

    if-ltz v2, :cond_3ba

    cmpl-float v2, v4, v18

    if-gtz v2, :cond_3ba

    cmpg-float v2, v14, v17

    if-ltz v2, :cond_3ba

    cmpl-float v2, v14, v18

    if-lez v2, :cond_120

    goto/16 :goto_3ba

    .line 261
    :cond_120
    aget v2, v3, v16

    aget v4, v0, v19

    mul-float v14, v2, v4

    const/16 v17, 0x7

    aget v1, v3, v19

    aget v13, v0, v16

    mul-float v20, v1, v13

    sub-float v14, v14, v20

    move/from16 v20, v6

    float-to-double v5, v14

    .line 262
    aget v14, v0, p1

    mul-float v22, v1, v14

    move-object/from16 v23, v0

    aget v0, v3, p1

    mul-float v24, v0, v4

    move-object/from16 v25, v3

    sub-float v3, v22, v24

    move-wide/from16 v26, v5

    float-to-double v5, v3

    mul-float v3, v0, v13

    mul-float v22, v2, v14

    sub-float v3, v3, v22

    move-wide/from16 v28, v5

    float-to-double v5, v3

    .line 264
    aget v3, v9, p1

    move-wide/from16 v30, v5

    float-to-double v5, v3

    mul-double v5, v5, v26

    move-wide/from16 v26, v5

    aget v5, v9, v16

    move/from16 v22, v3

    move v6, v4

    float-to-double v3, v5

    mul-double v3, v3, v28

    add-double v3, v26, v3

    move-wide/from16 v26, v3

    aget v3, v9, v19

    move/from16 v24, v5

    float-to-double v4, v3

    mul-double v4, v4, v30

    add-double v4, v26, v4

    const-wide v26, 0x3fd6666660000000L    # 0.3499999940395355

    cmpg-double v4, v4, v26

    const/16 v5, 0x8

    if-gez v4, :cond_17d

    move/from16 v4, v20

    .line 266
    invoke-static {v5, v15, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_17d
    move/from16 v26, v5

    move/from16 v4, v20

    move/from16 v20, v6

    float-to-double v5, v11

    float-to-double v10, v10

    move/from16 v27, v4

    move-wide/from16 v28, v5

    float-to-double v4, v12

    move-wide/from16 v30, v4

    float-to-double v4, v0

    mul-double v5, v28, v4

    move-wide/from16 v32, v5

    float-to-double v4, v2

    mul-double v5, v28, v4

    float-to-double v0, v1

    mul-double v0, v0, v28

    const/4 v2, 0x3

    .line 273
    new-array v4, v2, [D

    aput-wide v32, v4, p1

    aput-wide v5, v4, v16

    aput-wide v0, v4, v19

    float-to-double v0, v14

    mul-double/2addr v0, v10

    float-to-double v5, v13

    mul-double/2addr v5, v10

    move/from16 v12, v20

    float-to-double v12, v12

    mul-double/2addr v10, v12

    new-array v12, v2, [D

    aput-wide v0, v12, p1

    aput-wide v5, v12, v16

    aput-wide v10, v12, v19

    move/from16 v0, v22

    float-to-double v0, v0

    mul-double v0, v0, v30

    move/from16 v5, v24

    float-to-double v5, v5

    mul-double v5, v5, v30

    float-to-double v10, v3

    mul-double v10, v10, v30

    new-array v3, v2, [D

    aput-wide v0, v3, p1

    aput-wide v5, v3, v16

    aput-wide v10, v3, v19

    filled-new-array {v4, v12, v3}, [[D

    move-result-object v0

    .line 279
    aget-object v1, v0, p1

    aget-wide v2, v1, p1

    mul-double v4, v2, v2

    aget-object v6, v0, v16

    aget-wide v10, v6, p1

    mul-double v12, v10, v10

    add-double/2addr v4, v12

    aget-object v12, v0, v19

    aget-wide v13, v12, p1

    mul-double v28, v13, v13

    add-double v4, v4, v28

    .line 280
    aget-wide v28, v1, v16

    mul-double v30, v2, v28

    aget-wide v32, v6, v16

    mul-double v34, v10, v32

    add-double v30, v30, v34

    aget-wide v34, v12, v16

    mul-double v36, v13, v34

    add-double v30, v30, v36

    .line 281
    aget-wide v36, v1, v19

    mul-double v2, v2, v36

    aget-wide v38, v6, v19

    mul-double v10, v10, v38

    add-double/2addr v2, v10

    aget-wide v10, v12, v19

    mul-double/2addr v13, v10

    add-double/2addr v2, v13

    mul-double v12, v28, v28

    mul-double v40, v32, v32

    add-double v12, v12, v40

    mul-double v40, v34, v34

    add-double v12, v12, v40

    mul-double v28, v28, v36

    mul-double v32, v32, v38

    add-double v28, v28, v32

    mul-double v34, v34, v10

    add-double v28, v28, v34

    mul-double v36, v36, v36

    mul-double v38, v38, v38

    add-double v36, v36, v38

    mul-double/2addr v10, v10

    add-double v36, v36, v10

    const/4 v1, 0x6

    .line 284
    new-array v6, v1, [D

    aput-wide v4, v6, p1

    aput-wide v30, v6, v16

    aput-wide v2, v6, v19

    const/4 v2, 0x3

    aput-wide v12, v6, v2

    aput-wide v28, v6, p2

    aput-wide v36, v6, p0

    .line 286
    new-array v1, v2, [D

    const/16 v3, 0x9

    .line 287
    new-array v4, v3, [D

    .line 288
    aget-wide v38, v6, p1

    aget-wide v40, v6, v16

    aget-wide v42, v6, v19

    aget-wide v44, v6, v2

    aget-wide v46, v6, p2

    aget-wide v48, v6, p0

    move-object/from16 v50, v1

    move-object/from16 v51, v4

    invoke-static/range {v38 .. v51}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->jacobi3x3(DDDDDD[D[D)V

    .line 289
    aget-wide v1, v50, p1

    const-wide v4, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v1, v1, v4

    if-lez v1, :cond_3b0

    aget-wide v1, v50, v16

    cmpg-double v1, v1, v4

    if-lez v1, :cond_3b0

    aget-wide v1, v50, v19

    cmpg-double v1, v1, v4

    if-gtz v1, :cond_25f

    move v14, v15

    move/from16 v0, v17

    move/from16 v4, v27

    goto/16 :goto_3b5

    :cond_25f
    move/from16 v1, v19

    .line 294
    new-array v2, v1, [I

    const/4 v1, 0x3

    aput v1, v2, v16

    aput v1, v2, p1

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    move/from16 v4, p1

    :goto_272
    if-ge v4, v1, :cond_2e1

    .line 296
    aget-wide v5, v50, v4

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    div-double/2addr v10, v5

    mul-int/lit8 v1, v4, 0x3

    .line 297
    aget-wide v5, v51, v1

    add-int/lit8 v12, v1, 0x1

    aget-wide v12, v51, v12

    const/16 v19, 0x2

    add-int/lit8 v1, v1, 0x2

    aget-wide v28, v51, v1

    .line 298
    aget-object v1, v2, p1

    aget-wide v30, v1, p1

    mul-double v32, v10, v5

    mul-double v34, v32, v5

    add-double v30, v30, v34

    aput-wide v30, v1, p1

    .line 299
    aget-wide v30, v1, v16

    mul-double v34, v32, v12

    add-double v30, v30, v34

    aput-wide v30, v1, v16

    const/16 v19, 0x2

    .line 300
    aget-wide v30, v1, v19

    mul-double v32, v32, v28

    add-double v30, v30, v32

    aput-wide v30, v1, v19

    .line 301
    aget-object v1, v2, v16

    aget-wide v30, v1, p1

    mul-double v32, v10, v12

    mul-double v34, v32, v5

    add-double v30, v30, v34

    aput-wide v30, v1, p1

    .line 302
    aget-wide v30, v1, v16

    mul-double v34, v32, v12

    add-double v30, v30, v34

    aput-wide v30, v1, v16

    .line 303
    aget-wide v30, v1, v19

    mul-double v32, v32, v28

    add-double v30, v30, v32

    aput-wide v30, v1, v19

    .line 304
    aget-object v1, v2, v19

    aget-wide v30, v1, p1

    mul-double v10, v10, v28

    mul-double/2addr v5, v10

    add-double v30, v30, v5

    aput-wide v30, v1, p1

    .line 305
    aget-wide v5, v1, v16

    mul-double/2addr v12, v10

    add-double/2addr v5, v12

    aput-wide v5, v1, v16

    .line 306
    aget-wide v5, v1, v19

    mul-double v10, v10, v28

    add-double/2addr v5, v10

    aput-wide v5, v1, v19

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x3

    goto :goto_272

    .line 310
    :cond_2e1
    new-array v1, v3, [F

    move/from16 v3, p1

    :goto_2e5
    const/4 v4, 0x3

    if-ge v3, v4, :cond_316

    move/from16 v5, p1

    :goto_2ea
    if-ge v5, v4, :cond_313

    mul-int/lit8 v4, v3, 0x3

    add-int/2addr v4, v5

    .line 313
    aget-object v6, v0, v3

    aget-wide v10, v6, p1

    aget-object v12, v2, p1

    aget-wide v12, v12, v5

    mul-double/2addr v10, v12

    aget-wide v12, v6, v16

    aget-object v14, v2, v16

    aget-wide v28, v14, v5

    mul-double v12, v12, v28

    add-double/2addr v10, v12

    const/16 v19, 0x2

    aget-wide v12, v6, v19

    aget-object v6, v2, v19

    aget-wide v28, v6, v5

    mul-double v12, v12, v28

    add-double/2addr v10, v12

    double-to-float v6, v10

    aput v6, v1, v4

    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x3

    goto :goto_2ea

    :cond_313
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e5

    :cond_316
    move/from16 v3, p2

    .line 319
    new-array v2, v3, [F

    .line 320
    invoke-static {v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromMatrix3([F[F)V

    .line 322
    invoke-static {v2, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    .line 323
    aget v0, v1, p1

    aget v3, v25, p1

    mul-float/2addr v0, v3

    aget v3, v1, v16

    aget v4, v25, v16

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    const/16 v19, 0x2

    aget v3, v1, v19

    aget v4, v25, v19

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->acos(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    const/16 v21, 0x3

    .line 324
    aget v0, v1, v21

    aget v10, v23, p1

    mul-float/2addr v0, v10

    const/4 v10, 0x4

    aget v11, v1, v10

    aget v10, v23, v16

    mul-float/2addr v11, v10

    add-float/2addr v0, v11

    aget v10, v1, p0

    const/16 v19, 0x2

    aget v11, v23, v19

    mul-float/2addr v10, v11

    add-float/2addr v0, v10

    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    float-to-double v10, v0

    invoke-static {v10, v11}, Ljava/lang/Math;->acos(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v10

    const/16 v18, 0x6

    .line 325
    aget v0, v1, v18

    aget v12, v9, p1

    mul-float/2addr v0, v12

    aget v12, v1, v17

    aget v13, v9, v16

    mul-float/2addr v12, v13

    add-float/2addr v0, v12

    aget v1, v1, v26

    const/16 v19, 0x2

    aget v9, v9, v19

    mul-float/2addr v1, v9

    add-float/2addr v0, v1

    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->acos(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    mul-double/2addr v5, v5

    mul-double/2addr v10, v10

    add-double/2addr v5, v10

    mul-double/2addr v0, v0

    add-double/2addr v5, v0

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    div-double/2addr v5, v0

    .line 326
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v5, v0

    const/4 v3, 0x4

    .line 328
    new-array v0, v3, [F

    fill-array-data v0, :array_3d6

    .line 329
    invoke-static {v0, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v3, v0

    .line 330
    new-instance v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    const/4 v1, 0x0

    move v4, v15

    move/from16 v6, v27

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;-><init>(I[FFFFFFF)V

    return-object v0

    :cond_3b0
    move v14, v15

    move/from16 v4, v27

    move/from16 v0, v17

    .line 290
    :goto_3b5
    invoke-static {v0, v14, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_3ba
    :goto_3ba
    move v4, v6

    move v14, v15

    const/4 v0, 0x7

    .line 257
    invoke-static {v0, v14, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_3c2
    move v4, v6

    move v1, v5

    .line 230
    :goto_3c4
    invoke-static {v1, v2, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_3c9
    :goto_3c9
    move v4, v6

    .line 226
    invoke-static {v1, v2, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :cond_3cf
    move v4, v6

    move v0, v3

    .line 222
    :goto_3d1
    invoke-static {v0, v2, v4, v7, v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    return-object v0

    :array_3d6
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method
