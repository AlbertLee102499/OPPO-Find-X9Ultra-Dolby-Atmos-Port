.class final Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AppProfileViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->setAppProfile(Ljava/lang/String;I)V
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
    c = "org.lunaris.dolby.ui.viewmodel.AppProfileViewModel$setAppProfile$1"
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
.field final synthetic $packageName:Ljava/lang/String;

.field final synthetic $profile:I

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;


# direct methods
.method constructor <init>(ILorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$profile:I

    iput-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$packageName:Ljava/lang/String;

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

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;

    iget v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$profile:I

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$packageName:Ljava/lang/String;

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;-><init>(ILorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    const-string v0, "Profile set to: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 63
    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->label:I

    if-nez v1, :cond_85

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 65
    :try_start_c
    iget p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$profile:I
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_e} :catch_66

    .line 69
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    const/4 v2, -0x1

    if-ne p1, v2, :cond_30

    .line 66
    :try_start_13
    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;

    move-result-object p1

    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$packageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lorg/lunaris/dolby/data/AppProfileManager;->removeAppProfile(Ljava/lang/String;)V

    .line 67
    sget-object v1, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Landroid/app/Application;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroid/content/Context;

    const-string v3, "Profile reset to default"

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    goto :goto_60

    .line 69
    :cond_30
    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;
    invoke-static {v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$packageName:Ljava/lang/String;

    iget v2, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$profile:I

    invoke-virtual {p1, v1, v2}, Lorg/lunaris/dolby/data/AppProfileManager;->setAppProfile(Ljava/lang/String;I)V

    .line 70
    iget-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iget v1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->$profile:I

    # invokes: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->getProfileName(I)Ljava/lang/String;
    invoke-static {p1, v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getProfileName(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;I)Ljava/lang/String;

    move-result-object p1

    .line 71
    sget-object v1, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;
    invoke-static {v2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Landroid/app/Application;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 73
    :goto_60
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->loadApps()V
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_65} :catch_66

    goto :goto_82

    :catch_66
    move-exception v0

    move-object p0, v0

    .line 75
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error setting app profile: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AppProfileViewModel"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    :goto_82
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 63
    :cond_85
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
