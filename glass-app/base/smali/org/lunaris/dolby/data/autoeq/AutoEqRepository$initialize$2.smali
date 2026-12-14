.class final Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AutoEqRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->initialize(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoEqRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoEqRepository.kt\norg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2\n+ 2 Mutex.kt\nkotlinx/coroutines/sync/MutexKt\n*L\n1#1,70:1\n116#2,11:71\n*S KotlinDebug\n*F\n+ 1 AutoEqRepository.kt\norg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2\n*L\n26#1:71,11\n*E\n"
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
    c = "org.lunaris.dolby.data.autoeq.AutoEqRepository$initialize$2"
    f = "AutoEqRepository.kt"
    i = {
        0x1,
        0x1,
        0x2,
        0x2,
        0x2,
        0x3,
        0x3,
        0x3,
        0x3,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x4,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x5,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6,
        0x6
    }
    l = {
        0x18,
        0x4c,
        0x1b,
        0x1c,
        0x22,
        0x25,
        0x26
    }
    m = "invokeSuspend"
    n = {
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "$this$withLock_u24default$iv",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$initialize$2$1",
        "$this$withLock_u24default$iv",
        "localMeta",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$initialize$2$1",
        "$this$withLock_u24default$iv",
        "localMeta",
        "remoteMetaString",
        "remoteMeta",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$initialize$2$1",
        "$this$withLock_u24default$iv",
        "localMeta",
        "remoteMetaString",
        "remoteMeta",
        "remoteIndexString",
        "newIndex",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$initialize$2$1",
        "$this$withLock_u24default$iv",
        "localMeta",
        "remoteMetaString",
        "remoteMeta",
        "remoteIndexString",
        "newIndex",
        "$i$f$withLock",
        "$i$a$-withLock$default-AutoEqRepository$initialize$2$1"
    }
    nl = {
        0x1a,
        0x4d,
        0x1c,
        0x1e,
        0x23,
        0x26,
        0x27
    }
    s = {
        "L$0",
        "I$0",
        "L$0",
        "I$0",
        "I$1",
        "L$0",
        "L$2",
        "I$0",
        "I$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "I$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "I$0",
        "I$1",
        "L$0",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "I$0",
        "I$1"
    }
    v = 0x2
.end annotation


# instance fields
.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 3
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

    new-instance p1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 23
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_230

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_13
    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$6:Ljava/lang/Object;

    check-cast v0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$5:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast p0, Lkotlinx/coroutines/sync/Mutex;

    :try_start_2f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_32
    .catchall {:try_start_2f .. :try_end_32} :catchall_34

    goto/16 :goto_217

    :catchall_34
    move-exception p1

    goto/16 :goto_22c

    :pswitch_37
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    iget v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$6:Ljava/lang/Object;

    check-cast v4, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    check-cast v6, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    check-cast v8, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v9, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v10, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v10, Lkotlinx/coroutines/sync/Mutex;

    :try_start_57
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_5a
    .catchall {:try_start_57 .. :try_end_5a} :catchall_63

    move p1, v2

    move v2, v1

    move-object v1, v9

    move-object v9, v8

    move-object v8, v5

    move v5, p1

    move-object p1, v10

    goto/16 :goto_1e5

    :catchall_63
    move-exception p1

    move-object p0, v10

    goto/16 :goto_22c

    :pswitch_67
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    iget v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    check-cast v4, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v7, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v8, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/sync/Mutex;

    :try_start_7f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_82
    .catchall {:try_start_7f .. :try_end_82} :catchall_8a

    move-object v12, v8

    move-object v8, p1

    move-object p1, v12

    move-object v12, v6

    move-object v6, v4

    move-object v4, v12

    goto/16 :goto_1a7

    :catchall_8a
    move-exception p1

    move-object p0, v8

    goto/16 :goto_22c

    :pswitch_8e
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    iget v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    check-cast v4, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v5, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/sync/Mutex;

    :try_start_9e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_a1
    .catchall {:try_start_9e .. :try_end_a1} :catchall_a7

    move-object v7, v6

    move-object v6, p1

    move-object p1, v7

    move-object v7, v5

    goto/16 :goto_159

    :catchall_a7
    move-exception p1

    move-object p0, v6

    goto/16 :goto_22c

    :pswitch_ab
    iget v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v4, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/sync/Mutex;

    :try_start_b7
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_c2

    move-object v12, v5

    move-object v5, p1

    move-object p1, v12

    :cond_bd
    move v12, v2

    move v2, v1

    move v1, v12

    goto/16 :goto_13c

    :catchall_c2
    move-exception p1

    move-object p0, v5

    goto/16 :goto_22c

    :pswitch_c6
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    check-cast v4, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object p1, v5

    goto :goto_125

    :pswitch_d5
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_f6

    :pswitch_dd
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 24
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object p1

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {p1, v4}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->loadIndex(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_f6

    goto/16 :goto_214

    :cond_f6
    :goto_f6
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    if-eqz p1, :cond_100

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->getProfiles()Ljava/util/List;

    move-result-object p1

    if-nez p1, :cond_104

    :cond_100
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    :cond_104
    invoke-static {v1, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$setCachedIndex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/util/List;)V

    .line 26
    iget-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->downloadMutex:Lkotlinx/coroutines/sync/Mutex;
    invoke-static {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getDownloadMutex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->this$0:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    .line 76
    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    const/4 v5, 0x2

    iput v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-interface {p1, v3, v4}, Lkotlinx/coroutines/sync/Mutex;->lock(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_123

    goto/16 :goto_214

    :cond_123
    move-object v4, v1

    move v1, v2

    .line 27
    :goto_125
    :try_start_125
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {v4}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object v5

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    iput v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    const/4 v6, 0x3

    iput v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {v5, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->loadMetadata(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_bd

    goto/16 :goto_214

    .line 23
    :goto_13c
    check-cast v5, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    .line 28
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;
    invoke-static {v4}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getApi$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    move-result-object v6

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    iput-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iput v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    const/4 v7, 0x4

    iput v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {v6, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->getMetadata(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_157

    goto/16 :goto_214

    :cond_157
    move-object v7, v4

    move-object v4, v5

    .line 23
    :goto_159
    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_21f

    .line 31
    sget-object v5, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;

    invoke-virtual {v5, v6}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;->fromJson(Ljava/lang/String;)Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    move-result-object v5

    if-eqz v4, :cond_16a

    .line 33
    invoke-virtual {v4}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->getIndexHash()Ljava/lang/String;

    move-result-object v8

    goto :goto_16b

    :cond_16a
    move-object v8, v3

    :goto_16b
    invoke-virtual {v5}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->getIndexHash()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17f

    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cachedIndex:Ljava/util/List;
    invoke-static {v7}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCachedIndex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_21f

    .line 34
    :cond_17f
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;
    invoke-static {v7}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getApi$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    move-result-object v8

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    iput-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iput v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    const/4 v9, 0x5

    iput v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {v8, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->getIndex(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_1a4

    goto/16 :goto_214

    :cond_1a4
    move-object v12, v6

    move-object v6, v5

    move-object v5, v12

    .line 23
    :goto_1a7
    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_21f

    .line 36
    sget-object v9, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;

    invoke-virtual {v9, v8}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;->fromJson(Ljava/lang/String;)Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    move-result-object v9

    .line 37
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {v7}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object v10

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    iput-object v11, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$5:Ljava/lang/Object;

    iput-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$6:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iput v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    const/4 v11, 0x6

    iput v11, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {v10, v9, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->saveIndex(Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_1dd

    goto :goto_214

    :cond_1dd
    move v12, v2

    move v2, v1

    move-object v1, v7

    move-object v7, v5

    move v5, v12

    move-object v12, v9

    move-object v9, v4

    move-object v4, v12

    .line 38
    :goto_1e5
    # getter for: Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    invoke-static {v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    move-result-object v10

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$0:Ljava/lang/Object;

    iput-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$1:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$3:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$4:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$5:Ljava/lang/Object;

    iput-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->L$6:Ljava/lang/Object;

    iput v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$0:I

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->I$1:I

    const/4 v2, 0x7

    iput v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;->label:I

    invoke-virtual {v10, v6, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->saveMetadata(Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_212
    .catchall {:try_start_125 .. :try_end_212} :catchall_228

    if-ne p0, v0, :cond_215

    :goto_214
    return-object v0

    :cond_215
    move-object p0, p1

    move-object v0, v4

    .line 39
    :goto_217
    :try_start_217
    invoke-virtual {v0}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->getProfiles()Ljava/util/List;

    move-result-object p1

    invoke-static {v1, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->access$setCachedIndex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/util/List;)V

    goto :goto_220

    :cond_21f
    move-object p0, p1

    .line 43
    :goto_220
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_222
    .catchall {:try_start_217 .. :try_end_222} :catchall_34

    .line 80
    invoke-interface {p0, v3}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    .line 44
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0

    :catchall_228
    move-exception p0

    move-object v12, p1

    move-object p1, p0

    move-object p0, v12

    .line 80
    :goto_22c
    invoke-interface {p0, v3}, Lkotlinx/coroutines/sync/Mutex;->unlock(Ljava/lang/Object;)V

    throw p1

    :pswitch_data_230
    .packed-switch 0x0
        :pswitch_dd
        :pswitch_d5
        :pswitch_c6
        :pswitch_ab
        :pswitch_8e
        :pswitch_67
        :pswitch_37
        :pswitch_13
    .end packed-switch
.end method
