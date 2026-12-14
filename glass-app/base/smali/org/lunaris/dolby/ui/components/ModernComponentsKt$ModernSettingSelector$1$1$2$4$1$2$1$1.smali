.class final Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ModernComponents.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSelector(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/runtime/Composer;II)V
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
    c = "org.lunaris.dolby.ui.components.ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1"
    f = "ModernComponents.kt"
    i = {}
    l = {
        0x1ef
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x1f0
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

.field label:I


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/utils/HapticFeedback;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/utils/HapticFeedback;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 3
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

    new-instance p1, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;-><init>(Lorg/lunaris/dolby/utils/HapticFeedback;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 494
    iget v1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2a

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 495
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$ModernSettingSelector$1$1$2$4$1$2$1$1;->label:I

    invoke-virtual {p1, v1, v3}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2a

    return-object v0

    .line 496
    :cond_2a
    :goto_2a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
