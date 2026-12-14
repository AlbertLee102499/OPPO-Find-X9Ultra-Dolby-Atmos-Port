.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

.field public final synthetic f$2:Landroidx/navigation/NavController;

.field public final synthetic f$3:Landroidx/compose/ui/Modifier;

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;Landroidx/compose/ui/Modifier;II)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$2:Landroidx/navigation/NavController;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$3:Landroidx/compose/ui/Modifier;

    iput p5, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$4:I

    iput p6, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$5:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$2:Landroidx/navigation/NavController;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$3:Landroidx/compose/ui/Modifier;

    iget v4, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$4:I

    iget v5, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda1;->f$5:I

    move-object v6, p1

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt;->ModernAdvancedSettingsContent$lambda$1(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
