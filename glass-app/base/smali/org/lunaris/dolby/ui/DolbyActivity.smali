.class public final Lorg/lunaris/dolby/ui/DolbyActivity;
.super Landroidx/activity/ComponentActivity;
.source "DolbyActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/ui/DolbyActivity$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDolbyActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DolbyActivity.kt\norg/lunaris/dolby/ui/DolbyActivity\n+ 2 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt\n*L\n1#1,167:1\n70#2,11:168\n70#2,11:179\n*S KotlinDebug\n*F\n+ 1 DolbyActivity.kt\norg/lunaris/dolby/ui/DolbyActivity\n*L\n31#1:168,11\n32#1:179,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000L\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0008\u0003\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006*\u0002\u001b\u001e\u0008\u0007\u0018\u0000 (2\u00020\u0001:\u0001(B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010 \u001a\u00020!2\u0008\u0010\"\u001a\u0004\u0018\u00010#H\u0014J\u0008\u0010$\u001a\u00020!H\u0002J\u0008\u0010%\u001a\u00020!H\u0002J\u0008\u0010&\u001a\u00020!H\u0002J\u0008\u0010\'\u001a\u00020!H\u0014R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007R\u001b\u0010\n\u001a\u00020\u000b8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000e\u0010\t\u001a\u0004\u0008\u000c\u0010\rR#\u0010\u000f\u001a\n \u0011*\u0004\u0018\u00010\u00100\u00108BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0014\u0010\t\u001a\u0004\u0008\u0012\u0010\u0013R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001a\u001a\u00020\u001bX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001cR\u0010\u0010\u001d\u001a\u00020\u001eX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001f\u00a8\u0006)"
    }
    d2 = {
        "Lorg/lunaris/dolby/ui/DolbyActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "dolbyViewModel",
        "Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;",
        "getDolbyViewModel",
        "()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;",
        "dolbyViewModel$delegate",
        "Lkotlin/Lazy;",
        "equalizerViewModel",
        "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
        "getEqualizerViewModel",
        "()Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
        "equalizerViewModel$delegate",
        "audioManager",
        "Landroid/media/AudioManager;",
        "kotlin.jvm.PlatformType",
        "getAudioManager",
        "()Landroid/media/AudioManager;",
        "audioManager$delegate",
        "handler",
        "Landroid/os/Handler;",
        "isAudioCallbackRegistered",
        "",
        "isActivityActive",
        "audioDeviceCallback",
        "org/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1",
        "Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;",
        "lifecycleObserver",
        "org/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1",
        "Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "registerAudioCallback",
        "unregisterAudioCallback",
        "cleanupResources",
        "onDestroy",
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

.field public static final Companion:Lorg/lunaris/dolby/ui/DolbyActivity$Companion;

.field private static final TAG:Ljava/lang/String; = "DolbyActivity"


# instance fields
.field private final audioDeviceCallback:Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;

.field private final audioManager$delegate:Lkotlin/Lazy;

.field private final dolbyViewModel$delegate:Lkotlin/Lazy;

.field private final equalizerViewModel$delegate:Lkotlin/Lazy;

.field private final handler:Landroid/os/Handler;

.field private isActivityActive:Z

.field private isAudioCallbackRegistered:Z

.field private final lifecycleObserver:Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;


# direct methods
.method public static synthetic $r8$lambda$AUvL_oo5BgeNt6Q3c3lrujI7oYc(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/ui/DolbyActivity;->onCreate$lambda$0$0(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Q_JReuQaB3Cyk9uUkAPE-dOqyN4(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 3

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/ui/DolbyActivity;->onCreate$lambda$0$0$0(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/ui/DolbyActivity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/ui/DolbyActivity;->Companion:Lorg/lunaris/dolby/ui/DolbyActivity$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/ui/DolbyActivity;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 8

    .line 29
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 31
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 172
    new-instance v1, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$1;

    invoke-direct {v1, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 174
    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v3

    .line 176
    new-instance v4, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$2;

    invoke-direct {v4, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 178
    new-instance v5, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$3;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    .line 174
    invoke-direct {v2, v3, v4, v1, v5}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v2, Lkotlin/Lazy;

    .line 31
    iput-object v2, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->dolbyViewModel$delegate:Lkotlin/Lazy;

    .line 183
    new-instance v1, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$4;

    invoke-direct {v1, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$4;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 185
    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v3

    .line 187
    new-instance v4, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$5;

    invoke-direct {v4, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$5;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 189
    new-instance v5, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$6;

    invoke-direct {v5, v6, v0}, Lorg/lunaris/dolby/ui/DolbyActivity$special$$inlined$viewModels$default$6;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    .line 185
    invoke-direct {v2, v3, v4, v1, v5}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v2, Lkotlin/Lazy;

    .line 32
    iput-object v2, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->equalizerViewModel$delegate:Lkotlin/Lazy;

    .line 34
    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->audioManager$delegate:Lkotlin/Lazy;

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;

    .line 40
    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->audioDeviceCallback:Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;

    .line 60
    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->lifecycleObserver:Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;

    return-void
.end method

.method public static final synthetic access$cleanupResources(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 1

    .line 29
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->cleanupResources()V

    return-void
.end method

.method public static final synthetic access$getDolbyViewModel(Lorg/lunaris/dolby/ui/DolbyActivity;)Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    .registers 1

    .line 29
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getHandler$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Landroid/os/Handler;
    .registers 1

    .line 29
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$isActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Z
    .registers 1

    .line 29
    iget-boolean p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isActivityActive:Z

    return p0
.end method

.method public static final synthetic access$registerAudioCallback(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 1

    .line 29
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->registerAudioCallback()V

    return-void
.end method

.method public static final synthetic access$setActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;Z)V
    .registers 2

    .line 29
    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isActivityActive:Z

    return-void
.end method

.method public static final synthetic access$unregisterAudioCallback(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 1

    .line 29
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->unregisterAudioCallback()V

    return-void
.end method

.method static final audioManager_delegate$lambda$0(Lorg/lunaris/dolby/ui/DolbyActivity;)Landroid/media/AudioManager;
    .registers 2

    .line 34
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final cleanupResources()V
    .registers 5

    .line 148
    const-string v0, "DolbyActivity"

    .line 149
    :try_start_2
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->unregisterAudioCallback()V

    .line 150
    iget-object v1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 151
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v1

    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->lifecycleObserver:Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;

    check-cast p0, Landroidx/lifecycle/LifecycleObserver;

    invoke-virtual {v1, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 152
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "Resources cleaned up successfully"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 154
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error during cleanup: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final getAudioManager()Landroid/media/AudioManager;
    .registers 1

    .line 34
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->audioManager$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    .registers 1

    .line 31
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->dolbyViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    return-object p0
.end method

.method private final getEqualizerViewModel()Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;
    .registers 1

    .line 32
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->equalizerViewModel$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    return-object p0
.end method

.method static final onCreate$lambda$0(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 9

    const-string v0, "C108@3808L372,108@3797L383:DolbyActivity.kt#rq1fsy"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, -0x1

    const-string v1, "org.lunaris.dolby.ui.DolbyActivity.onCreate.<anonymous> (DolbyActivity.kt:108)"

    const v3, -0xc0dd406

    invoke-static {v3, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 109
    :cond_25
    new-instance p2, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda2;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    const/16 p0, 0x36

    const v0, -0x404c1c26

    invoke-static {v0, v2, p2, p1, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v2, p0

    check-cast v2, Lkotlin/jvm/functions/Function2;

    const/16 v4, 0x180

    const/4 v5, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v3, p1

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/ui/theme/ThemeKt;->DolbyTheme(ZZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_4d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_4d

    :cond_49
    move-object v3, p1

    .line 108
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 120
    :cond_4d
    :goto_4d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onCreate$lambda$0$0(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 16

    const-string v1, "C111@3932L11,112@3970L196,109@3826L340:DolbyActivity.kt#rq1fsy"

    invoke-static {p1, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, p2, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_d

    move v1, v3

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    and-int/lit8 v2, p2, 0x1

    invoke-interface {p1, v1, v2}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_25

    const/4 v1, -0x1

    const-string v2, "org.lunaris.dolby.ui.DolbyActivity.onCreate.<anonymous>.<anonymous> (DolbyActivity.kt:109)"

    const v4, -0x404c1c26

    invoke-static {v4, p2, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 111
    :cond_25
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v0, v1, v3, v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 112
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v2, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v1, p1, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/compose/material3/ColorScheme;->getSurface-0d7_KjU()J

    move-result-wide v1

    .line 113
    new-instance v4, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    const/16 v5, 0x36

    const v6, 0x4fe6d935    # 7.745989E9f

    invoke-static {v6, v3, v4, p1, v5}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const v11, 0xc00006

    const/16 v12, 0x7a

    move-wide v2, v1

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v10, p1

    .line 110
    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_69

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_69

    .line 109
    :cond_66
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 119
    :cond_69
    :goto_69
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final onCreate$lambda$0$0$0(Lorg/lunaris/dolby/ui/DolbyActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 6

    const-string v0, "C113@3992L156:DolbyActivity.kt#rq1fsy"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_3d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, -0x1

    const-string v1, "org.lunaris.dolby.ui.DolbyActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (DolbyActivity.kt:113)"

    const v2, 0x4fe6d935    # 7.745989E9f

    invoke-static {v2, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 115
    :cond_24
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p2

    .line 116
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getEqualizerViewModel()Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    move-result-object p0

    sget v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->$stable:I

    shl-int/lit8 v0, v0, 0x3

    .line 114
    invoke-static {p2, p0, p1, v0}, Lorg/lunaris/dolby/ui/screens/NavigationKt;->DolbyNavHost(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_40

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_40

    .line 113
    :cond_3d
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 118
    :cond_40
    :goto_40
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private final registerAudioCallback()V
    .registers 5

    .line 124
    const-string v0, "DolbyActivity"

    iget-boolean v1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isAudioCallbackRegistered:Z

    if-nez v1, :cond_37

    .line 126
    :try_start_6
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->audioDeviceCallback:Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;

    check-cast v2, Landroid/media/AudioDeviceCallback;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v3}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    const/4 v1, 0x1

    .line 127
    iput-boolean v1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isAudioCallbackRegistered:Z

    .line 128
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "Audio callback registered"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p0

    .line 130
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to register audio callback: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_37
    return-void
.end method

.method private final unregisterAudioCallback()V
    .registers 5

    .line 136
    const-string v0, "DolbyActivity"

    iget-boolean v1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isAudioCallbackRegistered:Z

    if-eqz v1, :cond_35

    .line 138
    :try_start_6
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->audioDeviceCallback:Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;

    check-cast v2, Landroid/media/AudioDeviceCallback;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    const/4 v1, 0x0

    .line 139
    iput-boolean v1, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->isAudioCallbackRegistered:Z

    .line 140
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "Audio callback unregistered"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p0

    .line 142
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to unregister audio callback: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_35
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 10

    .line 103
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 104
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Activity onCreate"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    sget-object v2, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v4, "activity-create"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning$default(Lorg/lunaris/dolby/service/DolbyEffectService$Companion;Landroid/content/Context;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 106
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    iget-object v0, p0, Lorg/lunaris/dolby/ui/DolbyActivity;->lifecycleObserver:Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;

    check-cast v0, Landroidx/lifecycle/LifecycleObserver;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 108
    move-object p1, p0

    check-cast p1, Landroidx/activity/ComponentActivity;

    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda3;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    const p0, -0xc0dd406

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    check-cast p0, Lkotlin/jvm/functions/Function2;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0, v1, v0}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    return-void
.end method

.method protected onDestroy()V
    .registers 4

    .line 159
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "DolbyActivity"

    const-string v2, "Activity onDestroy"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-super {p0}, Landroidx/activity/ComponentActivity;->onDestroy()V

    return-void
.end method
