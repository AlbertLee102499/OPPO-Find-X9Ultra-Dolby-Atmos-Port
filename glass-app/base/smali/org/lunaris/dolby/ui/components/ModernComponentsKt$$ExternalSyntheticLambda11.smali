.class public final synthetic Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroidx/compose/ui/graphics/vector/ImageVector;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function3;Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$0:Lkotlin/jvm/functions/Function3;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/ui/graphics/vector/ImageVector;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$0:Lkotlin/jvm/functions/Function3;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda11;->f$2:Landroidx/compose/ui/graphics/vector/ImageVector;

    move-object v3, p1

    check-cast v3, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v4, p2

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingsCard$lambda$0(Lkotlin/jvm/functions/Function3;Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
