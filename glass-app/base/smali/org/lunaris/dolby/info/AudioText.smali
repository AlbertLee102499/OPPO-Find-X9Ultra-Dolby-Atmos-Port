.class public final Lorg/lunaris/dolby/info/AudioText;
.super Ljava/lang/Object;
.source "AudioText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/AudioText$Source;
    }
.end annotation


# instance fields
.field public lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public summary:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 2

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    return-void
.end method

.method private static join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 145
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1e

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_9

    .line 146
    :cond_22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/lunaris/dolby/info/AudioDump$Playing;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)Lorg/lunaris/dolby/info/AudioText;
    .registers 17

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    move-object/from16 v7, p7

    .line 35
    invoke-static/range {v0 .. v8}, Lorg/lunaris/dolby/info/AudioText;->of(Lorg/lunaris/dolby/info/AudioDump$Playing;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioText;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/lunaris/dolby/info/AudioDump$Playing;Ljava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioText;
    .registers 11

    .line 40
    iget v0, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    const/4 v1, 0x0

    invoke-static {v0, p1, p2, v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->resolve(ILjava/lang/String;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object p1

    move-object p2, p3

    move-object p3, p4

    move-object p4, p5

    move p5, p6

    move-object p6, p7

    move-object p7, p8

    invoke-static/range {p0 .. p7}, Lorg/lunaris/dolby/info/AudioText;->of(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioText;

    move-result-object p0

    return-object p0
.end method

.method public static of(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioText;
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    .line 45
    new-instance v7, Lorg/lunaris/dolby/info/AudioText;

    invoke-direct {v7}, Lorg/lunaris/dolby/info/AudioText;-><init>()V

    .line 46
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    .line 47
    iget-object v9, v1, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    .line 49
    iget-object v10, v1, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    const-string v11, "\u786c\u4ef6\u89e3\u7801"

    const/4 v12, 0x4

    if-eqz v10, :cond_30

    .line 50
    iget-object v10, v1, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v14, "dolby"

    invoke-virtual {v10, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2d

    const-string v10, "\u675c\u6bd4\u89e3\u7801\u5668"

    goto :goto_47

    :cond_2d
    const-string v10, "\u7cfb\u7edf\u89e3\u7801\u5668"

    goto :goto_47

    .line 51
    :cond_30
    iget v10, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v10}, Lorg/lunaris/dolby/info/AudioNames;->compressed(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_41

    .line 52
    iget v10, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-ne v10, v12, :cond_3e

    move-object v10, v11

    goto :goto_47

    :cond_3e
    const-string v10, "\u76f4\u901a\uff0c\u4e0d\u5728\u624b\u673a\u4e0a\u89e3\u7801"

    goto :goto_47

    :cond_41
    if-eqz v8, :cond_46

    .line 54
    const-string v10, "\u89e3\u7801\u5668\u672a\u77e5"

    goto :goto_47

    :cond_46
    const/4 v10, 0x0

    .line 58
    :goto_47
    iget-wide v14, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    invoke-static {v14, v15}, Lorg/lunaris/dolby/info/AudioNames;->channels(J)Ljava/lang/String;

    move-result-object v14

    .line 59
    iget-wide v12, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    invoke-static {v12, v13}, Lorg/lunaris/dolby/info/AudioDump;->channels(J)I

    move-result v12

    .line 62
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 63
    invoke-virtual {v1}, Lorg/lunaris/dolby/info/PlaybackFormat;->label()Ljava/lang/String;

    move-result-object v15

    invoke-interface {v13, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-lez v12, :cond_78

    .line 64
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v16, v11

    const-string v11, " \u58f0\u9053"

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7a

    :cond_78
    move-object/from16 v16, v11

    :goto_7a
    if-eqz v9, :cond_83

    .line 65
    iget v11, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v11, :cond_83

    iget v11, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    goto :goto_85

    :cond_83
    iget v11, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    :goto_85
    invoke-static {v11}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v11

    const/16 v18, 0x1

    if-eqz v9, :cond_9a

    .line 66
    iget v15, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    if-lez v15, :cond_9a

    invoke-static {v8}, Lorg/lunaris/dolby/info/AudioNames;->lossless(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_9a

    move/from16 v15, v18

    goto :goto_9b

    :cond_9a
    const/4 v15, 0x0

    :goto_9b
    if-eqz v15, :cond_bb

    if-eqz v11, :cond_bb

    move/from16 v19, v15

    .line 67
    iget v15, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, "bit/"

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c2

    :cond_bb
    move/from16 v19, v15

    if-eqz v11, :cond_c2

    .line 68
    invoke-interface {v13, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 69
    :cond_c2
    :goto_c2
    const-string v5, " \u00b7 "

    invoke-static {v13, v5}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iput-object v11, v7, Lorg/lunaris/dolby/info/AudioText;->title:Ljava/lang/String;

    .line 71
    iget-object v11, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    const-string v13, "\uff08"

    const-string v15, ""

    move-object/from16 v20, v15

    const-string v15, "\uff09"

    move-object/from16 v21, v5

    if-eqz v3, :cond_e8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_ea

    :cond_e8
    move-object/from16 v3, v20

    :goto_ea
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u8bbe\u5907\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    if-eqz v8, :cond_126

    if-eqz v10, :cond_126

    iget-boolean v1, v1, Lorg/lunaris/dolby/info/PlaybackFormat;->inferred:Z

    if-eqz v1, :cond_10b

    const-string v1, "\uff0c\u63a8\u65ad"

    goto :goto_10d

    :cond_10b
    move-object/from16 v1, v20

    :goto_10d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_12b

    :cond_126
    if-eqz v10, :cond_129

    goto :goto_12b

    :cond_129
    const-string v10, "\u539f\u59cb\u7f16\u7801\u672a\u77e5"

    :goto_12b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, "\u89e3\u7801\u5668\uff1a"

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u58f0\u9053\uff1a"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v9, :cond_154

    .line 76
    iget v3, v9, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    if-lez v3, :cond_154

    const-string v3, "AC4 A-JOC"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_154

    move/from16 v3, v18

    goto :goto_155

    :cond_154
    const/4 v3, 0x0

    .line 78
    :goto_155
    const-string v5, "AC4 IMS"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_163

    if-le v12, v6, :cond_163

    move/from16 v5, v18

    goto :goto_164

    :cond_163
    const/4 v5, 0x0

    .line 79
    :goto_164
    const-string v10, " \u2192 "

    if-eqz v3, :cond_173

    iget v8, v9, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " \u5bf9\u8c61 \u2192 "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_197

    :cond_173
    if-eqz v5, :cond_17b

    .line 80
    const-string v8, "2 \u2192 "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_197

    :cond_17b
    if-eqz v9, :cond_197

    .line 81
    iget v11, v9, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    if-lez v11, :cond_197

    iget v11, v9, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    if-eq v11, v12, :cond_197

    if-eqz v8, :cond_18f

    const-string v11, "AC4"

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_197

    :cond_18f
    iget v8, v9, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    :cond_197
    :goto_197
    const-string v8, "\u672a\u77e5"

    if-nez v3, :cond_19d

    if-eqz v5, :cond_1be

    :cond_19d
    if-eqz v14, :cond_1be

    const v3, 0xff08

    invoke-virtual {v14, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_1be

    invoke-virtual {v14, v15}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1be

    invoke-virtual {v14, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-virtual {v1, v14, v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_1c5

    :cond_1be
    if-eqz v14, :cond_1c1

    goto :goto_1c2

    :cond_1c1
    move-object v14, v8

    .line 84
    :goto_1c2
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    :goto_1c5
    iget-wide v13, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    invoke-static {v13, v14}, Lorg/lunaris/dolby/info/AudioDump;->channels(J)I

    move-result v3

    .line 87
    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v11, 0x7

    if-ne v5, v11, :cond_1e5

    if-gt v12, v6, :cond_1e2

    const-string v5, "2"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1e2

    const-string v5, "3"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1e5

    :cond_1e2
    move/from16 v5, v18

    goto :goto_1e6

    :cond_1e5
    const/4 v5, 0x0

    :goto_1e6
    if-eqz v5, :cond_1f4

    .line 88
    const-string v12, " \u2192 \u7a7a\u95f4\u97f3\u9891 \u2192 "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v3, :cond_1f0

    move v6, v3

    :cond_1f0
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_200

    :cond_1f4
    if-lez v3, :cond_200

    if-le v12, v3, :cond_200

    .line 89
    const-string v6, " \u2192 \u6df7\u6210 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    :cond_200
    :goto_200
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v9, :cond_212

    .line 92
    iget-wide v12, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    invoke-static {v12, v13}, Lorg/lunaris/dolby/info/AudioNames;->kbps(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_213

    :cond_212
    const/4 v1, 0x0

    :goto_213
    if-eqz v1, :cond_227

    .line 93
    iget-boolean v3, v9, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    if-eqz v3, :cond_227

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u7ea6 "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 94
    :cond_227
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    if-eqz v1, :cond_22d

    move-object v6, v1

    goto :goto_234

    :cond_22d
    if-nez v9, :cond_232

    const-string v6, "\u8bfb\u4e0d\u5230\uff08\u591a\u4e3a\u5728\u7ebf\u64ad\u653e\uff09"

    goto :goto_234

    :cond_232
    const-string v6, "\u6587\u4ef6\u91cc\u6ca1\u6709\u5199"

    :goto_234
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u7801\u7387\uff1a"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u4f4d\u6df1\uff1a"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v19, :cond_262

    .line 98
    iget v6, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "bit"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_263

    :cond_262
    const/4 v6, 0x0

    .line 99
    :goto_263
    iget v12, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v12}, Lorg/lunaris/dolby/info/AudioNames;->bits(I)Ljava/lang/String;

    move-result-object v12

    iget v13, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioNames;->bits(I)Ljava/lang/String;

    move-result-object v13

    .line 100
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_279

    .line 101
    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 102
    :cond_279
    const-string v11, "\u64ad\u653e "

    if-eqz v12, :cond_29f

    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_29f

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_29f

    move/from16 p3, v5

    if-nez v6, :cond_29a

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_29b

    :cond_29a
    move-object v5, v12

    :goto_29b
    invoke-interface {v14, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2a1

    :cond_29f
    move/from16 p3, v5

    .line 103
    :goto_2a1
    const-string v5, "\u8f93\u51fa "

    if-eqz v13, :cond_2b5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2cc

    :cond_2b5
    if-eqz v12, :cond_2cc

    .line 104
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2cc

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v14, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    :cond_2cc
    :goto_2cc
    invoke-interface {v14}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2d4

    move-object v6, v8

    goto :goto_2d8

    :cond_2d4
    invoke-static {v14, v10}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_2d8
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 106
    iget-object v6, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 108
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u91c7\u6837\u7387\uff1a"

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v9, :cond_2fa

    .line 109
    iget v6, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v6, :cond_2fa

    iget v6, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    iget v11, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-eq v6, v11, :cond_2fa

    move/from16 v17, v18

    goto :goto_2fc

    :cond_2fa
    const/16 v17, 0x0

    :goto_2fc
    if-eqz v17, :cond_30a

    .line 110
    iget v6, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    invoke-static {v6}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 111
    :cond_30a
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-lez v6, :cond_314

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    invoke-static {v6}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v8

    :cond_314
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    if-lez v6, :cond_33c

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    iget v8, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-eq v6, v8, :cond_33c

    if-eqz v17, :cond_324

    goto :goto_326

    :cond_324
    const-string v10, " \u2192 \u8f93\u51fa "

    :goto_326
    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    invoke-static {v6}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v17, :cond_337

    move-object/from16 v6, v20

    goto :goto_339

    :cond_337
    const-string v6, "\uff08\u88ab\u8f6c\u6362\uff09"

    :goto_339
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    :cond_33c
    iget-object v6, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p3, :cond_34a

    .line 116
    const-string v3, "\u5904\u7406\u4e2d"

    goto :goto_35c

    .line 117
    :cond_34a
    iget v3, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v6, 0x7

    if-eq v3, v6, :cond_35a

    const-string v3, "1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_358

    goto :goto_35a

    :cond_358
    const/4 v3, 0x0

    goto :goto_35c

    :cond_35a
    :goto_35a
    const-string v3, "\u672a\u5904\u7406"

    .line 119
    :goto_35c
    iget v4, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    move/from16 v6, v18

    if-eq v4, v6, :cond_377

    const/16 v6, 0x8

    if-eq v4, v6, :cond_374

    const/4 v6, 0x4

    if-eq v4, v6, :cond_371

    const/4 v6, 0x5

    if-eq v4, v6, :cond_36e

    const/4 v11, 0x0

    goto :goto_379

    .line 122
    :cond_36e
    const-string v11, "\u4f4e\u5ef6\u8fdf"

    goto :goto_379

    :cond_371
    move-object/from16 v11, v16

    goto :goto_379

    .line 123
    :cond_374
    const-string v11, "\u6bd4\u7279\u76f4\u51fa"

    goto :goto_379

    .line 120
    :cond_377
    const-string v11, "\u76f4\u901a"

    .line 126
    :goto_379
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-nez p5, :cond_383

    .line 127
    const-string v0, "\u675c\u6bd4\u5173"

    goto :goto_3a2

    :cond_383
    iget-boolean v0, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    if-eqz v0, :cond_3a0

    if-eqz p7, :cond_39d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "\u675c\u6bd4\u5f00\uff08"

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v6, p7

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a2

    :cond_39d
    const-string v0, "\u675c\u6bd4\u5f00"

    goto :goto_3a2

    :cond_3a0
    const-string v0, "\u675c\u6bd4\u672a\u4f5c\u7528"

    :goto_3a2
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    const-string v0, "\u7a7a\u95f4\u97f3\u9891"

    if-eqz v3, :cond_3ba

    if-nez v11, :cond_3ba

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3ba
    if-eqz v11, :cond_3bf

    .line 129
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    :cond_3bf
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    move-object/from16 v6, v21

    invoke-static {v4, v6}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u5904\u7406\uff1a"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p6, :cond_3ef

    .line 131
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "\u5e94\u7528\uff1a"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v8, p6

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_3ef
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 134
    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_3fc

    .line 135
    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3fc
    if-eqz v13, :cond_3ff

    move-object v12, v13

    :cond_3ff
    if-eqz v12, :cond_410

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_410
    if-eqz p3, :cond_415

    .line 138
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    :cond_415
    invoke-static {v3, v6}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lorg/lunaris/dolby/info/AudioText;->summary:Ljava/lang/String;

    return-object v7
.end method
