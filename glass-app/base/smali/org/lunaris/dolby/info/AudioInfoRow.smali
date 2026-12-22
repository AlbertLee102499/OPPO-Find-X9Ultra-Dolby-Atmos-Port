.class public final Lorg/lunaris/dolby/info/AudioInfoRow;
.super Ljava/lang/Object;
.source "AudioInfoRow.java"


# static fields
.field private static final CHANGE:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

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

.field private static final HT_CHANGE:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final HT_CONTENT:Lkotlin/jvm/functions/Function3;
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

.field private static final HT_ITEM:Lkotlin/jvm/functions/Function3;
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

.field private static final ITEM:Lkotlin/jvm/functions/Function3;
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

.field private static htAlwaysState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static last:Landroid/content/Context;

.field private static state:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetstate()Landroidx/compose/runtime/MutableState;
    .registers 1

    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->state:Landroidx/compose/runtime/MutableState;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnow(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfoRow;->now(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 43
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_CHANGE:Lkotlin/jvm/functions/Function1;

    .line 52
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda1;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->CHANGE:Lkotlin/jvm/functions/Function1;

    .line 62
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda2;-><init>()V

    const v1, 0x2d51a702

    const/4 v2, 0x1

    .line 63
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    .line 90
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda3;-><init>()V

    const v1, 0x2d51a704

    .line 91
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_CONTENT:Lkotlin/jvm/functions/Function3;

    .line 106
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda4;-><init>()V

    const v1, 0x2d51a701

    .line 107
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->ITEM:Lkotlin/jvm/functions/Function3;

    .line 113
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioInfoRow$$ExternalSyntheticLambda5;-><init>()V

    const v1, 0x2d51a703

    .line 114
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_ITEM:Lkotlin/jvm/functions/Function3;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .registers 3

    .line 37
    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->ITEM:Lkotlin/jvm/functions/Function3;

    const/4 v1, 0x0

    invoke-interface {p0, v1, v1, v0}, Landroidx/compose/foundation/lazy/LazyListScope;->item(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;)V

    .line 38
    sget-object v0, Lorg/lunaris/dolby/info/Ac4SettingsRow;->ITEM:Lkotlin/jvm/functions/Function3;

    invoke-interface {p0, v1, v1, v0}, Landroidx/compose/foundation/lazy/LazyListScope;->item(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;)V

    .line 39
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->ITEM:Lkotlin/jvm/functions/Function3;

    invoke-interface {p0, v1, v1, v0}, Landroidx/compose/foundation/lazy/LazyListScope;->item(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;)V

    .line 40
    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_ITEM:Lkotlin/jvm/functions/Function3;

    invoke-interface {p0, v1, v1, v0}, Landroidx/compose/foundation/lazy/LazyListScope;->item(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;)V

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Boolean;)Lkotlin/Unit;
    .registers 3

    .line 44
    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->last:Landroid/content/Context;

    if-eqz v0, :cond_16

    .line 46
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->get(Landroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackController;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setAlwaysShow(Z)V

    .line 47
    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->htAlwaysState:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_16

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 49
    :cond_16
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$1(Ljava/lang/Boolean;)Lkotlin/Unit;
    .registers 2

    .line 53
    sget-object v0, Lorg/lunaris/dolby/info/AudioInfoRow;->last:Landroid/content/Context;

    if-eqz v0, :cond_18

    .line 55
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo;->setEnabled(Landroid/content/Context;Z)V

    .line 56
    sget-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->state:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioInfoRow;->now(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 58
    :cond_18
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$2(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 14

    .line 64
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    invoke-interface {p1, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    sput-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->last:Landroid/content/Context;

    .line 65
    sget-object p2, Lorg/lunaris/dolby/info/AudioInfoRow;->state:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    if-nez p2, :cond_30

    .line 66
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfoRow;->now(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 p2, 0x0

    invoke-static {p0, p2, v0, p2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p0

    sput-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->state:Landroidx/compose/runtime/MutableState;

    .line 68
    sget-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->last:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    check-cast p0, Landroid/app/Application;

    new-instance p2, Lorg/lunaris/dolby/info/AudioInfoRow$1;

    invoke-direct {p2}, Lorg/lunaris/dolby/info/AudioInfoRow$1;-><init>()V

    invoke-virtual {p0, p2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 78
    :cond_30
    sget-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->state:Landroidx/compose/runtime/MutableState;

    invoke-interface {p0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    .line 79
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p2

    if-eqz p2, :cond_45

    .line 80
    const-string v1, "\u64ad\u653e\u65f6\u5728\u901a\u77e5\u680f\u663e\u793a\u8bbe\u5907\u3001\u89e3\u7801\u5668\u3001\u58f0\u9053\u3001\u7801\u7387\u3001\u4f4d\u6df1\u3001\u97f3\u91cf"

    goto :goto_47

    :cond_45
    const-string v1, "While playing, show device, decoder, channels, bitrate, bit depth and volume"

    :goto_47
    if-ne p0, v0, :cond_51

    if-eqz p2, :cond_4e

    .line 81
    const-string v0, "\u8fd8\u6ca1\u5141\u8bb8\u901a\u77e5\uff1a\u5173\u6389\u518d\u6253\u5f00\u4e00\u6b21\uff0c\u9009\u201c\u5141\u8bb8\u201d"

    goto :goto_50

    :cond_4e
    const-string v0, "Notifications are not allowed yet: turn this off and on again, then allow"

    :goto_50
    move-object v1, v0

    :cond_51
    move-object v3, v1

    if-eqz p2, :cond_57

    .line 83
    const-string p2, "\u901a\u77e5\u663e\u793a\u97f3\u9891\u4fe1\u606f"

    goto :goto_59

    :cond_57
    const-string p2, "Audio info notification"

    :goto_59
    move-object v2, p2

    if-eqz p0, :cond_5e

    const/4 p0, 0x1

    goto :goto_5f

    :cond_5e
    const/4 p0, 0x0

    :goto_5f
    move v4, p0

    sget-object v5, Lorg/lunaris/dolby/info/AudioInfoRow;->CHANGE:Lkotlin/jvm/functions/Function1;

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 85
    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/NotificationsKt;->getNotifications(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v7

    const/4 v9, 0x0

    const/16 v10, 0x10

    const/4 v6, 0x0

    move-object v8, p1

    .line 82
    invoke-static/range {v2 .. v10}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSwitch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/runtime/Composer;II)V

    .line 86
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$3(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 12

    .line 92
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object p0

    invoke-interface {p1, p0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/Context;

    sput-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->last:Landroid/content/Context;

    .line 93
    sget-object p2, Lorg/lunaris/dolby/info/AudioInfoRow;->htAlwaysState:Landroidx/compose/runtime/MutableState;

    if-nez p2, :cond_24

    .line 94
    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->get(Landroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackController;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isAlwaysShow()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    const/4 p2, 0x2

    const/4 v0, 0x0

    invoke-static {p0, v0, p2, v0}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object p0

    sput-object p0, Lorg/lunaris/dolby/info/AudioInfoRow;->htAlwaysState:Landroidx/compose/runtime/MutableState;

    .line 96
    :cond_24
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p0

    if-eqz p0, :cond_2d

    .line 98
    const-string p2, "\u59cb\u7ec8\u663e\u793a\u5934\u90e8\u8ffd\u8e2a\u9875"

    goto :goto_2f

    :cond_2d
    const-string p2, "Always show head tracking tab"

    :goto_2f
    move-object v0, p2

    if-eqz p0, :cond_35

    .line 99
    const-string p0, "\u672a\u5f00\u542f\u7cfb\u7edf\u5934\u90e8\u8ffd\u8e2a\u65f6\u4e5f\u5728\u5e95\u680f\u663e\u793a\uff0c\u4fbf\u4e8e\u79bb\u7ebf\u6a21\u62df\u9884\u89c8"

    goto :goto_37

    :cond_35
    const-string p0, "Keep the tab in the dock for offline 3D simulation preview"

    :goto_37
    move-object v1, p0

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object p2, Lorg/lunaris/dolby/info/AudioInfoRow;->htAlwaysState:Landroidx/compose/runtime/MutableState;

    .line 100
    invoke-interface {p2}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    sget-object v3, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_CHANGE:Lkotlin/jvm/functions/Function1;

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 101
    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/SpatialTrackingKt;->getSpatialTracking(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v5

    const/4 v7, 0x0

    const/16 v8, 0x10

    const/4 v4, 0x0

    move-object v6, p1

    .line 97
    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSwitch(Ljava/lang/String;Ljava/lang/String;ZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/runtime/Composer;II)V

    .line 102
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$4(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 10

    .line 108
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "\u5f53\u524d\u97f3\u9891\u4fe1\u606f"

    goto :goto_b

    :cond_9
    const-string p0, "Current audio info"

    :goto_b
    move-object v0, p0

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/GraphicEqKt;->getGraphicEq(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    sget-object v3, Lorg/lunaris/dolby/info/AudioInfoRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x4

    const/4 v2, 0x0

    move-object v4, p1

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingsCard(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 109
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$5(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 10

    .line 115
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "\u5934\u90e8\u8ffd\u8e2a\u53ef\u89c6\u5316"

    goto :goto_b

    :cond_9
    const-string p0, "Head tracking visualizer"

    :goto_b
    move-object v0, p0

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/SpatialTrackingKt;->getSpatialTracking(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    sget-object v3, Lorg/lunaris/dolby/info/AudioInfoRow;->HT_CONTENT:Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x4

    const/4 v2, 0x0

    move-object v4, p1

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingsCard(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 116
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static now(Landroid/content/Context;)I
    .registers 2

    .line 30
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->canNotify(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x2

    return p0
.end method
