.class final Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "AutoEqDownloader.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader;->fetchString(Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoEqDownloader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoEqDownloader.kt\norg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,103:1\n1#2:104\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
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
    c = "org.lunaris.dolby.data.autoeq.AutoEqDownloader$fetchString$2"
    f = "AutoEqDownloader.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $forceRefresh:Z

.field final synthetic $isGzipped:Z

.field final synthetic $urlString:Ljava/lang/String;

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    iput-boolean p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$forceRefresh:Z

    iput-boolean p3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$isGzipped:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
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

    new-instance p1, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    iget-boolean v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$forceRefresh:Z

    iget-boolean p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$isGzipped:Z

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;-><init>(Ljava/lang/String;ZZLkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    const-string v0, "AutoEqNetwork"

    const-string v1, "HTTP "

    const-string v2, "Network request failed for URL: "

    const-string v3, "Fetching: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 46
    iget v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->label:I

    if-nez v4, :cond_119

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 49
    :try_start_13
    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    new-instance v3, Ljava/net/URL;

    iget-object v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 51
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_37} :catch_f5
    .catchall {:try_start_13 .. :try_end_37} :catchall_f3

    const/16 v4, 0x3a98

    .line 53
    :try_start_39
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x7530

    .line 54
    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 55
    const-string v4, "User-Agent"

    const-string v5, "Lunaris-Dolby-AutoEQ/1.0"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    iget-boolean v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$forceRefresh:Z

    if-eqz v4, :cond_53

    .line 58
    const-string v4, "Cache-Control"

    const-string v5, "no-cache"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    :cond_53
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xc8

    if-eq v4, v5, :cond_7f

    const/16 v5, 0x130

    if-eq v4, v5, :cond_7f

    .line 63
    iget-object v5, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " for URL: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_7b} :catch_f1
    .catchall {:try_start_39 .. :try_end_7b} :catchall_111

    .line 78
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p1

    .line 67
    :cond_7f
    :try_start_7f
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_7f .. :try_end_83} :catch_f1
    .catchall {:try_start_7f .. :try_end_83} :catchall_111

    if-nez v1, :cond_89

    .line 78
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p1

    .line 69
    :cond_89
    :try_start_89
    iget-boolean v4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$isGzipped:Z

    const/16 v5, 0x2000

    if-eqz v4, :cond_c2

    .line 70
    new-instance v4, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v4, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v4, Ljava/io/InputStream;

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v4, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v1, v6, Ljava/io/BufferedReader;

    if-eqz v1, :cond_a6

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_ac

    :cond_a6
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v1

    :goto_ac
    check-cast v6, Ljava/io/Closeable;
    :try_end_ae
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_ae} :catch_f1
    .catchall {:try_start_89 .. :try_end_ae} :catchall_111

    :try_start_ae
    move-object v1, v6

    check-cast v1, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_b7
    .catchall {:try_start_ae .. :try_end_b7} :catchall_bb

    :try_start_b7
    invoke-static {v6, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_ba
    .catch Ljava/lang/Exception; {:try_start_b7 .. :try_end_ba} :catch_f1
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_111

    goto :goto_e6

    :catchall_bb
    move-exception v1

    :try_start_bc
    throw v1
    :try_end_bd
    .catchall {:try_start_bc .. :try_end_bd} :catchall_bd

    :catchall_bd
    move-exception v4

    :try_start_be
    invoke-static {v6, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    .line 72
    :cond_c2
    sget-object v4, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-direct {v6, v1, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v6, Ljava/io/Reader;

    instance-of v1, v6, Ljava/io/BufferedReader;

    if-eqz v1, :cond_d2

    check-cast v6, Ljava/io/BufferedReader;

    goto :goto_d8

    :cond_d2
    new-instance v1, Ljava/io/BufferedReader;

    invoke-direct {v1, v6, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v6, v1

    :goto_d8
    check-cast v6, Ljava/io/Closeable;
    :try_end_da
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_da} :catch_f1
    .catchall {:try_start_be .. :try_end_da} :catchall_111

    :try_start_da
    move-object v1, v6

    check-cast v1, Ljava/io/BufferedReader;

    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_e3
    .catchall {:try_start_da .. :try_end_e3} :catchall_ea

    :try_start_e3
    invoke-static {v6, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_e3 .. :try_end_e6} :catch_f1
    .catchall {:try_start_e3 .. :try_end_e6} :catchall_111

    .line 78
    :goto_e6
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :catchall_ea
    move-exception v1

    .line 72
    :try_start_eb
    throw v1
    :try_end_ec
    .catchall {:try_start_eb .. :try_end_ec} :catchall_ec

    :catchall_ec
    move-exception v4

    :try_start_ed
    invoke-static {v6, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
    :try_end_f1
    .catch Ljava/lang/Exception; {:try_start_ed .. :try_end_f1} :catch_f1
    .catchall {:try_start_ed .. :try_end_f1} :catchall_111

    :catch_f1
    move-exception v1

    goto :goto_f7

    :catchall_f3
    move-exception p0

    goto :goto_113

    :catch_f5
    move-exception v1

    move-object v3, p1

    .line 75
    :goto_f7
    :try_start_f7
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqDownloader$fetchString$2;->$urlString:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v0, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_10b
    .catchall {:try_start_f7 .. :try_end_10b} :catchall_111

    if-eqz v3, :cond_110

    .line 78
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_110
    return-object p1

    :catchall_111
    move-exception p0

    move-object p1, v3

    :goto_113
    if-eqz p1, :cond_118

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_118
    throw p0

    .line 46
    :cond_119
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
