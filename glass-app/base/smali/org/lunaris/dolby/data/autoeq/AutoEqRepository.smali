.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;
.super Ljava/lang/Object;
.source "AutoEqRepository.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000D\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0013\u001a\u00020\u0014H\u0086@\u00a2\u0006\u0002\u0010\u0015J\u0014\u0010\u0016\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0017\u001a\u00020\u000cJ\u0018\u0010\u0018\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0019\u001a\u00020\u000cH\u0086@\u00a2\u0006\u0002\u0010\u001aR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u000c\u0012\u0004\u0012\u00020\r0\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "cache",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqCache;",
        "api",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqApi;",
        "memoryCache",
        "Landroid/util/LruCache;",
        "",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
        "cachedIndex",
        "",
        "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
        "downloadMutex",
        "Lkotlinx/coroutines/sync/Mutex;",
        "initialize",
        "",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "search",
        "query",
        "getProfile",
        "id",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

.field private final cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

.field private cachedIndex:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final downloadMutex:Lkotlinx/coroutines/sync/Mutex;

.field private final memoryCache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    invoke-direct {v0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    .line 17
    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;

    invoke-direct {v1, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;)V

    iput-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    .line 19
    new-instance p1, Landroid/util/LruCache;

    const/16 v0, 0x32

    invoke-direct {p1, v0}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->memoryCache:Landroid/util/LruCache;

    .line 20
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cachedIndex:Ljava/util/List;

    const/4 p1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 21
    invoke-static {v1, p1, v0}, Lkotlinx/coroutines/sync/MutexKt;->Mutex$default(ZILjava/lang/Object;)Lkotlinx/coroutines/sync/Mutex;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->downloadMutex:Lkotlinx/coroutines/sync/Mutex;

    return-void
.end method

.method public static final synthetic access$getApi$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqApi;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->api:Lorg/lunaris/dolby/data/autoeq/AutoEqApi;

    return-object p0
.end method

.method public static final synthetic access$getCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cache:Lorg/lunaris/dolby/data/autoeq/AutoEqCache;

    return-object p0
.end method

.method public static final synthetic access$getCachedIndex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Ljava/util/List;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cachedIndex:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getDownloadMutex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Lkotlinx/coroutines/sync/Mutex;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->downloadMutex:Lkotlinx/coroutines/sync/Mutex;

    return-object p0
.end method

.method public static final synthetic access$getMemoryCache$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;)Landroid/util/LruCache;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->memoryCache:Landroid/util/LruCache;

    return-object p0
.end method

.method public static final synthetic access$setCachedIndex$p(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/util/List;)V
    .registers 2

    .line 15
    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cachedIndex:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final getProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 50
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$getProfile$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final initialize(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 23
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository$initialize$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_19

    return-object p0

    :cond_19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final search(Ljava/lang/String;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;"
        }
    .end annotation

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    sget-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqSearch;->INSTANCE:Lorg/lunaris/dolby/data/autoeq/AutoEqSearch;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;->cachedIndex:Ljava/util/List;

    invoke-virtual {v0, p1, p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqSearch;->search(Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
