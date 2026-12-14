.class public final synthetic Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:J

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:J

.field public final synthetic f$5:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$6:Lorg/lunaris/dolby/utils/HapticFeedback;

.field public final synthetic f$7:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$8:Z

.field public final synthetic f$9:Z


# direct methods
.method public synthetic constructor <init>(ZJJJJLkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/utils/HapticFeedback;Lkotlin/jvm/functions/Function1;ZZ)V
    .registers 15

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$0:Z

    iput-wide p2, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$1:J

    iput-wide p4, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$2:J

    iput-wide p6, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$3:J

    iput-wide p8, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$4:J

    iput-object p10, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$5:Lkotlinx/coroutines/CoroutineScope;

    iput-object p11, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$6:Lorg/lunaris/dolby/utils/HapticFeedback;

    iput-object p12, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$7:Lkotlin/jvm/functions/Function1;

    iput-boolean p13, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$8:Z

    iput-boolean p14, p0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$9:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    .line 0
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$0:Z

    iget-wide v2, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$1:J

    iget-wide v4, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$2:J

    iget-wide v6, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$3:J

    iget-wide v8, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$4:J

    iget-object v10, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$5:Lkotlinx/coroutines/CoroutineScope;

    iget-object v11, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$6:Lorg/lunaris/dolby/utils/HapticFeedback;

    iget-object v12, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$7:Lkotlin/jvm/functions/Function1;

    iget-boolean v13, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$8:Z

    iget-boolean v14, v0, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt$$ExternalSyntheticLambda6;->f$9:Z

    move-object/from16 v15, p1

    check-cast v15, Landroidx/compose/foundation/layout/RowScope;

    move-object/from16 v16, p2

    check-cast v16, Landroidx/compose/runtime/Composer;

    move-object/from16 v0, p3

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v17

    invoke-static/range {v1 .. v17}, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt;->$r8$lambda$hsNYuVtWEftbVkGWvs_e21TdhSg(ZJJJJLkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/utils/HapticFeedback;Lkotlin/jvm/functions/Function1;ZZLandroidx/compose/foundation/layout/RowScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
