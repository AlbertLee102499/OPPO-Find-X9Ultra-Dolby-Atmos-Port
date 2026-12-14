.class final Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppProfileViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->loadApps()V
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
    c = "org.lunaris.dolby.ui.viewmodel.AppProfileViewModel$loadApps$1"
    f = "AppProfileViewModel.kt"
    i = {}
    l = {
        0x2c
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x2d
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 41
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_19

    if-ne v1, v2, :cond_11

    :try_start_b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_e} :catch_f

    goto :goto_39

    :catch_f
    move-exception p1

    goto :goto_5c

    :cond_11
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_19
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 43
    :try_start_1c
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    sget-object v1, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;->INSTANCE:Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;

    invoke-interface {p1, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 44
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;

    move-result-object p1

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->label:I

    invoke-virtual {p1, v1}, Lorg/lunaris/dolby/data/AppProfileManager;->getInstalledApps(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_39

    return-object v0

    .line 41
    :cond_39
    :goto_39
    check-cast p1, Ljava/util/List;

    .line 45
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/AppProfileManager;->getAppsWithProfiles()Ljava/util/Map;

    move-result-object v0

    .line 47
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->isCleared:Z
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Z

    move-result v1

    if-nez v1, :cond_94

    .line 48
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v2, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Success;

    invoke-direct {v2, p1, v0}, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Success;-><init>(Ljava/util/List;Ljava/util/Map;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_5b} :catch_f

    goto :goto_94

    .line 54
    :goto_5c
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->isCleared:Z
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Z

    move-result v0

    if-nez v0, :cond_94

    .line 55
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error loading apps: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppProfileViewModel"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    new-instance v0, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Error;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_8e

    const-string p1, "Unknown error"

    :cond_8e
    invoke-direct {v0, p1}, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Error;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 59
    :cond_94
    :goto_94
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
