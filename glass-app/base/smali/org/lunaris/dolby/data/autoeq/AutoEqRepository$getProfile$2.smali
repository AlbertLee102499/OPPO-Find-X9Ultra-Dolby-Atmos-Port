.class final Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AutoEqRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->getProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoEqRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoEqRepository.kt\norg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n*L\n1#1,70:1\n1#2:71\n116#3,10:72\n*S KotlinDebug\n*F\n+ 1 AutoEqRepository.kt\norg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2\n*L\n59#1:72,10\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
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
    c = "org.lunaris.dolby.data.autoeq.AutoEqRepository$getProfile$2"
    f = "AutoEqRepository.kt"
    i = {
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3,
        0x3
    }
    l = {
        0x35,
        0x4d,
        0x3c,
        0x3f
    }
    m = "invokeSuspend"
    n = {
        "diskProfile",
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "diskProfile",
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$getProfile$2$2",
        "diskProfile",
        "$this$withLock_u24default$iv",
        "profile",
        "remoteString",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$getProfile$2$2"
    }
    nl = {
        0x36,
        0x4e,
        0x51,
        0x40
    }
    s = {
        "L$0",
        "L$1",
        "I$0",
        "L$0",
        "L$1",
        "I$0",
        "I$1",
        "L$0",
        "L$1",
        "L$4",
        "L$5",
        "I$0",
        "I$1"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $id:Ljava/lang/String;

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iput-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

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

    new-instance p1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 50
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_7a

    if-eq v1, v6, :cond_76

    if-eq v1, v5, :cond_5f

    if-eq v1, v4, :cond_3e

    if-ne v1, v3, :cond_36

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$4:Ljava/lang/Object;

    check-cast v0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    check-cast v2, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/sync/Mutex;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    check-cast p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    :try_start_2e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_33

    goto/16 :goto_133

    :catchall_33
    move-exception p0

    goto/16 :goto_140

    :cond_36
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3e
    iget v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$1:I

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    check-cast v5, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/sync/Mutex;

    iget-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    :try_start_52
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_5b

    move v11, v2

    move v2, v1

    move-object v1, v4

    move v4, v11

    goto/16 :goto_fd

    :catchall_5b
    move-exception p0

    move-object v3, v6

    goto/16 :goto_140

    :cond_5f
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$0:I

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/sync/Mutex;

    iget-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    check-cast v9, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v9

    goto :goto_d8

    :cond_76
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_a3

    :cond_7a
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 51
    iget-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->memoryCache:Landroid/util/LruCache;
    invoke-static {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getMemoryCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Landroid/util/LruCache;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    if-eqz p1, :cond_8e

    return-object p1

    .line 53
    :cond_8e
    iget-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->label:I

    invoke-virtual {p1, v1, v8}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->loadProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_a3

    goto/16 :goto_12f

    .line 50
    :cond_a3
    :goto_a3
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    .line 59
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    if-eqz p1, :cond_b3

    .line 55
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->memoryCache:Landroid/util/LruCache;
    invoke-static {v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getMemoryCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Landroid/util/LruCache;

    move-result-object v0

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 59
    :cond_b3
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->downloadMutex:Lkotlinx/coroutines/sync/Mutex;
    invoke-static {v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getDownloadMutex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object v1

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->$id:Ljava/lang/String;

    .line 77
    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    iput-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$0:I

    iput v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->label:I

    invoke-interface {v1, v7, v9}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_d5

    goto :goto_12f

    :cond_d5
    move-object v5, v8

    move-object v8, v1

    move v1, v2

    .line 60
    :goto_d8
    :try_start_d8
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;
    invoke-static {v6}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getApi$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    move-result-object v9

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    iput-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    iput-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    iput v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$0:I

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$1:I

    iput v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->label:I

    invoke-virtual {v9, v5, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->getProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_f2
    .catchall {:try_start_d8 .. :try_end_f2} :catchall_13e

    if-ne v4, v0, :cond_f5

    goto :goto_12f

    :cond_f5
    move-object v11, v8

    move-object v8, p1

    move-object p1, v4

    move v4, v2

    move v2, v1

    move-object v1, v5

    move-object v5, v6

    move-object v6, v11

    :goto_fd
    :try_start_fd
    check-cast p1, Ljava/lang/String;
    :try_end_ff
    .catchall {:try_start_fd .. :try_end_ff} :catchall_5b

    if-nez p1, :cond_105

    .line 81
    invoke-interface {v6, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v7

    .line 61
    :cond_105
    :try_start_105
    sget-object v9, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;

    invoke-virtual {v9, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;->fromJson(Ljava/lang/String;)Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    move-result-object v9

    .line 63
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {v5}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object v10

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$0:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$1:Ljava/lang/Object;

    iput-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$2:Ljava/lang/Object;

    iput-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$3:Ljava/lang/Object;

    iput-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$4:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->L$5:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$0:I

    iput v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->I$1:I

    iput v3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;->label:I

    invoke-virtual {v10, v9, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->saveProfile(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_12d
    .catchall {:try_start_105 .. :try_end_12d} :catchall_5b

    if-ne p0, v0, :cond_130

    :goto_12f
    return-object v0

    :cond_130
    move-object v2, v5

    move-object v3, v6

    move-object v0, v9

    .line 64
    :goto_133
    :try_start_133
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->memoryCache:Landroid/util/LruCache;
    invoke-static {v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getMemoryCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Landroid/util/LruCache;

    move-result-object p0

    invoke-virtual {p0, v1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_13a
    .catchall {:try_start_133 .. :try_end_13a} :catchall_33

    .line 81
    invoke-interface {v3, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    return-object v0

    :catchall_13e
    move-exception p0

    move-object v3, v8

    :goto_140
    invoke-interface {v3, v7}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p0
.end method
