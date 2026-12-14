.class public final synthetic Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:I

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(ILjava/util/List;J)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$0:I

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-wide p3, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$2:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 0
    iget v0, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$0:I

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-wide v2, p0, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt$$ExternalSyntheticLambda0;->f$2:J

    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static {v0, v1, v2, v3, p1}, Lorg/lunaris/dolby/ui/components/AnimatedEqualizerIconKt;->$r8$lambda$8tlbR-YylWMJ5KaVvCZV2oCqJyM(ILjava/util/List;JLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
