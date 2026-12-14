.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

.field public final synthetic f$2:Landroidx/navigation/NavController;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$2:Landroidx/navigation/NavController;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda22;->f$2:Landroidx/navigation/NavController;

    check-cast p1, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static {v0, v1, p0, p1}, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt;->$r8$lambda$fFeJP56z4JPFEv3z9095tSMgT_w(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/navigation/NavController;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
