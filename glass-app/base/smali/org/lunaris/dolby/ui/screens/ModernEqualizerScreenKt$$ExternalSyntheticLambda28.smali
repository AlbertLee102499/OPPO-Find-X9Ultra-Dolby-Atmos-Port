.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda28;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda28;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda28;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda28;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda28;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    check-cast p1, Landroidx/compose/foundation/layout/ColumnScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {v0, p0, p1, p2, p3}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$_pW88r2gMBndCHtMmDyKO3RZFJU(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
