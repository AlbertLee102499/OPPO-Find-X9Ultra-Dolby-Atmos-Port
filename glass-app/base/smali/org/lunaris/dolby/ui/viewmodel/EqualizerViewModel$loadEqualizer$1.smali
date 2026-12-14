.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEqualizerViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,481:1\n1#2:482\n*E\n"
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$loadEqualizer$1"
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
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 79
    iget v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->label:I

    if-nez v0, :cond_136

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 81
    :try_start_a
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getCurrentProfile()I

    move-result v0

    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$setCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;I)V

    .line 82
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$setCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;)V

    .line 83
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object p1

    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I

    move-result v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/data/DolbyRepository;->getEqualizerGains(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object v4

    .line 85
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    # invokes: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->getBuiltInPresets(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getBuiltInPresets(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p1

    .line 86
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getUserPresets()Ljava/util/List;

    move-result-object v0

    .line 87
    check-cast v0, Ljava/util/Collection;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {v0, p1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 89
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I

    move-result v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->getPresetName(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/lang/String;

    move-result-object v0

    .line 91
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    const-string v2, "AutoEQ"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_78} :catch_113

    .line 94
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    .line 91
    const-string v3, "last_applied_id"

    const-string v5, ""

    if-eqz v1, :cond_96

    .line 92
    :try_start_80
    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_currentAppliedAutoEqId$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getPrefs$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_91

    goto :goto_92

    :cond_91
    move-object v5, v2

    :goto_92
    invoke-interface {v1, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_b2

    .line 94
    :cond_96
    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_currentAppliedAutoEqId$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-interface {v1, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 95
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getPrefs$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 98
    :goto_b2
    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b9

    goto :goto_d2

    :cond_d1
    const/4 v2, 0x0

    :goto_d2
    check-cast v2, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    if-nez v2, :cond_f6

    .line 99
    new-instance v2, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 100
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object v0

    sget v1, Lorg/lunaris/dolby/R$string;->dolby_preset_custom:I

    invoke-virtual {v0, v1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v0, "getString(...)"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v7

    const/4 v8, 0x4

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 99
    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;-><init>(Ljava/lang/String;Ljava/util/List;ZZLorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 106
    :cond_f6
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isCleared:Z
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Z

    move-result v0

    if-nez v0, :cond_133

    .line 107
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    new-instance v1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    .line 111
    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v3}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v3

    .line 107
    invoke-direct {v1, p1, v2, v4, v3}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;-><init>(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_112
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_112} :catch_113

    goto :goto_133

    :catch_113
    move-exception v0

    move-object p1, v0

    .line 115
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isCleared:Z
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Z

    move-result v0

    if-nez v0, :cond_133

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    new-instance v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Error;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_12d

    const-string p1, "Unknown error"

    :cond_12d
    invoke-direct {v0, p1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Error;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 117
    :cond_133
    :goto_133
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 79
    :cond_136
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
