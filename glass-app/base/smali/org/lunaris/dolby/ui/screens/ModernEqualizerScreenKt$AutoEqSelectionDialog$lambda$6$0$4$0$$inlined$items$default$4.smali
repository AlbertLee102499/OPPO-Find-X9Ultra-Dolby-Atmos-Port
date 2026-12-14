.class public final Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;
.super Ljava/lang/Object;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->AutoEqSelectionDialog(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$4\n+ 2 ModernEqualizerScreen.kt\norg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,523:1\n1325#2,4:524\n1332#2,4:534\n1363#2,2:538\n1047#3,6:528\n*S KotlinDebug\n*F\n+ 1 ModernEqualizerScreen.kt\norg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt\n*L\n1328#1:528,6\n*E\n"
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
.field final synthetic $activeAutoEqId$delegate$inlined:Landroidx/compose/runtime/State;

.field final synthetic $context$inlined:Landroid/content/Context;

.field final synthetic $items:Ljava/util/List;

.field final synthetic $onDismiss$inlined:Lkotlin/jvm/functions/Function0;

.field final synthetic $viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public constructor <init>(Ljava/util/List;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/State;)V
    .registers 6

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$items:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$onDismiss$inlined:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$activeAutoEqId$delegate$inlined:Landroidx/compose/runtime/State;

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

    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v13, p3

    const-string v2, "CN(it)178@8834L22:LazyDsl.kt#428nma"

    invoke-static {v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_1d

    move-object/from16 v2, p1

    invoke-interface {v13, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v2, 0x4

    goto :goto_1a

    :cond_19
    const/4 v2, 0x2

    :goto_1a
    or-int v2, p4, v2

    goto :goto_1f

    :cond_1d
    move/from16 v2, p4

    :goto_1f
    and-int/lit8 v3, p4, 0x30

    if-nez v3, :cond_2f

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0x20

    goto :goto_2e

    :cond_2c
    const/16 v3, 0x10

    :goto_2e
    or-int/2addr v2, v3

    :cond_2f
    and-int/lit16 v3, v2, 0x93

    const/16 v4, 0x92

    const/4 v5, 0x1

    if-eq v3, v4, :cond_38

    move v3, v5

    goto :goto_39

    :cond_38
    const/4 v3, 0x0

    :goto_39
    and-int/lit8 v4, v2, 0x1

    invoke-interface {v13, v3, v4}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v3

    if-eqz v3, :cond_143

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_50

    const/4 v3, -0x1

    const-string v4, "androidx.compose.foundation.lazy.items.<anonymous> (LazyDsl.kt:178)"

    const v6, 0x2fd4df92

    invoke-static {v6, v2, v3, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 179
    :cond_50
    iget-object v2, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$items:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    const v2, -0x3ea51021

    .line 524
    invoke-interface {v13, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CN(entry)*1327@52765L171,1332@53060L6,1334@53271L1878,1326@52714L2435:ModernEqualizerScreen.kt#c1prdn"

    invoke-static {v13, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$activeAutoEqId$delegate$inlined:Landroidx/compose/runtime/State;

    # invokes: Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->AutoEqSelectionDialog$lambda$4(Landroidx/compose/runtime/State;)Ljava/lang/String;
    invoke-static {v3}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->access$AutoEqSelectionDialog$lambda$4(Landroidx/compose/runtime/State;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const v3, 0x79d9ab03

    const-string v4, "CC(remember):ModernEqualizerScreen.kt#9igjgp"

    .line 527
    invoke-static {v13, v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    iget-object v3, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-interface {v13, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    iget-object v4, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    invoke-interface {v13, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-interface {v13, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    iget-object v4, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$onDismiss$inlined:Lkotlin/jvm/functions/Function0;

    invoke-interface {v13, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    .line 528
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_a0

    .line 529
    sget-object v3, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v3}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v4, v3, :cond_b1

    .line 527
    :cond_a0
    new-instance v3, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;

    iget-object v4, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$viewModel$inlined:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v6, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$context$inlined:Landroid/content/Context;

    iget-object v0, v0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$lambda$6$0$4$0$$inlined$items$default$4;->$onDismiss$inlined:Lkotlin/jvm/functions/Function0;

    invoke-direct {v3, v4, v6, v1, v0}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Lorg/lunaris/dolby/data/autoeq/IndexEntry;Lkotlin/jvm/functions/Function0;)V

    move-object v4, v3

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 531
    invoke-interface {v13, v4}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 527
    :cond_b1
    move-object v0, v4

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-static {v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 534
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 535
    sget-object v4, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v6, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v4, v13, v6}, Landroidx/compose/material3/MaterialTheme;->getShapes(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Shapes;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/compose/material3/Shapes;->getMedium()Landroidx/compose/foundation/shape/CornerBasedShape;

    move-result-object v4

    check-cast v4, Landroidx/compose/ui/graphics/Shape;

    if-eqz v2, :cond_e9

    const v6, 0x79d9db6a

    .line 536
    invoke-interface {v13, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v6, "1333@53145L11"

    invoke-static {v13, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v6, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v7, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v6, v13, v7}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/material3/ColorScheme;->getSecondaryContainer-0d7_KjU()J

    move-result-wide v6

    goto :goto_110

    :cond_e9
    const v6, 0x79d9e38a

    invoke-interface {v13, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v6, "1333@53195L11"

    invoke-static {v13, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    sget-object v6, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v7, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v6, v13, v7}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/compose/material3/ColorScheme;->getSurfaceVariant-0d7_KjU()J

    move-result-wide v14

    const/16 v20, 0xe

    const/16 v21, 0x0

    const/high16 v16, 0x3f000000    # 0.5f

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    invoke-static/range {v14 .. v21}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v6

    :goto_110
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 537
    new-instance v8, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$2;

    invoke-direct {v8, v2, v1}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$2;-><init>(ZLorg/lunaris/dolby/data/autoeq/IndexEntry;)V

    const/16 v1, 0x36

    const v2, 0x63f60c0d

    invoke-static {v2, v5, v8, v13, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v15, 0x6

    const/16 v16, 0x3e4

    const/4 v2, 0x0

    move-object v1, v3

    move-object v3, v4

    move-wide v4, v6

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v14, 0x30

    .line 526
    invoke-static/range {v0 .. v16}, Landroidx/compose/material3/SurfaceKt;->Surface-o_FOJdg(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;III)V

    .line 538
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 179
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_142

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    :cond_142
    return-void

    .line 178
    :cond_143
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    return-void
.end method
