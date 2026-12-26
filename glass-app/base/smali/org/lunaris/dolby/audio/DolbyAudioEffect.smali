.class public final Lorg/lunaris/dolby/audio/DolbyAudioEffect;
.super Ljava/lang/Object;
.source "DolbyAudioEffect.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDolbyAudioEffect.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DolbyAudioEffect.kt\norg/lunaris/dolby/audio/DolbyAudioEffect\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,195:1\n1#2:196\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0007\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0011\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 62\u00020\u0001:\u00016B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0018\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0003H\u0002J\u0010\u0010\u001d\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u0003H\u0002J\u0010\u0010\u001e\u001a\u00020\u001b2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J \u0010\u001f\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020 2\u0006\u0010!\u001a\u00020\"2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J \u0010\u001f\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020 2\u0006\u0010#\u001a\u00020\u000c2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J \u0010\u001f\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020 2\u0006\u0010\u000b\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J\u0018\u0010$\u001a\u00020\"2\u0006\u0010\u001c\u001a\u00020 2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J\u0018\u0010%\u001a\u00020\u000c2\u0006\u0010\u001c\u001a\u00020 2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J\u0018\u0010&\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020 2\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0003J\u0006\u0010\'\u001a\u00020\u001bJ\u0006\u0010(\u001a\u00020\u000cJ\u0018\u0010)\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020*H\u0002J\u0018\u0010+\u001a\u00020\u00032\u0006\u0010\u001c\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020*H\u0002J?\u0010,\u001a\u0004\u0018\u00010\u00012\u0006\u0010-\u001a\u00020.2\u0012\u0008\u0002\u0010/\u001a\u000c\u0012\u0008\u0012\u0006\u0012\u0002\u0008\u00030\u0008002\u0012\u00101\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u000100\"\u00020\u0001H\u0002\u00a2\u0006\u0002\u00102J\u0010\u00103\u001a\u00020\u001b2\u0006\u00104\u001a\u00020\u0003H\u0002J\u0010\u00105\u001a\u00020\u001b2\u0006\u00104\u001a\u00020\u0003H\u0002R\u001e\u0010\u0007\u001a\u0012\u0012\u0002\u0008\u0003 \t*\u0008\u0012\u0002\u0008\u0003\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000R$\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000c8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R$\u0010\u0012\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000c8F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0013\u0010\u000f\"\u0004\u0008\u0014\u0010\u0011R$\u0010\u0015\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u00038F@FX\u0086\u000e\u00a2\u0006\u000c\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019\u00a8\u00067"
    }
    d2 = {
        "Lorg/lunaris/dolby/audio/DolbyAudioEffect;",
        "",
        "priority",
        "",
        "audioSession",
        "<init>",
        "(II)V",
        "effectClass",
        "Ljava/lang/Class;",
        "kotlin.jvm.PlatformType",
        "delegate",
        "value",
        "",
        "enabled",
        "getEnabled",
        "()Z",
        "setEnabled",
        "(Z)V",
        "dsOn",
        "getDsOn",
        "setDsOn",
        "profile",
        "getProfile",
        "()I",
        "setProfile",
        "(I)V",
        "setIntParam",
        "",
        "param",
        "getIntParam",
        "resetProfileSpecificSettings",
        "setDapParameter",
        "Lorg/lunaris/dolby/DolbyConstants$DsParam;",
        "values",
        "",
        "enable",
        "getDapParameter",
        "getDapParameterBool",
        "getDapParameterInt",
        "release",
        "hasControl",
        "setParameter",
        "",
        "getParameter",
        "invoke",
        "name",
        "",
        "parameterTypes",
        "",
        "args",
        "(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;",
        "checkStatus",
        "status",
        "checkGetStatus",
        "Companion",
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


# static fields
.field public static final $stable:I

.field public static final Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

.field private static final EFFECT_PARAM_CPDP_VALUES:I = 0x5

.field private static final EFFECT_PARAM_ENABLE:I = 0x0

.field private static final EFFECT_PARAM_GET_PROFILE_PARAMETER:I = 0x1000005

.field private static final EFFECT_PARAM_PROFILE:I = 0xa000000

.field private static final EFFECT_PARAM_RESET_PROFILE_SETTINGS:I = 0xc000000

.field private static final EFFECT_PARAM_SET_PROFILE_PARAMETER:I = 0x1000000

.field private static final EFFECT_TYPE_DAP:Ljava/util/UUID;

.field private static final TAG:Ljava/lang/String; = "DolbyAudioEffect"


# instance fields
.field private final delegate:Ljava/lang/Object;

.field private final effectClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->$stable:I

    .line 148
    const-string v0, "9d4921da-8225-4f29-aefa-39537a04bcaa"

    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->EFFECT_TYPE_DAP:Ljava/util/UUID;

    return-void
.end method

.method public constructor <init>(II)V
    .registers 8

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    const-string v0, "android.media.audiofx.AudioEffect"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->effectClass:Ljava/lang/Class;

    const/4 v1, 0x4

    .line 16
    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/util/UUID;

    aput-object v3, v1, v2

    .line 17
    const-class v2, Ljava/util/UUID;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v2, 0x2

    .line 18
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v1, v2

    const/4 v2, 0x3

    .line 19
    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v1, v2

    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    .line 20
    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    .line 21
    new-instance v1, Ljava/util/UUID;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3, v2, v3}, Ljava/util/UUID;-><init>(JJ)V

    sget-object v2, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->EFFECT_TYPE_DAP:Ljava/util/UUID;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {v1, v2, p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 20
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "newInstance(...)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->delegate:Ljava/lang/Object;

    return-void
.end method

.method private final checkGetStatus(I)V
    .registers 4

    if-ltz p1, :cond_3

    return-void

    .line 142
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioEffect read failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final checkStatus(I)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 131
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AudioEffect operation failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic getDapParameter$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;IILjava/lang/Object;)[I
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_8

    .line 84
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p2

    :cond_8
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getDapParameterBool$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;IILjava/lang/Object;)Z
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_8

    .line 93
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p2

    :cond_8
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic getDapParameterInt$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;IILjava/lang/Object;)I
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_8

    .line 96
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p2

    :cond_8
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I

    move-result p0

    return p0
.end method

.method private final getIntParam(I)I
    .registers 5

    const/16 v0, 0xc

    .line 53
    new-array v0, v0, [B

    .line 54
    sget-object v1, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/4 v2, 0x0

    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v1, p1, v0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    add-int/lit8 v2, p1, 0x5

    .line 55
    invoke-direct {p0, v2, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getParameter(I[B)I

    move-result v2

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkGetStatus(I)V

    .line 56
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->byteArrayToInt32([B)I
    invoke-static {v1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$byteArrayToInt32(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[B)I

    move-result p0

    .line 57
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getIntParam("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "): "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DolbyAudioEffect"

    invoke-virtual {v0, v1, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return p0
.end method

.method private final getParameter(I[B)I
    .registers 6

    const/4 v0, 0x2

    .line 116
    new-array v0, v0, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v2, [B

    aput-object v2, v0, v1

    .line 117
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 118
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 114
    const-string p2, "getParameter"

    invoke-direct {p0, p2, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private final varargs invoke(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;[",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 125
    iget-object v0, p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->effectClass:Ljava/lang/Class;

    array-length v1, p2

    invoke-static {p2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/Class;

    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 p2, 0x1

    .line 126
    invoke-virtual {p1, p2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 127
    iget-object p0, p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->delegate:Ljava/lang/Object;

    array-length p2, p3

    invoke-static {p3, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic invoke$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 6

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_7

    const/4 p2, 0x0

    .line 123
    new-array p2, p2, [Ljava/lang/Class;

    .line 121
    :cond_7
    invoke-direct {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic resetProfileSpecificSettings$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;IILjava/lang/Object;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_8

    .line 61
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p1

    :cond_8
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->resetProfileSpecificSettings(I)V

    return-void
.end method

.method public static synthetic setDapParameter$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;IIILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_8

    .line 81
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p3

    :cond_8
    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    return-void
.end method

.method public static synthetic setDapParameter$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;ZIILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_8

    .line 78
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p3

    :cond_8
    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    return-void
.end method

.method public static synthetic setDapParameter$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Lorg/lunaris/dolby/DolbyConstants$DsParam;[IIILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_8

    .line 66
    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p3

    :cond_8
    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    return-void
.end method

.method private final setIntParam(II)V
    .registers 6

    .line 44
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setIntParam("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DolbyAudioEffect"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0xc

    .line 45
    new-array v0, v0, [B

    .line 46
    sget-object v1, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/4 v2, 0x0

    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v1, p1, v0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 p1, 0x1

    const/4 v2, 0x4

    .line 47
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v1, p1, v0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 p1, 0x8

    .line 48
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v1, p2, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 p1, 0x5

    .line 49
    invoke-direct {p0, p1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setParameter(I[B)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkStatus(I)V

    return-void
.end method

.method private final setParameter(I[B)I
    .registers 6

    const/4 v0, 0x2

    .line 108
    new-array v0, v0, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-class v2, [B

    aput-object v2, v0, v1

    .line 109
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 110
    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 106
    const-string p2, "setParameter"

    invoke-direct {p0, p2, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method


# virtual methods
.method public final getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I
    .registers 6

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getDapParameter: profile="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " param="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DolbyAudioEffect"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->getLength()I

    move-result v0

    add-int/lit8 v1, v0, 0x2

    mul-int/lit8 v1, v1, 0x4

    .line 87
    new-array v1, v1, [B

    .line 88
    invoke-virtual {p1}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->getId()I

    move-result p1

    shl-int/lit8 p1, p1, 0x10

    shl-int/lit8 p2, p2, 0x8

    add-int/2addr p1, p2

    const p2, 0x1000005

    add-int/2addr p1, p2

    .line 89
    invoke-direct {p0, p1, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getParameter(I[B)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkGetStatus(I)V

    .line 90
    sget-object p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->byteArrayToInt32Array([BI)[I
    invoke-static {p0, v1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$byteArrayToInt32Array(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[BI)[I

    move-result-object p0

    return-object p0
.end method

.method public final getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z
    .registers 4

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    const/4 p2, 0x1

    if-ne p0, p2, :cond_10

    return p2

    :cond_10
    return p1
.end method

.method public final getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I
    .registers 4

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object p0

    const/4 p1, 0x0

    aget p0, p0, p1

    return p0
.end method

.method public final getDsOn()Z
    .registers 3

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getIntParam(I)I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_9

    return v1

    :cond_9
    return v0
.end method

.method public final getEnabled()Z
    .registers 8

    const/4 v0, 0x0

    .line 25
    new-array v4, v0, [Ljava/lang/Object;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "getEnabled"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final getProfile()I
    .registers 2

    const/high16 v0, 0xa000000

    .line 38
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getIntParam(I)I

    move-result p0

    return p0
.end method

.method public final hasControl()Z
    .registers 8

    const/4 v0, 0x0

    .line 103
    new-array v4, v0, [Ljava/lang/Object;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "hasControl"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final release()V
    .registers 8

    const/4 v0, 0x0

    .line 100
    new-array v4, v0, [Ljava/lang/Object;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v2, "release"

    const/4 v3, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke$default(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final resetProfileSpecificSettings(I)V
    .registers 5

    .line 62
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resetProfileSpecificSettings: profile="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DolbyAudioEffect"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v0, 0xc000000

    .line 63
    invoke-direct {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setIntParam(II)V

    return-void
.end method

.method public final setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V
    .registers 5

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    return-void
.end method

.method public final setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V
    .registers 5

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 79
    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    return-void
.end method

.method public final setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V
    .registers 10

    const-string v0, "param"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "values"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 67
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setDapParameter: profile="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " param="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DolbyAudioEffect"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    array-length v0, p2

    add-int/lit8 v1, v0, 0x4

    const/4 v2, 0x4

    mul-int/2addr v1, v2

    .line 69
    new-array v1, v1, [B

    .line 70
    sget-object v3, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/high16 v4, 0x1000000

    const/4 v5, 0x0

    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v3, v4, v1, v5}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    add-int/lit8 v0, v0, 0x1

    .line 71
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v3, v0, v1, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v0, 0x8

    .line 72
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v3, p3, v1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    .line 73
    invoke-virtual {p1}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->getId()I

    move-result p1

    const/16 p3, 0xc

    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ToByteArray(I[BI)V
    invoke-static {v3, p1, v1, p3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 p1, 0x10

    .line 74
    # invokes: Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->int32ArrayToByteArray([I[BI)V
    invoke-static {v3, p2, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ArrayToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;[I[BI)V

    const/4 p1, 0x5

    .line 75
    invoke-direct {p0, p1, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setParameter(I[B)I

    move-result p1

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkStatus(I)V

    return-void
.end method

.method public final setDapPortParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;III)V
    .registers 9

    const/16 v0, 0x18

    new-array v0, v0, [B

    sget-object v1, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/high16 v2, 0x2000000

    const/16 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 v2, 0x2

    const/16 v3, 0x4

    invoke-static {v1, v2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0x8

    invoke-static {v1, p3, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0xc

    invoke-static {v1, p4, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    invoke-virtual {p1}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->getId()I

    move-result v2

    const/16 v3, 0x10

    invoke-static {v1, v2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0x14

    invoke-static {v1, p2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 v2, 0x5

    invoke-direct {p0, v2, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setParameter(I[B)I

    move-result v2

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkStatus(I)V

    return-void
.end method

.method public final setDsOn(Z)V
    .registers 3

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setIntParam(II)V

    .line 34
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setEnabled(Z)V

    return-void
.end method

.method public final setDapPort(IIII)V
    .registers 9

    const/16 v0, 0x18

    new-array v0, v0, [B

    sget-object v1, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->Companion:Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;

    const/high16 v2, 0x2000000

    const/16 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 v2, 0x2

    const/16 v3, 0x4

    invoke-static {v1, v2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0x8

    invoke-static {v1, p3, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0xc

    invoke-static {v1, p4, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0x10

    invoke-static {v1, p1, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/16 v3, 0x14

    invoke-static {v1, p2, v0, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;->access$int32ToByteArray(Lorg/lunaris/dolby/audio/DolbyAudioEffect$Companion;I[BI)V

    const/4 v2, 0x5

    invoke-direct {p0, v2, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setParameter(I[B)I

    move-result v2

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkStatus(I)V

    return-void
.end method

.method public final setEnabled(Z)V
    .registers 5

    const/4 v0, 0x1

    .line 27
    new-array v0, v0, [Ljava/lang/Class;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "setEnabled"

    invoke-direct {p0, v1, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->invoke(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->checkStatus(I)V

    return-void
.end method

.method public final setProfile(I)V
    .registers 3

    const/high16 v0, 0xa000000

    .line 40
    invoke-direct {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setIntParam(II)V

    return-void
.end method
