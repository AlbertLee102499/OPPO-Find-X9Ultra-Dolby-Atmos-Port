.class public final Lorg/lunaris/dolby/fix/LevelerTuning;
.super Ljava/lang/Object;
.source "LevelerTuning.java"


# static fields
.field static final AMOUNT:I = 0x1

.field public static final DEFAULT:I = 0x3

.field static final IN:I = 0x2

.field static final LEVEL:I = 0x0

.field static final LEVELS:[[I

.field static final OTHERS:I = 0x4

.field static final PORTS:[I

.field static final SPEAKER:I = 0x3

.field static final VIDEO:I = 0x1

.field static final VIDEO_SPEAKER:I = -0x9

.field static final VOLMAX:[[I


# direct methods
.method static constructor <clinit>()V
    .registers 11

    const/16 v0, -0x63

    const/16 v1, -0x55

    const/4 v2, 0x0

    const/16 v3, -0xa8

    .line 27
    filled-new-array {v2, v2, v3, v0, v1}, [I

    move-result-object v0

    const/16 v1, -0x49

    const/16 v3, -0x3d

    const/4 v4, 0x1

    const/16 v5, -0xa0

    filled-new-array {v4, v4, v5, v1, v3}, [I

    move-result-object v1

    const/16 v3, -0x2e

    const/16 v4, -0x21

    const/4 v5, 0x3

    const/16 v6, -0x98

    filled-new-array {v5, v5, v6, v3, v4}, [I

    move-result-object v3

    const/16 v4, -0x13

    const/16 v6, -0xa

    const/4 v7, 0x6

    const/4 v8, 0x4

    const/16 v9, -0x94

    filled-new-array {v7, v8, v9, v4, v6}, [I

    move-result-object v4

    const/16 v6, 0x11

    const/16 v8, 0x10

    const/16 v9, 0xa

    const/16 v10, -0x8c

    filled-new-array {v9, v7, v10, v6, v8}, [I

    move-result-object v6

    filled-new-array {v0, v1, v3, v4, v6}, [[I

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/LevelerTuning;->LEVELS:[[I

    .line 37
    filled-new-array {v2, v5, v7}, [I

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/LevelerTuning;->PORTS:[I

    const/16 v0, 0x8

    .line 39
    new-array v1, v0, [I

    fill-array-data v1, :array_5e

    new-array v2, v0, [I

    fill-array-data v2, :array_72

    new-array v0, v0, [I

    fill-array-data v0, :array_86

    filled-new-array {v1, v2, v0}, [[I

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/LevelerTuning;->VOLMAX:[[I

    return-void

    nop

    :array_5e
    .array-data 4
        0x62
        0x2a
        0x40
        0x20
        0x1e
        0x1e
        0x1e
        0x1e
    .end array-data

    :array_72
    .array-data 4
        0x20
        0x20
        0x20
        0x20
        0x0
        0x0
        0x9
        0x12
    .end array-data

    :array_86
    .array-data 4
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;II)V
    .registers 7

    .line 49
    invoke-static {p2}, Lorg/lunaris/dolby/fix/LevelerTuning;->level(I)[I

    move-result-object p2

    .line 50
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_IN_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v1, 0x2

    aget v1, p2, v1

    invoke-virtual {p0, v0, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 51
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v1, 0x1

    aget v1, p2, v1

    invoke-virtual {p0, v0, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    const/4 v0, 0x0

    .line 52
    :goto_15
    sget-object v1, Lorg/lunaris/dolby/fix/LevelerTuning;->PORTS:[I

    array-length v2, v1

    if-ge v0, v2, :cond_28

    .line 53
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-static {p2, v0, p1}, Lorg/lunaris/dolby/fix/LevelerTuning;->out([III)I

    move-result v3

    aget v1, v1, v0

    invoke-virtual {p0, v2, v3, p1, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapPortParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;III)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_28
    return-void
.end method

.method static level(I)[I
    .registers 8

    .line 58
    sget-object v0, Lorg/lunaris/dolby/fix/LevelerTuning;->LEVELS:[[I

    const/4 v1, 0x0

    aget-object v2, v0, v1

    .line 59
    array-length v3, v0

    move v4, v1

    :goto_7
    if-ge v4, v3, :cond_13

    aget-object v5, v0, v4

    aget v6, v5, v1

    if-gt v6, p0, :cond_10

    move-object v2, v5

    :cond_10
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_13
    return-object v2
.end method

.method static net([III)I
    .registers 4

    if-nez p1, :cond_4

    const/4 v0, 0x3

    goto :goto_5

    :cond_4
    const/4 v0, 0x4

    .line 68
    :goto_5
    aget p0, p0, v0

    if-nez p1, :cond_10

    const/4 p1, 0x1

    if-ne p2, p1, :cond_10

    if-gez p0, :cond_10

    add-int/lit8 p0, p0, -0x9

    :cond_10
    return p0
.end method

.method static out([III)I
    .registers 7

    .line 74
    sget-object v0, Lorg/lunaris/dolby/fix/LevelerTuning;->VOLMAX:[[I

    aget-object v0, v0, p1

    .line 75
    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/fix/LevelerTuning;->net([III)I

    move-result p1

    const/4 v1, 0x2

    .line 76
    aget v2, p0, v1

    add-int/2addr v2, p1

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v3, 0x0

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    aget p2, v0, p2

    sub-int/2addr v2, p2

    if-gtz p1, :cond_25

    .line 77
    aget p0, p0, v1

    add-int/lit8 p0, p0, -0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_25
    const/16 p0, -0x280

    .line 78
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method
