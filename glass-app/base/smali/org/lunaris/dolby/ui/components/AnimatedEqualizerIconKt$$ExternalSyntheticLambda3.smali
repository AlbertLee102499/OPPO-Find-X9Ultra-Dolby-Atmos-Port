.class public final synthetic Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/Modifier;

.field public final synthetic f$1:J

.field public final synthetic f$2:F

.field public final synthetic f$3:I

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/Modifier;JFIII)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/ui/Modifier;

    iput-wide p2, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$1:J

    iput p4, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$2:F

    iput p5, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$3:I

    iput p6, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$4:I

    iput p7, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$5:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$0:Landroidx/compose/ui/Modifier;

    iget-wide v1, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$1:J

    iget v3, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$2:F

    iget v4, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$3:I

    iget v5, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$4:I

    iget v6, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda3;->f$5:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt;->AnimatedEqualizerIconDynamic_BazWgJc$lambda$2(Landroidx/compose/ui/Modifier;JFIIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
