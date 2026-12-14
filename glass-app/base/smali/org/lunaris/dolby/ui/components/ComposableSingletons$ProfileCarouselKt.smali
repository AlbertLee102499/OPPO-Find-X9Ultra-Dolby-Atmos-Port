.class public final Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;
.super Ljava/lang/Object;
.source "ProfileCarousel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;

.field private static lambda$1840010598:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;

    invoke-direct {v0}, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;->INSTANCE:Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;

    .line 262
    new-instance v0, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt$$ExternalSyntheticLambda0;-><init>()V

    const v1, 0x6dac5566

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    sput-object v0, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;->lambda$1840010598:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final lambda_1840010598$lambda$0(Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 4

    const-string v0, "C:ProfileCarousel.kt#7zzovy"

    invoke-static {p0, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p1, 0x3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    and-int/lit8 v1, p1, 0x1

    invoke-interface {p0, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_24

    const/4 p0, -0x1

    const-string v0, "org.lunaris.dolby.ui.components.ComposableSingletons$ProfileCarouselKt.lambda$1840010598.<anonymous> (ProfileCarousel.kt:261)"

    const v1, 0x6dac5566

    invoke-static {v1, p1, p0, v0}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 262
    :cond_24
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_31

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_31

    :cond_2e
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    :cond_31
    :goto_31
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final getLambda$1840010598$app()Lkotlin/jvm/functions/Function2;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    sget-object p0, Lorg/lunaris/dolby/ui/components/ComposableSingletons$ProfileCarouselKt;->lambda$1840010598:Lkotlin/jvm/functions/Function2;

    return-object p0
.end method
