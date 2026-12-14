.class public final synthetic Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lorg/lunaris/dolby/utils/HapticFeedback;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;ILorg/lunaris/dolby/utils/HapticFeedback;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$1:Lkotlin/jvm/functions/Function1;

    iput p3, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$2:I

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$3:Lorg/lunaris/dolby/utils/HapticFeedback;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$1:Lkotlin/jvm/functions/Function1;

    iget v2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$2:I

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda15;->f$3:Lorg/lunaris/dolby/utils/HapticFeedback;

    invoke-static {v0, v1, v2, p0}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->$r8$lambda$A1fQ9j2m0H0diG2hUukgd37tVlc(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function1;ILorg/lunaris/dolby/utils/HapticFeedback;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
