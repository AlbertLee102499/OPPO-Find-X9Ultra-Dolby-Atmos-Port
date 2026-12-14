.class public final Lorg/lunaris/dolby/headtrack/QuatMath;
.super Ljava/lang/Object;
.source "QuatMath.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static angleBetween([F[F)F
    .registers 5

    const/4 v0, 0x0

    .line 269
    aget v1, p0, v0

    aget v0, p1, v0

    mul-float/2addr v1, v0

    const/4 v0, 0x1

    aget v2, p0, v0

    aget v0, p1, v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    const/4 v0, 0x2

    aget v2, p0, v0

    aget v0, p1, v0

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    const/4 v0, 0x3

    aget p0, p0, v0

    aget p1, p1, v0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/4 p1, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 270
    invoke-static {p0, p1, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->acos(D)D

    move-result-wide p0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method public static clamp(FFF)F
    .registers 4

    cmpg-float v0, p0, p1

    if-gez v0, :cond_5

    return p1

    .line 274
    :cond_5
    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0
.end method

.method public static conjugate([F[F)V
    .registers 4

    const/4 v0, 0x0

    .line 137
    aget v1, p0, v0

    aput v1, p1, v0

    const/4 v0, 0x1

    .line 138
    aget v1, p0, v0

    neg-float v1, v1

    aput v1, p1, v0

    const/4 v0, 0x2

    .line 139
    aget v1, p0, v0

    neg-float v1, v1

    aput v1, p1, v0

    const/4 v0, 0x3

    .line 140
    aget p0, p0, v0

    neg-float p0, p0

    aput p0, p1, v0

    return-void
.end method

.method public static conjugateTransform([F[F[F)V
    .registers 19

    const/4 v0, 0x0

    .line 99
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    .line 100
    aget v8, p1, v0

    aget v9, p1, v2

    aget v10, p1, v4

    aget v11, p1, v6

    mul-float v12, v1, v8

    mul-float v13, v3, v9

    sub-float/2addr v12, v13

    mul-float v13, v5, v10

    sub-float/2addr v12, v13

    mul-float v13, v7, v11

    sub-float/2addr v12, v13

    mul-float v13, v1, v9

    mul-float v14, v3, v8

    add-float/2addr v13, v14

    mul-float v14, v5, v11

    add-float/2addr v13, v14

    mul-float v14, v7, v10

    sub-float/2addr v13, v14

    mul-float v14, v1, v10

    mul-float v15, v3, v11

    sub-float/2addr v14, v15

    mul-float v15, v5, v8

    add-float/2addr v14, v15

    mul-float v15, v7, v9

    add-float/2addr v14, v15

    mul-float/2addr v11, v1

    mul-float/2addr v10, v3

    add-float/2addr v11, v10

    mul-float/2addr v9, v5

    sub-float/2addr v11, v9

    mul-float/2addr v8, v7

    add-float/2addr v11, v8

    mul-float v8, v12, v1

    mul-float v9, v13, v3

    add-float/2addr v8, v9

    mul-float v9, v14, v5

    add-float/2addr v8, v9

    mul-float v9, v11, v7

    add-float/2addr v8, v9

    .line 107
    aput v8, p2, v0

    neg-float v0, v12

    mul-float v8, v0, v3

    mul-float v9, v13, v1

    add-float/2addr v8, v9

    mul-float v9, v14, v7

    sub-float/2addr v8, v9

    mul-float v9, v11, v5

    add-float/2addr v8, v9

    .line 108
    aput v8, p2, v2

    mul-float v2, v0, v5

    mul-float v8, v13, v7

    add-float/2addr v2, v8

    mul-float v8, v14, v1

    add-float/2addr v2, v8

    mul-float v8, v11, v3

    sub-float/2addr v2, v8

    .line 109
    aput v2, p2, v4

    mul-float/2addr v0, v7

    mul-float/2addr v13, v5

    sub-float/2addr v0, v13

    mul-float/2addr v14, v3

    add-float/2addr v0, v14

    mul-float/2addr v11, v1

    add-float/2addr v0, v11

    .line 110
    aput v0, p2, v6

    .line 111
    invoke-static/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static fromAxisAngleVec(FFF[F)V
    .registers 9

    mul-float v0, p0, p0

    mul-float v1, p1, p1

    add-float/2addr v0, v1

    mul-float v1, p2, p2

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 61
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x358637bd    # 1.0E-6f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_19

    .line 63
    invoke-static {p3}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    return-void

    :cond_19
    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v0

    float-to-double v1, v1

    .line 67
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    div-float/2addr v3, v0

    .line 68
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    aput v0, p3, v1

    const/4 v0, 0x1

    mul-float/2addr p0, v3

    .line 69
    aput p0, p3, v0

    const/4 p0, 0x2

    mul-float/2addr p1, v3

    .line 70
    aput p1, p3, p0

    const/4 p0, 0x3

    mul-float/2addr p2, v3

    .line 71
    aput p2, p3, p0

    .line 72
    invoke-static {p3}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static fromEulerDeg(FFF[F)V
    .registers 11

    float-to-double v0, p0

    .line 121
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    float-to-double p0, p1

    .line 122
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    mul-double/2addr p0, v2

    neg-float p2, p2

    float-to-double v4, p2

    .line 123
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    mul-double/2addr v4, v2

    .line 124
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p2, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 125
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    .line 126
    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float p1, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float v3, p2, v1

    mul-float v4, v3, p1

    mul-float v5, v0, p0

    mul-float v6, v5, v2

    add-float/2addr v4, v6

    const/4 v6, 0x0

    .line 128
    aput v4, p3, v6

    mul-float/2addr p2, p0

    mul-float p0, p2, p1

    mul-float/2addr v0, v1

    mul-float v1, v0, v2

    add-float/2addr p0, v1

    const/4 v1, 0x1

    .line 129
    aput p0, p3, v1

    mul-float/2addr v0, p1

    mul-float/2addr p2, v2

    sub-float/2addr v0, p2

    const/4 p0, 0x2

    .line 130
    aput v0, p3, p0

    mul-float/2addr v3, v2

    mul-float/2addr v5, p1

    sub-float/2addr v3, v5

    const/4 p0, 0x3

    .line 131
    aput v3, p3, p0

    .line 132
    invoke-static {p3}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static fromHeadTrackerVec(FFF[F)V
    .registers 4

    neg-float p1, p1

    neg-float p0, p0

    .line 34
    invoke-static {p1, p2, p0, p3}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromAxisAngleVec(FFF[F)V

    return-void
.end method

.method public static fromMatrix3([F[F)V
    .registers 18

    const/4 v0, 0x0

    .line 190
    aget v1, p0, v0

    const/4 v2, 0x4

    aget v2, p0, v2

    add-float v3, v1, v2

    const/16 v4, 0x8

    aget v4, p0, v4

    add-float/2addr v3, v4

    const/4 v5, 0x0

    cmpl-float v6, v3, v5

    const/4 v7, 0x6

    const/4 v8, 0x5

    const/4 v9, 0x7

    const/high16 v10, 0x3e800000    # 0.25f

    const/high16 v11, 0x3f800000    # 1.0f

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v13, 0x3

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-lez v6, :cond_43

    add-float/2addr v3, v11

    float-to-double v1, v3

    .line 192
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v12

    mul-float/2addr v10, v1

    .line 193
    aput v10, p1, v0

    .line 194
    aget v2, p0, v9

    aget v3, p0, v8

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v15

    .line 195
    aget v2, p0, v14

    aget v3, p0, v7

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v14

    .line 196
    aget v2, p0, v13

    aget v3, p0, v15

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v13

    goto/16 :goto_cf

    :cond_43
    cmpl-float v3, v1, v2

    const v6, 0x2b8cbccc    # 1.0E-12f

    if-lez v3, :cond_78

    cmpl-float v3, v1, v4

    if-lez v3, :cond_78

    add-float/2addr v1, v11

    sub-float/2addr v1, v2

    sub-float/2addr v1, v4

    .line 198
    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v12

    .line 199
    aget v2, p0, v9

    aget v3, p0, v8

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v0

    mul-float/2addr v10, v1

    .line 200
    aput v10, p1, v15

    .line 201
    aget v2, p0, v15

    aget v3, p0, v13

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v14

    .line 202
    aget v2, p0, v14

    aget v3, p0, v7

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v13

    goto :goto_cf

    :cond_78
    cmpl-float v3, v2, v4

    if-lez v3, :cond_a6

    add-float/2addr v2, v11

    sub-float/2addr v2, v1

    sub-float/2addr v2, v4

    .line 204
    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v12

    .line 205
    aget v2, p0, v14

    aget v3, p0, v7

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v0

    .line 206
    aget v2, p0, v15

    aget v3, p0, v13

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v15

    mul-float/2addr v10, v1

    .line 207
    aput v10, p1, v14

    .line 208
    aget v2, p0, v8

    aget v3, p0, v9

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v13

    goto :goto_cf

    :cond_a6
    add-float/2addr v4, v11

    sub-float/2addr v4, v1

    sub-float/2addr v4, v2

    .line 210
    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float/2addr v1, v12

    .line 211
    aget v2, p0, v13

    aget v3, p0, v15

    sub-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v0

    .line 212
    aget v2, p0, v14

    aget v3, p0, v7

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v15

    .line 213
    aget v2, p0, v8

    aget v3, p0, v9

    add-float/2addr v2, v3

    div-float/2addr v2, v1

    aput v2, p1, v14

    mul-float/2addr v1, v10

    .line 214
    aput v1, p1, v13

    .line 216
    :goto_cf
    aget v1, p1, v0

    cmpg-float v2, v1, v5

    if-gez v2, :cond_e7

    neg-float v1, v1

    .line 217
    aput v1, p1, v0

    aget v0, p1, v15

    neg-float v0, v0

    aput v0, p1, v15

    aget v0, p1, v14

    neg-float v0, v0

    aput v0, p1, v14

    aget v0, p1, v13

    neg-float v0, v0

    aput v0, p1, v13

    .line 219
    :cond_e7
    invoke-static/range {p1 .. p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static identity([F)V
    .registers 3

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 11
    aput v1, p0, v0

    const/4 v0, 0x1

    const/4 v1, 0x0

    aput v1, p0, v0

    const/4 v0, 0x2

    aput v1, p0, v0

    const/4 v0, 0x3

    aput v1, p0, v0

    return-void
.end method

.method public static multiply([F[F[F)V
    .registers 19

    const/4 v0, 0x0

    .line 145
    aget v1, p0, v0

    aget v2, p1, v0

    mul-float v3, v1, v2

    const/4 v4, 0x1

    aget v5, p0, v4

    aget v6, p1, v4

    mul-float v7, v5, v6

    sub-float/2addr v3, v7

    const/4 v7, 0x2

    aget v8, p0, v7

    aget v9, p1, v7

    mul-float v10, v8, v9

    sub-float/2addr v3, v10

    const/4 v10, 0x3

    aget v11, p0, v10

    aget v12, p1, v10

    mul-float v13, v11, v12

    sub-float/2addr v3, v13

    mul-float v13, v1, v6

    mul-float v14, v5, v2

    add-float/2addr v13, v14

    mul-float v14, v8, v12

    add-float/2addr v13, v14

    mul-float v14, v11, v9

    sub-float/2addr v13, v14

    mul-float v14, v1, v9

    mul-float v15, v5, v12

    sub-float/2addr v14, v15

    mul-float v15, v8, v2

    add-float/2addr v14, v15

    mul-float v15, v11, v6

    add-float/2addr v14, v15

    mul-float/2addr v1, v12

    mul-float/2addr v5, v9

    add-float/2addr v1, v5

    mul-float/2addr v8, v6

    sub-float/2addr v1, v8

    mul-float/2addr v11, v2

    add-float/2addr v1, v11

    .line 149
    aput v3, p2, v0

    aput v13, p2, v4

    aput v14, p2, v7

    aput v1, p2, v10

    return-void
.end method

.method public static normalize([F)V
    .registers 8

    const/4 v0, 0x0

    .line 15
    aget v1, p0, v0

    mul-float/2addr v1, v1

    const/4 v2, 0x1

    aget v3, p0, v2

    mul-float/2addr v3, v3

    add-float/2addr v1, v3

    const/4 v3, 0x2

    aget v4, p0, v3

    mul-float/2addr v4, v4

    add-float/2addr v1, v4

    const/4 v4, 0x3

    aget v5, p0, v4

    mul-float/2addr v5, v5

    add-float/2addr v1, v5

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v1, v5

    const v5, 0x358637bd    # 1.0E-6f

    cmpg-float v5, v1, v5

    if-gez v5, :cond_24

    .line 17
    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    return-void

    :cond_24
    const/high16 v5, 0x3f800000    # 1.0f

    div-float/2addr v5, v1

    .line 21
    aget v1, p0, v0

    mul-float/2addr v1, v5

    aput v1, p0, v0

    aget v0, p0, v2

    mul-float/2addr v0, v5

    aput v0, p0, v2

    aget v0, p0, v3

    mul-float/2addr v0, v5

    aput v0, p0, v3

    aget v0, p0, v4

    mul-float/2addr v0, v5

    aput v0, p0, v4

    return-void
.end method

.method public static relative([F[F[F)V
    .registers 19

    const/4 v0, 0x0

    .line 154
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    neg-float v3, v3

    const/4 v4, 0x2

    aget v5, p0, v4

    neg-float v5, v5

    const/4 v6, 0x3

    aget v7, p0, v6

    neg-float v7, v7

    .line 155
    aget v8, p1, v0

    mul-float v9, v1, v8

    aget v10, p1, v2

    mul-float v11, v3, v10

    sub-float/2addr v9, v11

    aget v11, p1, v4

    mul-float v12, v5, v11

    sub-float/2addr v9, v12

    aget v12, p1, v6

    mul-float v13, v7, v12

    sub-float/2addr v9, v13

    mul-float v13, v1, v10

    mul-float v14, v3, v8

    add-float/2addr v13, v14

    mul-float v14, v5, v12

    add-float/2addr v13, v14

    mul-float v14, v7, v11

    sub-float/2addr v13, v14

    mul-float v14, v1, v11

    mul-float v15, v3, v12

    sub-float/2addr v14, v15

    mul-float v15, v5, v8

    add-float/2addr v14, v15

    mul-float v15, v7, v10

    add-float/2addr v14, v15

    mul-float/2addr v1, v12

    mul-float/2addr v3, v11

    add-float/2addr v1, v3

    mul-float/2addr v5, v10

    sub-float/2addr v1, v5

    mul-float/2addr v7, v8

    add-float/2addr v1, v7

    .line 159
    aput v9, p2, v0

    aput v13, p2, v2

    aput v14, p2, v4

    aput v1, p2, v6

    .line 160
    invoke-static/range {p2 .. p2}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static slerp([F[FF[F)V
    .registers 21

    move/from16 v0, p2

    const/4 v1, 0x0

    .line 165
    aget v2, p0, v1

    aget v3, p1, v1

    mul-float/2addr v2, v3

    const/4 v4, 0x1

    aget v5, p0, v4

    aget v6, p1, v4

    mul-float/2addr v5, v6

    add-float/2addr v2, v5

    const/4 v5, 0x2

    aget v7, p0, v5

    aget v8, p1, v5

    mul-float/2addr v7, v8

    add-float/2addr v2, v7

    const/4 v7, 0x3

    aget v9, p0, v7

    aget v10, p1, v7

    mul-float/2addr v9, v10

    add-float/2addr v2, v9

    const/4 v9, 0x0

    cmpg-float v9, v2, v9

    if-gez v9, :cond_27

    neg-float v2, v2

    neg-float v3, v3

    neg-float v6, v6

    neg-float v8, v8

    neg-float v10, v10

    :cond_27
    const v9, 0x3f7fdf3b    # 0.9995f

    cmpl-float v9, v2, v9

    if-lez v9, :cond_33

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, v0

    move v9, v1

    goto :goto_55

    :cond_33
    float-to-double v11, v2

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    .line 176
    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->min(DD)D

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Math;->acos(D)D

    move-result-wide v11

    .line 177
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    move v9, v1

    float-to-double v1, v0

    sub-double/2addr v13, v1

    mul-double/2addr v13, v11

    .line 178
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    div-double/2addr v13, v15

    double-to-float v0, v13

    mul-double/2addr v1, v11

    .line 179
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    div-double/2addr v1, v15

    double-to-float v1, v1

    move v2, v0

    move v0, v1

    .line 181
    :goto_55
    aget v1, p0, v9

    mul-float/2addr v1, v2

    mul-float/2addr v3, v0

    add-float/2addr v1, v3

    aput v1, p3, v9

    .line 182
    aget v1, p0, v4

    mul-float/2addr v1, v2

    mul-float/2addr v6, v0

    add-float/2addr v1, v6

    aput v1, p3, v4

    .line 183
    aget v1, p0, v5

    mul-float/2addr v1, v2

    mul-float/2addr v8, v0

    add-float/2addr v1, v8

    aput v1, p3, v5

    .line 184
    aget v1, p0, v7

    mul-float/2addr v2, v1

    mul-float/2addr v0, v10

    add-float/2addr v2, v0

    aput v2, p3, v7

    .line 185
    invoke-static/range {p3 .. p3}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    return-void
.end method

.method public static toAxisAngleVec([F[F)V
    .registers 14

    const/4 v0, 0x0

    .line 77
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget p0, p0, v6

    const/4 v6, 0x0

    cmpg-float v7, v1, v6

    if-gez v7, :cond_15

    neg-float v1, v1

    neg-float v3, v3

    neg-float v5, v5

    neg-float p0, p0

    :cond_15
    mul-float v7, v3, v3

    mul-float v8, v5, v5

    add-float/2addr v7, v8

    mul-float v8, p0, p0

    add-float/2addr v7, v8

    float-to-double v7, v7

    .line 81
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v7, v7

    const v8, 0x358637bd    # 1.0E-6f

    cmpg-float v8, v7, v8

    if-gez v8, :cond_31

    .line 83
    aput v6, p1, v0

    aput v6, p1, v2

    aput v6, p1, v4

    return-void

    :cond_31
    float-to-double v8, v7

    float-to-double v10, v1

    .line 86
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    double-to-float v1, v8

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v1, v6

    div-float/2addr v1, v7

    mul-float/2addr v3, v1

    .line 88
    aput v3, p1, v0

    mul-float/2addr v5, v1

    .line 89
    aput v5, p1, v2

    mul-float/2addr p0, v1

    .line 90
    aput p0, p1, v4

    return-void
.end method

.method public static toEulerDeg([F[F)V
    .registers 10

    const/16 v0, 0x9

    .line 246
    new-array v0, v0, [F

    .line 247
    invoke-static {p0, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    const/4 p0, 0x5

    .line 251
    aget p0, v0, p0

    neg-float p0, p0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    float-to-double v1, p0

    .line 252
    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 255
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const v2, 0x3f7fbe77    # 0.999f

    cmpg-float p0, p0, v2

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-gez p0, :cond_4e

    .line 256
    aget p0, v0, v2

    float-to-double v4, p0

    const/16 p0, 0x8

    aget p0, v0, p0

    float-to-double v6, p0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float p0, v4

    const/4 v4, 0x3

    .line 257
    aget v4, v0, v4

    float-to-double v4, v4

    const/4 v6, 0x4

    aget v0, v0, v6

    float-to-double v6, v0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    neg-double v4, v4

    double-to-float v0, v4

    goto :goto_60

    :cond_4e
    const/4 p0, 0x6

    .line 259
    aget p0, v0, p0

    neg-float p0, p0

    float-to-double v4, p0

    aget p0, v0, v3

    float-to-double v6, p0

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    double-to-float p0, v4

    const/4 v0, 0x0

    .line 262
    :goto_60
    aput p0, p1, v3

    const/4 p0, 0x1

    .line 263
    aput v1, p1, p0

    .line 264
    aput v0, p1, v2

    return-void
.end method

.method public static toHeadTrackerVec([F[F)V
    .registers 14

    const/4 v0, 0x0

    .line 42
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget p0, p0, v6

    const/4 v6, 0x0

    cmpg-float v7, v1, v6

    if-gez v7, :cond_15

    neg-float v1, v1

    neg-float v3, v3

    neg-float v5, v5

    neg-float p0, p0

    :cond_15
    mul-float v7, v3, v3

    mul-float v8, v5, v5

    add-float/2addr v7, v8

    mul-float v8, p0, p0

    add-float/2addr v7, v8

    float-to-double v7, v7

    .line 46
    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v7, v7

    const v8, 0x358637bd    # 1.0E-6f

    cmpg-float v8, v7, v8

    if-gez v8, :cond_31

    .line 48
    aput v6, p1, v0

    aput v6, p1, v2

    aput v6, p1, v4

    return-void

    :cond_31
    float-to-double v8, v7

    float-to-double v10, v1

    .line 51
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v8

    double-to-float v1, v8

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v1, v6

    div-float/2addr v1, v7

    mul-float/2addr v3, v1

    mul-float/2addr v5, v1

    mul-float/2addr p0, v1

    neg-float p0, p0

    .line 54
    aput p0, p1, v0

    neg-float p0, v3

    .line 55
    aput p0, p1, v2

    .line 56
    aput v5, p1, v4

    return-void
.end method

.method public static toMatrix3([F[F)V
    .registers 18

    const/4 v0, 0x0

    .line 224
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    mul-float v8, v3, v3

    mul-float v9, v5, v5

    mul-float v10, v7, v7

    mul-float v11, v3, v5

    mul-float v12, v3, v7

    mul-float v13, v5, v7

    mul-float/2addr v3, v1

    mul-float/2addr v5, v1

    mul-float/2addr v1, v7

    add-float v7, v9, v10

    const/high16 v14, 0x40000000    # 2.0f

    mul-float/2addr v7, v14

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v7, v15, v7

    .line 228
    aput v7, p1, v0

    sub-float v0, v11, v1

    mul-float/2addr v0, v14

    .line 229
    aput v0, p1, v2

    add-float v0, v12, v5

    mul-float/2addr v0, v14

    .line 230
    aput v0, p1, v4

    add-float/2addr v11, v1

    mul-float/2addr v11, v14

    .line 231
    aput v11, p1, v6

    add-float/2addr v10, v8

    mul-float/2addr v10, v14

    sub-float v0, v15, v10

    const/4 v1, 0x4

    .line 232
    aput v0, p1, v1

    sub-float v0, v13, v3

    mul-float/2addr v0, v14

    const/4 v1, 0x5

    .line 233
    aput v0, p1, v1

    sub-float/2addr v12, v5

    mul-float/2addr v12, v14

    const/4 v0, 0x6

    .line 234
    aput v12, p1, v0

    add-float/2addr v13, v3

    mul-float/2addr v13, v14

    const/4 v0, 0x7

    .line 235
    aput v13, p1, v0

    add-float/2addr v8, v9

    mul-float/2addr v8, v14

    sub-float/2addr v15, v8

    const/16 v0, 0x8

    .line 236
    aput v15, p1, v0

    return-void
.end method
