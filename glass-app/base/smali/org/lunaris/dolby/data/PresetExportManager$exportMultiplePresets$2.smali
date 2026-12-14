.class final Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetExportManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->exportMultiplePresets-0E7RQCE(Ljava/util/List;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Unit;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPresetExportManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PresetExportManager.kt\norg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,235:1\n1915#2,2:236\n*S KotlinDebug\n*F\n+ 1 PresetExportManager.kt\norg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2\n*L\n128#1:236,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Result;",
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
    c = "org.lunaris.dolby.data.PresetExportManager$exportMultiplePresets$2"
    f = "PresetExportManager.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x81
    }
    m = "invokeSuspend"
    n = {
        "$this$invokeSuspend_u24lambda_u240",
        "presetsArray",
        "$this$forEach$iv",
        "element$iv",
        "preset",
        "$i$a$-apply-PresetExportManager$exportMultiplePresets$2$json$1",
        "$i$f$forEach",
        "$i$a$-forEach-PresetExportManager$exportMultiplePresets$2$json$1$1"
    }
    nl = {
        0x82
    }
    s = {
        "L$2",
        "L$3",
        "L$4",
        "L$6",
        "L$7",
        "I$0",
        "I$1",
        "I$2"
    }
    v = 0x2
.end annotation


# instance fields
.field final synthetic $presets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field I$0:I

.field I$1:I

.field I$2:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field L$7:Ljava/lang/Object;

.field L$8:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/PresetExportManager;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/PresetExportManager;",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p2, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$presets:Ljava/util/List;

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

    new-instance p1, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$uri:Landroid/net/Uri;

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$presets:Ljava/util/List;

    invoke-direct {p1, v0, v1, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 119
    iget v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3e

    if-ne v1, v4, :cond_36

    iget v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->I$1:I

    iget v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->I$0:I

    iget-object v6, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$8:Ljava/lang/Object;

    check-cast v6, Lorg/json/JSONArray;

    iget-object v7, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$7:Ljava/lang/Object;

    check-cast v7, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object v7, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$5:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    iget-object v8, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$4:Ljava/lang/Object;

    check-cast v8, Ljava/lang/Iterable;

    iget-object v9, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$3:Ljava/lang/Object;

    check-cast v9, Lorg/json/JSONArray;

    iget-object v10, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$2:Ljava/lang/Object;

    check-cast v10, Lorg/json/JSONObject;

    iget-object v11, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$1:Ljava/lang/Object;

    check-cast v11, Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v12, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$0:Ljava/lang/Object;

    check-cast v12, Lorg/json/JSONObject;

    :try_start_31
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_34} :catch_117

    goto/16 :goto_b2

    :cond_36
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 121
    :try_start_41
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iget-object v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$presets:Ljava/util/List;

    iget-object v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    .line 122
    const-string v6, "version"

    invoke-virtual {p1, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 123
    const-string v6, "count"

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {p1, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 124
    const-string v6, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {p1, v6, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 125
    const-string v6, "supportsBandModes"

    invoke-virtual {p1, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 127
    new-instance v6, Lorg/json/JSONArray;

    invoke-direct {v6}, Lorg/json/JSONArray;-><init>()V

    .line 128
    check-cast v1, Ljava/lang/Iterable;

    .line 236
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move-object v10, p1

    move-object v12, v10

    move-object v8, v1

    move v1, v3

    move-object v11, v5

    move v5, v1

    :goto_77
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_be

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v9, p1

    check-cast v9, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 129
    iput-object v12, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$0:Ljava/lang/Object;

    iput-object v11, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$1:Ljava/lang/Object;

    iput-object v10, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$2:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$3:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    iput-object v13, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$4:Ljava/lang/Object;

    iput-object v7, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$5:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$6:Ljava/lang/Object;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$7:Ljava/lang/Object;

    iput-object v6, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->L$8:Ljava/lang/Object;

    iput v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->I$0:I

    iput v1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->I$1:I

    iput v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->I$2:I

    iput v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->label:I

    invoke-virtual {v11, v9, p0}, Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToJson(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_b1

    return-object v0

    :cond_b1
    move-object v9, v6

    :goto_b2
    check-cast p1, Ljava/lang/String;

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-object v6, v9

    goto :goto_77

    .line 131
    :cond_be
    const-string p1, "presets"

    invoke-virtual {v10, p1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {p1}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;->$uri:Landroid/net/Uri;

    invoke-virtual {p1, p0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p0

    if-eqz p0, :cond_10e

    check-cast p0, Ljava/io/Closeable;
    :try_end_d7
    .catch Ljava/lang/Exception; {:try_start_41 .. :try_end_d7} :catch_117

    :try_start_d7
    move-object p1, p0

    check-cast p1, Ljava/io/OutputStream;

    .line 134
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    sget-object v3, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v1, Ljava/io/Writer;

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    check-cast v0, Ljava/io/Closeable;
    :try_end_ea
    .catchall {:try_start_d7 .. :try_end_ea} :catchall_107

    :try_start_ea
    move-object p1, v0

    check-cast p1, Ljava/io/BufferedWriter;

    .line 135
    invoke-virtual {v12, v2}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 136
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_f6
    .catchall {:try_start_ea .. :try_end_f6} :catchall_100

    const/4 p1, 0x0

    .line 134
    :try_start_f7
    invoke-static {v0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 137
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_fc
    .catchall {:try_start_f7 .. :try_end_fc} :catchall_107

    .line 133
    :try_start_fc
    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_fc .. :try_end_ff} :catch_117

    goto :goto_10e

    :catchall_100
    move-exception p1

    .line 134
    :try_start_101
    throw p1
    :try_end_102
    .catchall {:try_start_101 .. :try_end_102} :catchall_102

    :catchall_102
    move-exception v1

    :try_start_103
    invoke-static {v0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v1
    :try_end_107
    .catchall {:try_start_103 .. :try_end_107} :catchall_107

    :catchall_107
    move-exception p1

    .line 133
    :try_start_108
    throw p1
    :try_end_109
    .catchall {:try_start_108 .. :try_end_109} :catchall_109

    :catchall_109
    move-exception v0

    :try_start_10a
    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 138
    :cond_10e
    :goto_10e
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_116
    .catch Ljava/lang/Exception; {:try_start_10a .. :try_end_116} :catch_117

    goto :goto_124

    :catch_117
    move-exception p0

    .line 140
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_124
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    return-object p0
.end method
