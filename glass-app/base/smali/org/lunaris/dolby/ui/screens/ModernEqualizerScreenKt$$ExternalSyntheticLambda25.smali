.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public synthetic constructor <init>(ZLorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda25;->f$0:Z

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda25;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda25;->f$0:Z

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda25;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$db820u53zQz1KpfM2HewAq0nwhw(ZLorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;II)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
