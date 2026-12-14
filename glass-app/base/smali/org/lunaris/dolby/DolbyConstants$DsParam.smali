.class public final enum Lorg/lunaris/dolby/DolbyConstants$DsParam;
.super Ljava/lang/Enum;
.source "DolbyConstants.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/DolbyConstants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "DsParam"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/lunaris/dolby/DolbyConstants$DsParam;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u001b\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\n\u0010\u0016\u001a\u00020\u0017H\u0096\u0080\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008j\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010j\u0002\u0008\u0011j\u0002\u0008\u0012j\u0002\u0008\u0013j\u0002\u0008\u0014j\u0002\u0008\u0015\u00a8\u0006\u0018"
    }
    d2 = {
        "Lorg/lunaris/dolby/DolbyConstants$DsParam;",
        "",
        "id",
        "",
        "length",
        "<init>",
        "(Ljava/lang/String;III)V",
        "getId",
        "()I",
        "getLength",
        "HEADPHONE_VIRTUALIZER",
        "SPEAKER_VIRTUALIZER",
        "VOLUME_LEVELER_ENABLE",
        "VOLUME_LEVELER_IN_TARGET",
        "VOLUME_LEVELER_OUT_TARGET",
        "VOLUME_LEVELER_AMOUNT",
        "IEQ_PRESET",
        "DIALOGUE_ENHANCER_ENABLE",
        "DIALOGUE_ENHANCER_AMOUNT",
        "GEQ_BAND_GAINS",
        "BASS_ENHANCER_ENABLE",
        "STEREO_WIDENING_AMOUNT",
        "toString",
        "",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum VOLUME_LEVELER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum VOLUME_LEVELER_IN_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

.field public static final enum VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;


# instance fields
.field private final id:I

.field private final length:I


# direct methods
.method private static final synthetic $values()[Lorg/lunaris/dolby/DolbyConstants$DsParam;
    .registers 12

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v3, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_IN_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v6, Lorg/lunaris/dolby/DolbyConstants$DsParam;->IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v8, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v9, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v10, Lorg/lunaris/dolby/DolbyConstants$DsParam;->BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    sget-object v11, Lorg/lunaris/dolby/DolbyConstants$DsParam;->STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    filled-new-array/range {v0 .. v11}, [Lorg/lunaris/dolby/DolbyConstants$DsParam;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 14

    .line 39
    new-instance v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v1, "HEADPHONE_VIRTUALIZER"

    const/4 v2, 0x0

    const/16 v3, 0x65

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 40
    new-instance v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const-string v2, "SPEAKER_VIRTUALIZER"

    const/4 v3, 0x1

    const/16 v4, 0x66

    const/4 v5, 0x0

    invoke-direct/range {v1 .. v7}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 41
    new-instance v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v7, 0x2

    const/4 v8, 0x0

    const-string v3, "VOLUME_LEVELER_ENABLE"

    const/4 v4, 0x2

    const/16 v5, 0x67

    const/4 v6, 0x0

    invoke-direct/range {v2 .. v8}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 42
    new-instance v3, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v8, 0x2

    const/4 v9, 0x0

    const-string v4, "VOLUME_LEVELER_IN_TARGET"

    const/4 v5, 0x3

    const/16 v6, 0x72

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v3, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_IN_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 43
    new-instance v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const-string v5, "VOLUME_LEVELER_OUT_TARGET"

    const/4 v6, 0x4

    const/16 v7, 0x73

    const/4 v8, 0x0

    invoke-direct/range {v4 .. v10}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 44
    new-instance v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const-string v6, "VOLUME_LEVELER_AMOUNT"

    const/4 v7, 0x5

    const/16 v8, 0x74

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v11}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 45
    new-instance v6, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const-string v7, "IEQ_PRESET"

    const/4 v8, 0x6

    const/16 v9, 0x68

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v6, Lorg/lunaris/dolby/DolbyConstants$DsParam;->IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 46
    new-instance v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v12, 0x2

    const/4 v13, 0x0

    const-string v8, "DIALOGUE_ENHANCER_ENABLE"

    const/4 v9, 0x7

    const/16 v10, 0x69

    const/4 v11, 0x0

    invoke-direct/range {v7 .. v13}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 47
    new-instance v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v1, "DIALOGUE_ENHANCER_AMOUNT"

    const/16 v2, 0x8

    const/16 v3, 0x6c

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 48
    new-instance v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/16 v1, 0x6e

    const/16 v2, 0x14

    const-string v3, "GEQ_BAND_GAINS"

    const/16 v4, 0x9

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;III)V

    sput-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 49
    new-instance v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v10, 0x2

    const/4 v11, 0x0

    const-string v6, "BASS_ENHANCER_ENABLE"

    const/16 v7, 0xa

    const/16 v8, 0x6f

    const/4 v9, 0x0

    invoke-direct/range {v5 .. v11}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;->BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 50
    new-instance v6, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v11, 0x2

    const/4 v12, 0x0

    const-string v7, "STEREO_WIDENING_AMOUNT"

    const/16 v8, 0xb

    const/16 v9, 0x71

    const/4 v10, 0x0

    invoke-direct/range {v6 .. v12}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v6, Lorg/lunaris/dolby/DolbyConstants$DsParam;->STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-static {}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->$values()[Lorg/lunaris/dolby/DolbyConstants$DsParam;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->$VALUES:[Lorg/lunaris/dolby/DolbyConstants$DsParam;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->id:I

    iput p4, p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->length:I

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IIIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x2

    if-eqz p5, :cond_5

    const/4 p4, 0x1

    .line 38
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/DolbyConstants$DsParam;-><init>(Ljava/lang/String;III)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/lunaris/dolby/DolbyConstants$DsParam;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/lunaris/dolby/DolbyConstants$DsParam;
    .registers 2

    const-class v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;

    return-object p0
.end method

.method public static values()[Lorg/lunaris/dolby/DolbyConstants$DsParam;
    .registers 1

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->$VALUES:[Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/lunaris/dolby/DolbyConstants$DsParam;

    return-object v0
.end method


# virtual methods
.method public final getId()I
    .registers 1

    .line 38
    iget p0, p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->id:I

    return p0
.end method

.method public final getLength()I
    .registers 1

    .line 38
    iget p0, p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->length:I

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 52
    invoke-virtual {p0}, Lorg/lunaris/dolby/DolbyConstants$DsParam;->name()Ljava/lang/String;

    move-result-object v0

    iget p0, p0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->id:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
