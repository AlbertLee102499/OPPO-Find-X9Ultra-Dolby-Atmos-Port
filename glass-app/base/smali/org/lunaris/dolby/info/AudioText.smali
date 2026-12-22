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

.method private static db(D)Ljava/lang/String;
    .registers 5

    .line 182
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string p0, "\u9759\u97f3"

    return-object p0

    .line 183
    :cond_9
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 184
    const-string v1, ".0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_30
    const-wide/16 v1, 0x0

    cmpg-double p0, p0, v1

    if-gez p0, :cond_41

    .line 185
    const-string p0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    const-string p0, "\u2212"

    goto :goto_43

    :cond_41
    const-string p0, ""

    :goto_43
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " dB"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static depth(I)I
    .registers 1

    packed-switch p0, :pswitch_data_12

    const/4 p0, 0x0

    return p0

    :pswitch_5
    const/16 p0, 0x18

    return p0

    :pswitch_8
    const/16 p0, 0x20

    return p0

    :pswitch_b
    const/16 p0, 0x8

    return p0

    :pswitch_e
    const/16 p0, 0x10

    return p0

    nop

    :pswitch_data_12
    .packed-switch 0x1
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method private static depthNote(III)Ljava/lang/String;
    .registers 8

    .line 172
    invoke-static {p1}, Lorg/lunaris/dolby/info/AudioText;->depth(I)I

    move-result v0

    invoke-static {p2}, Lorg/lunaris/dolby/info/AudioText;->depth(I)I

    move-result p2

    .line 173
    const-string v1, ""

    if-nez v0, :cond_d

    return-object v1

    :cond_d
    if-lez p2, :cond_14

    .line 174
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_15

    :cond_14
    move v2, v0

    :goto_15
    if-lez p0, :cond_19

    move v3, p0

    goto :goto_1a

    :cond_19
    move v3, v0

    :goto_1a
    const/16 v4, 0x18

    if-ge v2, v3, :cond_35

    if-ge v2, v4, :cond_35

    sub-int/2addr v3, v2

    .line 176
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\uff08\u4e22 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4f4d\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_35
    const/4 v2, 0x5

    if-eq p1, v2, :cond_46

    if-ge v0, v4, :cond_46

    if-le p2, v0, :cond_46

    const/16 p1, 0x8

    if-lt p0, p1, :cond_43

    .line 177
    const-string p0, "\uff08\u8865\u96f6\u65e0\u635f\uff09"

    return-object p0

    :cond_43
    const-string p0, "\uff08\u8865\u96f6\uff09"

    return-object p0

    :cond_46
    return-object v1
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

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 190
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

    .line 191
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
    .registers 31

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
    if-eqz v5, :cond_1f5

    .line 88
    const-string v12, " \u2192 \u7a7a\u95f4\u97f3\u9891 \u2192 "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-lez v3, :cond_1f0

    goto :goto_1f1

    :cond_1f0
    move v3, v6

    :goto_1f1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_201

    :cond_1f5
    if-lez v3, :cond_201

    if-le v12, v3, :cond_201

    .line 89
    const-string v12, " \u2192 \u6df7\u6210 "

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 90
    :cond_201
    :goto_201
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v9, :cond_213

    .line 92
    iget-wide v12, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    invoke-static {v12, v13}, Lorg/lunaris/dolby/info/AudioNames;->kbps(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_214

    :cond_213
    const/4 v1, 0x0

    :goto_214
    if-eqz v1, :cond_228

    .line 93
    iget-boolean v3, v9, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    if-eqz v3, :cond_228

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v12, "\u7ea6 "

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 94
    :cond_228
    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    if-eqz v1, :cond_22e

    move-object v12, v1

    goto :goto_235

    :cond_22e
    if-nez v9, :cond_233

    const-string v12, "\u8bfb\u4e0d\u5230\uff08\u591a\u4e3a\u5728\u7ebf\u64ad\u653e\uff09"

    goto :goto_235

    :cond_233
    const-string v12, "\u6587\u4ef6\u91cc\u6ca1\u6709\u5199"

    :goto_235
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u7801\u7387\uff1a"

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v12, "\u4f4d\u6df1\uff1a"

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v19, :cond_263

    .line 98
    iget v12, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "bit"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_264

    :cond_263
    const/4 v12, 0x0

    .line 99
    :goto_264
    iget v13, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioNames;->bits(I)Ljava/lang/String;

    move-result-object v13

    iget v14, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    invoke-static {v14}, Lorg/lunaris/dolby/info/AudioNames;->bits(I)Ljava/lang/String;

    move-result-object v14

    if-eqz v19, :cond_275

    .line 100
    iget v11, v9, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    goto :goto_276

    :cond_275
    const/4 v11, 0x0

    :goto_276
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    move/from16 v19, v5

    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    invoke-static {v11, v6, v5}, Lorg/lunaris/dolby/info/AudioText;->depthNote(III)Ljava/lang/String;

    move-result-object v5

    .line 101
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v12, :cond_28a

    .line 102
    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 103
    :cond_28a
    const-string v11, "\u64ad\u653e "

    if-eqz v13, :cond_2b0

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_2b0

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v22

    if-nez v22, :cond_2b0

    move-object/from16 v22, v8

    if-nez v12, :cond_2ab

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2ac

    :cond_2ab
    move-object v8, v13

    :goto_2ac
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2b2

    :cond_2b0
    move-object/from16 v22, v8

    .line 104
    :goto_2b2
    const-string v8, "\u8f93\u51fa "

    if-eqz v14, :cond_2d5

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x2

    if-ne v11, v12, :cond_2c5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2c5

    move-object v11, v14

    goto :goto_2d1

    :cond_2c5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_2d1
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2ec

    :cond_2d5
    if-eqz v13, :cond_2ec

    .line 105
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2ec

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 106
    :cond_2ec
    :goto_2ec
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_2f5

    move-object/from16 v6, v22

    goto :goto_2f9

    :cond_2f5
    invoke-static {v6, v10}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_2f9
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    iget-object v5, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u91c7\u6837\u7387\uff1a"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v9, :cond_31e

    .line 111
    iget v5, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v5, :cond_31e

    iget v5, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-eq v5, v6, :cond_31e

    move/from16 v17, v18

    goto :goto_320

    :cond_31e
    const/16 v17, 0x0

    :goto_320
    if-eqz v17, :cond_32e

    .line 112
    iget v5, v9, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    :cond_32e
    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-lez v5, :cond_339

    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_33b

    :cond_339
    move-object/from16 v5, v22

    :goto_33b
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    if-lez v5, :cond_345

    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    goto :goto_347

    :cond_345
    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    .line 115
    :goto_347
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    if-eq v5, v6, :cond_35f

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v17, :cond_35a

    move-object/from16 v6, v20

    goto :goto_35c

    :cond_35a
    const-string v6, "\uff08\u91cd\u91c7\u6837\uff09"

    :goto_35c
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    :cond_35f
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->hardRate:I

    if-lez v6, :cond_377

    if-lez v5, :cond_377

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->hardRate:I

    if-eq v6, v5, :cond_377

    const-string v5, " \u2192 \u626c\u58f0\u5668\u786c\u4ef6 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->hardRate:I

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    :cond_377
    iget-object v5, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 119
    iget-boolean v3, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->volumes:Z

    if-eqz v3, :cond_3dd

    iget-object v3, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    iget-wide v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->left:D

    iget-wide v9, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->right:D

    cmpl-double v5, v5, v9

    if-nez v5, :cond_395

    iget-wide v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->left:D

    invoke-static {v5, v6}, Lorg/lunaris/dolby/info/AudioText;->db(D)Ljava/lang/String;

    move-result-object v5

    goto :goto_3b7

    :cond_395
    iget-wide v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->left:D

    invoke-static {v5, v6}, Lorg/lunaris/dolby/info/AudioText;->db(D)Ljava/lang/String;

    move-result-object v5

    iget-wide v9, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->right:D

    invoke-static {v9, v10}, Lorg/lunaris/dolby/info/AudioText;->db(D)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u5de6"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u3001\u53f3"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_3b7
    iget-boolean v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->systemMuted:Z

    if-eqz v6, :cond_3be

    const-string v6, "\u9759\u97f3"

    goto :goto_3c4

    :cond_3be
    iget-wide v9, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->system:D

    invoke-static {v9, v10}, Lorg/lunaris/dolby/info/AudioText;->db(D)Ljava/lang/String;

    move-result-object v6

    :goto_3c4
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u97f3\u91cf\uff1a\u64ad\u653e\u5668"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 \u7cfb\u7edf"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3dd
    if-eqz v19, :cond_3e2

    .line 122
    const-string v3, "\u5904\u7406\u4e2d"

    goto :goto_3f4

    .line 123
    :cond_3e2
    iget v3, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v5, 0x7

    if-eq v3, v5, :cond_3f2

    const-string v3, "1"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f0

    goto :goto_3f2

    :cond_3f0
    const/4 v3, 0x0

    goto :goto_3f4

    :cond_3f2
    :goto_3f2
    const-string v3, "\u672a\u5904\u7406"

    .line 125
    :goto_3f4
    iget v4, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/16 v5, 0x8

    if-eqz v4, :cond_414

    move/from16 v6, v18

    if-eq v4, v6, :cond_411

    const/4 v6, 0x4

    if-eq v4, v6, :cond_40e

    const/4 v6, 0x5

    if-eq v4, v6, :cond_40b

    if-eq v4, v5, :cond_408

    const/4 v11, 0x0

    goto :goto_416

    .line 130
    :cond_408
    const-string v11, "\u6bd4\u7279\u76f4\u51fa"

    goto :goto_416

    .line 129
    :cond_40b
    const-string v11, "\u4f4e\u5ef6\u8fdf"

    goto :goto_416

    :cond_40e
    move-object/from16 v11, v16

    goto :goto_416

    .line 127
    :cond_411
    const-string v11, "\u76f4\u901a"

    goto :goto_416

    .line 126
    :cond_414
    const-string v11, "\u6df7\u97f3"

    .line 133
    :goto_416
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v11, :cond_420

    .line 134
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    :cond_420
    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const-string v9, "\u7a7a\u95f4\u97f3\u9891"

    const/4 v10, 0x1

    if-eq v6, v10, :cond_42b

    iget v6, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-ne v6, v5, :cond_439

    :cond_42b
    iget-boolean v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    if-nez v5, :cond_439

    iget-boolean v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    if-nez v5, :cond_439

    const-string v0, "\u4e0d\u7ecf\u8fc7\u675c\u6bd4\u548c\u7cfb\u7edf\u97f3\u6548"

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_480

    :cond_439
    if-nez p5, :cond_43e

    .line 137
    const-string v5, "\u675c\u6bd4\u5173"

    goto :goto_45d

    :cond_43e
    iget-boolean v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    if-eqz v5, :cond_45b

    if-eqz p7, :cond_458

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u675c\u6bd4\uff08"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v6, p7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_45d

    :cond_458
    const-string v5, "\u675c\u6bd4\u5f00"

    goto :goto_45d

    :cond_45b
    const-string v5, "\u675c\u6bd4\u672a\u4f5c\u7528"

    :goto_45d
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v3, :cond_477

    if-eqz v11, :cond_468

    .line 138
    iget v5, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-nez v5, :cond_477

    :cond_468
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    :cond_477
    iget-boolean v0, v0, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    if-eqz v0, :cond_480

    const-string v0, "OPLUS \u97f3\u6548"

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    :cond_480
    :goto_480
    iget-object v0, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    move-object/from16 v3, v21

    invoke-static {v4, v3}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u5904\u7406\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz p6, :cond_4b0

    .line 142
    iget-object v0, v7, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u5e94\u7528\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v5, p6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 144
    :cond_4b0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_4bd

    .line 146
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4bd
    if-eqz v14, :cond_4c0

    move-object v13, v14

    :cond_4c0
    if-eqz v13, :cond_4d1

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4d1
    if-eqz v19, :cond_4d6

    .line 149
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    :cond_4d6
    invoke-static {v0, v3}, Lorg/lunaris/dolby/info/AudioText;->join(Ljava/util/List;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v7, Lorg/lunaris/dolby/info/AudioText;->summary:Ljava/lang/String;

    return-object v7
.end method
