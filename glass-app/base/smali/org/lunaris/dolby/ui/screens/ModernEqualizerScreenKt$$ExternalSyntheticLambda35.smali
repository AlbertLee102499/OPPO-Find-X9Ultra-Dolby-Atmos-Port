.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field public final synthetic f$2:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$4:Landroidx/compose/ui/Modifier;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;II)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$2:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$3:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$4:Landroidx/compose/ui/Modifier;

    iput p6, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$5:I

    iput p7, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$2:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$3:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$4:Landroidx/compose/ui/Modifier;

    iget v5, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$5:I

    iget v6, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda35;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->ModernEqualizerContent$lambda$1(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
