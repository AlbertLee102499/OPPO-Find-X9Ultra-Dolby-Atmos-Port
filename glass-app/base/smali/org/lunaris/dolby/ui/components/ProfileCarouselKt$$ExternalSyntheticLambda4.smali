.class public final synthetic Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroidx/compose/ui/graphics/vector/ImageVector;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;ZLjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    iput-boolean p2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$1:Z

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/ui/graphics/vector/ImageVector;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$0:Ljava/util/List;

    iget-boolean v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$1:Z

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/ui/graphics/vector/ImageVector;

    move-object v4, p1

    check-cast v4, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v5, p2

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCard$lambda$1(Ljava/util/List;ZLjava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
