.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqApi;
.super Ljava/lang/Object;
.source "AutoEqDownloader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0006\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0086@\u00a2\u0006\u0002\u0010\u0008J\u0010\u0010\t\u001a\u0004\u0018\u00010\u0007H\u0086@\u00a2\u0006\u0002\u0010\u0008J\u0018\u0010\n\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u000b\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqApi;",
        "",
        "downloader",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;",
        "<init>",
        "(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;)V",
        "getMetadata",
        "",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "getIndex",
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
.field public static final $stable:I


# instance fields
.field private final downloader:Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;)V
    .registers 3

    const-string v0, "downloader"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->downloader:Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;

    return-void
.end method


# virtual methods
.method public final getIndex(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->downloader:Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v1, "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main/index.json.gz"

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v4, p1

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;->fetchString$default(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getMetadata(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->downloader:Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const-string v1, "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main/metadata.json"

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object v4, p1

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;->fetchString$default(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getProfile(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqApi;->downloader:Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;

    .line 99
    sget-object p0, Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;->INSTANCE:Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;->profile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object v4, p2

    .line 98
    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;->fetchString$default(Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;Ljava/lang/String;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
