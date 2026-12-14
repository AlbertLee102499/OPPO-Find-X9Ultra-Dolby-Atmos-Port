.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->setBandGain(II)V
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$setBandGain$1"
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
.field final synthetic $gain:I

.field final synthetic $index:I

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;IILkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput p2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$index:I

    iput p3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$gain:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$index:I

    iget p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$gain:I

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;IILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    const-string v0, "Cannot edit "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 367
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->label:I

    if-nez v1, :cond_108

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 369
    :try_start_c
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 370
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    if-eqz v1, :cond_105

    .line 371
    move-object v1, p1

    check-cast v1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v1

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object v2

    sget v3, Lorg/lunaris/dolby/R$string;->dolby_preset_default:I

    invoke-virtual {v2, v3}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ae

    .line 372
    move-object v1, p1

    check-cast v1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v1

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v2

    if-eq v1, v2, :cond_ae

    .line 373
    sget-object v3, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    .line 374
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    .line 375
    move-object v1, p1

    check-cast v1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v1

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v1

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandMode;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    .line 376
    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object p1

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p1

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/BandMode;->getDisplayName()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " preset in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " mode. Switch to "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " or select a different preset."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x4

    const/4 v8, 0x0

    const/4 v6, 0x0

    .line 373
    invoke-static/range {v3 .. v8}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 378
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 380
    :cond_ae
    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getBandGains()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 381
    iget v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$index:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/domain/models/BandGain;

    iget v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->$gain:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static {v1, v5, v2, v3, v4}, Lorg/lunaris/dolby/domain/models/BandGain;->copy$default(Lorg/lunaris/dolby/domain/models/BandGain;IIILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/BandGain;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 382
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I

    move-result v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v2

    invoke-virtual {v0, v1, p1, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->setEqualizerGains(ILjava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    .line 383
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V
    :try_end_e8
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_e8} :catch_e9

    goto :goto_105

    :catch_e9
    move-exception v0

    move-object p0, v0

    .line 386
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error setting band gain: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "EqualizerViewModel"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 388
    :cond_105
    :goto_105
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 367
    :cond_108
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
