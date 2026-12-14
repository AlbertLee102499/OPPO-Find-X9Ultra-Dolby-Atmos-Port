.class public final Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;
.super Ljava/lang/Object;
.source "DolbyAudioEffect.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/audio/DolbyAudioEffect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0005\n\u0002\u0010\u0015\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nH\u0002J\u0010\u0010\u0016\u001a\u00020\n2\u0006\u0010\u0017\u001a\u00020\u0014H\u0002J \u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\nH\u0002J\u0018\u0010\u001b\u001a\u00020\u001a2\u0006\u0010\u0017\u001a\u00020\u00142\u0006\u0010\u001c\u001a\u00020\nH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\nX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "EFFECT_TYPE_DAP",
        "Ljava/util/UUID;",
        "kotlin.jvm.PlatformType",
        "EFFECT_PARAM_ENABLE",
        "",
        "EFFECT_PARAM_CPDP_VALUES",
        "EFFECT_PARAM_PROFILE",
        "EFFECT_PARAM_SET_PROFILE_PARAMETER",
        "EFFECT_PARAM_GET_PROFILE_PARAMETER",
        "EFFECT_PARAM_RESET_PROFILE_SETTINGS",
        "int32ToByteArray",
        "",
        "value",
        "dst",
        "",
        "index",
        "byteArrayToInt32",
        "ba",
        "int32ArrayToByteArray",
        "src",
        "",
        "byteArrayToInt32Array",
        "dstLength",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 146
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$byteArrayToInt32(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[B)I
    .registers 2

    .line 146
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->byteArrayToInt32([B)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$byteArrayToInt32Array(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[BI)[I
    .registers 3

    .line 146
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->byteArrayToInt32Array([BI)[I

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$int32ArrayToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[I[BI)V
    .registers 4

    .line 146
    invoke-direct {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ArrayToByteArray([I[BI)V

    return-void
.end method

.method public static final synthetic access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V
    .registers 4

    .line 146
    invoke-direct {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V

    return-void
.end method

.method private final byteArrayToInt32([B)I
    .registers 3

    const/4 p0, 0x3

    .line 166
    aget-byte p0, p1, p0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    const/4 v0, 0x2

    .line 167
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p0, v0

    const/4 v0, 0x1

    .line 168
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p0, v0

    const/4 v0, 0x0

    .line 169
    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method private final byteArrayToInt32Array([BI)[I
    .registers 7

    .line 183
    array-length p0, p1

    shr-int/lit8 p0, p0, 0x2

    .line 184
    invoke-static {p2, p0}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result p0

    new-array p2, p0, [I

    const/4 v0, 0x0

    :goto_a
    if-ge v0, p0, :cond_32

    mul-int/lit8 v1, v0, 0x4

    add-int/lit8 v2, v1, 0x3

    .line 186
    aget-byte v2, p1, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x18

    add-int/lit8 v3, v1, 0x2

    .line 187
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    add-int/lit8 v3, v1, 0x1

    .line 188
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x8

    or-int/2addr v2, v3

    .line 189
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v1, v2

    .line 186
    aput v1, p2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_32
    return-object p2
.end method

.method private final int32ArrayToByteArray([I[BI)V
    .registers 9

    .line 174
    array-length p0, p1

    const/4 v0, 0x0

    :goto_2
    if-ge v0, p0, :cond_2b

    aget v1, p1, v0

    add-int/lit8 v2, p3, 0x1

    and-int/lit16 v3, v1, 0xff

    int-to-byte v3, v3

    .line 175
    aput-byte v3, p2, p3

    add-int/lit8 v3, p3, 0x2

    ushr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 176
    aput-byte v4, p2, v2

    add-int/lit8 v2, p3, 0x3

    ushr-int/lit8 v4, v1, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    .line 177
    aput-byte v4, p2, v3

    add-int/lit8 p3, p3, 0x4

    ushr-int/lit8 v1, v1, 0x18

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 178
    aput-byte v1, p2, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_2b
    return-void
.end method

.method private final int32ToByteArray(I[BI)V
    .registers 6

    add-int/lit8 p0, p3, 0x1

    and-int/lit16 v0, p1, 0xff

    int-to-byte v0, v0

    .line 159
    aput-byte v0, p2, p3

    add-int/lit8 v0, p3, 0x2

    ushr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 160
    aput-byte v1, p2, p0

    add-int/lit8 p3, p3, 0x3

    ushr-int/lit8 p0, p1, 0x10

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    .line 161
    aput-byte p0, p2, v0

    ushr-int/lit8 p0, p1, 0x18

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    .line 162
    aput-byte p0, p2, p3

    return-void
.end method
