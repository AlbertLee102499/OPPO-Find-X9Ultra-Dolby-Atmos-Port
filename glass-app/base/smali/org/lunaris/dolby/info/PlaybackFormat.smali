.class public final Lorg/lunaris/dolby/info/PlaybackFormat;
.super Ljava/lang/Object;
.source "PlaybackFormat.java"


# instance fields
.field public final decoder:Ljava/lang/String;

.field public final inferred:Z

.field public final kind:Ljava/lang/String;

.field public final source:Lorg/lunaris/dolby/info/AudioText$Source;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V
    .registers 5

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Z)V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Z)V
    .registers 5

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    .line 40
    iput-object p3, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    .line 41
    iput-boolean p4, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->inferred:Z

    return-void
.end method

.method public static asInferredIms(Lorg/lunaris/dolby/info/PlaybackFormat;)Lorg/lunaris/dolby/info/PlaybackFormat;
    .registers 5

    .line 46
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-object v1, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    const/4 v2, 0x1

    const-string v3, "AC4 IMS"

    invoke-direct {v0, v3, v1, p0, v2}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Z)V

    return-object v0
.end method

.method public static byDecoder(Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;)Lorg/lunaris/dolby/info/PlaybackFormat;
    .registers 5

    .line 54
    iget-object v0, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    if-eqz v0, :cond_1b

    .line 55
    iget-object v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v1, :cond_1b

    iget-object v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    const-string v1, "AC4"

    iget-object v2, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    const/4 v0, 0x0

    .line 56
    :cond_1b
    new-instance v1, Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, v0, v2}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Z)V

    return-object v1
.end method

.method private static carries(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    .line 84
    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "PCM"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    const-string p0, "FLAC"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_19

    :cond_17
    const/4 p0, 0x0

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x1

    return p0
.end method

.method public static compat(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_8b

    if-nez p1, :cond_7

    goto/16 :goto_8b

    .line 70
    :cond_7
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_f

    return v2

    .line 71
    :cond_f
    const-string v1, "AC3 / E-AC3"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "AC3"

    const-string v5, "E-AC3"

    if-eqz v3, :cond_2a

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    invoke-virtual {p1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    goto :goto_29

    :cond_28
    return v0

    :cond_29
    :goto_29
    return v2

    .line 72
    :cond_2a
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-virtual {p0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3d

    goto :goto_3e

    :cond_3d
    return v0

    :cond_3e
    :goto_3e
    return v2

    .line 73
    :cond_3f
    const-string v1, "AC4"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "AC4 "

    if-eqz v2, :cond_4e

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 74
    :cond_4e
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 75
    :cond_59
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "E-AC3 JOC"

    if-eqz v1, :cond_66

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 76
    :cond_66
    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_71

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 77
    :cond_71
    const-string v1, "DTS"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "DTS-HD"

    if-eqz v2, :cond_80

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 78
    :cond_80
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8b

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_8b
    :goto_8b
    return v0
.end method

.method private static concrete(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 100
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_30

    .line 101
    :cond_7
    const-string v0, "AC3 / E-AC3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_31

    .line 102
    :cond_10
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_30

    .line 103
    :cond_17
    const-string v0, "AC4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "E-AC3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31

    const-string v0, "DTS"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    goto :goto_31

    :cond_30
    :goto_30
    return-object p0

    :cond_31
    :goto_31
    return-object p1
.end method

.method private static hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;
    .registers 7

    if-eqz p0, :cond_93

    .line 114
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-nez v0, :cond_8

    goto/16 :goto_93

    :cond_8
    if-eqz p1, :cond_92

    .line 115
    iget-object v0, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-nez v0, :cond_10

    goto/16 :goto_92

    .line 116
    :cond_10
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    iget-object v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_92

    .line 117
    :cond_1c
    iget v0, p0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v0, :cond_2c

    iget v0, p1, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v0, :cond_2c

    iget v0, p0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    iget v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-eq v0, v1, :cond_2c

    goto/16 :goto_92

    .line 118
    :cond_2c
    new-instance v0, Lorg/lunaris/dolby/info/AudioText$Source;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioText$Source;-><init>()V

    .line 119
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    iget-object v2, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {v1, v2}, Lorg/lunaris/dolby/info/PlaybackFormat;->concrete(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 120
    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    if-lez v1, :cond_42

    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    goto :goto_44

    :cond_42
    iget v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    :goto_44
    iput v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    .line 121
    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v1, :cond_4d

    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    goto :goto_4f

    :cond_4d
    iget v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    :goto_4f
    iput v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    .line 122
    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    if-lez v1, :cond_58

    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    goto :goto_5a

    :cond_58
    iget v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    :goto_5a
    iput v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    .line 123
    iget-wide v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_67

    iget-wide v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    goto :goto_69

    :cond_67
    iget-wide v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    :goto_69
    iput-wide v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    .line 124
    iget-wide v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    cmp-long v1, v1, v3

    if-lez v1, :cond_74

    iget-boolean v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    goto :goto_76

    :cond_74
    iget-boolean v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    :goto_76
    iput-boolean v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    .line 125
    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    if-lez v1, :cond_7f

    iget v1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    goto :goto_81

    :cond_7f
    iget v1, p1, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    :goto_81
    iput v1, v0, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    .line 126
    iget-boolean p0, p0, Lorg/lunaris/dolby/info/AudioText$Source;->header:Z

    if-nez p0, :cond_8e

    iget-boolean p0, p1, Lorg/lunaris/dolby/info/AudioText$Source;->header:Z

    if-eqz p0, :cond_8c

    goto :goto_8e

    :cond_8c
    const/4 p0, 0x0

    goto :goto_8f

    :cond_8e
    :goto_8e
    const/4 p0, 0x1

    :goto_8f
    iput-boolean p0, v0, Lorg/lunaris/dolby/info/AudioText$Source;->header:Z

    return-object v0

    :cond_92
    :goto_92
    return-object p0

    :cond_93
    :goto_93
    return-object p1
.end method

.method static synthetic lambda$resolve$0(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 160
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static matchCandidates(Ljava/util/Map;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;",
            "Ljava/lang/String;",
            "Lorg/lunaris/dolby/info/AudioText$Source;",
            ")",
            "Lorg/lunaris/dolby/info/PlaybackFormat;"
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 206
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 207
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_12
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 208
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;->carries(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2b

    goto :goto_12

    .line 209
    :cond_2b
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez p2, :cond_35

    move-object v4, p1

    goto :goto_37

    :cond_35
    iget-object v4, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    :goto_37
    invoke-static {v3, v4}, Lorg/lunaris/dolby/info/PlaybackFormat;->refine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_12

    .line 212
    :cond_48
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result p0

    const/4 p1, 0x1

    const/4 v2, 0x0

    if-eq p0, p1, :cond_51

    return-object v2

    .line 213
    :cond_51
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    .line 214
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v3

    if-ne v3, p1, :cond_6e

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_6f

    :cond_6e
    move-object p1, v2

    :goto_6f
    if-eqz p2, :cond_7a

    .line 215
    iget-object v1, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p0, v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object p2, v2

    :goto_7b
    invoke-direct {v0, p0, p1, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object v0
.end method

.method private static refine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-nez p1, :cond_3

    goto :goto_66

    .line 90
    :cond_3
    const-string v0, "PCM"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "FLAC"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_65

    .line 91
    :cond_14
    const-string v0, "E-AC3"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    const-string v1, "E-AC3 JOC"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_65

    .line 92
    :cond_25
    const-string v1, "AC4"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    const-string v1, "AC4 A-JOC"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    const-string v1, "AC4 IMS"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    goto :goto_65

    .line 93
    :cond_3e
    const-string v1, "DTS"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const-string v1, "DTS-HD"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4f

    goto :goto_65

    .line 94
    :cond_4f
    const-string v1, "AC3 / E-AC3"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_66

    const-string v1, "AC3"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_66

    :cond_65
    :goto_65
    return-object p1

    :cond_66
    :goto_66
    return-object p0
.end method

.method public static resolve(ILjava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;
    .registers 5

    .line 220
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_a

    .line 221
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 222
    :cond_a
    invoke-static {p0, v0, p2, p3}, Lorg/lunaris/dolby/info/PlaybackFormat;->resolve(ILjava/util/List;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object p0

    return-object p0
.end method

.method public static resolve(ILjava/util/List;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lorg/lunaris/dolby/info/AudioText$Source;",
            "Lorg/lunaris/dolby/info/AudioText$Source;",
            ")",
            "Lorg/lunaris/dolby/info/PlaybackFormat;"
        }
    .end annotation

    .line 137
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioNames;->compressed(I)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_4f

    .line 140
    const-string v1, "IEC61937"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    const-string v1, "\u538b\u7f29\u683c\u5f0f"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4f

    if-eqz p3, :cond_22

    .line 141
    iget-object p1, p3, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_22

    goto :goto_23

    :cond_22
    move-object p3, v0

    :goto_23
    if-eqz p2, :cond_2e

    .line 142
    iget-object p1, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object p2, v0

    .line 143
    :goto_2f
    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p1

    if-nez p1, :cond_37

    move-object p2, v0

    goto :goto_39

    .line 144
    :cond_37
    iget-object p2, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    :goto_39
    invoke-static {p0, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->refine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 145
    new-instance p2, Lorg/lunaris/dolby/info/PlaybackFormat;

    if-eqz p1, :cond_4a

    iget-object p3, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p0, p3}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_4a

    goto :goto_4b

    :cond_4a
    move-object p1, v0

    :goto_4b
    invoke-direct {p2, p0, v0, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p2

    :cond_4f
    if-eqz p0, :cond_69

    .line 149
    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p1

    if-eqz p1, :cond_63

    .line 150
    iget-object p2, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz p2, :cond_63

    new-instance p0, Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-object p2, p1, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-direct {p0, p2, v0, p1}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p0

    .line 151
    :cond_63
    new-instance p1, Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-direct {p1, p0, v0, v0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p1

    .line 155
    :cond_69
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz p1, :cond_9c

    .line 157
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_74
    :goto_74
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 158
    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_87

    goto :goto_74

    .line 160
    :cond_87
    new-instance v3, Lorg/lunaris/dolby/info/PlaybackFormat$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lorg/lunaris/dolby/info/PlaybackFormat$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p0, v2, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 161
    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_74

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_74

    :cond_9c
    if-eqz p3, :cond_c1

    .line 166
    iget-object p1, p3, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz p1, :cond_c1

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_c1

    .line 167
    iget-object p1, p3, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v1

    invoke-static {p0, p1, v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->matchCandidates(Ljava/util/Map;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object p0

    if-eqz p0, :cond_b5

    return-object p0

    .line 170
    :cond_b5
    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p0

    .line 171
    new-instance p1, Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-object p2, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-direct {p1, p2, v0, p0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p1

    :cond_c1
    if-eqz p2, :cond_d6

    .line 175
    iget-object p1, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz p1, :cond_d6

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_d6

    .line 176
    iget-object p1, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->matchCandidates(Ljava/util/Map;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object p1

    if-eqz p1, :cond_d6

    return-object p1

    .line 181
    :cond_d6
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_127

    .line 182
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 183
    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p2

    if-eqz p2, :cond_fc

    .line 184
    iget-object p3, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p1, p3}, Lorg/lunaris/dolby/info/PlaybackFormat;->carries(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_fc

    iget-object p3, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    goto :goto_fd

    :cond_fc
    move-object p3, v0

    :goto_fd
    invoke-static {p1, p3}, Lorg/lunaris/dolby/info/PlaybackFormat;->refine(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 185
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    .line 186
    new-instance p1, Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ne v2, v1, :cond_117

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_118

    :cond_117
    move-object p0, v0

    :goto_118
    if-eqz p2, :cond_123

    .line 187
    iget-object v1, p2, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {p3, v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_123

    move-object v0, p2

    :cond_123
    invoke-direct {p1, p3, p0, v0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p1

    .line 191
    :cond_127
    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_133

    new-instance p0, Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-direct {p0, v0, v0, v0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p0

    .line 194
    :cond_133
    invoke-static {p3, p2}, Lorg/lunaris/dolby/info/PlaybackFormat;->hint(Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p0

    if-eqz p0, :cond_145

    .line 195
    iget-object p1, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz p1, :cond_145

    new-instance p1, Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-object p2, p0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-direct {p1, p2, v0, p0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p1

    .line 196
    :cond_145
    new-instance p0, Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-direct {p0, v0, v0, v0}, Lorg/lunaris/dolby/info/PlaybackFormat;-><init>(Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;)V

    return-object p0
.end method


# virtual methods
.method public label()Ljava/lang/String;
    .registers 1

    .line 60
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    if-nez p0, :cond_6

    const-string p0, "PCM"

    :cond_6
    return-object p0
.end method
