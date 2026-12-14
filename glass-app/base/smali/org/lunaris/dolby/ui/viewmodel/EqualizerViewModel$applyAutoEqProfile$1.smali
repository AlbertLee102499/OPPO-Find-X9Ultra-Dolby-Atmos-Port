.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->applyAutoEqProfile(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1$WhenMappings;
    }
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
    value = "SMAP\nEqualizerViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,481:1\n1586#2:482\n1661#2,3:483\n1807#2,3:486\n*S KotlinDebug\n*F\n+ 1 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1\n*L\n171#1:482\n171#1:483,3\n178#1:486,3\n*E\n"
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$applyAutoEqProfile$1"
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
.field final synthetic $autoEqString:Ljava/lang/String;

.field final synthetic $headphoneName:Ljava/lang/String;

.field final synthetic $state:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$autoEqString:Ljava/lang/String;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$headphoneName:Ljava/lang/String;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$state:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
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

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$autoEqString:Ljava/lang/String;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$headphoneName:Ljava/lang/String;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$state:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    const-string v0, "getString(...)"

    const-string v1, "EqualizerViewModel"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 157
    iget v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->label:I

    if-nez v2, :cond_150

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 159
    :try_start_e
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$autoEqString:Ljava/lang/String;

    # invokes: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->parseAutoEqString(Ljava/lang/String;)Ljava/util/Map;
    invoke-static {p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$parseAutoEqString(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 160
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_26

    .line 161
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string p1, "Failed to parse AutoEQ string"

    invoke-virtual {p0, v1, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 165
    :cond_26
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v2

    sget-object v3, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v2

    aget v2, v3, v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_51

    const/4 v4, 0x2

    if-eq v2, v4, :cond_4a

    const/4 v4, 0x3

    if-ne v2, v4, :cond_44

    .line 168
    sget-object v2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_20()Ljava/util/List;

    move-result-object v2

    goto :goto_57

    .line 165
    :cond_44
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 167
    :cond_4a
    sget-object v2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_15()Ljava/util/List;

    move-result-object v2

    goto :goto_57

    .line 166
    :cond_51
    sget-object v2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_10()Ljava/util/List;

    move-result-object v2

    .line 171
    :goto_57
    check-cast v2, Ljava/lang/Iterable;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    .line 482
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .line 483
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_91

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 484
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 172
    # invokes: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->interpolateGainForFrequency(ILjava/util/Map;)I
    invoke-static {v4, v6, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$interpolateGainForFrequency(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;ILjava/util/Map;)I

    move-result v7

    .line 173
    new-instance v8, Lorg/lunaris/dolby/domain/models/BandGain;

    const/16 v9, -0x96

    const/16 v10, 0x96

    invoke-static {v7, v9, v10}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    invoke-direct {v8, v6, v7}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 484
    invoke-interface {v5, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6c

    .line 485
    :cond_91
    check-cast v5, Ljava/util/List;

    .line 176
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object p1

    sget v2, Lorg/lunaris/dolby/R$string;->dolby_autoeq_preset_name:I

    iget-object v4, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$headphoneName:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p1, v2, v4}, Landroid/app/Application;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 178
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$state:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    check-cast v2, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getPresets()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 486
    instance-of v4, v2, Ljava/util/Collection;

    if-eqz v4, :cond_c0

    move-object v4, v2

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_c0

    goto :goto_e3

    .line 487
    :cond_c0
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 178
    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_c4

    .line 179
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v2

    invoke-virtual {v2, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->deleteUserPreset(Ljava/lang/String;)V

    .line 182
    :cond_e3
    :goto_e3
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v2

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v3}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v3

    invoke-virtual {v2, p1, v5, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->addUserPreset(Ljava/lang/String;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    .line 183
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object p1

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I

    move-result v2

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;
    invoke-static {v3}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v3

    invoke-virtual {p1, v2, v5, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->setEqualizerGains(ILjava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    .line 185
    sget-object v6, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/content/Context;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;

    move-result-object p1

    sget v2, Lorg/lunaris/dolby/R$string;->dolby_autoeq_applied:I

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->$headphoneName:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/app/Application;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 186
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V
    :try_end_132
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_132} :catch_133

    goto :goto_14d

    :catch_133
    move-exception v0

    move-object p0, v0

    .line 188
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Error applying AutoEQ profile: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    :goto_14d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 157
    :cond_150
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
