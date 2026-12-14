.class final Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DolbyViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->loadSettings()V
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
    c = "org.lunaris.dolby.ui.viewmodel.DolbyViewModel$loadSettings$1"
    f = "DolbyViewModel.kt"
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

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 19

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 98
    iget v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->label:I

    if-nez v0, :cond_130

    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 100
    :try_start_c
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    iget-object v2, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->app:Landroid/app/Application;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getApp$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Landroid/app/Application;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v0, v2}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v4

    .line 101
    iget-object v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getCurrentProfile()I

    move-result v5

    .line 102
    iget-object v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v9

    .line 104
    new-instance v3, Lorg/lunaris/dolby/domain/models/DolbySettings;

    .line 107
    iget-object v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getBassEnhancerEnabled(I)Z

    move-result v6

    .line 108
    iget-object v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getSavedVolumeLevelerEnabled(I)Z

    move-result v7

    .line 109
    iget-object v0, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v0

    invoke-virtual {v0, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getSavedVolumeLevelerAmount(I)I

    move-result v8

    .line 104
    invoke-direct/range {v3 .. v9}, Lorg/lunaris/dolby/domain/models/DolbySettings;-><init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)V

    move-object v0, v9

    .line 113
    new-instance v2, Lorg/lunaris/dolby/domain/models/ProfileSettings;

    .line 115
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getIeqPreset(I)I

    move-result v7

    .line 116
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getHeadphoneVirtualizerEnabled(I)Z

    move-result v8

    .line 117
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getSpeakerVirtualizerEnabled(I)Z

    move-result v9

    .line 118
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getStereoWideningAmount(I)I

    move-result v10

    .line 119
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getDialogueEnhancerEnabled(I)Z

    move-result v11

    .line 120
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getDialogueEnhancerAmount(I)I

    move-result v12

    .line 121
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getBassLevel(I)I

    move-result v13

    .line 122
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getMidLevel(I)I

    move-result v14

    .line 123
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getTrebleLevel(I)I

    move-result v15

    .line 124
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v4

    invoke-virtual {v4, v5}, Lorg/lunaris/dolby/data/DolbyRepository;->getBassCurve(I)I

    move-result v16

    move v6, v5

    move-object v5, v2

    .line 113
    invoke-direct/range {v5 .. v16}, Lorg/lunaris/dolby/domain/models/ProfileSettings;-><init>(IIZZIZIIIII)V

    move-object v2, v5

    move v5, v6

    .line 127
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->isCleared:Z
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Z

    move-result v4

    if-nez v4, :cond_12d

    .line 128
    iget-object v4, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v4

    new-instance v6, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    .line 131
    iget-object v7, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v7}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v7

    invoke-virtual {v7, v5, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->getPresetName(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/lang/String;

    move-result-object v0

    .line 132
    iget-object v5, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v5}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v5

    invoke-virtual {v5}, Lorg/lunaris/dolby/data/DolbyRepository;->isOnSpeaker()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    .line 128
    invoke-direct {v6, v3, v2, v0, v5}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;-><init>(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)V

    invoke-interface {v4, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_f3
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f3} :catch_f4

    goto :goto_12d

    :catch_f4
    move-exception v0

    .line 136
    iget-object v2, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->isCleared:Z
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Z

    move-result v2

    if-nez v2, :cond_12d

    .line 137
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Error loading settings: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "DolbyViewModel"

    invoke-virtual {v2, v4, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    iget-object v1, v1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$loadSettings$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v2, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_127

    const-string v0, "Unknown error"

    :cond_127
    invoke-direct {v2, v0}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;-><init>(Ljava/lang/String;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 141
    :cond_12d
    :goto_12d
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 98
    :cond_130
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
