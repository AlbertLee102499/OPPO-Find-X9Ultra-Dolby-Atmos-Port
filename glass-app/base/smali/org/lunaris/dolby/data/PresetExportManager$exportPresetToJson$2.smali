.class final Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PresetExportManager.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToJson(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    value = "SMAP\nPresetExportManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PresetExportManager.kt\norg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,235:1\n1915#2,2:236\n*S KotlinDebug\n*F\n+ 1 PresetExportManager.kt\norg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2\n*L\n36#1:236,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\n \u0002*\u0004\u0018\u00010\u00010\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "kotlin.jvm.PlatformType",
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
    c = "org.lunaris.dolby.data.PresetExportManager$exportPresetToJson$2"
    f = "PresetExportManager.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    nl = {}
    s = {}
    v = 0x2
.end annotation


# instance fields
.field final synthetic $preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field label:I


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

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

    new-instance p1, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-direct {p1, p0, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;-><init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 27
    iget v0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->label:I

    if-nez v0, :cond_8a

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 28
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iget-object p0, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToJson$2;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 29
    const-string v0, "version"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 30
    const-string v0, "name"

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 31
    const-string v0, "timestamp"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1, v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 32
    const-string v0, "createdBy"

    const-string v2, "Lunaris Dolby Manager"

    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 33
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/BandMode;->getValue()Ljava/lang/String;

    move-result-object v0

    const-string v2, "bandMode"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 34
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/BandMode;->getBandCount()I

    move-result v0

    const-string v2, "bandCount"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 35
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 36
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 236
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_59
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_80

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/domain/models/BandGain;

    .line 37
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 38
    const-string v4, "frequency"

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandGain;->getFrequency()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 39
    const-string v4, "gain"

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 37
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_59

    .line 42
    :cond_80
    const-string p0, "bandGains"

    invoke-virtual {p1, p0, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 44
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 27
    :cond_8a
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
