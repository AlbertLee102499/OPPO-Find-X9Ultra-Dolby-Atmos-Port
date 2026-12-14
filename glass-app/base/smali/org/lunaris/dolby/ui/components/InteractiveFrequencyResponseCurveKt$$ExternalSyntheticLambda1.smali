.class public final synthetic Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:F


# direct methods
.method public synthetic constructor <init>(F)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda1;->f$0:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$$ExternalSyntheticLambda1;->f$0:F

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->$r8$lambda$-MBzThCXVPYx9D3yLmdGXKM_bVg(FLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
