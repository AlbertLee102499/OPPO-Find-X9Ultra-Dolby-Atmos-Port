.class final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetImportExportScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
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
    c = "org.lunaris.dolby.ui.screens.PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1"
    f = "PresetImportExportScreen.kt"
    i = {}
    l = {
        0x3c
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0x3e
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $exportManager:Lorg/lunaris/dolby/data/PresetExportManager;

.field final synthetic $isLoading$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field final synthetic $showExportOptions$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field label:I


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/PresetExportManager;",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$exportManager:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$uri:Landroid/net/Uri;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$isLoading$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$context:Landroid/content/Context;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$showExportOptions$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 11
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

    new-instance v0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$exportManager:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$uri:Landroid/net/Uri;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$isLoading$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$context:Landroid/content/Context;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$showExportOptions$delegate:Landroidx/compose/runtime/MutableState;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 58
    iget v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1d

    if-ne v1, v2, :cond_15

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p1

    goto :goto_37

    :cond_15
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1d
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 59
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$isLoading$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$19(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v2}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$19(Landroidx/compose/runtime/MutableState;Z)V

    .line 60
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$exportManager:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$uri:Landroid/net/Uri;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->label:I

    invoke-virtual {p1, v1, v3, v4}, Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToFile-0E7RQCE(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_37

    return-object v0

    :cond_37
    :goto_37
    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$context:Landroid/content/Context;

    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_4c

    check-cast p1, Lkotlin/Unit;

    .line 62
    sget-object v0, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v2, "Preset exported successfully!"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    goto :goto_68

    :cond_4c
    move-object p1, v0

    .line 65
    sget-object v0, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Export failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 68
    :goto_68
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$isLoading$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$19(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$19(Landroidx/compose/runtime/MutableState;Z)V

    .line 69
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$exportLauncher$1$1$1$1$1;->$showExportOptions$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$7(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p0, v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$7(Landroidx/compose/runtime/MutableState;Z)V

    .line 70
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
