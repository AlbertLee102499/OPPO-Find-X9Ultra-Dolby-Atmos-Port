.class public final Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;
.super Ljava/lang/Object;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->SlidersViewContent(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;ZLandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$itemsIndexed$4\n+ 2 ModernEqualizerScreen.kt\norg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,523:1\n586#2,4:524\n594#2,3:534\n1047#3,6:528\n*S KotlinDebug\n*F\n+ 1 ModernEqualizerScreen.kt\norg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt\n*L\n589#1:528,6\n*E\n"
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
.field final synthetic $canEdit$inlined:Z

.field final synthetic $items:Ljava/util/List;

.field final synthetic $viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public constructor <init>(Ljava/util/List;ZLorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V
    .registers 4

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$items:Ljava/util/List;

    iput-boolean p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$canEdit$inlined:Z

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 214
    check-cast p1, Landroidx/compose/foundation/lazy/LazyItemScope;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    check-cast p3, Landroidx/compose/runtime/Composer;

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .registers 16

    const-string v2, "CN(it)214@10668L26:LazyDsl.kt#428nma"

    invoke-static {p3, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_14

    invoke-interface {p3, p1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x4

    goto :goto_12

    :cond_11
    const/4 v2, 0x2

    :goto_12
    or-int/2addr v2, p4

    goto :goto_15

    :cond_14
    move v2, p4

    :goto_15
    and-int/lit8 v3, p4, 0x30

    const/16 v4, 0x20

    if-nez v3, :cond_26

    invoke-interface {p3, p2}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v3

    if-eqz v3, :cond_23

    move v3, v4

    goto :goto_25

    :cond_23
    const/16 v3, 0x10

    :goto_25
    or-int/2addr v2, v3

    :cond_26
    and-int/lit16 v3, v2, 0x93

    const/16 v6, 0x92

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eq v3, v6, :cond_30

    move v3, v8

    goto :goto_31

    :cond_30
    move v3, v7

    :goto_31
    and-int/lit8 v6, v2, 0x1

    invoke-interface {p3, v3, v6}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v3

    if-eqz v3, :cond_c7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_48

    const/4 v3, -0x1

    const-string v6, "androidx.compose.foundation.lazy.itemsIndexed.<anonymous> (LazyDsl.kt:214)"

    const v9, 0x799532c4

    invoke-static {v9, v2, v3, v6}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 215
    :cond_48
    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$items:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/lunaris/dolby/domain/models/BandGain;

    const v6, 0x43bb30bc

    .line 524
    invoke-interface {p3, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v6, "CN(index,bandGain)*588@23998L197,585@23824L444:ModernEqualizerScreen.kt#c1prdn"

    invoke-static {p3, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 525
    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandGain;->getFrequency()I

    move-result v6

    .line 526
    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v3

    const v9, 0x22f68f0

    const-string v10, "CC(remember):ModernEqualizerScreen.kt#9igjgp"

    .line 527
    invoke-static {p3, v9, v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    iget-boolean v9, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$canEdit$inlined:Z

    invoke-interface {p3, v9}, Landroidx/compose/runtime/Composer;->changed(Z)Z

    move-result v9

    iget-object v10, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-interface {p3, v10}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    and-int/lit8 v10, v2, 0x70

    xor-int/lit8 v10, v10, 0x30

    if-le v10, v4, :cond_84

    invoke-interface {p3, p2}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v10

    if-nez v10, :cond_88

    :cond_84
    and-int/lit8 v2, v2, 0x30

    if-ne v2, v4, :cond_89

    :cond_88
    move v7, v8

    :cond_89
    or-int v2, v9, v7

    .line 528
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_99

    .line 529
    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v4, v2, :cond_a8

    .line 527
    :cond_99
    new-instance v2, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;

    iget-boolean v4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$canEdit$inlined:Z

    iget-object v7, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {v2, v4, v7, p2}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;-><init>(ZLorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;I)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function1;

    .line 531
    invoke-interface {p3, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 527
    :cond_a8
    move-object v2, v4

    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-static {p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 534
    iget-boolean v4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$lambda$0$1$0$1$0$$inlined$itemsIndexed$default$3;->$canEdit$inlined:Z

    move v0, v6

    const/4 v6, 0x0

    const/16 v7, 0x8

    move v1, v3

    const/4 v3, 0x0

    move-object v5, p3

    .line 524
    invoke-static/range {v0 .. v7}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->ModernEqualizerBand(IILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 535
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 215
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_c6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_c6
    return-void

    .line 214
    :cond_c7
    invoke-interface {p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    return-void
.end method
