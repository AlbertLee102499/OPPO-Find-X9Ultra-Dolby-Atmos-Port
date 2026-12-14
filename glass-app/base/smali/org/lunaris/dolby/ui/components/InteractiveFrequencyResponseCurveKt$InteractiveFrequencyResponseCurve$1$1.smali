.class final Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "InteractiveFrequencyResponseCurve.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve(Ljava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInteractiveFrequencyResponseCurve.kt\nKotlin\n*S Kotlin\n*F\n+ 1 InteractiveFrequencyResponseCurve.kt\norg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,372:1\n1586#2:373\n1661#2,3:374\n*S KotlinDebug\n*F\n+ 1 InteractiveFrequencyResponseCurve.kt\norg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1\n*L\n70#1:373\n70#1:374,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "org.lunaris.dolby.ui.components.InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1"
    f = "InteractiveFrequencyResponseCurve.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $bandGains:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $controlPoints$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $draggedIndex$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$bandGains:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$bandGains:Ljava/util/List;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;-><init>(Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 68
    iget v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->label:I

    if-nez v0, :cond_49

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 69
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_46

    .line 70
    iget-object p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$1$1;->$bandGains:Ljava/util/List;

    check-cast p0, Ljava/lang/Iterable;

    .line 373
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 374
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_29
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_41

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 375
    check-cast v1, Lorg/lunaris/dolby/domain/models/BandGain;

    .line 70
    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    .line 375
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_29

    .line 376
    :cond_41
    check-cast v0, Ljava/util/List;

    .line 70
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V
    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 72
    :cond_46
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 68
    :cond_49
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
