.class public final Lorg/lunaris/dolby/data/PresetExportManager;
.super Ljava/lang/Object;
.source "PresetExportManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/PresetExportManager$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0007\u0018\u0000 \'2\u00020\u0001:\u0001\'B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0086@\u00a2\u0006\u0002\u0010\nJ\u0016\u0010\u000b\u001a\u00020\t2\u0006\u0010\u000c\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\rJ&\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\u0011\u001a\u00020\u0012H\u0086@\u00a2\u0006\u0004\u0008\u0013\u0010\u0014J\u001e\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\t0\u000f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0086@\u00a2\u0006\u0004\u0008\u0016\u0010\u0017J,\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u000c\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\t0\u001a2\u0006\u0010\u0011\u001a\u00020\u0012H\u0086@\u00a2\u0006\u0004\u0008\u001b\u0010\u001cJ$\u0010\u001d\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\t0\u001a0\u000f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0086@\u00a2\u0006\u0004\u0008\u001e\u0010\u0017J\u001e\u0010\u001f\u001a\u0008\u0012\u0004\u0012\u00020 0\u000f2\u0006\u0010\u0008\u001a\u00020\tH\u0086@\u00a2\u0006\u0004\u0008!\u0010\nJ\u001e\u0010\"\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0008\u001a\u00020\tH\u0086@\u00a2\u0006\u0004\u0008#\u0010\nJ\u0016\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\t0\u000fH\u0086@\u00a2\u0006\u0004\u0008%\u0010&R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Lorg/lunaris/dolby/data/PresetExportManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "exportPresetToJson",
        "",
        "preset",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        "(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "importPresetFromJson",
        "jsonString",
        "(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "exportPresetToFile",
        "Lkotlin/Result;",
        "",
        "uri",
        "Landroid/net/Uri;",
        "exportPresetToFile-0E7RQCE",
        "(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "importPresetFromFile",
        "importPresetFromFile-gIAlu-s",
        "(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "exportMultiplePresets",
        "presets",
        "",
        "exportMultiplePresets-0E7RQCE",
        "(Ljava/util/List;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "importMultiplePresets",
        "importMultiplePresets-gIAlu-s",
        "createShareIntent",
        "Landroid/content/Intent;",
        "createShareIntent-gIAlu-s",
        "copyPresetToClipboard",
        "copyPresetToClipboard-gIAlu-s",
        "importPresetFromClipboard",
        "importPresetFromClipboard-IoAF18A",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "Companion",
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

.field public static final Companion:Lorg/lunaris/dolby/data/PresetExportManager$Companion;

.field private static final FILE_EXTENSION:Ljava/lang/String; = ".ldp"

.field private static final MIME_TYPE:Ljava/lang/String; = "application/json"

.field private static final PRESET_FILE_VERSION:I = 0x2


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/PresetExportManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/PresetExportManager;->Companion:Lorg/lunaris/dolby/data/PresetExportManager$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/data/PresetExportManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lorg/lunaris/dolby/data/PresetExportManager;)Landroid/content/Context;
    .registers 1

    .line 19
    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager;->context:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public final copyPresetToClipboard-gIAlu-s(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 199
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_36

    if-ne v2, v3, :cond_2e

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_56

    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 200
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    check-cast p2, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4}, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$copyPresetToClipboard$1;->label:I

    invoke-static {p2, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_56

    return-object v1

    :cond_56
    :goto_56
    check-cast p2, Lkotlin/Result;

    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final createShareIntent-gIAlu-s(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "+",
            "Landroid/content/Intent;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 165
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_36

    if-ne v2, v3, :cond_2e

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_56

    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 166
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    check-cast p2, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4}, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$createShareIntent$1;->label:I

    invoke-static {p2, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_56

    return-object v1

    :cond_56
    :goto_56
    check-cast p2, Lkotlin/Result;

    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final exportMultiplePresets-0E7RQCE(Ljava/util/List;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;

    if-eqz v0, :cond_14

    move-object v0, p3

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;

    invoke-direct {v0, p0, p3}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 116
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3a

    if-ne v2, v3, :cond_32

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroid/net/Uri;

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->L$0:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_60

    :cond_32
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3a
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 119
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    check-cast p3, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p2, p1, v4}, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportMultiplePresets$1;->label:I

    invoke-static {p3, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_60

    return-object v1

    :cond_60
    :goto_60
    check-cast p3, Lkotlin/Result;

    invoke-virtual {p3}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final exportPresetToFile-0E7RQCE(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Lkotlin/Unit;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;

    if-eqz v0, :cond_14

    move-object v0, p3

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;

    invoke-direct {v0, p0, p3}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 86
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3a

    if-ne v2, v3, :cond_32

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->L$1:Ljava/lang/Object;

    check-cast p0, Landroid/net/Uri;

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_60

    :cond_32
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3a
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 87
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p3

    check-cast p3, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, p2, v4}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->L$1:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    invoke-static {p3, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_60

    return-object v1

    :cond_60
    :goto_60
    check-cast p3, Lkotlin/Result;

    invoke-virtual {p3}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final exportPresetToJson(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->label:I

    sub-int/2addr p0, v2

    iput p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    .line 27
    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_36

    if-ne v1, v2, :cond_2e

    iget-object p1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {p0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_56

    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    invoke-static {p0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    check-cast p0, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;

    const/4 v3, 0x0

    invoke-direct {v1, p1, v3}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;-><init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->L$0:Ljava/lang/Object;

    iput v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$1;->label:I

    invoke-static {p0, v1, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_56

    return-object p2

    :cond_56
    :goto_56
    const-string p1, "withContext(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public final importMultiplePresets-gIAlu-s(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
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

    instance-of v0, p2, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 144
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_36

    if-ne v2, v3, :cond_2e

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroid/net/Uri;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_56

    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 145
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    check-cast p2, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4}, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$importMultiplePresets$1;->label:I

    invoke-static {p2, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_56

    return-object v1

    :cond_56
    :goto_56
    check-cast p2, Lkotlin/Result;

    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final importPresetFromClipboard-IoAF18A(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;

    if-eqz v0, :cond_14

    move-object v0, p1

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->label:I

    sub-int/2addr p1, v2

    iput p1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;

    invoke-direct {v0, p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 216
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_32

    if-ne v2, v3, :cond_2a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_4c

    :cond_2a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 217
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromClipboard$1;->label:I

    invoke-static {p1, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4c

    return-object v1

    :cond_4c
    :goto_4c
    check-cast p1, Lkotlin/Result;

    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final importPresetFromFile-gIAlu-s(Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Result<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;

    if-eqz v0, :cond_14

    move-object v0, p2

    check-cast v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;

    iget v1, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->label:I

    sub-int/2addr p2, v2

    iput p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;

    invoke-direct {v0, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 101
    iget v2, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_36

    if-ne v2, v3, :cond_2e

    iget-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroid/net/Uri;

    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_56

    :cond_2e
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    invoke-static {p2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 102
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p2

    check-cast p2, Lkotlin/coroutines/CoroutineContext;

    new-instance v2, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$2;-><init>(Lorg/lunaris/dolby/data/PresetExportManager;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v2, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->L$0:Ljava/lang/Object;

    iput v3, v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromFile$1;->label:I

    invoke-static {p2, v2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_56

    return-object v1

    :cond_56
    :goto_56
    check-cast p2, Lkotlin/Result;

    invoke-virtual {p2}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final importPresetFromJson(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 47
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    check-cast p0, Lkotlin/coroutines/CoroutineContext;

    new-instance v0, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromJson$2;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lorg/lunaris/dolby/data/PresetExportManager$importPresetFromJson$2;-><init>(Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {p0, v0, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
