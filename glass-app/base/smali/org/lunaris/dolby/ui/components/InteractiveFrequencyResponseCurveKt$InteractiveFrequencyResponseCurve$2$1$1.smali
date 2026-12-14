.class final Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;
.super Ljava/lang/Object;
.source "InteractiveFrequencyResponseCurve.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve(Ljava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/runtime/Composer;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nInteractiveFrequencyResponseCurve.kt\nKotlin\n*S Kotlin\n*F\n+ 1 InteractiveFrequencyResponseCurve.kt\norg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1\n+ 2 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 6 InlineClassHelper.jvmAndAndroid.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,372:1\n54#2:373\n59#2:375\n59#2:386\n85#3:374\n90#3:376\n60#3:380\n70#3:383\n90#3:387\n70#3:389\n1924#4,2:377\n1926#4:385\n65#5:379\n69#5:382\n69#5:388\n23#6:381\n23#6:384\n23#6:390\n*S KotlinDebug\n*F\n+ 1 InteractiveFrequencyResponseCurve.kt\norg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1\n*L\n89#1:373\n90#1:375\n118#1:386\n89#1:374\n90#1:376\n102#1:380\n103#1:383\n118#1:387\n120#1:389\n96#1:377,2\n96#1:385\n102#1:379\n103#1:382\n120#1:388\n102#1:381\n103#1:384\n120#1:390\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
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

.field final synthetic $isEditable:Z

.field final synthetic $onBandGainChange:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ZLjava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function2;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$isEditable:Z

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$bandGains:Ljava/util/List;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$onBandGainChange:Lkotlin/jvm/functions/Function2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static final invoke$lambda$0(Landroidx/compose/ui/input/pointer/PointerInputScope;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/geometry/Offset;)Lkotlin/Unit;
    .registers 21

    .line 89
    invoke-interface/range {p0 .. p0}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v0

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    .line 90
    invoke-interface/range {p0 .. p0}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v1, v3

    int-to-float v0, v0

    .line 91
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    div-float/2addr v0, v3

    .line 96
    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Iterable;

    .line 378
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, -0x1

    const v7, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v8, 0x0

    move v9, v4

    :goto_2a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v11, v8, 0x1

    if-gez v8, :cond_3b

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_3b
    check-cast v10, Lorg/lunaris/dolby/domain/models/BandGain;

    int-to-float v10, v8

    mul-float/2addr v10, v0

    .line 98
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    invoke-static/range {p2 .. p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    const/high16 v13, 0x43160000    # 150.0f

    div-float/2addr v12, v13

    const/high16 v13, -0x40800000    # -1.0f

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v12, v13, v14}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v12

    .line 99
    div-int/lit8 v13, v1, 0x2

    int-to-float v13, v13

    int-to-float v14, v1

    mul-float/2addr v12, v14

    const/high16 v14, 0x40000000    # 2.0f

    div-float/2addr v12, v14

    const v14, 0x3f59999a    # 0.85f

    mul-float/2addr v12, v14

    sub-float/2addr v13, v12

    .line 102
    invoke-virtual/range {p4 .. p4}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v14

    shr-long/2addr v14, v2

    long-to-int v12, v14

    .line 381
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    sub-float/2addr v12, v10

    .line 102
    invoke-virtual/range {p4 .. p4}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v14

    shr-long/2addr v14, v2

    long-to-int v14, v14

    .line 381
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    sub-float/2addr v14, v10

    mul-float/2addr v12, v14

    .line 103
    invoke-virtual/range {p4 .. p4}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v14

    and-long/2addr v14, v5

    long-to-int v10, v14

    .line 384
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    sub-float/2addr v10, v13

    .line 103
    invoke-virtual/range {p4 .. p4}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v14

    and-long/2addr v14, v5

    long-to-int v14, v14

    .line 384
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    sub-float/2addr v14, v13

    mul-float/2addr v10, v14

    add-float/2addr v12, v10

    float-to-double v12, v12

    .line 101
    invoke-static {v12, v13}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v12

    double-to-float v10, v12

    cmpg-float v12, v10, v7

    if-gez v12, :cond_a6

    const/high16 v12, 0x42f00000    # 120.0f

    cmpg-float v12, v10, v12

    if-gez v12, :cond_a6

    move v9, v8

    move v7, v10

    :cond_a6
    move v8, v11

    goto :goto_2a

    :cond_a8
    if-eq v9, v4, :cond_b3

    .line 113
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, p3

    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {v1, v0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    .line 115
    :cond_b3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static final invoke$lambda$1(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .registers 5

    .line 133
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1b

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 134
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    invoke-static {p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-interface {p1, v1, p2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    const/4 p1, 0x0

    .line 136
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {p0, p1}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    .line 137
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final invoke$lambda$2(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .registers 2

    const/4 v0, 0x0

    .line 139
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {p0, v0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$2(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    .line 140
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final invoke$lambda$3(Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputChange;Landroidx/compose/ui/geometry/Offset;)Lkotlin/Unit;
    .registers 9

    const-string p4, "change"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$1(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;

    move-result-object p0

    if-eqz p0, :cond_6b

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 118
    invoke-interface {p1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int p1, v0

    .line 119
    div-int/lit8 p1, p1, 0x2

    .line 120
    invoke-virtual {p3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->getPosition-F1C5BW0()J

    move-result-wide v0

    and-long/2addr v0, v2

    long-to-int p4, v0

    .line 390
    invoke-static {p4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p4

    int-to-float p1, p1

    sub-float p4, p1, p4

    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr p1, v0

    div-float/2addr p4, p1

    const/high16 p1, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    .line 121
    invoke-static {p4, p1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    const/high16 p4, 0x43160000    # 150.0f

    mul-float/2addr p1, p4

    float-to-int p1, p1

    const/16 p4, -0x96

    const/16 v0, 0x96

    .line 122
    invoke-static {p1, p4, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p1

    .line 124
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    invoke-static {p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object p4

    invoke-interface {p4, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->intValue()I

    move-result p4

    if-eq p4, p1, :cond_68

    .line 125
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    invoke-static {p2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$4(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object p4

    check-cast p4, Ljava/util/Collection;

    invoke-static {p4}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p4

    .line 126
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p4, p0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 125
    # invokes: Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->InteractiveFrequencyResponseCurve$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V
    invoke-static {p2, p4}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt;->access$InteractiveFrequencyResponseCurve$lambda$5(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 129
    :cond_68
    invoke-virtual {p3}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    .line 131
    :cond_6b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 86
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$isEditable:Z

    if-eqz v0, :cond_3a

    .line 87
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$bandGains:Ljava/util/List;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v4, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1, v0, v1, v2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/ui/input/pointer/PointerInputScope;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$onBandGainChange:Lkotlin/jvm/functions/Function2;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v5, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v1, v2}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda1;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableState;)V

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v6, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda2;

    invoke-direct {v6, v0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda2;-><init>(Landroidx/compose/runtime/MutableState;)V

    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$draggedIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1;->$controlPoints$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v7, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;

    invoke-direct {v7, v0, p1, p0}, Lorg/lunaris/dolby/ui/components/InteractiveFrequencyResponseCurveKt$InteractiveFrequencyResponseCurve$2$1$1$$ExternalSyntheticLambda3;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/input/pointer/PointerInputScope;Landroidx/compose/runtime/MutableState;)V

    move-object v3, p1

    move-object v8, p2

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGesturesAfterLongPress(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_37

    return-object p0

    :cond_37
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 143
    :cond_3a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
