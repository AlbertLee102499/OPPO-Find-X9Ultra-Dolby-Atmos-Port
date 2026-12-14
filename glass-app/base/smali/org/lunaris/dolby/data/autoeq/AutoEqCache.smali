.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqCache;
.super Ljava/lang/Object;
.source "AutoEqCache.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoEqCache.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoEqCache.kt\norg/lunaris/dolby/data/autoeq/AutoEqCache\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,44:1\n1#2:45\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cH\u0086@\u00a2\u0006\u0002\u0010\rJ\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000cH\u0086@\u00a2\u0006\u0002\u0010\u000fJ\u0016\u0010\u0010\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u0012H\u0086@\u00a2\u0006\u0002\u0010\u0013J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0012H\u0086@\u00a2\u0006\u0002\u0010\u000fJ\u0016\u0010\u0015\u001a\u00020\n2\u0006\u0010\u0016\u001a\u00020\u0017H\u0086@\u00a2\u0006\u0002\u0010\u0018J\u0018\u0010\u0019\u001a\u0004\u0018\u00010\u00172\u0006\u0010\u001a\u001a\u00020\u001bH\u0086@\u00a2\u0006\u0002\u0010\u001cR\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001d"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqCache;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "baseDir",
        "Ljava/io/File;",
        "profilesDir",
        "saveMetadata",
        "",
        "metadata",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;",
        "(Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadMetadata",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "saveIndex",
        "index",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;",
        "(Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadIndex",
        "saveProfile",
        "profile",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
        "(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "loadProfile",
        "id",
        "",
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
.field private final baseDir:Ljava/io/File;

.field private final profilesDir:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    const-string v1, "autoeq"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    iput-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->baseDir:Ljava/io/File;

    .line 15
    new-instance p1, Ljava/io/File;

    const-string v1, "profiles"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->profilesDir:Ljava/io/File;

    return-void
.end method

.method public static final synthetic access$getBaseDir$p(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;)Ljava/io/File;
    .registers 1

    .line 13
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->baseDir:Ljava/io/File;

    return-object p0
.end method

.method public static final synthetic access$getProfilesDir$p(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;)Ljava/io/File;
    .registers 1

    .line 13
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqCache;->profilesDir:Ljava/io/File;

    return-object p0
.end method


# virtual methods
.method public final loadIndex(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 30
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadIndex$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadIndex$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final loadMetadata(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 21
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadMetadata$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadMetadata$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final loadProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    .line 39
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadProfile$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$loadProfile$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final saveIndex(Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 26
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveIndex$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveIndex$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_19

    return-object p0

    :cond_19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final saveMetadata(Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 17
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveMetadata$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveMetadata$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_19

    return-object p0

    :cond_19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final saveProfile(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 35
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    check-cast v0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, v2}, Lorg/lunaris/dolby/data/autoeq/AutoEqCache$saveProfile$2;-><init>(Lorg/lunaris/dolby/data/autoeq/AutoEqCache;Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v1, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_19

    return-object p0

    :cond_19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
