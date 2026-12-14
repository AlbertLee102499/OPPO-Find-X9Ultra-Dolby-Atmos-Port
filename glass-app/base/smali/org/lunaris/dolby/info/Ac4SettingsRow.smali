.class public final Lorg/lunaris/dolby/info/Ac4SettingsRow;
.super Ljava/lang/Object;
.source "Ac4SettingsRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;
    }
.end annotation


# static fields
.field private static final CONTENT:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Object;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMS_CHANGE:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field public static final ITEM:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Object;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static availState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static final colorMethods:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private static imsState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static initialized:Z

.field private static tuneState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smonTuneSelect(I)V
    .registers 1

    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->onTuneSelect(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtuneDesc(IZZ)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneDesc(IZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 43
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->MAIN:Landroid/os/Handler;

    .line 44
    new-instance v0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda5;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->colorMethods:Ljava/util/Map;

    const/4 v0, 0x0

    .line 54
    sput-boolean v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->initialized:Z

    .line 93
    new-instance v0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda6;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->IMS_CHANGE:Lkotlin/jvm/functions/Function1;

    .line 218
    new-instance v0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda7;-><init>()V

    const v1, 0x2d51a706

    const/4 v2, 0x1

    .line 219
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    .line 266
    new-instance v0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda8;-><init>()V

    const v1, 0x2d51a705

    .line 267
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->ITEM:Lkotlin/jvm/functions/Function3;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$refresh$1([I)V
    .registers 5

    .line 69
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->availState:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_12

    if-eqz p0, :cond_a

    move v3, v2

    goto :goto_b

    :cond_a
    move v3, v1

    :goto_b
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v3}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    :cond_12
    if-eqz p0, :cond_31

    .line 71
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->imsState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_24

    aget v3, p0, v1

    if-ne v3, v2, :cond_1d

    move v1, v2

    :cond_1d
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 72
    :cond_24
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_31

    aget p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    :cond_31
    return-void
.end method

.method static synthetic lambda$refresh$2()V
    .registers 3

    .line 63
    :try_start_0
    const-string v0, "ac4cfg"

    invoke-static {v0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v0

    .line 64
    iget-object v0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioDump;->parseAc4Cfg(Ljava/lang/String;)[I

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_e

    :catch_d
    const/4 v0, 0x0

    .line 68
    :goto_e
    sget-object v1, Lorg/lunaris/dolby/info/Ac4SettingsRow;->MAIN:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda0;-><init>([I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$sendCmd$3(Z)V
    .registers 2

    .line 88
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->availState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_b

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    :cond_b
    return-void
.end method

.method static synthetic lambda$sendCmd$4(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    .line 82
    :try_start_1
    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object p0

    .line 83
    iget-object v1, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    if-eqz v1, :cond_19

    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "ok"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_19

    if-eqz p0, :cond_19

    const/4 p0, 0x1

    move v0, p0

    .line 87
    :catch_19
    :cond_19
    sget-object p0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->MAIN:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda9;-><init>(Z)V

    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 45
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ac4-cfg"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 46
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$static$5(Ljava/lang/Boolean;)Lkotlin/Unit;
    .registers 3

    .line 94
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 95
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->imsState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_11

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    :cond_11
    if-eqz p0, :cond_16

    .line 96
    const-string p0, "set_ac4ims 1"

    goto :goto_18

    :cond_16
    const-string p0, "set_ac4ims 0"

    :goto_18
    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->sendCmd(Ljava/lang/String;)V

    .line 97
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$6(IZZIIIIILandroid/content/Context;)Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;
    .registers 10

    move-object v0, p8

    move p8, p7

    move p7, p6

    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, p1

    move p1, p0

    .line 252
    new-instance p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-virtual/range {p0 .. p8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->update(IZZIIIII)V

    return-object p0
.end method

.method static synthetic lambda$static$7(IZZIIIIILorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;)Lkotlin/Unit;
    .registers 10

    move v0, p1

    move p1, p0

    move-object p0, p8

    move p8, p7

    move p7, p6

    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, v0

    .line 258
    invoke-virtual/range {p0 .. p8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->update(IZZIIIII)V

    .line 259
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$8(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 24

    .line 220
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->imsState:Landroidx/compose/runtime/MutableState;

    const/4 v9, 0x0

    const/4 v1, 0x2

    const/4 v10, 0x0

    if-nez v0, :cond_11

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v10, v1, v10}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->imsState:Landroidx/compose/runtime/MutableState;

    .line 221
    :cond_11
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_1f

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v10, v1, v10}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    .line 222
    :cond_1f
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->availState:Landroidx/compose/runtime/MutableState;

    const/4 v11, 0x1

    if-nez v0, :cond_2e

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v10, v1, v10}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->availState:Landroidx/compose/runtime/MutableState;

    .line 223
    :cond_2e
    sget-boolean v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->initialized:Z

    if-nez v0, :cond_37

    .line 224
    sput-boolean v11, Lorg/lunaris/dolby/info/Ac4SettingsRow;->initialized:Z

    .line 225
    invoke-static {}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->refresh()V

    .line 227
    :cond_37
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result v14

    .line 228
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lorg/lunaris/dolby/info/Ac4SettingsRow;->imsState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v2}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 229
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5b

    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_5b
    move v13, v1

    .line 230
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v1, Lorg/lunaris/dolby/info/Ac4SettingsRow;->availState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v15, v0, 0x1

    if-eqz v2, :cond_74

    if-eqz v14, :cond_71

    .line 233
    const-string v0, "\u5f00\u542f\uff1a\u4ea4 7.1.4 \u7ed9\u7a7a\u95f4\u97f3\u9891\u6e32\u67d3\u5e76\u652f\u6301\u8f6c\u5934\uff1b\u5207\u6b4c\u751f\u6548"

    goto :goto_7b

    :cond_71
    const-string v0, "On: send as 7.1.4 to spatializer & head tracking; next track"

    goto :goto_7b

    :cond_74
    if-eqz v14, :cond_79

    .line 234
    const-string v0, "\u5173\u95ed\uff08\u63a8\u8350\uff09\uff1a\u539f\u6837\u53cc\u58f0\u9053\u76f4\u901a\uff0c\u4e0d\u4e8c\u6b21\u865a\u62df\uff1b\u5207\u6b4c\u751f\u6548"

    goto :goto_7b

    :cond_79
    const-string v0, "Off (default): raw 2ch binaural passthrough; next track"

    :goto_7b
    move-object v1, v0

    if-eqz v14, :cond_81

    .line 236
    const-string v0, "IMS \u4ea4\u7ed9\u7a7a\u95f4\u97f3\u9891"

    goto :goto_83

    :cond_81
    const-string v0, "Send AC4 IMS to spatializer"

    :goto_83
    sget-object v3, Lorg/lunaris/dolby/info/Ac4SettingsRow;->IMS_CHANGE:Lkotlin/jvm/functions/Function1;

    sget-object v4, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 239
    invoke-virtual {v4}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v4

    invoke-static {v4}, Landroidx/compose/material/icons/filled/SpatialTrackingKt;->getSpatialTracking(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v5

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/4 v4, 0x0

    move-object/from16 v6, p1

    .line 235
    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSwitch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/runtime/Composer;II)V

    move-object v3, v6

    .line 241
    invoke-static {v3, v9}, Landroidx/compose/foundation/DarkThemeKt;->isSystemInDarkTheme(Landroidx/compose/runtime/Composer;I)Z

    move-result v0

    .line 242
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v2, 0x6

    invoke-virtual {v1, v3, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    if-eqz v0, :cond_aa

    const v2, -0xcccac3

    goto :goto_ad

    :cond_aa
    const v2, -0x1c1a14

    .line 243
    :goto_ad
    const-string v4, "getSurfaceContainerHighest-0d7_KjU"

    invoke-static {v1, v4, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v16

    if-eqz v0, :cond_b9

    const v2, -0x553801

    goto :goto_bc

    :cond_b9
    const v2, -0xc4a457

    .line 244
    :goto_bc
    const-string v4, "getPrimary-0d7_KjU"

    invoke-static {v1, v4, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v17

    if-eqz v0, :cond_c8

    const v2, -0xf5cfa1

    goto :goto_c9

    :cond_c8
    const/4 v2, -0x1

    .line 245
    :goto_c9
    const-string v4, "getOnPrimary-0d7_KjU"

    invoke-static {v1, v4, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v18

    if-eqz v0, :cond_d5

    const v2, -0x1c1d1a

    goto :goto_d8

    :cond_d5
    const v2, -0xe5e4e0

    .line 246
    :goto_d8
    const-string v4, "getOnSurface-0d7_KjU"

    invoke-static {v1, v4, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v19

    if-eqz v0, :cond_e4

    const v0, -0x3b3930

    goto :goto_e7

    :cond_e4
    const v0, -0xbbb8b1

    .line 247
    :goto_e7
    const-string v2, "getOnSurfaceVariant-0d7_KjU"

    invoke-static {v1, v2, v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v20

    .line 249
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    const/4 v1, 0x0

    invoke-static {v0, v1, v11, v10}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 250
    new-instance v0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda2;

    move-object v12, v0

    invoke-direct/range {v12 .. v20}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda2;-><init>(IZZIIIII)V

    new-instance v2, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda3;

    move-object v12, v2

    invoke-direct/range {v12 .. v20}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda3;-><init>(IZZIIIII)V

    const/16 v4, 0x30

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    .line 262
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static synthetic lambda$static$9(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 10

    .line 269
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "AC4 \u5168\u666f\u58f0\uff08IMS\uff09"

    goto :goto_b

    :cond_9
    const-string p0, "AC4 Atmos (IMS)"

    :goto_b
    move-object v0, p0

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 270
    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/GraphicEqKt;->getGraphicEq(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    sget-object v3, Lorg/lunaris/dolby/info/Ac4SettingsRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x4

    const/4 v2, 0x0

    move-object v4, p1

    .line 268
    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingsCard(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 272
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static onTuneSelect(I)V
    .registers 3

    if-ltz p0, :cond_22

    const/4 v0, 0x3

    if-le p0, v0, :cond_6

    goto :goto_22

    .line 102
    :cond_6
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->tuneState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_11

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 103
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set_ac4tune "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->sendCmd(Ljava/lang/String;)V

    :cond_22
    :goto_22
    return-void
.end method

.method static readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I
    .registers 10

    if-nez p0, :cond_3

    goto :goto_57

    .line 278
    :cond_3
    :try_start_3
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->colorMethods:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v1, :cond_19

    .line 280
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 281
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    :cond_19
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 284
    instance-of p1, p0, Ljava/lang/Long;

    if-eqz p1, :cond_57

    .line 285
    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v3, 0x3f

    and-long/2addr v3, v0

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-nez p1, :cond_36

    const/16 p0, 0x20

    ushr-long p0, v0, p0

    long-to-int p0, p0

    return p0

    .line 287
    :cond_36
    const-string p1, "androidx.compose.ui.graphics.ColorKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "toArgb-8_81llA"

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    .line 288
    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 289
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_57

    return p0

    :catchall_57
    :cond_57
    :goto_57
    return p2
.end method

.method public static refresh()V
    .registers 2

    .line 60
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda4;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static sendCmd(Ljava/lang/String;)V
    .registers 3

    .line 79
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static tuneDesc(IZZ)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_21

    const/4 v0, 0x2

    if-eq p0, v0, :cond_19

    const/4 v0, 0x3

    if-eq p0, v0, :cond_11

    if-eqz p1, :cond_e

    .line 119
    const-string p0, "\u539f\u58f0\u76f4\u901a\uff0c\u4e0d\u505a\u989d\u5916\u5747\u8861\u4e0e\u589e\u76ca"

    goto :goto_28

    :cond_e
    const-string p0, "Off: raw passthrough"

    goto :goto_28

    :cond_11
    if-eqz p1, :cond_16

    .line 116
    const-string p0, "\u9ad8\u54cd\u539a\u5b9e\uff1a+9 dB \u54cd\u5ea6\uff0c\u66f4\u5f3a\u4f4e\u9891\u4e0e\u539a\u5ea6\uff08\u8f6f\u9650\u5e45\uff09"

    goto :goto_28

    :cond_16
    const-string p0, "Rich: +9 dB loudness, heavier bass (soft-limited)"

    goto :goto_28

    :cond_19
    if-eqz p1, :cond_1e

    .line 113
    const-string p0, "\u8d34\u8fd1\u675c\u6bd4\uff08\u63a8\u8350\uff09\uff1a+7.5 dB \u54cd\u5ea6\uff0c\u5bf9\u9f50\u52a8\u6001\u5747\u8861"

    goto :goto_28

    :cond_1e
    const-string p0, "Dolby-like (default): +7.5 dB, matches stereo FLAC"

    goto :goto_28

    :cond_21
    if-eqz p1, :cond_26

    .line 110
    const-string p0, "\u6e05\u6f88\u5747\u8861\uff1a+6 dB \u54cd\u5ea6\uff0c\u4f4e\u9891\u9971\u6ee1\u3001\u4e2d\u9891\u53bb\u95f7"

    goto :goto_28

    :cond_26
    const-string p0, "Clear: +6 dB loudness, clean mids"

    :goto_28
    if-nez p2, :cond_35

    if-eqz p1, :cond_2f

    .line 123
    const-string p1, "\uff08\u540e\u53f0\u670d\u52a1\u672a\u54cd\u5e94\uff0c\u8bf7\u786e\u8ba4 AUDIO_INFO=1\uff09"

    goto :goto_31

    :cond_2f
    const-string p1, " (helper unavailable, check AUDIO_INFO=1)"

    :goto_31
    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_35
    return-object p0
.end method
