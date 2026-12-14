.class public final Lorg/lunaris/dolby/headtrack/ChannelLayout;
.super Ljava/lang/Object;
.source "ChannelLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;
    }
.end annotation


# static fields
.field public static final BIT_BL:J = 0x10L

.field public static final BIT_BR:J = 0x20L

.field public static final BIT_FC:J = 0x4L

.field public static final BIT_FL:J = 0x1L

.field public static final BIT_FR:J = 0x2L

.field public static final BIT_LFE:J = 0x8L

.field public static final BIT_SL:J = 0x200L

.field public static final BIT_SR:J = 0x400L

.field public static final BIT_TBC:J = 0x10000L

.field public static final BIT_TBL:J = 0x8000L

.field public static final BIT_TBR:J = 0x20000L

.field public static final BIT_TFC:J = 0x2000L

.field public static final BIT_TFL:J = 0x1000L

.field public static final BIT_TFR:J = 0x4000L

.field public static final BIT_TSL:J = 0x40000L

.field public static final BIT_TSR:J = 0x80000L

.field private static final EXTRA_HEIGHTS:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

.field public static final MASK_7_1_4:J = 0x2d63fL

.field public static final REFERENCE_7_1_4:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

.field public static final TIER_BED:I = 0x0

.field public static final TIER_HEIGHT:I = 0x1

.field public static final TIER_LFE:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .registers 23

    const/16 v0, 0xc

    .line 73
    new-array v0, v0, [Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    new-instance v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-wide/16 v2, 0x1

    const-string v4, "L"

    const-string v5, "\u5de6\u524d"

    const-string v6, "Front Left"

    const/high16 v7, -0x3e100000    # -30.0f

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v10}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v11, 0x0

    const/4 v12, 0x1

    const-wide/16 v4, 0x4

    const-string v6, "C"

    const-string v7, "\u4e2d\u7f6e"

    const-string v8, "Center"

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v12}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v12, 0x0

    const/4 v13, 0x1

    const-wide/16 v5, 0x2

    const-string v7, "R"

    const-string v8, "\u53f3\u524d"

    const-string v9, "Front Right"

    const/high16 v10, 0x41f00000    # 30.0f

    const/4 v11, 0x0

    invoke-direct/range {v4 .. v13}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v3, 0x2

    aput-object v4, v0, v3

    new-instance v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v13, 0x2

    const/4 v14, 0x1

    const-wide/16 v6, 0x8

    const-string v8, "LFE"

    const-string v9, "\u4f4e\u97f3\u70ae"

    const-string v10, "Subwoofer (LFE)"

    const/high16 v12, -0x3e600000    # -20.0f

    invoke-direct/range {v5 .. v14}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v4, 0x3

    aput-object v5, v0, v4

    new-instance v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v14, 0x0

    const/4 v15, 0x1

    const-wide/16 v7, 0x200

    const-string v9, "Ls"

    const-string v10, "\u5de6\u4fa7\u73af\u7ed5"

    const-string v11, "Side Left"

    const/high16 v12, -0x3d420000    # -95.0f

    const/4 v13, 0x0

    invoke-direct/range {v6 .. v15}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v5, 0x4

    aput-object v6, v0, v5

    new-instance v7, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v15, 0x0

    const/16 v16, 0x1

    const-wide/16 v8, 0x400

    const-string v10, "Rs"

    const-string v11, "\u53f3\u4fa7\u73af\u7ed5"

    const-string v12, "Side Right"

    const/high16 v13, 0x42be0000    # 95.0f

    const/4 v14, 0x0

    invoke-direct/range {v7 .. v16}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v6, 0x5

    aput-object v7, v0, v6

    new-instance v8, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v16, 0x0

    const/16 v17, 0x1

    const-wide/16 v9, 0x10

    const-string v11, "Lb"

    const-string v12, "\u5de6\u540e\u73af\u7ed5"

    const-string v13, "Back Left"

    const/high16 v14, -0x3cf60000    # -138.0f

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v17}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v6, 0x6

    aput-object v8, v0, v6

    new-instance v9, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v17, 0x0

    const/16 v18, 0x1

    const-wide/16 v10, 0x20

    const-string v12, "Rb"

    const-string v13, "\u53f3\u540e\u73af\u7ed5"

    const-string v14, "Back Right"

    const/high16 v15, 0x430a0000    # 138.0f

    const/16 v16, 0x0

    invoke-direct/range {v9 .. v18}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/4 v6, 0x7

    aput-object v9, v0, v6

    new-instance v10, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v19, 0x1

    const-wide/16 v11, 0x1000

    const-string v13, "TFL"

    const-string v14, "\u5de6\u524d\u5929\u7a7a"

    const-string v15, "Top Front Left"

    const/high16 v16, -0x3dd80000    # -42.0f

    const/high16 v17, 0x42280000    # 42.0f

    invoke-direct/range {v10 .. v19}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/16 v6, 0x8

    aput-object v10, v0, v6

    new-instance v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v20, 0x1

    const-wide/16 v12, 0x4000

    const-string v14, "TFR"

    const-string v15, "\u53f3\u524d\u5929\u7a7a"

    const-string v16, "Top Front Right"

    const/high16 v18, 0x42280000    # 42.0f

    invoke-direct/range {v11 .. v20}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/16 v6, 0x9

    aput-object v11, v0, v6

    new-instance v12, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v21, 0x1

    const-wide/32 v13, 0x8000

    const-string v15, "TBL"

    const-string v16, "\u5de6\u540e\u5929\u7a7a"

    const-string v17, "Top Back Left"

    const/high16 v18, -0x3cf90000    # -135.0f

    const/high16 v19, 0x42280000    # 42.0f

    invoke-direct/range {v12 .. v21}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/16 v6, 0xa

    aput-object v12, v0, v6

    new-instance v13, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v22, 0x1

    const-wide/32 v14, 0x20000

    const-string v16, "TBR"

    const-string v17, "\u53f3\u540e\u5929\u7a7a"

    const-string v18, "Top Back Right"

    const/high16 v19, 0x43070000    # 135.0f

    const/high16 v20, 0x42280000    # 42.0f

    invoke-direct/range {v13 .. v22}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    const/16 v6, 0xb

    aput-object v13, v0, v6

    sput-object v0, Lorg/lunaris/dolby/headtrack/ChannelLayout;->REFERENCE_7_1_4:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 88
    new-array v0, v5, [Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    new-instance v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v13, 0x1

    const/4 v14, 0x1

    const-wide/16 v6, 0x2000

    const-string v8, "TFC"

    const-string v9, "\u6b63\u524d\u5929\u7a7a"

    const-string v10, "Top Front Center"

    const/4 v11, 0x0

    const/high16 v12, 0x42340000    # 45.0f

    invoke-direct/range {v5 .. v14}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    aput-object v5, v0, v2

    new-instance v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/4 v15, 0x1

    const-wide/32 v7, 0x10000

    const-string v9, "TBC"

    const-string v10, "\u6b63\u540e\u5929\u7a7a"

    const-string v11, "Top Back Center"

    const/high16 v12, 0x43340000    # 180.0f

    const/high16 v13, 0x42340000    # 45.0f

    invoke-direct/range {v6 .. v15}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    aput-object v6, v0, v1

    new-instance v7, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v16, 0x1

    const-wide/32 v8, 0x40000

    const-string v10, "TSL"

    const-string v11, "\u5de6\u4fa7\u5929\u7a7a"

    const-string v12, "Top Side Left"

    const/high16 v13, -0x3d4c0000    # -90.0f

    const/high16 v14, 0x42340000    # 45.0f

    invoke-direct/range {v7 .. v16}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    aput-object v7, v0, v3

    new-instance v8, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    const/16 v17, 0x1

    const-wide/32 v9, 0x80000

    const-string v11, "TSR"

    const-string v12, "\u53f3\u4fa7\u5929\u7a7a"

    const-string v13, "Top Side Right"

    const/high16 v14, 0x42b40000    # 90.0f

    const/high16 v15, 0x42340000    # 45.0f

    invoke-direct/range {v8 .. v17}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    aput-object v8, v0, v4

    sput-object v0, Lorg/lunaris/dolby/headtrack/ChannelLayout;->EXTRA_HEIGHTS:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static facePitchDeg(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)F
    .registers 2

    const/high16 v0, 0x42340000    # 45.0f

    .line 160
    iget p0, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->elevationDeg:F

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v0, -0x3dcc0000    # -45.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static faceYawDeg(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)F
    .registers 3

    .line 152
    iget p0, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->azimuthDeg:F

    neg-float p0, p0

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p0, v0

    const/high16 v1, 0x43340000    # 180.0f

    cmpl-float v1, p0, v1

    if-lez v1, :cond_d

    sub-float/2addr p0, v0

    :cond_d
    const/high16 v1, -0x3ccc0000    # -180.0f

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_14

    add-float/2addr p0, v0

    :cond_14
    return p0
.end method

.method public static fromMask(J)Ljava/util/List;
    .registers 31
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;",
            ">;"
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_16

    const/16 v2, 0x1e

    ushr-long v5, p0, v2

    const-wide/16 v7, 0x3

    and-long/2addr v5, v7

    cmp-long v2, v5, v0

    if-eqz v2, :cond_14

    goto :goto_16

    :cond_14
    move v2, v3

    goto :goto_17

    :cond_16
    :goto_16
    move v2, v4

    :goto_17
    if-eqz v2, :cond_1d

    const-wide/32 v5, 0x2d63f

    goto :goto_22

    :cond_1d
    const-wide/32 v5, 0x3fffffff

    and-long v5, p0, v5

    :goto_22
    if-nez v2, :cond_34

    const-wide/16 v7, 0x30

    and-long/2addr v7, v5

    cmp-long v2, v7, v0

    if-eqz v2, :cond_34

    const-wide/16 v7, 0x600

    and-long/2addr v7, v5

    cmp-long v2, v7, v0

    if-nez v2, :cond_34

    move v2, v4

    goto :goto_35

    :cond_34
    move v2, v3

    .line 109
    :goto_35
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xe

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 110
    sget-object v8, Lorg/lunaris/dolby/headtrack/ChannelLayout;->REFERENCE_7_1_4:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    array-length v9, v8

    move v10, v3

    :goto_40
    if-ge v10, v9, :cond_b9

    aget-object v11, v8, v10

    .line 111
    iget-wide v12, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    and-long/2addr v12, v5

    cmp-long v12, v12, v0

    if-eqz v12, :cond_4d

    move v12, v4

    goto :goto_4e

    :cond_4d
    move v12, v3

    :goto_4e
    if-eqz v2, :cond_ab

    .line 112
    iget-wide v13, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v15, 0x10

    cmp-long v13, v13, v15

    if-eqz v13, :cond_60

    iget-wide v13, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v17, 0x20

    cmp-long v13, v13, v17

    if-nez v13, :cond_ab

    .line 113
    :cond_60
    iget-wide v12, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    cmp-long v12, v12, v15

    if-nez v12, :cond_69

    const/high16 v12, -0x3d240000    # -110.0f

    goto :goto_6b

    :cond_69
    const/high16 v12, 0x42dc0000    # 110.0f

    :goto_6b
    move/from16 v23, v12

    .line 114
    new-instance v17, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    iget-wide v12, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    move-wide/from16 v27, v0

    iget-wide v0, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    cmp-long v0, v0, v15

    if-nez v0, :cond_7c

    const-string v0, "Ls"

    goto :goto_7e

    :cond_7c
    const-string v0, "Rs"

    :goto_7e
    move-object/from16 v20, v0

    .line 115
    iget-wide v0, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    cmp-long v0, v0, v15

    if-nez v0, :cond_89

    const-string v0, "\u5de6\u73af\u7ed5"

    goto :goto_8b

    :cond_89
    const-string v0, "\u53f3\u73af\u7ed5"

    :goto_8b
    move-object/from16 v21, v0

    .line 116
    iget-wide v0, v11, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    cmp-long v0, v0, v15

    if-nez v0, :cond_96

    const-string v0, "Surround Left"

    goto :goto_98

    :cond_96
    const-string v0, "Surround Right"

    :goto_98
    move-object/from16 v22, v0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v24, 0x0

    move-wide/from16 v18, v12

    invoke-direct/range {v17 .. v26}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    move-object/from16 v0, v17

    .line 114
    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b4

    :cond_ab
    move-wide/from16 v27, v0

    .line 119
    invoke-virtual {v11, v12}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->withActive(Z)Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    move-result-object v0

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_b4
    add-int/lit8 v10, v10, 0x1

    move-wide/from16 v0, v27

    goto :goto_40

    :cond_b9
    move-wide/from16 v27, v0

    .line 122
    sget-object v0, Lorg/lunaris/dolby/headtrack/ChannelLayout;->EXTRA_HEIGHTS:[Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    array-length v1, v0

    :goto_be
    if-ge v3, v1, :cond_d3

    aget-object v2, v0, v3

    .line 123
    iget-wide v8, v2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    and-long/2addr v8, v5

    cmp-long v8, v8, v27

    if-eqz v8, :cond_d0

    invoke-virtual {v2, v4}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->withActive(Z)Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_d0
    add-int/lit8 v3, v3, 0x1

    goto :goto_be

    :cond_d3
    return-object v7
.end method

.method public static layoutLabel(J)Ljava/lang/String;
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    .line 130
    const-string v3, "7.1.4"

    if-nez v2, :cond_9

    return-object v3

    :cond_9
    const/16 v2, 0x1e

    ushr-long v4, p0, v2

    const-wide/16 v6, 0x3

    and-long/2addr v4, v6

    cmp-long v0, v4, v0

    const-wide/32 v1, 0x3fffffff

    if-eqz v0, :cond_31

    and-long/2addr p0, v1

    .line 132
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    if-lez p0, :cond_30

    .line 133
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "ch"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_30
    return-object v3

    :cond_31
    and-long v0, p0, v1

    .line 136
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v0

    if-gtz v0, :cond_3a

    return-object v3

    :cond_3a
    const-wide/32 v1, 0x800008

    and-long/2addr v1, p0

    .line 138
    invoke-static {v1, v2}, Ljava/lang/Long;->bitCount(J)I

    move-result v1

    const-wide/32 v2, 0xff800

    and-long/2addr p0, v2

    .line 139
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    sub-int p1, v0, v1

    sub-int/2addr p1, p0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_53

    .line 141
    const-string p0, "1.0"

    return-object p0

    .line 142
    :cond_53
    const-string v0, "."

    if-lez p0, :cond_64

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_66

    :cond_64
    const-string p0, ""

    :goto_66
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static lockable(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)Z
    .registers 2

    if-eqz p0, :cond_9

    .line 147
    iget p0, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method public static tierCounts(J)[I
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_17

    const/16 v2, 0x1e

    ushr-long v2, p0, v2

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    cmp-long v0, v2, v0

    if-eqz v0, :cond_12

    goto :goto_17

    :cond_12
    const-wide/32 v0, 0x3fffffff

    and-long/2addr p0, v0

    goto :goto_1a

    :cond_17
    :goto_17
    const-wide/32 p0, 0x2d63f

    :goto_1a
    const-wide/32 v0, 0x800008

    and-long/2addr v0, p0

    .line 165
    invoke-static {v0, v1}, Ljava/lang/Long;->bitCount(J)I

    move-result v0

    const-wide/32 v1, 0xff800

    and-long/2addr v1, p0

    .line 166
    invoke-static {v1, v2}, Ljava/lang/Long;->bitCount(J)I

    move-result v1

    .line 167
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    sub-int/2addr p0, v0

    sub-int/2addr p0, v1

    const/4 p1, 0x0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 168
    filled-new-array {p0, v0, v1}, [I

    move-result-object p0

    return-object p0
.end method
