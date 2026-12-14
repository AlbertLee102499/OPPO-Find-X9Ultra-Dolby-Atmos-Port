.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$WhenMappings;
.super Ljava/lang/Object;
.source "ModernEqualizerScreen.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "WhenMappings"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final synthetic $EnumSwitchMapping$0:[I

.field public static final synthetic $EnumSwitchMapping$1:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    invoke-static {}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->values()[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x1

    :try_start_8
    sget-object v2, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->CURVE:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-virtual {v2}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_10} :catch_10

    :catch_10
    const/4 v2, 0x2

    :try_start_11
    sget-object v3, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->SLIDERS:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-virtual {v3}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->ordinal()I

    move-result v3

    aput v2, v0, v3
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_11 .. :try_end_19} :catch_19

    :catch_19
    sput-object v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-static {}, Lorg/lunaris/dolby/domain/models/BandMode;->values()[Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_22
    sget-object v3, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v3

    aput v1, v0, v3
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v1, Lorg/lunaris/dolby/domain/models/BandMode;->FIFTEEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v1

    aput v2, v0, v1
    :try_end_32
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_32} :catch_32

    :catch_32
    :try_start_32
    sget-object v1, Lorg/lunaris/dolby/domain/models/BandMode;->TWENTY_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_3b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_32 .. :try_end_3b} :catch_3b

    :catch_3b
    sput-object v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$WhenMappings;->$EnumSwitchMapping$1:[I

    return-void
.end method
