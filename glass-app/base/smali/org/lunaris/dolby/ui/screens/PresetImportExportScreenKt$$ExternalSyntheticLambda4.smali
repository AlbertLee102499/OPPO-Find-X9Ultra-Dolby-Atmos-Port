.class public final synthetic Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

.field public final synthetic f$1:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$10:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$11:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Lorg/lunaris/dolby/data/PresetExportManager;

.field public final synthetic f$3:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$6:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$7:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$8:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$9:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 13

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$2:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$3:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p7, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$6:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p8, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$7:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$8:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p10, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$9:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$10:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$11:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$2:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$3:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$6:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v7, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$7:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$8:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v9, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$9:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$10:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda4;->f$11:Landroidx/compose/runtime/MutableState;

    move-object v12, p1

    check-cast v12, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static/range {v0 .. v12}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->$r8$lambda$NYXeaW9y3WZtLUPDn-26bHpvkaw(Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
