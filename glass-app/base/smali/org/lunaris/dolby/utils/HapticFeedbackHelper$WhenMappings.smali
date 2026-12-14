.class public final synthetic Lorg/lunaris/dolby/utils/HapticFeedbackHelper$WhenMappings;
.super Ljava/lang/Object;
.source "HapticFeedbackHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/utils/HapticFeedbackHelper;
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


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->values()[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_7
    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TEXTURE_TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_10
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7 .. :try_end_10} :catch_10

    :catch_10
    :try_start_10
    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_19
    .catch Ljava/lang/NoSuchFieldError; {:try_start_10 .. :try_end_19} :catch_19

    :catch_19
    :try_start_19
    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_22
    .catch Ljava/lang/NoSuchFieldError; {:try_start_19 .. :try_end_22} :catch_22

    :catch_22
    :try_start_22
    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->DOUBLE_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_2b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_22 .. :try_end_2b} :catch_2b

    :catch_2b
    :try_start_2b
    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->HEAVY_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_34
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2b .. :try_end_34} :catch_34

    :catch_34
    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$WhenMappings;->$EnumSwitchMapping$0:[I

    return-void
.end method
