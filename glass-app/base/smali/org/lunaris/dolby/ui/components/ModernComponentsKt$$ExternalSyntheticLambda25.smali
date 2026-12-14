.class public final synthetic Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$5:Landroidx/compose/ui/Modifier;

.field public final synthetic f$6:Landroidx/compose/ui/graphics/vector/ImageVector;

.field public final synthetic f$7:I

.field public final synthetic f$8:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;II)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$0:Ljava/lang/String;

    iput p2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$1:I

    iput p3, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$2:I

    iput p4, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$3:I

    iput-object p5, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$4:Lkotlin/jvm/functions/Function1;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$5:Landroidx/compose/ui/Modifier;

    iput-object p7, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$6:Landroidx/compose/ui/graphics/vector/ImageVector;

    iput p8, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$7:I

    iput p9, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$8:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$0:Ljava/lang/String;

    iget v1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$1:I

    iget v2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$2:I

    iget v3, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$3:I

    iget-object v4, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$4:Lkotlin/jvm/functions/Function1;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$5:Landroidx/compose/ui/Modifier;

    iget-object v6, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$6:Landroidx/compose/ui/graphics/vector/ImageVector;

    iget v7, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$7:I

    iget v8, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda25;->f$8:I

    move-object v9, p1

    check-cast v9, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static/range {v0 .. v10}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSelector$lambda$6(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
