.class public final synthetic Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$1:Landroidx/compose/ui/input/pointer/PointerInputScope;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/MutableState;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$1:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$1:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;->f$2:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputChange;

    check-cast p2, Landroidx/compose/ui/geometry/Offset;

    invoke-static {v0, v1, p0, p1, p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->invoke$lambda$3(Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputChange;Landroidx/compose/ui/geometry/Offset;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
