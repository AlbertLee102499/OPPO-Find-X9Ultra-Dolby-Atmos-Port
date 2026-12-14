.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda52;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda52;->f$0:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$$ExternalSyntheticLambda52;->f$0:Landroidx/compose/runtime/MutableState;

    check-cast p1, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->$r8$lambda$oQGgO1j4DZ5Q3TWM00950eaJbM0(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
