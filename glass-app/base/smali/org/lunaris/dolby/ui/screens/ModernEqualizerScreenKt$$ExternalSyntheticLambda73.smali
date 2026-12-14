.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda73;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda73;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda73;->f$1:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda73;->f$0:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda73;->f$1:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$aGYKITC9yrXedv_0A1N6krD257A(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
