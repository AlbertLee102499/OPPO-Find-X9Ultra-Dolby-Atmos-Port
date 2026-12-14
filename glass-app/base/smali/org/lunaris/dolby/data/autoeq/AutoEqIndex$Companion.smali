.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;
.super Ljava/lang/Object;
.source "AutoEqModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAutoEqModels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AutoEqModels.kt\norg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,122:1\n1915#2,2:123\n*S KotlinDebug\n*F\n+ 1 AutoEqModels.kt\norg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion\n*L\n116#1:123,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u000e\u0010\u0008\u001a\u00020\u00072\u0006\u0010\t\u001a\u00020\u0005\u00a8\u0006\n"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;",
        "",
        "<init>",
        "()V",
        "fromJson",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;",
        "json",
        "",
        "toJson",
        "data",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final fromJson(Ljava/lang/String;)Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;
    .registers 8

    const-string p0, "json"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 102
    const-string p1, "profiles"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    .line 104
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_1c
    if-ge v2, v1, :cond_33

    .line 105
    sget-object v3, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->Companion:Lorg/lunaris/dolby/data/autoeq/IndexEntry$Companion;

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "getJSONObject(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/data/autoeq/IndexEntry$Companion;->fromJson(Lorg/json/JSONObject;)Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1c

    .line 107
    :cond_33
    new-instance p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    .line 108
    const-string v1, "version"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p0

    .line 107
    invoke-direct {p1, p0, v0}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;-><init>(ILjava/util/List;)V

    return-object p1
.end method

.method public final toJson(Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;)Ljava/lang/String;
    .registers 5

    const-string p0, "data"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 114
    const-string v0, "version"

    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->getVersion()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 115
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 116
    invoke-virtual {p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->getProfiles()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 123
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_22
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    .line 116
    sget-object v2, Lorg/lunaris/dolby/data/autoeq/IndexEntry;->Companion:Lorg/lunaris/dolby/data/autoeq/IndexEntry$Companion;

    invoke-virtual {v2, v1}, Lorg/lunaris/dolby/data/autoeq/IndexEntry$Companion;->toJson(Lorg/lunaris/dolby/data/autoeq/IndexEntry;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_22

    .line 117
    :cond_38
    const-string p1, "profiles"

    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 118
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "toString(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
