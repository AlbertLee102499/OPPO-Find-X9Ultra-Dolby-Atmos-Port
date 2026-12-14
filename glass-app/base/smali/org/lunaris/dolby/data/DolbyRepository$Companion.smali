.class public final Lorg/lunaris/dolby/data/DolbyRepository$Companion;
.super Ljava/lang/Object;
.source "DolbyRepository.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/data/DolbyRepository;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\t\n\u0002\u0010\u0014\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u0007X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082T\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0011\u001a\n \u0013*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0017\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0017R\u0017\u0010\u001a\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0015\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0017R\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001f0\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006 "
    }
    d2 = {
        "Lorg/lunaris/dolby/data/DolbyRepository$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "EFFECT_PRIORITY",
        "",
        "DEFAULT_VOLUME_LEVELER_AMOUNT",
        "MIN_VOLUME_LEVELER_AMOUNT",
        "MAX_VOLUME_LEVELER_AMOUNT",
        "DEFAULT_VOLUME_LEVELER_TARGET",
        "GENTLE_VOLUME_LEVELER_OUT_TARGET",
        "BASS_GAIN_MULTIPLIER",
        "",
        "MID_GAIN_MULTIPLIER",
        "TREBLE_GAIN_MULTIPLIER",
        "ATTRIBUTES_MEDIA",
        "Landroid/media/AudioAttributes;",
        "kotlin.jvm.PlatformType",
        "BAND_FREQUENCIES_10",
        "",
        "getBAND_FREQUENCIES_10",
        "()Ljava/util/List;",
        "BAND_FREQUENCIES_15",
        "getBAND_FREQUENCIES_15",
        "BAND_FREQUENCIES_20",
        "getBAND_FREQUENCIES_20",
        "TEN_BAND_INDICES",
        "FIFTEEN_BAND_INDICES",
        "BASS_CURVES",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getBAND_FREQUENCIES_10()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1130
    # getter for: Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;
    invoke-static {}, Lorg/lunaris/dolby/data/DolbyRepository;->access$getBAND_FREQUENCIES_10$cp()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getBAND_FREQUENCIES_15()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1132
    # getter for: Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;
    invoke-static {}, Lorg/lunaris/dolby/data/DolbyRepository;->access$getBAND_FREQUENCIES_15$cp()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final getBAND_FREQUENCIES_20()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1136
    # getter for: Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;
    invoke-static {}, Lorg/lunaris/dolby/data/DolbyRepository;->access$getBAND_FREQUENCIES_20$cp()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
