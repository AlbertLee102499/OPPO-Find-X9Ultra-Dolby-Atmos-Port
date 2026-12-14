.class final Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "HapticFeedbackHelper.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->triggerVibration(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "org.lunaris.dolby.utils.HapticFeedbackHelper$triggerVibration$2"
    f = "HapticFeedbackHelper.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $intensity:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$context:Landroid/content/Context;

    iput-object p2, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$intensity:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;

    iget-object v0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$context:Landroid/content/Context;

    iget-object p0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$intensity:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;-><init>(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 33
    iget v0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->label:I

    if-nez v0, :cond_36

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 35
    :try_start_a
    sget-object p1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->INSTANCE:Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

    iget-object v0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$context:Landroid/content/Context;

    # invokes: Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->getVibrator(Landroid/content/Context;)Landroid/os/Vibrator;
    invoke-static {p1, v0}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->access$getVibrator(Lorg/lunaris/dolby/utils/HapticFeedbackHelper;Landroid/content/Context;)Landroid/os/Vibrator;

    move-result-object p1

    if-nez p1, :cond_17

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 37
    :cond_17
    invoke-virtual {p1}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-nez v0, :cond_20

    .line 38
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 41
    :cond_20
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->INSTANCE:Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

    iget-object p0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$triggerVibration$2;->$intensity:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    # invokes: Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->createVibrationEffect(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;)Landroid/os/VibrationEffect;
    invoke-static {v0, p0}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->access$createVibrationEffect(Lorg/lunaris/dolby/utils/HapticFeedbackHelper;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;)Landroid/os/VibrationEffect;

    move-result-object p0

    if-nez p0, :cond_2d

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 43
    :cond_2d
    invoke-virtual {p1}, Landroid/os/Vibrator;->cancel()V

    .line 44
    invoke-virtual {p1, p0}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_33} :catch_33

    .line 47
    :catch_33
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 33
    :cond_36
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
