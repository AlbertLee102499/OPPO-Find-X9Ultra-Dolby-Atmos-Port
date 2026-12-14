.class public final synthetic Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z

.field public final synthetic f$4:J

.field public final synthetic f$5:J

.field public final synthetic f$6:Landroidx/compose/ui/graphics/vector/ImageVector;


# direct methods
.method public synthetic constructor <init>(ZZLjava/lang/String;ZJJLandroidx/compose/ui/graphics/vector/ImageVector;)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$0:Z

    iput-boolean p2, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$1:Z

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$3:Z

    iput-wide p5, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$4:J

    iput-wide p7, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$5:J

    iput-object p9, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$6:Landroidx/compose/ui/graphics/vector/ImageVector;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    .line 0
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$0:Z

    iget-boolean v1, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$1:Z

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$3:Z

    iget-wide v4, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$4:J

    iget-wide v6, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$5:J

    iget-object v8, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda4;->f$6:Landroidx/compose/ui/graphics/vector/ImageVector;

    move-object v9, p1

    check-cast v9, Landroidx/compose/foundation/layout/RowScope;

    move-object v10, p2

    check-cast v10, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-static/range {v0 .. v11}, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt;->NavToolbarItem_LlKo8No$lambda$2(ZZLjava/lang/String;ZJJLandroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
