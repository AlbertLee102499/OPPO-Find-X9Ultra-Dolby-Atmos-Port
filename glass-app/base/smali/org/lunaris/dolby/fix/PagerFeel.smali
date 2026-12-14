.class public final Lorg/lunaris/dolby/fix/PagerFeel;
.super Ljava/lang/Object;
.source "PagerFeel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/fix/PagerFeel$Page;,
        Lorg/lunaris/dolby/fix/PagerFeel$Strict;
    }
.end annotation


# static fields
.field private static final PAGE_SPEC:Landroidx/compose/animation/core/AnimationSpec;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field static final SLOP_FACTOR:F = 2.0f

.field private static lastNormal:Landroidx/compose/ui/platform/ViewConfiguration;

.field private static lastStrict:Lorg/lunaris/dolby/fix/PagerFeel$Strict;

.field private static local:Landroidx/compose/runtime/ProvidableCompositionLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Landroidx/compose/ui/platform/ViewConfiguration;",
            ">;"
        }
    .end annotation
.end field

.field private static nextSlot:I

.field private static final pages:[Lorg/lunaris/dolby/fix/PagerFeel$Page;


# direct methods
.method static bridge synthetic -$$Nest$smlocal()Landroidx/compose/runtime/ProvidableCompositionLocal;
    .registers 1

    invoke-static {}, Lorg/lunaris/dolby/fix/PagerFeel;->local()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x0

    .line 30
    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getFastOutSlowInEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v1

    const/16 v2, 0x12c

    invoke-static {v2, v0, v1}, Landroidx/compose/animation/core/AnimationSpecKt;->tween(IILandroidx/compose/animation/core/Easing;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->PAGE_SPEC:Landroidx/compose/animation/core/AnimationSpec;

    const/4 v0, 0x4

    .line 36
    new-array v0, v0, [Lorg/lunaris/dolby/fix/PagerFeel$Page;

    sput-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->pages:[Lorg/lunaris/dolby/fix/PagerFeel$Page;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static animateScrollToPage(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/pager/PagerState;",
            "IF",
            "Landroidx/compose/animation/core/AnimationSpec<",
            "Ljava/lang/Float;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;I",
            "Ljava/lang/Object;",
            ")",
            "Ljava/lang/Object;"
        }
    .end annotation

    and-int/lit8 p3, p5, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 45
    :cond_5
    sget-object p3, Lorg/lunaris/dolby/fix/PagerFeel;->PAGE_SPEC:Landroidx/compose/animation/core/AnimationSpec;

    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/compose/foundation/pager/PagerState;->animateScrollToPage(IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static enter(Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;)Lkotlin/jvm/functions/Function4;
    .registers 4

    .line 54
    invoke-static {}, Lorg/lunaris/dolby/fix/PagerFeel;->local()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    .line 55
    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/platform/ViewConfiguration;

    .line 56
    invoke-static {p0}, Lorg/lunaris/dolby/fix/PagerFeel;->page(Lkotlin/jvm/functions/Function4;)Lorg/lunaris/dolby/fix/PagerFeel$Page;

    move-result-object p0

    .line 57
    iput-object v1, p0, Lorg/lunaris/dolby/fix/PagerFeel$Page;->normal:Landroidx/compose/ui/platform/ViewConfiguration;

    .line 58
    invoke-static {v1}, Lorg/lunaris/dolby/fix/PagerFeel;->strict(Landroidx/compose/ui/platform/ViewConfiguration;)Landroidx/compose/ui/platform/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/ProvidableCompositionLocal;->provides(Ljava/lang/Object;)Landroidx/compose/runtime/ProvidedValue;

    move-result-object v0

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->startProvider(Landroidx/compose/runtime/ProvidedValue;)V

    return-object p0
.end method

.method public static exit(Landroidx/compose/runtime/Composer;)V
    .registers 1

    .line 63
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endProvider()V

    return-void
.end method

.method private static local()Landroidx/compose/runtime/ProvidableCompositionLocal;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/compose/runtime/ProvidableCompositionLocal<",
            "Landroidx/compose/ui/platform/ViewConfiguration;",
            ">;"
        }
    .end annotation

    .line 67
    sget-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->local:Landroidx/compose/runtime/ProvidableCompositionLocal;

    if-nez v0, :cond_a

    invoke-static {}, Landroidx/compose/ui/platform/CompositionLocalsKt;->getLocalViewConfiguration()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->local:Landroidx/compose/runtime/ProvidableCompositionLocal;

    .line 68
    :cond_a
    sget-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->local:Landroidx/compose/runtime/ProvidableCompositionLocal;

    return-object v0
.end method

.method private static page(Lkotlin/jvm/functions/Function4;)Lorg/lunaris/dolby/fix/PagerFeel$Page;
    .registers 6

    .line 82
    sget-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->pages:[Lorg/lunaris/dolby/fix/PagerFeel$Page;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_12

    aget-object v3, v0, v2

    if-eqz v3, :cond_f

    .line 83
    iget-object v4, v3, Lorg/lunaris/dolby/fix/PagerFeel$Page;->content:Lkotlin/jvm/functions/Function4;

    if-ne v4, p0, :cond_f

    return-object v3

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 85
    :cond_12
    new-instance v0, Lorg/lunaris/dolby/fix/PagerFeel$Page;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/fix/PagerFeel$Page;-><init>(Lkotlin/jvm/functions/Function4;)V

    .line 86
    sget-object p0, Lorg/lunaris/dolby/fix/PagerFeel;->pages:[Lorg/lunaris/dolby/fix/PagerFeel$Page;

    sget v1, Lorg/lunaris/dolby/fix/PagerFeel;->nextSlot:I

    aput-object v0, p0, v1

    add-int/lit8 v1, v1, 0x1

    .line 87
    array-length p0, p0

    rem-int/2addr v1, p0

    sput v1, Lorg/lunaris/dolby/fix/PagerFeel;->nextSlot:I

    return-object v0
.end method

.method private static strict(Landroidx/compose/ui/platform/ViewConfiguration;)Landroidx/compose/ui/platform/ViewConfiguration;
    .registers 2

    .line 72
    instance-of v0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;

    if-eqz v0, :cond_5

    return-object p0

    .line 73
    :cond_5
    sget-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->lastStrict:Lorg/lunaris/dolby/fix/PagerFeel$Strict;

    if-eqz v0, :cond_d

    sget-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->lastNormal:Landroidx/compose/ui/platform/ViewConfiguration;

    if-eq v0, p0, :cond_16

    .line 74
    :cond_d
    sput-object p0, Lorg/lunaris/dolby/fix/PagerFeel;->lastNormal:Landroidx/compose/ui/platform/ViewConfiguration;

    .line 75
    new-instance v0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/fix/PagerFeel$Strict;-><init>(Landroidx/compose/ui/platform/ViewConfiguration;)V

    sput-object v0, Lorg/lunaris/dolby/fix/PagerFeel;->lastStrict:Lorg/lunaris/dolby/fix/PagerFeel$Strict;

    .line 77
    :cond_16
    sget-object p0, Lorg/lunaris/dolby/fix/PagerFeel;->lastStrict:Lorg/lunaris/dolby/fix/PagerFeel$Strict;

    return-object p0
.end method
