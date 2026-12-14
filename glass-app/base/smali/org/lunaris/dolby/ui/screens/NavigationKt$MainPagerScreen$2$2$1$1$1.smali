.class final Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Navigation.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/NavigationKt;->MainPagerScreen(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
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
    c = "org.lunaris.dolby.ui.screens.NavigationKt$MainPagerScreen$2$2$1$1$1"
    f = "Navigation.kt"
    i = {}
    l = {
        0x78,
        0x79,
        0x7a
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x79,
        0x7a,
        0x7c
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $pagerState:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $route:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;Landroidx/compose/foundation/pager/PagerState;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$route:Ljava/lang/String;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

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

    new-instance p1, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$route:Ljava/lang/String;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;-><init>(Ljava/lang/String;Landroidx/compose/foundation/pager/PagerState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 118
    iget v1, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->label:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v1, :cond_1f

    if-eq v1, v4, :cond_1a

    if-eq v1, v3, :cond_1a

    if-ne v1, v2, :cond_12

    goto :goto_1a

    :cond_12
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1a
    :goto_1a
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_a7

    :cond_1f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 119
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$route:Ljava/lang/String;

    const-string v1, "head_tracking"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->label:I

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lorg/lunaris/dolby/fix/PagerFeel;->animateScrollToPage(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a7

    goto :goto_a6

    :cond_3f
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v5, -0x2ad897de

    if-eq v1, v5, :cond_8b

    const v2, 0x32473ed2

    if-eq v1, v2, :cond_6f

    const v2, 0x5582bc23

    if-eq v1, v2, :cond_53

    goto :goto_a7

    :cond_53
    const-string v1, "settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5c

    goto :goto_a7

    .line 120
    :cond_5c
    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->label:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x6

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lorg/lunaris/dolby/fix/PagerFeel;->animateScrollToPage(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a7

    goto :goto_a6

    .line 119
    :cond_6f
    const-string v1, "equalizer"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_78

    goto :goto_a7

    .line 121
    :cond_78
    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->label:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x6

    const/4 v10, 0x0

    invoke-static/range {v4 .. v10}, Lorg/lunaris/dolby/fix/PagerFeel;->animateScrollToPage(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a7

    goto :goto_a6

    .line 119
    :cond_8b
    const-string v1, "advanced"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_94

    goto :goto_a7

    .line 122
    :cond_94
    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->$pagerState:Landroidx/compose/foundation/pager/PagerState;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$MainPagerScreen$2$2$1$1$1;->label:I

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x6

    const/4 v9, 0x0

    invoke-static/range {v3 .. v9}, Lorg/lunaris/dolby/fix/PagerFeel;->animateScrollToPage(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_a7

    :goto_a6
    return-object v0

    .line 124
    :cond_a7
    :goto_a7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
