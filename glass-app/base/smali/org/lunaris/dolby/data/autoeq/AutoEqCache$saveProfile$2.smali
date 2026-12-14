.class final Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AutoEqCache.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->saveProfile(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "org.lunaris.dolby.data.autoeq.AutoEqCache$saveProfile$2"
    f = "AutoEqCache.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $profile:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqCache;",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    iput-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->$profile:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->$profile:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 35
    iget v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->label:I

    if-nez v0, :cond_3e

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 36
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->profilesDir:Ljava/io/File;
    invoke-static {v0}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->access$getProfilesDir$p(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;)Ljava/io/File;

    move-result-object v0

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->$profile:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    invoke-virtual {v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->getId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sget-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;->$profile:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;->toJson(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p0, v1, v0, v1}, Lkotlin/io/FilesKt;->writeText$default(Ljava/io/File;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)V

    .line 37
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    .line 35
    :cond_3e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
