.class public final Lorg/lunaris/dolby/headtrack/HeadMesh;
.super Ljava/lang/Object;
.source "HeadMesh.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;
    }
.end annotation


# static fields
.field public static final MAT_EAR:I = 0x1

.field public static final MAT_HEAD:I = 0x0

.field public static final MAT_TWS_ACCENT:I = 0x4

.field public static final MAT_TWS_BODY:I = 0x2

.field public static final MAT_TWS_TIP:I = 0x3

.field private static final PROFILE:[[F


# instance fields
.field public final mat:[B

.field public final norm:[F

.field public final pos:[F

.field public final tri:[I

.field public final triCount:I

.field public final vertexCount:I


# direct methods
.method static constructor <clinit>()V
    .registers 22

    const/4 v0, 0x4

    .line 25
    new-array v1, v0, [F

    fill-array-data v1, :array_8c

    new-array v2, v0, [F

    fill-array-data v2, :array_98

    new-array v3, v0, [F

    fill-array-data v3, :array_a4

    new-array v4, v0, [F

    fill-array-data v4, :array_b0

    new-array v5, v0, [F

    fill-array-data v5, :array_bc

    new-array v6, v0, [F

    fill-array-data v6, :array_c8

    new-array v7, v0, [F

    fill-array-data v7, :array_d4

    new-array v8, v0, [F

    fill-array-data v8, :array_e0

    new-array v9, v0, [F

    fill-array-data v9, :array_ec

    new-array v10, v0, [F

    fill-array-data v10, :array_f8

    new-array v11, v0, [F

    fill-array-data v11, :array_104

    new-array v12, v0, [F

    fill-array-data v12, :array_110

    new-array v13, v0, [F

    fill-array-data v13, :array_11c

    new-array v14, v0, [F

    fill-array-data v14, :array_128

    new-array v15, v0, [F

    fill-array-data v15, :array_134

    move-object/from16 v16, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_140

    move-object/from16 v17, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_14c

    move-object/from16 v18, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_158

    move-object/from16 v19, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_164

    move-object/from16 v20, v1

    new-array v1, v0, [F

    fill-array-data v1, :array_170

    new-array v0, v0, [F

    fill-array-data v0, :array_17c

    move-object/from16 v21, v20

    move-object/from16 v20, v1

    move-object/from16 v1, v16

    move-object/from16 v16, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v21

    move-object/from16 v21, v0

    filled-new-array/range {v1 .. v21}, [[F

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/HeadMesh;->PROFILE:[[F

    return-void

    nop

    :array_8c
    .array-data 4
        0x3f570a3d    # 0.84f
        0x3ca3d70a    # 0.02f
        0x3ca3d70a    # 0.02f
        0x0
    .end array-data

    :array_98
    .array-data 4
        0x3f526e98    # 0.822f
        -0x41e147ae    # -0.155f
        0x3e47ae14    # 0.195f
        0x3e28f5c3    # 0.165f
    .end array-data

    :array_a4
    .array-data 4
        0x3f45a1cb    # 0.772f
        -0x4163d70a    # -0.305f
        0x3eb0a3d7    # 0.345f
        0x3e9fbe77    # 0.312f
    .end array-data

    :array_b0
    .array-data 4
        0x3f3020c5    # 0.688f
        -0x4122d0e5    # -0.432f
        0x3ef1a9fc    # 0.472f
        0x3edc28f6    # 0.43f
    .end array-data

    :array_bc
    .array-data 4
        0x3f116873    # 0.568f
        -0x40f9999a    # -0.525f
        0x3f116873    # 0.568f
        0x3f03126f    # 0.512f
    .end array-data

    :array_c8
    .array-data 4
        0x3ed60419    # 0.418f
        -0x40eb020c    # -0.582f
        0x3f200000    # 0.625f
        0x3f0ed917    # 0.558f
    .end array-data

    :array_d4
    .array-data 4
        0x3e7df3b6    # 0.248f
        -0x40e4dd2f    # -0.606f
        0x3f256042    # 0.646f
        0x3f126e98    # 0.572f
    .end array-data

    :array_e0
    .array-data 4
        0x3d8b4396    # 0.068f
        -0x40e56042    # -0.604f
        0x3f228f5c    # 0.635f
        0x3f10624e    # 0.564f
    .end array-data

    :array_ec
    .array-data 4
        -0x4228f5c3    # -0.105f
        -0x40eb020c    # -0.582f
        0x3f178d50    # 0.592f
        0x3f09ba5e    # 0.538f
    .end array-data

    :array_f8
    .array-data 4
        -0x4176c8b4    # -0.268f
        -0x40f53f7d    # -0.542f
        0x3f05a1cb    # 0.522f
        0x3efbe76d    # 0.492f
    .end array-data

    :array_104
    .array-data 4
        -0x412b851f    # -0.415f
        -0x4109374c    # -0.482f
        0x3ee04189    # 0.438f
        0x3edb22d1    # 0.428f
    .end array-data

    :array_110
    .array-data 4
        -0x40f70a3d    # -0.535f
        -0x41343958    # -0.398f
        0x3ebae148    # 0.365f
        0x3eb43958    # 0.352f
    .end array-data

    :array_11c
    .array-data 4
        -0x40e1cac1    # -0.618f
        -0x4168f5c3    # -0.295f
        0x3ea6e979    # 0.326f
        0x3e91eb85    # 0.285f
    .end array-data

    :array_128
    .array-data 4
        -0x40d26e98    # -0.678f
        -0x4196872b    # -0.228f
        0x3ea4dd2f    # 0.322f
        0x3e8624dd    # 0.262f
    .end array-data

    :array_134
    .array-data 4
        -0x40bb645a    # -0.768f
        -0x41926e98    # -0.232f
        0x3ea9fbe7    # 0.332f
        0x3e8b4396    # 0.272f
    .end array-data

    :array_140
    .array-data 4
        -0x40a45a1d    # -0.858f
        -0x417ef9db    # -0.252f
        0x3eb22d0e    # 0.348f
        0x3e9db22d    # 0.308f
    .end array-data

    :array_14c
    .array-data 4
        -0x408ed917    # -0.942f
        -0x416e147b    # -0.285f
        0x3eb95810    # 0.362f
        0x3ecf5c29    # 0.405f
    .end array-data

    :array_158
    .array-data 4
        -0x407f5c29    # -1.005f
        -0x416c8b44    # -0.288f
        0x3eb5c28f    # 0.355f
        0x3eef9db2    # 0.468f
    .end array-data

    :array_164
    .array-data 4
        -0x4079db23    # -1.048f
        -0x41947ae1    # -0.23f
        0x3e947ae1    # 0.29f
        0x3ed1eb85    # 0.41f
    .end array-data

    :array_170
    .array-data 4
        -0x4076c8b4    # -1.072f
        -0x421eb852    # -0.11f
        0x3e2e147b    # 0.17f
        0x3e6147ae    # 0.22f
    .end array-data

    :array_17c
    .array-data 4
        -0x4075c28f    # -1.08f
        0x3ccccccd    # 0.025f
        0x3ccccccd    # 0.025f
        0x0
    .end array-data
.end method

.method private constructor <init>([F[F[B[III)V
    .registers 7

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->pos:[F

    .line 52
    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->norm:[F

    .line 53
    iput-object p3, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->mat:[B

    .line 54
    iput-object p4, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->tri:[I

    .line 55
    iput p5, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->vertexCount:I

    .line 56
    iput p6, p0, Lorg/lunaris/dolby/headtrack/HeadMesh;->triCount:I

    return-void
.end method

.method synthetic constructor <init>([F[F[B[IIILorg/lunaris/dolby/headtrack/HeadMesh-IA;)V
    .registers 8

    invoke-direct/range {p0 .. p6}, Lorg/lunaris/dolby/headtrack/HeadMesh;-><init>([F[F[B[III)V

    return-void
.end method

.method private static addEllipsoid(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;FFFFFFIII)V
    .registers 24

    move/from16 v0, p7

    move/from16 v1, p8

    .line 272
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    const/4 v3, 0x0

    move v4, v3

    :goto_8
    if-gt v4, v0, :cond_4d

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    int-to-double v7, v4

    mul-double/2addr v7, v5

    int-to-double v5, v0

    div-double/2addr v7, v5

    .line 275
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    .line 276
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    move v7, v3

    :goto_1e
    if-gt v7, v1, :cond_48

    const-wide v8, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v10, v7

    mul-double/2addr v10, v8

    int-to-double v8, v1

    div-double/2addr v10, v8

    mul-float v8, p4, v5

    .line 279
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v9, v12

    mul-float/2addr v8, v9

    add-float/2addr v8, p1

    mul-float v9, p5, v6

    add-float v9, p2, v9

    mul-float v12, p6, v5

    .line 281
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float/2addr v12, v10

    sub-float v10, p3, v12

    move/from16 v11, p9

    .line 282
    invoke-virtual {p0, v8, v9, v10, v11}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addVertex(FFFI)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1e

    :cond_48
    move/from16 v11, p9

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_4d
    add-int/lit8 p1, v1, 0x1

    move v4, v3

    :goto_50
    if-ge v4, v0, :cond_6b

    move v5, v3

    :goto_53
    if-ge v5, v1, :cond_68

    mul-int v6, v4, p1

    add-int/2addr v6, v2

    add-int/2addr v6, v5

    add-int/lit8 v7, v6, 0x1

    add-int v8, v6, p1

    add-int/lit8 v9, v8, 0x1

    .line 292
    invoke-virtual {p0, v6, v7, v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    .line 293
    invoke-virtual {p0, v7, v9, v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_53

    :cond_68
    add-int/lit8 v4, v4, 0x1

    goto :goto_50

    :cond_6b
    return-void
.end method

.method private static buildEar(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V
    .registers 24

    move-object/from16 v0, p0

    .line 118
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    const v2, 0x3efbe76d    # 0.492f

    mul-float v2, v2, p1

    const/4 v4, 0x0

    :goto_a
    const/16 v5, 0x16

    const/16 v6, 0xe

    const/4 v7, 0x0

    if-gt v4, v6, :cond_fb

    int-to-float v6, v4

    const/high16 v8, 0x41600000    # 14.0f

    div-float/2addr v6, v8

    float-to-double v8, v6

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v8, v10

    double-to-float v8, v8

    float-to-double v8, v8

    .line 128
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    .line 129
    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    const/4 v9, 0x0

    :goto_29
    if-gt v9, v5, :cond_f5

    const-wide v11, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v13, v9

    mul-double/2addr v13, v11

    const-wide/high16 v11, 0x4036000000000000L    # 22.0

    div-double/2addr v13, v11

    double-to-float v11, v13

    float-to-double v11, v11

    .line 133
    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v13, v13

    .line 134
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    cmpl-float v12, v13, v7

    if-ltz v12, :cond_49

    const v12, 0x3e3020c5    # 0.172f

    goto :goto_4c

    :cond_49
    const v12, 0x3e178d50    # 0.148f

    :goto_4c
    cmpl-float v14, v11, v7

    if-ltz v14, :cond_54

    const v14, 0x3de978d5    # 0.114f

    goto :goto_57

    :cond_54
    const v14, 0x3d9374bc    # 0.072f

    :goto_57
    const v15, 0x3df5c28f    # 0.12f

    mul-float/2addr v15, v13

    const v16, 0x3f666666    # 0.9f

    add-float v15, v15, v16

    mul-float/2addr v14, v15

    const v15, -0x4119999a    # -0.45f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 140
    invoke-static {v15, v3, v11}, Lorg/lunaris/dolby/headtrack/HeadMesh;->smoothstep(FFF)F

    move-result v15

    const v17, 0x3d54fdf4    # 0.052f

    mul-float v15, v15, v17

    const v17, 0x3d449ba6    # 0.048f

    add-float v15, v15, v17

    const v5, 0x3ef5c28f    # 0.48f

    const v7, 0x3e19999a    # 0.15f

    .line 141
    invoke-static {v6, v5, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh;->gauss(FFF)F

    move-result v5

    const v7, 0x3c83126f    # 0.016f

    mul-float/2addr v5, v7

    const v7, 0x3eb33333    # 0.35f

    mul-float v19, v13, v7

    move/from16 v20, v7

    add-float v7, v11, v19

    const v3, -0x41666666    # -0.3f

    move/from16 v21, v1

    const v1, 0x3f333333    # 0.7f

    invoke-static {v3, v1, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh;->smoothstep(FFF)F

    move-result v1

    mul-float/2addr v5, v1

    const v1, 0x3f1eb852    # 0.62f

    const/high16 v3, 0x3f800000    # 1.0f

    .line 142
    invoke-static {v1, v3, v6}, Lorg/lunaris/dolby/headtrack/HeadMesh;->smoothstep(FFF)F

    move-result v1

    const v7, -0x437ced91    # -0.016f

    mul-float/2addr v1, v7

    neg-float v7, v13

    move/from16 v19, v3

    const/4 v3, 0x0

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float v7, v7, v20

    sub-float v3, v19, v7

    mul-float/2addr v1, v3

    mul-float/2addr v12, v10

    mul-float/2addr v12, v13

    mul-float/2addr v14, v10

    mul-float/2addr v14, v11

    const v3, 0x3f7c28f6    # 0.985f

    mul-float v7, v12, v3

    const v11, 0x3e2e147b    # 0.17f

    mul-float v13, v14, v11

    sub-float/2addr v7, v13

    mul-float/2addr v12, v11

    mul-float/2addr v14, v3

    add-float/2addr v12, v14

    const v3, 0x3d3c6a7f    # 0.046f

    const/high16 v19, 0x3f800000    # 1.0f

    sub-float v11, v19, v8

    mul-float/2addr v11, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v11, v3

    mul-float/2addr v15, v10

    add-float/2addr v11, v15

    add-float/2addr v11, v5

    add-float/2addr v11, v1

    const v1, 0x3e0f5c29    # 0.14f

    cmpg-float v3, v6, v1

    if-gez v3, :cond_dd

    div-float v1, v6, v1

    mul-float/2addr v11, v1

    :cond_dd
    mul-float v11, v11, p1

    add-float/2addr v11, v2

    const v1, -0x438a3d71    # -0.015f

    add-float/2addr v7, v1

    const v1, 0x3d3851ec    # 0.045f

    add-float/2addr v12, v1

    const/4 v1, 0x1

    .line 152
    invoke-virtual {v0, v11, v7, v12, v1}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addVertex(FFFI)V

    add-int/lit8 v9, v9, 0x1

    move/from16 v1, v21

    const/16 v5, 0x16

    const/4 v7, 0x0

    goto/16 :goto_29

    :cond_f5
    move/from16 v21, v1

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_a

    :cond_fb
    move/from16 v21, v1

    const/4 v1, 0x0

    :goto_fe
    if-ge v1, v6, :cond_12b

    const/4 v2, 0x0

    const/16 v3, 0x16

    :goto_103
    if-ge v2, v3, :cond_126

    mul-int/lit8 v4, v1, 0x17

    add-int v4, v21, v4

    add-int/2addr v4, v2

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v7, v4, 0x17

    add-int/lit8 v8, v4, 0x18

    const/16 v18, 0x0

    cmpl-float v9, p1, v18

    if-lez v9, :cond_11d

    .line 164
    invoke-virtual {v0, v4, v5, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    .line 165
    invoke-virtual {v0, v5, v8, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    goto :goto_123

    .line 167
    :cond_11d
    invoke-virtual {v0, v4, v7, v5}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    .line 168
    invoke-virtual {v0, v5, v7, v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    :goto_123
    add-int/lit8 v2, v2, 0x1

    goto :goto_103

    :cond_126
    const/16 v18, 0x0

    add-int/lit8 v1, v1, 0x1

    goto :goto_fe

    :cond_12b
    return-void
.end method

.method private static buildOvalHead(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;)I
    .registers 14

    .line 75
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    const/4 v1, 0x0

    move v2, v1

    :goto_4
    const/16 v3, 0x2c

    const/16 v4, 0x2a

    if-gt v2, v4, :cond_4a

    int-to-float v4, v2

    const/high16 v5, 0x42280000    # 42.0f

    div-float/2addr v4, v5

    .line 79
    invoke-static {v4}, Lorg/lunaris/dolby/headtrack/HeadMesh;->sampleProfile(F)[F

    move-result-object v4

    .line 80
    aget v5, v4, v1

    const/4 v6, 0x1

    .line 81
    aget v6, v4, v6

    const/4 v7, 0x2

    .line 82
    aget v7, v4, v7

    const/4 v8, 0x3

    .line 83
    aget v4, v4, v8

    add-float v8, v6, v7

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float/2addr v8, v9

    sub-float/2addr v7, v6

    mul-float/2addr v7, v9

    move v6, v1

    :goto_25
    if-gt v6, v3, :cond_47

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v11, v6

    mul-double/2addr v11, v9

    const-wide/high16 v9, 0x4046000000000000L    # 44.0

    div-double/2addr v11, v9

    double-to-float v9, v11

    float-to-double v9, v9

    .line 90
    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v11, v11

    .line 91
    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float/2addr v11, v4

    mul-float/2addr v9, v7

    sub-float v9, v8, v9

    .line 96
    invoke-virtual {p0, v11, v5, v9, v1}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addVertex(FFFI)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    :cond_47
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4a
    move v2, v1

    :goto_4b
    if-ge v2, v4, :cond_66

    move v5, v1

    :goto_4e
    if-ge v5, v3, :cond_63

    mul-int/lit8 v6, v2, 0x2d

    add-int/2addr v6, v0

    add-int/2addr v6, v5

    add-int/lit8 v7, v6, 0x1

    add-int/lit8 v8, v6, 0x2d

    add-int/lit8 v9, v6, 0x2e

    .line 107
    invoke-virtual {p0, v6, v7, v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    .line 108
    invoke-virtual {p0, v7, v9, v8}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_4e

    :cond_63
    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    .line 111
    :cond_66
    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    return p0
.end method

.method private static buildTwsEarbud(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V
    .registers 29

    move/from16 v10, p1

    const v0, 0x3f0e5604    # 0.556f

    mul-float v11, v10, v0

    const v0, 0x3d449ba6    # 0.048f

    mul-float/2addr v0, v10

    sub-float v1, v11, v0

    const/16 v8, 0xe

    const/4 v9, 0x3

    const v2, -0x42fced92    # -0.031999998f

    const v3, 0x3bc49ba4    # 0.005999999f

    const v4, 0x3d4ccccd    # 0.05f

    const v5, 0x3d3c6a7f    # 0.046f

    const v6, 0x3d3c6a7f    # 0.046f

    const/16 v7, 0xa

    move-object/from16 v0, p0

    .line 185
    invoke-static/range {v0 .. v9}, Lorg/lunaris/dolby/headtrack/HeadMesh;->addEllipsoid(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;FFFFFFIII)V

    const v0, 0x3c03126f    # 0.008f

    mul-float/2addr v0, v10

    add-float v1, v11, v0

    const/16 v8, 0x12

    const/4 v9, 0x2

    const v3, 0x3cd4fdf4    # 0.026f

    const v4, 0x3d656042    # 0.056f

    const v5, 0x3d9374bc    # 0.072f

    const v6, 0x3d83126f    # 0.064f

    const/16 v7, 0xe

    move-object/from16 v0, p0

    .line 189
    invoke-static/range {v0 .. v9}, Lorg/lunaris/dolby/headtrack/HeadMesh;->addEllipsoid(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;FFFFFFIII)V

    const v0, 0x3d54fdf4    # 0.052f

    mul-float/2addr v0, v10

    add-float v1, v11, v0

    const/16 v8, 0xe

    const/4 v9, 0x4

    const v2, -0x433b645b    # -0.023999998f

    const v3, 0x3d03126e    # 0.031999998f

    const v4, 0x3c9374bc    # 0.018f

    const v5, 0x3d0b4396    # 0.034f

    const v6, 0x3cf5c28f    # 0.03f

    const/16 v7, 0x8

    move-object/from16 v0, p0

    .line 193
    invoke-static/range {v0 .. v9}, Lorg/lunaris/dolby/headtrack/HeadMesh;->addEllipsoid(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;FFFFFFIII)V

    .line 199
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    neg-float v2, v10

    const v3, 0x3d0f5c29    # 0.035f

    mul-float/2addr v2, v3

    mul-float v3, v2, v2

    const v4, 0x3f7beb9e

    add-float/2addr v3, v4

    const v4, 0x3c6bedfa    # 0.0144f

    add-float/2addr v3, v4

    float-to-double v3, v3

    .line 203
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    div-float/2addr v2, v3

    const v4, -0x40820c4a    # -0.992f

    div-float/2addr v4, v3

    const v5, -0x420a3d71    # -0.12f

    div-float/2addr v5, v3

    mul-float v3, v10, v2

    const/4 v6, 0x0

    mul-float v7, v4, v6

    add-float/2addr v3, v7

    mul-float v7, v5, v6

    add-float/2addr v3, v7

    mul-float v7, v3, v2

    sub-float v7, v10, v7

    mul-float v8, v3, v4

    sub-float v8, v6, v8

    mul-float/2addr v3, v5

    sub-float/2addr v6, v3

    mul-float v3, v7, v7

    mul-float v9, v8, v8

    add-float/2addr v3, v9

    mul-float v9, v6, v6

    add-float/2addr v3, v9

    float-to-double v12, v3

    .line 210
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v3, v12

    div-float/2addr v7, v3

    div-float/2addr v8, v3

    div-float/2addr v6, v3

    mul-float v3, v4, v6

    mul-float v9, v5, v8

    sub-float/2addr v3, v9

    mul-float v9, v5, v7

    mul-float v12, v2, v6

    sub-float/2addr v9, v12

    mul-float v12, v2, v8

    mul-float v13, v4, v7

    sub-float/2addr v12, v13

    const v13, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v10, v13

    add-float/2addr v11, v10

    const/4 v13, 0x0

    :goto_ba
    const/16 v14, 0x10

    if-gt v13, v14, :cond_1b7

    int-to-float v15, v13

    const/high16 v16, 0x41800000    # 16.0f

    div-float v15, v15, v16

    const v16, 0x3e6978d5    # 0.228f

    mul-float v16, v16, v15

    const v17, 0x3da3d70a    # 0.08f

    cmpg-float v18, v15, v17

    const-wide/high16 v19, 0x3fe0000000000000L    # 0.5

    const-wide v21, 0x400921fb54442d18L    # Math.PI

    if-gez v18, :cond_102

    div-float v10, v15, v17

    move/from16 v23, v15

    float-to-double v14, v10

    mul-double v14, v14, v21

    mul-double v14, v14, v19

    move v10, v1

    move/from16 v24, v2

    .line 228
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v2

    const v17, 0x3f147ae1    # 0.58f

    add-float v1, v1, v17

    const v19, 0x3d0b4396    # 0.034f

    mul-float v1, v1, v19

    .line 229
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v14, v14

    mul-float/2addr v14, v2

    add-float v14, v14, v17

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v14, v2

    goto :goto_13d

    :cond_102
    move v10, v1

    move/from16 v24, v2

    move/from16 v23, v15

    const v1, 0x3f6147ae    # 0.88f

    cmpg-float v2, v23, v1

    const v14, 0x3cdd2f1b    # 0.027f

    const v15, 0x3cbc6a7f    # 0.023f

    if-gtz v2, :cond_129

    sub-float v1, v23, v17

    const v2, 0x3f4ccccd    # 0.8f

    div-float/2addr v1, v2

    const v2, 0x3cfdf3b6    # 0.031f

    .line 232
    invoke-static {v2, v15, v1}, Lorg/lunaris/dolby/headtrack/HeadMesh;->lerp(FFF)F

    move-result v2

    const v15, 0x3d178d50    # 0.037f

    .line 233
    invoke-static {v15, v14, v1}, Lorg/lunaris/dolby/headtrack/HeadMesh;->lerp(FFF)F

    move-result v14

    goto :goto_13c

    :cond_129
    sub-float v1, v23, v1

    const v2, 0x3df5c28f    # 0.12f

    div-float/2addr v1, v2

    float-to-double v1, v1

    mul-double v1, v1, v21

    mul-double v1, v1, v19

    .line 236
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v2, v1, v15

    mul-float/2addr v14, v1

    :goto_13c
    move v1, v2

    :goto_13d
    const v2, 0x3f547ae1    # 0.83f

    cmpl-float v2, v23, v2

    if-ltz v2, :cond_14d

    const v2, 0x3f70a3d7    # 0.94f

    cmpg-float v2, v23, v2

    if-gtz v2, :cond_14d

    const/4 v2, 0x4

    goto :goto_14e

    :cond_14d
    const/4 v2, 0x2

    :goto_14e
    mul-float v15, v24, v16

    add-float/2addr v15, v11

    const v17, -0x42820c4a    # -0.062f

    mul-float v19, v4, v16

    add-float v19, v19, v17

    const v17, 0x3cf5c290    # 0.030000001f

    mul-float v16, v16, v5

    add-float v16, v16, v17

    move/from16 v17, v1

    move/from16 v20, v3

    const/4 v1, 0x0

    :goto_164
    const/16 v3, 0x10

    if-gt v1, v3, :cond_1ac

    const-wide v21, 0x401921fb54442d18L    # 6.283185307179586

    move/from16 v23, v4

    int-to-double v3, v1

    mul-double v3, v3, v21

    const-wide/high16 v21, 0x4030000000000000L    # 16.0

    div-double v3, v3, v21

    double-to-float v3, v3

    float-to-double v3, v3

    move-wide/from16 v21, v3

    .line 248
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    move/from16 v25, v3

    .line 249
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v4, v17, v25

    mul-float v21, v7, v4

    add-float v21, v15, v21

    mul-float/2addr v3, v14

    mul-float v22, v20, v3

    move/from16 v25, v1

    add-float v1, v21, v22

    mul-float v21, v8, v4

    add-float v21, v19, v21

    mul-float v22, v9, v3

    move/from16 v26, v3

    add-float v3, v21, v22

    mul-float/2addr v4, v6

    add-float v4, v16, v4

    mul-float v21, v12, v26

    add-float v4, v4, v21

    .line 253
    invoke-virtual {v0, v1, v3, v4, v2}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addVertex(FFFI)V

    add-int/lit8 v1, v25, 0x1

    move/from16 v4, v23

    goto :goto_164

    :cond_1ac
    move/from16 v23, v4

    add-int/lit8 v13, v13, 0x1

    move v1, v10

    move/from16 v3, v20

    move/from16 v2, v24

    goto/16 :goto_ba

    :cond_1b7
    move v10, v1

    move v3, v14

    const/4 v1, 0x0

    :goto_1ba
    if-ge v1, v3, :cond_1d5

    const/4 v2, 0x0

    :goto_1bd
    if-ge v2, v3, :cond_1d2

    mul-int/lit8 v4, v1, 0x11

    add-int/2addr v4, v10

    add-int/2addr v4, v2

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v6, v4, 0x11

    add-int/lit8 v7, v4, 0x12

    .line 264
    invoke-virtual {v0, v4, v6, v5}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    .line 265
    invoke-virtual {v0, v5, v6, v7}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->addTri(III)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1bd

    :cond_1d2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1ba

    :cond_1d5
    return-void
.end method

.method private static catmullRom(FFFFF)F
    .registers 11

    mul-float v0, p4, p4

    mul-float v1, v0, p4

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, p1, v2

    neg-float v4, p0

    add-float v5, v4, p2

    mul-float/2addr v5, p4

    add-float/2addr v3, v5

    mul-float/2addr p0, v2

    const/high16 p4, 0x40a00000    # 5.0f

    mul-float/2addr p4, p1

    sub-float/2addr p0, p4

    const/high16 p4, 0x40800000    # 4.0f

    mul-float/2addr p4, p2

    add-float/2addr p0, p4

    sub-float/2addr p0, p3

    mul-float/2addr p0, v0

    add-float/2addr v3, p0

    const/high16 p0, 0x40400000    # 3.0f

    mul-float/2addr p1, p0

    add-float/2addr v4, p1

    mul-float/2addr p2, p0

    sub-float/2addr v4, p2

    add-float/2addr v4, p3

    mul-float/2addr v4, v1

    add-float/2addr v3, v4

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr v3, p0

    return v3
.end method

.method public static create()Lorg/lunaris/dolby/headtrack/HeadMesh;
    .registers 5

    .line 60
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;-><init>(Lorg/lunaris/dolby/headtrack/HeadMesh-IA;)V

    .line 61
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadMesh;->buildOvalHead(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;)I

    move-result v1

    const/high16 v2, -0x40800000    # -1.0f

    .line 62
    invoke-static {v0, v2}, Lorg/lunaris/dolby/headtrack/HeadMesh;->buildEar(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 63
    invoke-static {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadMesh;->buildEar(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V

    .line 64
    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->vc:I

    .line 66
    invoke-static {v0, v2}, Lorg/lunaris/dolby/headtrack/HeadMesh;->buildTwsEarbud(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V

    .line 67
    invoke-static {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadMesh;->buildTwsEarbud(Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;F)V

    .line 68
    invoke-virtual {v0, v1, v4}, Lorg/lunaris/dolby/headtrack/HeadMesh$Builder;->finish(II)Lorg/lunaris/dolby/headtrack/HeadMesh;

    move-result-object v0

    return-object v0
.end method

.method private static gauss(FFF)F
    .registers 5

    sub-float/2addr p0, p1

    div-float/2addr p0, p2

    float-to-double p0, p0

    const-wide/high16 v0, -0x4020000000000000L    # -0.5

    mul-double/2addr v0, p0

    mul-double/2addr v0, p0

    .line 324
    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private static lerp(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    return p0
.end method

.method private static sampleProfile(F)[F
    .registers 13

    .line 299
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadMesh;->PROFILE:[[F

    array-length v0, v0

    add-int/lit8 v1, v0, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 300
    invoke-static {p0, v3, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    int-to-float v2, v1

    mul-float/2addr p0, v2

    float-to-int v2, p0

    add-int/lit8 v0, v0, -0x2

    .line 301
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v2, v0

    sub-float/2addr p0, v2

    add-int/lit8 v2, v0, -0x1

    const/4 v4, 0x0

    .line 303
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v5, v0, 0x1

    .line 304
    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v5

    add-int/lit8 v6, v0, 0x2

    .line 305
    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v6, 0x4

    .line 306
    new-array v7, v6, [F

    :goto_2d
    if-ge v4, v6, :cond_4a

    .line 308
    sget-object v8, Lorg/lunaris/dolby/headtrack/HeadMesh;->PROFILE:[[F

    aget-object v9, v8, v2

    aget v9, v9, v4

    aget-object v10, v8, v0

    aget v10, v10, v4

    aget-object v11, v8, v5

    aget v11, v11, v4

    aget-object v8, v8, v1

    aget v8, v8, v4

    invoke-static {v9, v10, v11, v8, p0}, Lorg/lunaris/dolby/headtrack/HeadMesh;->catmullRom(FFFFF)F

    move-result v8

    aput v8, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    :cond_4a
    const/4 p0, 0x3

    .line 310
    aget v0, v7, p0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_53

    aput v3, v7, p0

    :cond_53
    return-object v7
.end method

.method private static smoothstep(FFF)F
    .registers 3

    sub-float/2addr p2, p0

    sub-float/2addr p1, p0

    div-float/2addr p2, p1

    const/4 p0, 0x0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 328
    invoke-static {p2, p0, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    mul-float p1, p0, p0

    const/high16 p2, 0x40000000    # 2.0f

    mul-float/2addr p0, p2

    const/high16 p2, 0x40400000    # 3.0f

    sub-float/2addr p2, p0

    mul-float/2addr p1, p2

    return p1
.end method
