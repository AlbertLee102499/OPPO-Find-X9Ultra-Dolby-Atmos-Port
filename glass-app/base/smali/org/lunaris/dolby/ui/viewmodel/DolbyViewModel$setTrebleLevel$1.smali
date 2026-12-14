.class final Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DolbyViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->setTrebleLevel(I)V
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
    c = "org.lunaris.dolby.ui.viewmodel.DolbyViewModel$setTrebleLevel$1"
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
.field final synthetic $level:I

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;ILkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iput p2, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->$level:I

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iget p0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->$level:I

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    const-string v0, "DolbyViewModel"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 221
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->label:I

    if-nez v1, :cond_8c

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 223
    :try_start_c
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object p1

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getCurrentProfile()I

    move-result p1

    .line 224
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v1

    iget v2, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->$level:I

    invoke-virtual {v1, p1, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->setTrebleLevel(II)V

    .line 225
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    invoke-virtual {p1}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->loadSettings()V
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_c .. :try_end_26} :catch_51
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_26} :catch_27

    goto :goto_89

    :catch_27
    move-exception p1

    .line 230
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error setting treble level: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    new-instance p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;

    const-string v0, "Failed to set treble level"

    invoke-direct {p1, v0}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_89

    :catch_51
    move-exception p1

    .line 227
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Invalid treble level: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$setTrebleLevel$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    new-instance v0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Error;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 233
    :goto_89
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 221
    :cond_8c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
