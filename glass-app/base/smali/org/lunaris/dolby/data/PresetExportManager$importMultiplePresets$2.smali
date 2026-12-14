.class final Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetExportManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->importMultiplePresets-gIAlu-s(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        ">;>;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u00020\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Result;",
        "",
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
    c = "org.lunaris.dolby.data.PresetExportManager$importMultiplePresets$2"
    f = "PresetExportManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x9d
    }
    m = "invokeSuspend"
    n = {
        "json",
        "jsonObject",
        "presetsArray",
        "presets",
        "presetJson",
        "i"
    }
    nl = {
        0x9b
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $uri:Landroid/net/Uri;

.field I$0:I

.field I$1:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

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
            "Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p2, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->$uri:Landroid/net/Uri;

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

    new-instance p1, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->$uri:Landroid/net/Uri;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "+",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;>;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 145
    iget v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_34

    if-ne v1, v2, :cond_2c

    iget v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->I$1:I

    iget v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->I$0:I

    iget-object v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$5:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    iget-object v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$4:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$3:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v6, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$2:Ljava/lang/Object;

    check-cast v6, Lorg/json/JSONArray;

    iget-object v7, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$1:Ljava/lang/Object;

    check-cast v7, Lorg/json/JSONObject;

    iget-object v8, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$0:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    :try_start_27
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_ea

    goto/16 :goto_c7

    :cond_2c
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_34
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 147
    :try_start_37
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {p1}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->$uri:Landroid/net/Uri;

    invoke-virtual {p1, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    if-eqz p1, :cond_e2

    check-cast p1, Ljava/io/Closeable;
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_4b} :catch_ea

    :try_start_4b
    move-object v1, p1

    check-cast v1, Ljava/io/InputStream;

    .line 148
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    sget-object v5, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v1, v5}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v4, Ljava/io/Reader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    check-cast v3, Ljava/io/Closeable;
    :try_end_5e
    .catchall {:try_start_4b .. :try_end_5e} :catchall_db

    :try_start_5e
    move-object v1, v3

    check-cast v1, Ljava/io/BufferedReader;

    .line 149
    check-cast v1, Ljava/io/Reader;

    invoke-static {v1}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1
    :try_end_67
    .catchall {:try_start_5e .. :try_end_67} :catchall_d4

    const/4 v4, 0x0

    .line 148
    :try_start_68
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_db

    .line 147
    :try_start_6b
    invoke-static {p1, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz v1, :cond_e2

    .line 152
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 153
    const-string v3, "presets"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 154
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 155
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    move v7, v6

    move-object v6, v3

    move v3, v7

    move-object v7, p1

    move-object v8, v1

    move v1, v5

    :goto_8d
    if-ge v3, v1, :cond_cd

    .line 156
    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v5, "toString(...)"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    iget-object v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$1:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$2:Ljava/lang/Object;

    iput-object v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$3:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$4:Ljava/lang/Object;

    iput-object v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->L$5:Ljava/lang/Object;

    iput v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->I$0:I

    iput v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->I$1:I

    iput v2, p0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;->label:I

    invoke-virtual {v5, p1, v9}, Lorg/lunaris/dolby/data/PresetExportManager;->importPresetFromJson(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_c6

    return-object v0

    :cond_c6
    move-object v5, v4

    :goto_c7
    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/2addr v3, v2

    move-object v4, v5

    goto :goto_8d

    .line 159
    :cond_cd
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v4}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_d3} :catch_ea

    goto :goto_f7

    :catchall_d4
    move-exception p0

    .line 148
    :try_start_d5
    throw p0
    :try_end_d6
    .catchall {:try_start_d5 .. :try_end_d6} :catchall_d6

    :catchall_d6
    move-exception v0

    :try_start_d7
    invoke-static {v3, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
    :try_end_db
    .catchall {:try_start_d7 .. :try_end_db} :catchall_db

    :catchall_db
    move-exception p0

    .line 147
    :try_start_dc
    throw p0
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_dd

    :catchall_dd
    move-exception v0

    :try_start_de
    invoke-static {p1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 151
    :cond_e2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Cannot open file"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_ea
    .catch Ljava/lang/Exception; {:try_start_de .. :try_end_ea} :catch_ea

    :catch_ea
    move-exception p0

    .line 161
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_f7
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    return-object p0
.end method
