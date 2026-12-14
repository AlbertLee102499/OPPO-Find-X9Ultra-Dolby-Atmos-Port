.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

.field public final synthetic f$1:Landroidx/navigation/NavController;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$1:Landroidx/navigation/NavController;

    iput p3, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$1:Landroidx/navigation/NavController;

    iget p0, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda17;->f$2:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt;->ModernAdvancedSettingsScreen$lambda$3(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
