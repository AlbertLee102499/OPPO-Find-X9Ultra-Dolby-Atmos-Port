.class public final synthetic Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:F


# direct methods
.method public synthetic constructor <init>(FF)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda3;->f$0:F

    iput p2, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda3;->f$1:F

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget v0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda3;->f$0:F

    iget p0, p0, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt$$ExternalSyntheticLambda3;->f$1:F

    check-cast p1, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-static {v0, p0, p1}, Lorg/lunaris/dolby/ui/components/ProfileCarouselKt;->$r8$lambda$HWy07Mj1Zbb7vzHfUYrZjOWEm0U(FFLandroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
