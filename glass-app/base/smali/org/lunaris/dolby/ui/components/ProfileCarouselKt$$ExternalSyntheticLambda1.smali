.class public final synthetic Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Landroidx/compose/foundation/pager/PagerState;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:[Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$6:Lorg/lunaris/dolby/utils/HapticFeedback;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/foundation/pager/PagerState;[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/utils/HapticFeedback;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/foundation/pager/PagerState;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$2:[Ljava/lang/String;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$3:Ljava/util/Map;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$4:Ljava/util/List;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$5:Lkotlinx/coroutines/CoroutineScope;

    iput-object p7, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$6:Lorg/lunaris/dolby/utils/HapticFeedback;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$0:Landroidx/compose/foundation/pager/PagerState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$2:[Ljava/lang/String;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$3:Ljava/util/Map;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$4:Ljava/util/List;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$5:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda1;->f$6:Lorg/lunaris/dolby/utils/HapticFeedback;

    move-object v7, p1

    check-cast v7, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v8, p2

    check-cast v8, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    invoke-static/range {v0 .. v9}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCarousel$lambda$6(Landroidx/compose/foundation/pager/PagerState;[Ljava/lang/String;[Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/utils/HapticFeedback;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
