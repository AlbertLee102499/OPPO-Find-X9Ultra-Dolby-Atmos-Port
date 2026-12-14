.class public final Lorg/lunaris/dolby/headtrack/HeadTrackNav;
.super Ljava/lang/Object;
.source "HeadTrackNav.java"


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field public static final ROUTE:Ljava/lang/String; = "head_tracking"

.field private static volatile activeView:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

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

.field private static volatile currentPagerPage:I

.field private static final dockVisibleState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static fallbackPosted:Z

.field private static volatile initialized:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 36
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v1, 0x0

    const/4 v2, 0x2

    .line 37
    invoke-static {v0, v1, v2, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    .line 39
    sput v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->currentPagerPage:I

    .line 41
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->colorMethods:Ljava/util/Map;

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static ensureInit(Landroid/content/Context;)V
    .registers 3

    .line 48
    sget-boolean v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->initialized:Z

    if-nez v0, :cond_1b

    const/4 v0, 0x1

    .line 49
    sput-boolean v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->initialized:Z

    .line 50
    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->get(Landroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackController;

    move-result-object p0

    .line 51
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isDockVisible()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 52
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    :cond_1b
    return-void
.end method

.method static synthetic lambda$pageContent$2(IIIIIIIIIIIIIIIZZLandroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
    .registers 35

    .line 167
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    move-object/from16 v1, p17

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;-><init>(Landroid/content/Context;)V

    .line 168
    sput-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->activeView:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    move/from16 v16, p15

    .line 169
    invoke-virtual/range {v0 .. v16}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setThemeColors(IIIIIIIIIIIIIIIZ)V

    move-object v1, v0

    move/from16 v0, p16

    .line 172
    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setPageSelected(Z)V

    return-object v1
.end method

.method static synthetic lambda$pageContent$3(IIIIIIIIIIIIIIIZZLorg/lunaris/dolby/headtrack/HeadTrackPageView;)Lkotlin/Unit;
    .registers 35

    .line 177
    sput-object p17, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->activeView:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move/from16 v14, p13

    move/from16 v15, p14

    move/from16 v16, p15

    move-object/from16 v0, p17

    .line 178
    invoke-virtual/range {v0 .. v16}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setThemeColors(IIIIIIIIIIIIIIIZ)V

    move-object v1, v0

    move/from16 v0, p16

    .line 181
    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setPageSelected(Z)V

    .line 182
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static synthetic lambda$toolbarItem$0(Lkotlin/jvm/functions/Function1;)V
    .registers 3

    const/4 v0, 0x0

    .line 107
    sput-boolean v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->fallbackPosted:Z

    .line 108
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "settings"

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_16
    return-void
.end method

.method static synthetic lambda$toolbarItem$1(Lkotlin/jvm/functions/Function1;)Lkotlin/Unit;
    .registers 3

    .line 126
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->activeView:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    if-eqz v0, :cond_8

    const/4 v1, 0x4

    .line 127
    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->performHapticFeedback(I)Z

    .line 128
    :cond_8
    const-string v0, "head_tracking"

    invoke-interface {p0, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static onVisibilityChanged(Z)V
    .registers 2

    .line 57
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static pageContent(Landroidx/compose/runtime/Composer;)V
    .registers 23

    move-object/from16 v3, p0

    .line 140
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    invoke-interface {v3, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 141
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->ensureInit(Landroid/content/Context;)V

    .line 142
    sget-object v0, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v1}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v0

    .line 143
    invoke-static {v3, v1}, Landroidx/compose/foundation/DarkThemeKt;->isSystemInDarkTheme(Landroidx/compose/runtime/Composer;I)Z

    move-result v20

    const v2, -0xe5e4e0

    if-eqz v20, :cond_21

    move v4, v2

    goto :goto_24

    :cond_21
    const v4, -0xc0c08

    .line 145
    :goto_24
    const-string v5, "getSurfaceContainer-0d7_KjU"

    invoke-static {v0, v5, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v5

    const/4 v4, -0x1

    if-eqz v20, :cond_37

    .line 147
    const-string v6, "getSurfaceContainerHigh-0d7_KjU"

    const v7, -0xdad9d4

    invoke-static {v0, v6, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v6

    goto :goto_3d

    .line 148
    :cond_37
    const-string v6, "getSurfaceContainerLowest-0d7_KjU"

    invoke-static {v0, v6, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v6

    :goto_3d
    if-eqz v20, :cond_43

    const v7, -0xcccac3

    goto :goto_46

    :cond_43
    const v7, -0x1d1b14

    .line 149
    :goto_46
    const-string v8, "getSurfaceContainerHighest-0d7_KjU"

    invoke-static {v0, v8, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v7

    if-eqz v20, :cond_52

    const v8, -0x553801

    goto :goto_55

    :cond_52
    const v8, -0xc4a457

    .line 150
    :goto_55
    const-string v9, "getPrimary-0d7_KjU"

    invoke-static {v0, v9, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v8

    if-eqz v20, :cond_60

    const v4, -0xf5cfa1

    .line 151
    :cond_60
    const-string v9, "getOnPrimary-0d7_KjU"

    invoke-static {v0, v9, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v9

    if-eqz v20, :cond_6c

    const v4, -0xd7b889

    goto :goto_6f

    :cond_6c
    const v4, -0x261d01

    .line 152
    :goto_6f
    const-string v10, "getPrimaryContainer-0d7_KjU"

    invoke-static {v0, v10, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v10

    if-eqz v20, :cond_7b

    const v4, -0x291c01

    goto :goto_7e

    :cond_7b
    const v4, -0xffe6bb

    .line 153
    :goto_7e
    const-string v11, "getOnPrimaryContainer-0d7_KjU"

    invoke-static {v0, v11, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v11

    if-eqz v20, :cond_8a

    const v4, -0xc1b8a7

    goto :goto_8d

    :cond_8a
    const v4, -0x221d0e

    .line 154
    :goto_8d
    const-string v12, "getSecondaryContainer-0d7_KjU"

    invoke-static {v0, v12, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v12

    if-eqz v20, :cond_99

    const v4, -0x251d07

    goto :goto_9c

    :cond_99
    const v4, -0xebe4d4

    .line 155
    :goto_9c
    const-string v13, "getOnSecondaryContainer-0d7_KjU"

    invoke-static {v0, v13, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v13

    if-eqz v20, :cond_a8

    const v4, -0x224320

    goto :goto_ab

    :cond_a8
    const v4, -0x8daa8e

    .line 156
    :goto_ab
    const-string v14, "getTertiary-0d7_KjU"

    invoke-static {v0, v14, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v14

    if-eqz v20, :cond_b7

    const v4, -0xa8c1a4

    goto :goto_ba

    :cond_b7
    const v4, -0x22805

    .line 157
    :goto_ba
    const-string v15, "getTertiaryContainer-0d7_KjU"

    invoke-static {v0, v15, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v15

    if-eqz v20, :cond_c6

    const v4, -0x52703

    goto :goto_c9

    :cond_c6
    const v4, -0xd5ecd4

    .line 158
    :goto_c9
    const-string v1, "getOnTertiaryContainer-0d7_KjU"

    invoke-static {v0, v1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v1

    if-eqz v20, :cond_d4

    const v2, -0x1c1d1a

    .line 159
    :cond_d4
    const-string v4, "getOnSurface-0d7_KjU"

    invoke-static {v0, v4, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v17

    if-eqz v20, :cond_e0

    const v2, -0x3b3930

    goto :goto_e3

    :cond_e0
    const v2, -0xbbb8b1

    .line 160
    :goto_e3
    const-string v4, "getOnSurfaceVariant-0d7_KjU"

    invoke-static {v0, v4, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v2

    if-eqz v20, :cond_ef

    const v4, -0xbbb8b1

    goto :goto_f2

    :cond_ef
    const v4, -0x3b3930

    :goto_f2
    move/from16 v18, v1

    .line 161
    const-string v1, "getOutlineVariant-0d7_KjU"

    invoke-static {v0, v1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v19

    .line 162
    sget v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->currentPagerPage:I

    const/4 v1, 0x3

    const/4 v4, 0x1

    if-ne v0, v1, :cond_103

    move/from16 v21, v4

    goto :goto_105

    :cond_103
    const/16 v21, 0x0

    .line 164
    :goto_105
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    const/4 v1, 0x0

    move/from16 v16, v2

    const/4 v2, 0x0

    invoke-static {v0, v1, v4, v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 165
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda0;

    move/from16 v4, v18

    move/from16 v18, v16

    move/from16 v16, v4

    move-object v4, v0

    invoke-direct/range {v4 .. v21}, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda0;-><init>(IIIIIIIIIIIIIIIZZ)V

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda1;

    move-object v4, v2

    invoke-direct/range {v4 .. v21}, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda1;-><init>(IIIIIIIIIIIIIIIZZ)V

    const/16 v4, 0x30

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method

.method public static pageCount()I
    .registers 2

    .line 62
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const/4 v0, 0x4

    return v0

    :cond_10
    const/4 v0, 0x3

    return v0
.end method

.method private static readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I
    .registers 10

    if-nez p0, :cond_3

    goto :goto_57

    .line 193
    :cond_3
    :try_start_3
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->colorMethods:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    if-nez v1, :cond_19

    .line 195
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 196
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    :cond_19
    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 199
    instance-of p1, p0, Ljava/lang/Long;

    if-eqz p1, :cond_57

    .line 200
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

    .line 203
    :cond_36
    const-string p1, "androidx.compose.ui.graphics.ColorKt"

    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    const-string v0, "toArgb-8_81llA"

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v1}, [Ljava/lang/Class;

    move-result-object v1

    .line 204
    invoke-virtual {p1, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 205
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

.method public static routeForPage(ILandroidx/compose/runtime/Composer;)Ljava/lang/String;
    .registers 5

    .line 70
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    .line 71
    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->ensureInit(Landroid/content/Context;)V

    .line 72
    sput p0, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->currentPagerPage:I

    .line 73
    sget-object p1, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->activeView:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    const/4 v0, 0x3

    const/4 v1, 0x1

    if-eqz p1, :cond_1d

    if-ne p0, v0, :cond_19

    move v2, v1

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    .line 75
    :goto_1a
    invoke-virtual {p1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setPageSelected(Z)V

    :cond_1d
    if-eq p0, v1, :cond_2d

    const/4 p1, 0x2

    if-eq p0, p1, :cond_2a

    if-eq p0, v0, :cond_27

    .line 81
    const-string p0, "settings"

    return-object p0

    .line 80
    :cond_27
    const-string p0, "head_tracking"

    return-object p0

    .line 79
    :cond_2a
    const-string p0, "advanced"

    return-object p0

    .line 78
    :cond_2d
    const-string p0, "equalizer"

    return-object p0
.end method

.method public static toolbarItem(ZZZJJJJLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZJJJJ",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/Composer;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p11

    .line 96
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v1

    move-object/from16 v2, p12

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 97
    invoke-static {v1}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->ensureInit(Landroid/content/Context;)V

    .line 98
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v3, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->dockVisibleState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v3}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-nez p0, :cond_26

    if-nez p1, :cond_26

    if-nez p2, :cond_26

    move v4, v3

    goto :goto_27

    :cond_26
    const/4 v4, 0x0

    :goto_27
    if-nez v1, :cond_3c

    if-eqz v4, :cond_3c

    .line 104
    sget-boolean v1, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->fallbackPosted:Z

    if-nez v1, :cond_3e

    .line 105
    sput-boolean v3, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->fallbackPosted:Z

    .line 106
    sget-object v1, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->MAIN:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda2;-><init>(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3c
    if-nez v1, :cond_3f

    :cond_3e
    return-void

    .line 115
    :cond_3f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v3, "zh"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 116
    const-string v1, "\u8ffd\u8e2a"

    goto :goto_54

    :cond_52
    const-string v1, "Track"

    :goto_54
    move-object v3, v1

    .line 117
    sget-object v1, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 118
    invoke-virtual {v1}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v1

    invoke-static {v1}, Landroidx/compose/material/icons/filled/SpatialTrackingKt;->getSpatialTracking(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    new-instance v13, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda3;

    invoke-direct {v13, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackNav$$ExternalSyntheticLambda3;-><init>(Lkotlin/jvm/functions/Function1;)V

    const/16 v17, 0x0

    const/16 v18, 0x300

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-wide/from16 v5, p3

    move-wide/from16 v7, p5

    move-wide/from16 v9, p7

    move-wide/from16 v11, p9

    move-object/from16 v16, v2

    move-object v2, v1

    .line 117
    invoke-static/range {v2 .. v18}, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt;->NavToolbarItemBridge(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;ZJJJJLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    return-void
.end method
