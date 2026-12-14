.class public final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;
.super Ljava/lang/Object;
.source "Emitters.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEmitters.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt$unsafeTransform$1$1\n+ 2 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 3 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel\n*L\n1#1,49:1\n50#2:50\n54#3:51\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V
    .registers 3

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8

    instance-of v0, p2, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;

    iget v1, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 52
    iget v2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_40

    if-ne v2, v3, :cond_38

    iget p0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->I$0:I

    iget-object p0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$3:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object p0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$2:Ljava/lang/Object;

    iget-object p0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$1:Ljava/lang/Object;

    check-cast p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;

    iget-object p0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_8e

    :cond_38
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_40
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 49
    iget-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;->$this_unsafeFlow:Lkotlinx/coroutines/flow/FlowCollector;

    .line 50
    move-object v2, v0

    check-cast v2, Lkotlin/coroutines/Continuation;

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    .line 51
    iget-object v4, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;
    invoke-static {v4}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getAutoEqRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    move-result-object v4

    if-eqz v4, :cond_66

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2;->this$0:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->access$getAutoEqRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    move-result-object p0

    if-nez p0, :cond_61

    const-string p0, "autoEqRepository"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_61
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->search(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    goto :goto_6a

    :cond_66
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    .line 50
    :goto_6a
    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$0:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$1:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$2:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->L$3:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->I$0:I

    iput v3, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1$2$1;->label:I

    invoke-interface {p2, p0, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8e

    return-object v1

    .line 49
    :cond_8e
    :goto_8e
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
