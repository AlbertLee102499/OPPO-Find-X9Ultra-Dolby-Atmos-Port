.class final Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "ProfileCarousel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCarousel(ILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V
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
    c = "org.lunaris.dolby.ui.components.ProfileCarouselKt$ProfileCarousel$1$1"
    f = "ProfileCarousel.kt"
    i = {}
    l = {
        0x52
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x53
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

.field final synthetic $initialPage:I

.field final synthetic $lastPage$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $onProfileChange:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pagerState:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $profileValues:[Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/foundation/pager/PagerState;Lorg/lunaris/dolby/utils/HapticFeedback;I[Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Lorg/lunaris/dolby/utils/HapticFeedback;",
            "I[",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    iput p3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$initialPage:I

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$profileValues:[Ljava/lang/String;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$onProfileChange:Lkotlin/jvm/functions/Function1;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$lastPage$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 11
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

    new-instance v0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    iget v3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$initialPage:I

    iget-object v4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$profileValues:[Ljava/lang/String;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$onProfileChange:Lkotlin/jvm/functions/Function1;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$lastPage$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;-><init>(Landroidx/compose/foundation/pager/PagerState;Lorg/lunaris/dolby/utils/HapticFeedback;I[Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 80
    iget v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_38

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 81
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {p1}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result p1

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$lastPage$delegate:Landroidx/compose/runtime/MutableIntState;

    # invokes: Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCarousel$lambda$3(Landroidx/compose/runtime/MutableIntState;)I
    invoke-static {v1}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->access$ProfileCarousel$lambda$3(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    if-eq p1, v1, :cond_64

    .line 82
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$haptic:Lorg/lunaris/dolby/utils/HapticFeedback;

    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->label:I

    invoke-virtual {p1, v1, v3}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_38

    return-object v0

    .line 83
    :cond_38
    :goto_38
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$lastPage$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {v0}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v0

    # invokes: Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCarousel$lambda$4(Landroidx/compose/runtime/MutableIntState;I)V
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->access$ProfileCarousel$lambda$4(Landroidx/compose/runtime/MutableIntState;I)V

    .line 85
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {p1}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result p1

    iget v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$initialPage:I

    if-eq p1, v0, :cond_64

    .line 86
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$profileValues:[Ljava/lang/String;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {v0}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v0

    aget-object p1, p1, v0

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 87
    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$ProfileCarousel$1$1;->$onProfileChange:Lkotlin/jvm/functions/Function1;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    :cond_64
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
