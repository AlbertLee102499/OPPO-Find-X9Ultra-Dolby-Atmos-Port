.class public final synthetic Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:J

.field public final synthetic f$4:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$5:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(ZJLjava/util/List;JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$0:Z

    iput-wide p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$1:J

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iput-wide p5, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$3:J

    iput-object p7, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$5:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 0
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$0:Z

    iget-wide v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$1:J

    iget-object v3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$2:Ljava/util/List;

    iget-wide v4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$3:J

    iget-object v6, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$4:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda0;->f$5:Landroidx/compose/runtime/MutableState;

    move-object v8, p1

    check-cast v8, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->$r8$lambda$6NeoHhDQCCHbReGg7TRXnIN58Y4(ZJLjava/util/List;JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
