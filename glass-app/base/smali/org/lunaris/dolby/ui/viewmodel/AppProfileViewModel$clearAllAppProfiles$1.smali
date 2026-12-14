.class final Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppProfileViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->clearAllAppProfiles()V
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
    c = "org.lunaris.dolby.ui.viewmodel.AppProfileViewModel$clearAllAppProfiles$1"
    f = "AppProfileViewModel.kt"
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
            "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 93
    iget v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->label:I

    if-nez v0, :cond_4b

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 95
    :try_start_a
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;

    move-result-object p1

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/AppProfileManager;->clearAllAppProfiles()V

    .line 96
    sget-object v0, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Landroid/app/Application;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    const-string v2, "All app profiles cleared"

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 97
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->loadApps()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_2b} :catch_2c

    goto :goto_48

    :catch_2c
    move-exception v0

    move-object p0, v0

    .line 99
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error clearing app profiles: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AppProfileViewModel"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    :goto_48
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 93
    :cond_4b
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
