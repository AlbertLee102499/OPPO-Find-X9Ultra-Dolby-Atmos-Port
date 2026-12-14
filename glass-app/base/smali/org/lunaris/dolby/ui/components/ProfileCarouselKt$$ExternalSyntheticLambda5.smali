.class public final synthetic Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroidx/compose/ui/graphics/vector/ImageVector;

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Z

.field public final synthetic f$4:F

.field public final synthetic f$5:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/util/List;ZFLkotlin/jvm/functions/Function0;I)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$1:Landroidx/compose/ui/graphics/vector/ImageVector;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    iput-boolean p4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$3:Z

    iput p5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$4:F

    iput-object p6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$5:Lkotlin/jvm/functions/Function0;

    iput p7, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$1:Landroidx/compose/ui/graphics/vector/ImageVector;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$2:Ljava/util/List;

    iget-boolean v3, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$3:Z

    iget v4, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$4:F

    iget-object v5, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$5:Lkotlin/jvm/functions/Function0;

    iget v6, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda5;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->ProfileCard$lambda$2(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/util/List;ZFLkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
