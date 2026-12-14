.class public final synthetic Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableIntState;

.field public final synthetic f$3:Lorg/lunaris/dolby/utils/HapticFeedback;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Lorg/lunaris/dolby/utils/HapticFeedback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$1:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$2:Landroidx/compose/runtime/MutableIntState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$3:Lorg/lunaris/dolby/utils/HapticFeedback;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$1:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$2:Landroidx/compose/runtime/MutableIntState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda10;->f$3:Lorg/lunaris/dolby/utils/HapticFeedback;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, v1, v2, p0, p1}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->$r8$lambda$NcCAJjbXl9d1h9emWJe6LeRIXm4(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Lorg/lunaris/dolby/utils/HapticFeedback;F)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
