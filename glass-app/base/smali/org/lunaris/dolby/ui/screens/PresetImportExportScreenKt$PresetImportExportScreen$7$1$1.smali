.class final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;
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
    c = "org.lunaris.dolby.ui.screens.PresetImportExportScreenKt$PresetImportExportScreen$7$1$1"
    f = "PresetImportExportScreen.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $presetToDelete$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field label:I


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$context:Landroid/content/Context;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 467
    iget v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->label:I

    if-nez v0, :cond_58

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 468
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$15(Landroidx/compose/runtime/MutableState;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;
    invoke-static {v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$15(Landroidx/compose/runtime/MutableState;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->deletePreset(Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V

    .line 469
    sget-object v1, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$context:Landroid/content/Context;

    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$15(Landroidx/compose/runtime/MutableState;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$15(Landroidx/compose/runtime/MutableState;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Preset \'"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' deleted"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    .line 470
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-virtual {p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V

    .line 471
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$13(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$13(Landroidx/compose/runtime/MutableState;Z)V

    .line 472
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$7$1$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x0

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$16(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V
    invoke-static {p0, p1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$16(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V

    .line 473
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 467
    :cond_58
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
