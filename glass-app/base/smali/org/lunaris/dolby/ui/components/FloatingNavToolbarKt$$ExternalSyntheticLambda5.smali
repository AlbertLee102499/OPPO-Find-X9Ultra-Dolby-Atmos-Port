.class public final synthetic Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/compose/ui/graphics/vector/ImageVector;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$10:I

.field public final synthetic f$11:I

.field public final synthetic f$2:Z

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:J

.field public final synthetic f$6:J

.field public final synthetic f$7:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$8:Landroidx/compose/ui/Modifier;

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;ZJJJJLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZII)V
    .registers 17

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$0:Landroidx/compose/ui/graphics/vector/ImageVector;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iput-boolean p3, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$2:Z

    iput-wide p4, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$3:J

    iput-wide p6, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$4:J

    iput-wide p8, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$5:J

    iput-wide p10, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$6:J

    iput-object p12, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$7:Lkotlin/jvm/functions/Function0;

    iput-object p13, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$8:Landroidx/compose/ui/Modifier;

    iput-boolean p14, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$9:Z

    iput p15, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$10:I

    move/from16 p1, p16

    iput p1, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$11:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    .line 0
    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$0:Landroidx/compose/ui/graphics/vector/ImageVector;

    iget-object v2, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    iget-boolean v3, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$2:Z

    iget-wide v4, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$3:J

    iget-wide v6, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$4:J

    iget-wide v8, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$5:J

    iget-wide v10, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$6:J

    iget-object v12, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$7:Lkotlin/jvm/functions/Function0;

    iget-object v13, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$8:Landroidx/compose/ui/Modifier;

    iget-boolean v14, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$9:Z

    iget v15, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$10:I

    iget v0, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda5;->f$11:I

    move-object/from16 v17, p1

    check-cast v17, Landroidx/compose/runtime/Composer;

    move-object/from16 v16, p2

    check-cast v16, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    move-result v18

    move/from16 v16, v0

    invoke-static/range {v1 .. v18}, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt;->NavToolbarItem_LlKo8No$lambda$3(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;ZJJJJLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZIILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
