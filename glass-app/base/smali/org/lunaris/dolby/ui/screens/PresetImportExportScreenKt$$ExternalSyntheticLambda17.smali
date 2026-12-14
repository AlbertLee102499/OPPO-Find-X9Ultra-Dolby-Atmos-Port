.class public final synthetic Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$1:Lorg/lunaris/dolby/data/PresetExportManager;

.field public final synthetic f$2:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$6:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$1:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$2:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$4:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p7, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$6:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$1:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$2:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$4:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda17;->f$6:Landroidx/compose/runtime/MutableState;

    move-object v7, p1

    check-cast v7, Landroidx/compose/foundation/lazy/LazyItemScope;

    move-object v8, p2

    check-cast v8, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static/range {v0 .. v9}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->$r8$lambda$kn8Ea2YMHxBJEO1K8ODAbGf9pow(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
