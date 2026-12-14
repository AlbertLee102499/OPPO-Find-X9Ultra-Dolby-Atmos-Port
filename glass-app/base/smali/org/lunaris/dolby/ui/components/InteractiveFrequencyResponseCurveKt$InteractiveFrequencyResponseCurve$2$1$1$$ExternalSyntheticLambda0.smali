.class public final synthetic Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/input/pointer/PointerInputScope;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$0:Landroidx/compose/ui/input/pointer/PointerInputScope;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;->f$3:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/ui/geometry/Offset;

    invoke-static {v0, v1, v2, p0, p1}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->invoke$lambda$0(Landroidx/compose/ui/input/pointer/PointerInputScope;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/geometry/Offset;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
