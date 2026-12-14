.class public final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;
.super Ljava/lang/Object;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "Ljava/lang/Integer;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 PresetImportExportScreen.kt\norg/lunaris/dolby/ui/screens/PresetImportExportScreenKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,523:1\n321#2,3:524\n327#2:533\n347#2:540\n364#2:547\n368#2,2:554\n1047#3,6:527\n1047#3,6:534\n1047#3,6:541\n1047#3,6:548\n*S KotlinDebug\n*F\n+ 1 PresetImportExportScreen.kt\norg/lunaris/dolby/ui/screens/PresetImportExportScreenKt\n*L\n323#1:527,6\n327#1:534,6\n347#1:541,6\n364#1:548,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $context$inlined:Landroid/content/Context;

.field final synthetic $exportLauncher$inlined:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field final synthetic $exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

.field final synthetic $isLoading$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $items:Ljava/util/List;

.field final synthetic $presetToDelete$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $scope$inlined:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $selectedPreset$delegate$inlined:Landroidx/compose/runtime/MutableState;

.field final synthetic $showDeleteDialog$delegate$inlined:Landroidx/compose/runtime/MutableState;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroidx/activity/compose/ManagedActivityResultLauncher;Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 10

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$items:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportLauncher$inlined:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$selectedPreset$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$isLoading$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$presetToDelete$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$showDeleteDialog$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 178
    check-cast p1, Landroidx/compose/foundation/lazy/LazyItemScope;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Landroidx/compose/runtime/Composer;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .registers 12

    const-string v0, "CN(it)178@8834L22:LazyDsl.kt#428nma"

    invoke-static {p3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_14

    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_11

    const/4 p1, 0x4

    goto :goto_12

    :cond_11
    const/4 p1, 0x2

    :goto_12
    or-int/2addr p1, p4

    goto :goto_15

    :cond_14
    move p1, p4

    :goto_15
    and-int/lit8 p4, p4, 0x30

    if-nez p4, :cond_25

    invoke-interface {p3, p2}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result p4

    if-eqz p4, :cond_22

    const/16 p4, 0x20

    goto :goto_24

    :cond_22
    const/16 p4, 0x10

    :goto_24
    or-int/2addr p1, p4

    :cond_25
    and-int/lit16 p4, p1, 0x93

    const/16 v0, 0x92

    if-eq p4, v0, :cond_2d

    const/4 p4, 0x1

    goto :goto_2e

    :cond_2d
    const/4 p4, 0x0

    :goto_2e
    and-int/lit8 v0, p1, 0x1

    invoke-interface {p3, p4, v0}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result p4

    if-eqz p4, :cond_15b

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p4

    if-eqz p4, :cond_45

    const/4 p4, -0x1

    const-string v0, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:178)"

    const v1, 0x2fd4df92

    invoke-static {v1, p1, p4, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 179
    :cond_45
    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$items:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    const p1, -0x62dac678

    .line 524
    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string p1, "CN(preset)*322@16337L222,326@16611L1113,346@17768L933,363@18746L155,320@16223L2708:PresetImportExportScreen.kt#c1prdn"

    invoke-static {p3, p1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const p1, -0x55c4f99b

    .line 526
    const-string p2, "CC(remember):PresetImportExportScreen.kt#9igjgp"

    invoke-static {p3, p1, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p1

    iget-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportLauncher$inlined:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-interface {p3, p4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p4

    or-int/2addr p1, p4

    .line 527
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object p4

    if-nez p1, :cond_7a

    .line 528
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne p4, p1, :cond_89

    .line 526
    :cond_7a
    new-instance p1, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;

    iget-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportLauncher$inlined:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$selectedPreset$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-direct {p1, v3, p4, v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;-><init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V

    move-object p4, p1

    check-cast p4, Lkotlin/jvm/functions/Function0;

    .line 530
    invoke-interface {p3, p4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 526
    :cond_89
    check-cast p4, Lkotlin/jvm/functions/Function0;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const p1, -0x55c4d3e0

    .line 533
    invoke-static {p3, p1, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    iget-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p1

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    .line 534
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    if-nez p1, :cond_bb

    .line 535
    sget-object p1, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p1}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p1

    if-ne v0, p1, :cond_cd

    .line 533
    :cond_bb
    new-instance v0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$2$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$isLoading$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$2$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;Landroid/content/Context;)V

    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 537
    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 533
    :cond_cd
    move-object p1, v0

    check-cast p1, Lkotlin/jvm/functions/Function0;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v0, -0x55c443f4

    .line 540
    invoke-static {p3, v0, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 541
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_100

    .line 542
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v1, v0, :cond_113

    .line 540
    :cond_100
    new-instance v0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$3$1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$scope$inlined:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$exportManager$inlined:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$isLoading$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$3$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;Landroid/content/Context;)V

    move-object v1, v0

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 544
    invoke-interface {p3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 540
    :cond_113
    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const v0, -0x55c3ccbe

    .line 547
    invoke-static {p3, v0, p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {p3, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result p2

    .line 548
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    if-nez p2, :cond_130

    .line 549
    sget-object p2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {p2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object p2

    if-ne v0, p2, :cond_13f

    .line 547
    :cond_130
    new-instance p2, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$presetToDelete$delegate$inlined:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$4;->$showDeleteDialog$delegate$inlined:Landroidx/compose/runtime/MutableState;

    invoke-direct {p2, v3, v0, p0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;-><init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    move-object v0, p2

    check-cast v0, Lkotlin/jvm/functions/Function0;

    .line 551
    invoke-interface {p3, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 547
    :cond_13f
    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function0;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    const/4 v6, 0x0

    move-object v2, p1

    move-object v5, p3

    move-object v0, v3

    move-object v3, v1

    move-object v1, p4

    .line 524
    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetExportCard(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetExportCard(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    .line 554
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 179
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_15a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_15a
    return-void

    :cond_15b
    move-object v5, p3

    .line 178
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    return-void
.end method
