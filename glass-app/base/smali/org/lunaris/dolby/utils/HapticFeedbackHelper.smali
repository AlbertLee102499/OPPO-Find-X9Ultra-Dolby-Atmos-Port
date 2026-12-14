.class public final Lorg/lunaris/dolby/utils/HapticFeedbackHelper;
.super Ljava/lang/Object;
.source "HapticFeedbackHelper.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;,
        Lorg/lunaris/dolby/utils/HapticFeedbackHelper$WhenMappings;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001:\u0001\u0011B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0086@\u00a2\u0006\u0002\u0010\u000cJ\u0012\u0010\r\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u0008\u001a\u00020\tH\u0002J\u0012\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u0006\u0010\n\u001a\u00020\u000bH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lorg/lunaris/dolby/utils/HapticFeedbackHelper;",
        "",
        "<init>",
        "()V",
        "executor",
        "Lkotlinx/coroutines/ExecutorCoroutineDispatcher;",
        "triggerVibration",
        "",
        "context",
        "Landroid/content/Context;",
        "intensity",
        "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
        "(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getVibrator",
        "Landroid/os/Vibrator;",
        "createVibrationEffect",
        "Landroid/os/VibrationEffect;",
        "HapticIntensity",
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

.field public static final INSTANCE:Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

.field private static final executor:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

    invoke-direct {v0}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->INSTANCE:Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

    .line 22
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    const-string v1, "newSingleThreadExecutor(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->executor:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$createVibrationEffect(Lorg/lunaris/dolby/utils/HapticFeedbackHelper;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;)Landroid/os/VibrationEffect;
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->createVibrationEffect(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getVibrator(Lorg/lunaris/dolby/utils/HapticFeedbackHelper;Landroid/content/Context;)Landroid/os/Vibrator;
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->getVibrator(Landroid/content/Context;)Landroid/os/Vibrator;

    move-result-object p0

    return-object p0
.end method

.method private final createVibrationEffect(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;)Landroid/os/VibrationEffect;
    .registers 3

    .line 61
    :try_start_0
    sget-object p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    const/4 v0, 0x2

    if-eq p0, p1, :cond_32

    if-eq p0, v0, :cond_2d

    const/4 v0, 0x3

    if-eq p0, v0, :cond_27

    const/4 v0, 0x4

    if-eq p0, v0, :cond_22

    const/4 p1, 0x5

    if-ne p0, p1, :cond_1c

    .line 71
    invoke-static {p1}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 61
    :cond_1c
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 69
    :cond_22
    invoke-static {p1}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    :cond_27
    const/4 p0, 0x0

    .line 67
    invoke-static {p0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 65
    :cond_2d
    invoke-static {v0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0

    return-object p0

    .line 63
    :cond_32
    invoke-static {v0}, Landroid/os/VibrationEffect;->createPredefined(I)Landroid/os/VibrationEffect;

    move-result-object p0
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    return-object p0

    :catch_37
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getVibrator(Landroid/content/Context;)Landroid/os/Vibrator;
    .registers 3

    const/4 p0, 0x0

    .line 52
    :try_start_1
    const-string v0, "vibrator_manager"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Landroid/os/VibratorManager;

    if-eqz v0, :cond_e

    check-cast p1, Landroid/os/VibratorManager;

    goto :goto_f

    :cond_e
    move-object p1, p0

    :goto_f
    if-eqz p1, :cond_15

    .line 53
    invoke-virtual {p1}, Landroid/os/VibratorManager;->getDefaultVibrator()Landroid/os/Vibrator;

    move-result-object p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_15} :catch_15

    :catch_15
    :cond_15
    return-object p0
.end method


# virtual methods
.method public final triggerVibration(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 33
    sget-object p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->executor:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    check-cast p0, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;-><init>(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {p0, v0, p3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_17

    return-object p0

    :cond_17
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
