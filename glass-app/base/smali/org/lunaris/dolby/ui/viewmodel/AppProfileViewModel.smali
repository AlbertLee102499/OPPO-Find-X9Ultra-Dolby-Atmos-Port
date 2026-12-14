.class public final Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "AppProfileViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppProfileViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppProfileViewModel.kt\norg/lunaris/dolby/ui/viewmodel/AppProfileViewModel\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,128:1\n1791#2,6:129\n*S KotlinDebug\n*F\n+ 1 AppProfileViewModel.kt\norg/lunaris/dolby/ui/viewmodel/AppProfileViewModel\n*L\n109#1:129,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\u0008\u0007\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018J\u000e\u0010\u0019\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u0016J\u0006\u0010\u001a\u001a\u00020\u0013J\u0010\u0010\u001b\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0008\u0010\u001c\u001a\u00020\u0013H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;",
        "Landroidx/lifecycle/AndroidViewModel;",
        "application",
        "Landroid/app/Application;",
        "<init>",
        "(Landroid/app/Application;)V",
        "appProfileManager",
        "Lorg/lunaris/dolby/data/AppProfileManager;",
        "context",
        "_uiState",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
        "uiState",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getUiState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "isCleared",
        "",
        "loadApps",
        "",
        "setAppProfile",
        "packageName",
        "",
        "profile",
        "",
        "removeAppProfile",
        "clearAllAppProfiles",
        "getProfileName",
        "onCleared",
        "Companion",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$Companion;

.field private static final TAG:Ljava/lang/String; = "AppProfileViewModel"


# instance fields
.field private final _uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
            ">;"
        }
    .end annotation
.end field

.field private final appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

.field private final context:Landroid/app/Application;

.field private isCleared:Z

.field private final uiState:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->Companion:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .registers 4

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    .line 22
    new-instance v0, Lorg/lunaris/dolby/data/AppProfileManager;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/AppProfileManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    .line 23
    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;

    .line 25
    sget-object p1, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;->INSTANCE:Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 26
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    .line 31
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "AppProfileViewModel"

    const-string v1, "ViewModel initialized"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->loadApps()V

    return-void
.end method

.method public static final synthetic access$getAppProfileManager$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lorg/lunaris/dolby/data/AppProfileManager;
    .registers 1

    .line 20
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Landroid/app/Application;
    .registers 1

    .line 20
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;

    return-object p0
.end method

.method public static final synthetic access$getProfileName(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;I)Ljava/lang/String;
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->getProfileName(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 20
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)Z
    .registers 1

    .line 20
    iget-boolean p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->isCleared:Z

    return p0
.end method

.method private final getProfileName(I)Ljava/lang/String;
    .registers 7

    .line 105
    const-string v0, "getStringArray(...)"

    const-string v1, "Unknown"

    .line 106
    :try_start_4
    iget-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;

    invoke-virtual {v2}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lorg/lunaris/dolby/R$array;->dolby_profile_entries:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->context:Landroid/app/Application;

    invoke-virtual {p0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v3, Lorg/lunaris/dolby/R$array;->dolby_profile_values:I

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    array-length v0, p0

    const/4 v3, 0x0

    :goto_24
    if-ge v3, v0, :cond_35

    .line 130
    aget-object v4, p0, v3

    .line 109
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, p1, :cond_32

    goto :goto_36

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    :cond_35
    const/4 v3, -0x1

    :goto_36
    if-ltz v3, :cond_3b

    .line 110
    aget-object p0, v2, v3

    goto :goto_3c

    :cond_3b
    move-object p0, v1

    .line 107
    :goto_3c
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_3f} :catch_40

    return-object p0

    :catch_40
    move-exception p0

    .line 112
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Error getting profile name: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AppProfileViewModel"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public final clearAllAppProfiles()V
    .registers 8

    .line 93
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$clearAllAppProfiles$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getUiState()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final loadApps()V
    .registers 8

    .line 36
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->isCleared:Z

    if-eqz v0, :cond_e

    .line 37
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "AppProfileViewModel"

    const-string v1, "ViewModel cleared, skipping loadApps"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 41
    :cond_e
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$loadApps$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method protected onCleared()V
    .registers 4

    .line 118
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "AppProfileViewModel"

    const-string v2, "ViewModel onCleared"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->isCleared:Z

    .line 120
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/JobKt;->cancelChildren$default(Lkotlin/coroutines/CoroutineContext;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 121
    invoke-super {p0}, Landroidx/lifecycle/AndroidViewModel;->onCleared()V

    return-void
.end method

.method public final removeAppProfile(Ljava/lang/String;)V
    .registers 9

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 81
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$removeAppProfile$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$removeAppProfile$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setAppProfile(Ljava/lang/String;I)V
    .registers 10

    const-string v0, "packageName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;

    const/4 v2, 0x0

    invoke-direct {v0, p2, p0, p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel$setAppProfile$1;-><init>(ILorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
