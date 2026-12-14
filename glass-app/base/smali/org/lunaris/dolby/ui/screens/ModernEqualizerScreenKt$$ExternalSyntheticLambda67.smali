.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field public final synthetic f$1:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Landroidx/compose/runtime/MutableState;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$1:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$1:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda67;->f$2:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1, p0}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$6PPLtzpO9lCR4NAVMtvIe5pmkNc(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
