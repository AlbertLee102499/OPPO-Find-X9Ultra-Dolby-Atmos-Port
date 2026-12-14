.class public final synthetic Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$2:Landroidx/compose/ui/Modifier;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Z

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZZII)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$2:Landroidx/compose/ui/Modifier;

    iput-boolean p4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$3:Z

    iput-boolean p5, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$4:Z

    iput p6, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$5:I

    iput p7, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$1:Lkotlin/jvm/functions/Function2;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$2:Landroidx/compose/ui/Modifier;

    iget-boolean v3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$3:Z

    iget-boolean v4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$4:Z

    iget v5, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$5:I

    iget v6, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda2;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$8(Ljava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZZIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
