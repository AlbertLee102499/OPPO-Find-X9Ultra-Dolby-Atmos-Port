.class final Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1$1;
.super Ljava/lang/Object;
.source "DolbyViewModel.kt"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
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
.field final synthetic this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)V
    .registers 2

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 84
    iget-object p2, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    # getter for: Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->isCleared:Z
    invoke-static {p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;)Z

    move-result p2

    if-nez p2, :cond_23

    .line 85
    sget-object p2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Profile changed to: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DolbyViewModel"

    invoke-virtual {p2, v0, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1$1;->this$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->loadSettings()V

    .line 88
    :cond_23
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3

    .line 83
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel$observeProfileChanges$1$1;->emit(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
