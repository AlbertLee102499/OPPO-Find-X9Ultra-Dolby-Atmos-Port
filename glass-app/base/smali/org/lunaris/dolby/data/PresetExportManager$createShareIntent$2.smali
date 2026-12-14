.class final Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetExportManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->createShareIntent-gIAlu-s(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Landroid/content/Intent;",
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
        "Landroid/content/Intent;",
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
    c = "org.lunaris.dolby.data.PresetExportManager$createShareIntent$2"
    f = "PresetExportManager.kt"
    i = {}
    l = {
        0xa8
    }
    m = "invokeSuspend"
    n = {}
    nl = {
        0xa9
    }
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field label:I

.field final synthetic this$0:Lorg/lunaris/dolby/data/PresetExportManager;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/PresetExportManager;",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p2, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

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

    new-instance p1, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;

    iget-object v0, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-direct {p1, v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Landroid/content/Intent;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    const-string v0, "Check out this custom Dolby "

    const-string v1, "Dolby Preset: "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 166
    iget v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->label:I

    const/4 v4, 0x1

    if-eqz v3, :cond_1b

    if-ne v3, v4, :cond_13

    :try_start_f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_12} :catch_15c

    goto :goto_2e

    :cond_13
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 168
    :try_start_1e
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->label:I

    invoke-virtual {p1, v3, v5}, Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToJson(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v2, :cond_2e

    return-object v2

    .line 166
    :cond_2e
    :goto_2e
    check-cast p1, Ljava/lang/String;

    .line 169
    iget-object v2, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, " "

    const-string v7, "_"

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v3

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandMode;->getValue()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "_"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "band.ldp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 170
    new-instance v3, Ljava/io/File;

    iget-object v5, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {v5}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "shared_presets"

    invoke-direct {v3, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 172
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 174
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/Closeable;
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_88} :catch_15c

    :try_start_88
    move-object v3, v2

    check-cast v3, Ljava/io/FileOutputStream;

    .line 175
    new-instance v6, Ljava/io/BufferedWriter;

    new-instance v7, Ljava/io/OutputStreamWriter;

    check-cast v3, Ljava/io/OutputStream;

    sget-object v8, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v3, v8}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Writer;

    invoke-direct {v6, v7}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    check-cast v6, Ljava/io/Closeable;
    :try_end_9d
    .catchall {:try_start_88 .. :try_end_9d} :catchall_153

    :try_start_9d
    move-object v3, v6

    check-cast v3, Ljava/io/BufferedWriter;

    .line 176
    invoke-virtual {v3, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 177
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_a5
    .catchall {:try_start_9d .. :try_end_a5} :catchall_14a

    const/4 p1, 0x0

    .line 175
    :try_start_a6
    invoke-static {v6, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 178
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_ab
    .catchall {:try_start_a6 .. :try_end_ab} :catchall_153

    .line 174
    :try_start_ab
    invoke-static {v2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 180
    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {p1}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object p1

    .line 181
    iget-object v2, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    # getter for: Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;
    invoke-static {v2}, Lorg/lunaris/dolby/data/PresetExportManager;->access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".fileprovider"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-static {p1, v2, v5}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 184
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 185
    const-string v3, "application/json"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 186
    const-string v3, "android.intent.extra.STREAM"

    check-cast p1, Landroid/os/Parcelable;

    invoke-virtual {v2, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 187
    const-string p1, "android.intent.extra.SUBJECT"

    .line 188
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v5

    invoke-virtual {v5}, Lorg/lunaris/dolby/domain/models/BandMode;->getDisplayName()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 187
    invoke-virtual {v2, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 189
    const-string p1, "android.intent.extra.TEXT"

    .line 190
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->getDisplayName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " audio preset!"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 189
    invoke-virtual {v2, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 191
    invoke-virtual {v2, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 193
    sget-object p0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const-string p0, "Share Preset"

    check-cast p0, Ljava/lang/CharSequence;

    invoke-static {v2, p0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_149
    .catch Ljava/lang/Exception; {:try_start_ab .. :try_end_149} :catch_15c

    goto :goto_16a

    :catchall_14a
    move-exception v0

    move-object p0, v0

    .line 175
    :try_start_14c
    throw p0
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14d

    :catchall_14d
    move-exception v0

    move-object p1, v0

    :try_start_14f
    invoke-static {v6, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_153
    .catchall {:try_start_14f .. :try_end_153} :catchall_153

    :catchall_153
    move-exception v0

    move-object p0, v0

    .line 174
    :try_start_155
    throw p0
    :try_end_156
    .catchall {:try_start_155 .. :try_end_156} :catchall_156

    :catchall_156
    move-exception v0

    move-object p1, v0

    :try_start_158
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_15c
    .catch Ljava/lang/Exception; {:try_start_158 .. :try_end_15c} :catch_15c

    :catch_15c
    move-exception v0

    move-object p0, v0

    .line 195
    sget-object p1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_16a
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    return-object p0
.end method
