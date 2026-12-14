.class final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "EqualizerViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->applyAutoEqProfileNetwork(Landroid/content/Context;Lorg/lunaris/dolby/data/autoeq/IndexEntry;)V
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
    c = "org.lunaris.dolby.ui.viewmodel.EqualizerViewModel$applyAutoEqProfileNetwork$1"
    f = "EqualizerViewModel.kt"
    i = {}
    l = {
        0x8b
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x8d
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/data/autoeq/IndexEntry;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$ctx:Landroid/content/Context;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$ctx:Landroid/content/Context;

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/data/autoeq/IndexEntry;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 137
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_47

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 138
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_isSearchLoading:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_isSearchLoading$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 139
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getAutoEqRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    move-result-object p1

    if-nez p1, :cond_35

    const-string p1, "autoEqRepository"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_35
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    invoke-virtual {v1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->getId()Ljava/lang/String;

    move-result-object v1

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->label:I

    invoke-virtual {p1, v1, v3}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->getProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_47

    return-object v0

    .line 137
    :cond_47
    :goto_47
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    if-eqz p1, :cond_81

    .line 142
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getPrefs$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    invoke-virtual {v1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "last_applied_id"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 143
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_currentAppliedAutoEqId$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    invoke-virtual {v1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 145
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->getGraphicEq()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->applyAutoEqProfile(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_a0

    .line 147
    :cond_81
    sget-object v2, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$ctx:Landroid/content/Context;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to download profile for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 149
    :goto_a0
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_isSearchLoading:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$get_isSearchLoading$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 150
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
