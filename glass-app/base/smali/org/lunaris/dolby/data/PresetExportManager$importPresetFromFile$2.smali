.class final Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetExportManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->importPresetFromFile-gIAlu-s(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Result<",
        "+",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Result;",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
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
    c = "org.lunaris.dolby.data.PresetExportManager$importPresetFromFile$2"
    f = "PresetExportManager.kt"
    i = {
        0x0
    }
    l = {
        0x6d
    }
    m = "invokeSuspend"
    n = {
        "json"
    }
    nl = {
        0x6e
    }
    s = {
        "L$0"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/PresetExportManager;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/PresetExportManager;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p2, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->$uri:Landroid/net/Uri;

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

    new-instance p1, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->$uri:Landroid/net/Uri;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Result<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 102
    iget v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    if-ne v1, v2, :cond_13

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->L$0:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    :try_start_f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_8a

    goto :goto_6b

    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 104
    :try_start_1e
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {p1}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->$uri:Landroid/net/Uri;

    invoke-virtual {p1, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_82

    check-cast p1, Ljava/io/Closeable;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_32} :catch_8a

    :try_start_32
    move-object v1, p1

    check-cast v1, Ljava/io/InputStream;

    .line 105
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_45
    .catchall {:try_start_32 .. :try_end_45} :catchall_7b

    :try_start_45
    move-object v1, v3

    check-cast v1, Ljava/io/BufferedReader;

    .line 106
    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_4e
    .catchall {:try_start_45 .. :try_end_4e} :catchall_74

    const/4 v4, 0x0

    .line 105
    :try_start_4f
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_7b

    .line 104
    :try_start_52
    invoke-static {p1, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz v1, :cond_82

    .line 109
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iput-object v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->L$0:Ljava/lang/Object;

    iput v2, p0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;->label:I

    invoke-virtual {p1, v1, v3}, Lorg/lunaris/dolby/data/PresetExportManager;->importPresetFromJson(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6b

    return-object v0

    .line 102
    :cond_6b
    :goto_6b
    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 110
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_73} :catch_8a

    goto :goto_97

    :catchall_74
    move-exception p0

    .line 105
    :try_start_75
    throw p0
    :try_end_76
    .catchall {:try_start_75 .. :try_end_76} :catchall_76

    :catchall_76
    move-exception v0

    :try_start_77
    invoke-static {v3, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_7b
    .catchall {:try_start_77 .. :try_end_7b} :catchall_7b

    :catchall_7b
    move-exception p0

    .line 104
    :try_start_7c
    throw p0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_7d

    :catchall_7d
    move-exception v0

    :try_start_7e
    invoke-static {p1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 108
    :cond_82
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot open file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_8a} :catch_8a

    :catch_8a
    move-exception p0

    .line 112
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_97
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    return-object p0
.end method
