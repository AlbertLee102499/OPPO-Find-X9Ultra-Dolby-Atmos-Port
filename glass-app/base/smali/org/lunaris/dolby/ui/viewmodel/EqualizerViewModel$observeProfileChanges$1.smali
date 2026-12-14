.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->observeProfileChanges()V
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$observeProfileChanges$1"
    f = "EqualizerViewModel.kt"
    i = {}
    l = {
        0x43
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        -0x1
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 66
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-eq v1, v2, :cond_13

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_13
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_39

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 67
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object p1

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getCurrentProfile()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance v1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1$1;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {v1, v3}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;->label:I

    invoke-interface {p1, v1, v3}, Lkotlinx/coroutines/flow/StateFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_39

    return-object v0

    :cond_39
    :goto_39
    new-instance p0, Lkotlin/KotlinNothingValueException;

    invoke-direct {p0}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p0
.end method
