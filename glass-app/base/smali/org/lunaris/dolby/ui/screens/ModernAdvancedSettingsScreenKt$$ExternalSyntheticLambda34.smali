.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda34;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda34;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda34;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda34;->f$0:Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt$$ExternalSyntheticLambda34;->f$1:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    check-cast p1, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static {v0, p0, p1}, Lorg/lunaris/dolby/ui/screens/ModernAdvancedSettingsScreenKt;->$r8$lambda$XZFMv7TpoWUXLgVcZenepAa9f10(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
