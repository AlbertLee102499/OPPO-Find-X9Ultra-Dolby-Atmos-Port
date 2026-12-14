.class public final Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;
.super Ljava/lang/Object;
.source "AxisCalibration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/AxisCalibration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "AxisAccumulator"
.end annotation


# instance fields
.field private curSignedRad:F

.field private cxx:D

.field private cxy:D

.field private cxz:D

.field private cyy:D

.field private cyz:D

.field private czz:D

.field private final firstDir:[F

.field private hasFirstDir:Z

.field private mx:D

.field private my:D

.field private mz:D

.field private n:I

.field private negN:I

.field private negPeakRad:F

.field private negSumX:D

.field private negSumY:D

.field private negSumZ:D

.field private posN:I

.field private posPeakRad:F

.field private posSumX:D

.field private posSumY:D

.field private posSumZ:D


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 97
    new-array v0, v0, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->firstDir:[F

    return-void
.end method


# virtual methods
.method public addRotVec(FFFZ)V
    .registers 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    mul-float v4, v1, v1

    mul-float v5, v2, v2

    add-float/2addr v4, v5

    mul-float v5, v3, v3

    add-float/2addr v4, v5

    float-to-double v4, v4

    .line 114
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-float v4, v4

    const/4 v5, 0x1

    if-nez p4, :cond_43

    .line 116
    iput v4, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->curSignedRad:F

    .line 117
    iget v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posPeakRad:F

    cmpl-float v6, v4, v6

    if-lez v6, :cond_23

    iput v4, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posPeakRad:F

    .line 118
    :cond_23
    invoke-static {}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->-$$Nest$sfgetSAMPLE_MIN_RAD()F

    move-result v6

    cmpl-float v6, v4, v6

    if-ltz v6, :cond_87

    .line 119
    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    float-to-double v8, v1

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    float-to-double v8, v2

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    float-to-double v8, v3

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    .line 120
    iget v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    add-int/2addr v6, v5

    iput v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    goto :goto_87

    .line 123
    :cond_43
    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->hasFirstDir:Z

    const/4 v7, 0x0

    if-eqz v6, :cond_59

    .line 124
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->firstDir:[F

    const/4 v8, 0x0

    aget v8, v6, v8

    mul-float/2addr v8, v1

    aget v9, v6, v5

    mul-float/2addr v9, v2

    add-float/2addr v8, v9

    const/4 v9, 0x2

    aget v6, v6, v9

    mul-float/2addr v6, v3

    add-float/2addr v8, v6

    neg-float v6, v8

    goto :goto_5a

    :cond_59
    move v6, v7

    .line 126
    :goto_5a
    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    iput v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->curSignedRad:F

    .line 127
    iget v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negPeakRad:F

    cmpl-float v7, v6, v7

    if-lez v7, :cond_68

    iput v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negPeakRad:F

    .line 128
    :cond_68
    invoke-static {}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->-$$Nest$sfgetSAMPLE_MIN_RAD()F

    move-result v7

    cmpl-float v6, v6, v7

    if-ltz v6, :cond_87

    .line 129
    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumX:D

    float-to-double v8, v1

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumX:D

    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumY:D

    float-to-double v8, v2

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumY:D

    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumZ:D

    float-to-double v8, v3

    add-double/2addr v6, v8

    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumZ:D

    .line 130
    iget v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    add-int/2addr v6, v5

    iput v6, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    .line 134
    :cond_87
    :goto_87
    invoke-static {}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->-$$Nest$sfgetSAMPLE_MIN_RAD()F

    move-result v6

    cmpg-float v4, v4, v6

    if-gez v4, :cond_90

    return-void

    .line 136
    :cond_90
    iget v4, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->n:I

    add-int/2addr v4, v5

    iput v4, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->n:I

    float-to-double v5, v1

    .line 137
    iget-wide v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mx:D

    sub-double v9, v5, v7

    float-to-double v1, v2

    iget-wide v11, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->my:D

    sub-double v13, v1, v11

    move-wide/from16 p1, v1

    float-to-double v1, v3

    move-wide/from16 p3, v1

    iget-wide v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mz:D

    sub-double v15, p3, v1

    const-wide/high16 v17, 0x3ff0000000000000L    # 1.0

    int-to-double v3, v4

    div-double v17, v17, v3

    mul-double v3, v9, v17

    add-double/2addr v7, v3

    .line 139
    iput-wide v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mx:D

    mul-double v3, v13, v17

    add-double/2addr v11, v3

    iput-wide v11, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->my:D

    mul-double v17, v17, v15

    add-double v1, v1, v17

    iput-wide v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mz:D

    sub-double/2addr v5, v7

    sub-double v3, p1, v11

    sub-double v1, p3, v1

    .line 141
    iget-wide v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxx:D

    mul-double/2addr v5, v9

    add-double/2addr v7, v5

    iput-wide v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxx:D

    .line 142
    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxy:D

    mul-double v7, v9, v3

    add-double/2addr v5, v7

    iput-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxy:D

    .line 143
    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxz:D

    mul-double/2addr v9, v1

    add-double/2addr v5, v9

    iput-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxz:D

    .line 144
    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyy:D

    mul-double/2addr v3, v13

    add-double/2addr v5, v3

    iput-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyy:D

    .line 145
    iget-wide v3, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyz:D

    mul-double/2addr v13, v1

    add-double/2addr v3, v13

    iput-wide v3, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyz:D

    .line 146
    iget-wide v3, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->czz:D

    mul-double/2addr v15, v1

    add-double/2addr v3, v15

    iput-wide v3, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->czz:D

    return-void
.end method

.method public fitAxis([F)F
    .registers 31

    move-object/from16 v0, p0

    .line 170
    iget v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->n:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-lt v1, v2, :cond_d5

    iget v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    if-lt v1, v5, :cond_d5

    iget v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    if-ge v1, v5, :cond_15

    goto/16 :goto_d5

    .line 174
    :cond_15
    iget-wide v7, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxx:D

    iget-wide v13, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyy:D

    add-double v1, v7, v13

    iget-wide v9, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->czz:D

    add-double/2addr v1, v9

    const-wide v21, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v11, v1, v21

    if-gez v11, :cond_2e

    .line 176
    aput v6, p1, v3

    aput v6, p1, v4

    aput v6, p1, v5

    return v6

    :cond_2e
    const/4 v11, 0x3

    .line 179
    new-array v11, v11, [D

    const/16 v12, 0x9

    .line 180
    new-array v12, v12, [D

    move-wide/from16 v17, v9

    .line 181
    iget-wide v9, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxy:D

    move-object/from16 v19, v11

    move-object/from16 v20, v12

    iget-wide v11, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxz:D

    move/from16 v23, v3

    move/from16 v24, v4

    iget-wide v3, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyz:D

    move-wide v15, v3

    invoke-static/range {v7 .. v20}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->jacobi3x3(DDDDDD[D[D)V

    .line 183
    aget-wide v3, v19, v24

    aget-wide v7, v19, v23

    cmpl-double v3, v3, v7

    if-lez v3, :cond_54

    move/from16 v3, v24

    goto :goto_56

    :cond_54
    move/from16 v3, v23

    .line 184
    :goto_56
    aget-wide v7, v19, v5

    aget-wide v9, v19, v3

    cmpl-double v4, v7, v9

    if-lez v4, :cond_5f

    move v3, v5

    :cond_5f
    mul-int/lit8 v4, v3, 0x3

    .line 185
    aget-wide v7, v20, v4

    add-int/lit8 v9, v4, 0x1

    .line 186
    aget-wide v9, v20, v9

    add-int/2addr v4, v5

    .line 187
    aget-wide v11, v20, v4

    mul-double v13, v7, v7

    mul-double v15, v9, v9

    add-double/2addr v13, v15

    mul-double v15, v11, v11

    add-double/2addr v13, v15

    .line 188
    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    cmpg-double v4, v13, v21

    if-gez v4, :cond_81

    .line 190
    aput v6, p1, v23

    aput v6, p1, v24

    aput v6, p1, v5

    return v6

    :cond_81
    div-double/2addr v7, v13

    div-double/2addr v9, v13

    div-double/2addr v11, v13

    .line 196
    iget-wide v13, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    iget v4, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    move v15, v5

    int-to-double v5, v4

    div-double/2addr v13, v5

    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumX:D

    move/from16 v17, v15

    iget v15, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    move-wide/from16 v20, v1

    int-to-double v1, v15

    div-double/2addr v5, v1

    sub-double/2addr v13, v5

    .line 197
    iget-wide v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    int-to-double v5, v4

    div-double/2addr v1, v5

    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumY:D

    move-wide/from16 v25, v1

    int-to-double v1, v15

    div-double/2addr v5, v1

    sub-double v1, v25, v5

    .line 198
    iget-wide v5, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    move-wide/from16 v25, v1

    int-to-double v1, v4

    div-double/2addr v5, v1

    iget-wide v0, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumZ:D

    move-wide/from16 v27, v0

    int-to-double v0, v15

    div-double v0, v27, v0

    sub-double/2addr v5, v0

    mul-double/2addr v13, v7

    mul-double v1, v9, v25

    add-double/2addr v13, v1

    mul-double/2addr v5, v11

    add-double/2addr v13, v5

    const-wide/16 v0, 0x0

    cmpg-double v0, v13, v0

    if-gez v0, :cond_bf

    neg-double v7, v7

    neg-double v9, v9

    neg-double v11, v11

    :cond_bf
    double-to-float v0, v7

    .line 202
    aput v0, p1, v23

    double-to-float v0, v9

    .line 203
    aput v0, p1, v24

    double-to-float v0, v11

    .line 204
    aput v0, p1, v17

    .line 205
    aget-wide v0, v19, v3

    div-double v0, v0, v20

    double-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    return v0

    :cond_d5
    :goto_d5
    move/from16 v23, v3

    move/from16 v24, v4

    move/from16 v17, v5

    move v2, v6

    .line 171
    aput v2, p1, v23

    aput v2, p1, v24

    aput v2, p1, v17

    return v2
.end method

.method public getCurAngleDeg()F
    .registers 3

    .line 166
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->curSignedRad:F

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public getNegCount()I
    .registers 1

    .line 162
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    return p0
.end method

.method public getNegPeakDeg()F
    .registers 3

    .line 164
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negPeakRad:F

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public getPosCount()I
    .registers 1

    .line 161
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    return p0
.end method

.method public getPosPeakDeg()F
    .registers 3

    .line 163
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posPeakRad:F

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public getSampleCount()I
    .registers 1

    .line 160
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->n:I

    return p0
.end method

.method public getSpanDeg()F
    .registers 2

    .line 165
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result p0

    add-float/2addr v0, p0

    return v0
.end method

.method public lockFirstDirection()Z
    .registers 9

    .line 151
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    mul-double/2addr v0, v0

    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    .line 152
    iget v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    if-lt v2, v4, :cond_37

    const-wide v5, 0x3eb0c6f7a0b5ed8dL    # 1.0E-6

    cmpg-double v2, v0, v5

    if-gez v2, :cond_1f

    goto :goto_37

    .line 153
    :cond_1f
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->firstDir:[F

    iget-wide v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    div-double/2addr v5, v0

    double-to-float v5, v5

    aput v5, v2, v3

    .line 154
    iget-wide v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    div-double/2addr v5, v0

    double-to-float v3, v5

    const/4 v5, 0x1

    aput v3, v2, v5

    .line 155
    iget-wide v6, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    div-double/2addr v6, v0

    double-to-float v0, v6

    aput v0, v2, v4

    .line 156
    iput-boolean v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->hasFirstDir:Z

    return v5

    :cond_37
    :goto_37
    return v3
.end method

.method public reset()V
    .registers 4

    const/4 v0, 0x0

    .line 100
    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->n:I

    const-wide/16 v1, 0x0

    .line 101
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mz:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->my:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->mx:D

    .line 102
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->czz:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyz:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cyy:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxz:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxy:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->cxx:D

    .line 103
    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negN:I

    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posN:I

    .line 104
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumZ:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumY:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posSumX:D

    .line 105
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumZ:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumY:D

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negSumX:D

    const/4 v1, 0x0

    .line 106
    iput v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->negPeakRad:F

    iput v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->posPeakRad:F

    .line 107
    iput v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->curSignedRad:F

    .line 108
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->hasFirstDir:Z

    .line 109
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->firstDir:[F

    const/4 v2, 0x2

    aput v1, p0, v2

    const/4 v2, 0x1

    aput v1, p0, v2

    aput v1, p0, v0

    return-void
.end method
