.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda66;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda66;->f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda66;->f$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$rc5pZRBbQyBwC8q1cdkAOf_hd7U(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
