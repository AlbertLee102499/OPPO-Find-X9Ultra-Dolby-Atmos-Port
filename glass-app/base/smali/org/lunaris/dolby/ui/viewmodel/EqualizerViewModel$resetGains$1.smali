.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->resetGains()V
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$resetGains$1"
    f = "EqualizerViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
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
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 457
    iget v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->label:I

    if-nez v0, :cond_57

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 459
    :try_start_a
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    # invokes: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->getBuiltInPresets(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getBuiltInPresets(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 460
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I

    move-result v1

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object p1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->setEqualizerGains(ILjava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    .line 461
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_38} :catch_39

    goto :goto_54

    :catch_39
    move-exception p0

    .line 463
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error resetting gains: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "EqualizerViewModel"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    :goto_54
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 457
    :cond_57
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
