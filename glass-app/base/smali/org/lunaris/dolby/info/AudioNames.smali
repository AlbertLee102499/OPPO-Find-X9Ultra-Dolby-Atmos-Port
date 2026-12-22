.class public final Lorg/lunaris/dolby/info/AudioNames;
.super Ljava/lang/Object;
.source "AudioNames.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bits(I)Ljava/lang/String;
    .registers 2

    .line 138
    const-string v0, "24bit"

    packed-switch p0, :pswitch_data_16

    const/4 p0, 0x0

    return-object p0

    :pswitch_7
    return-object v0

    .line 143
    :pswitch_8
    const-string p0, "32\u4f4d\u6d6e\u70b9"

    return-object p0

    :pswitch_b
    return-object v0

    .line 141
    :pswitch_c
    const-string p0, "32bit"

    return-object p0

    .line 140
    :pswitch_f
    const-string p0, "8bit"

    return-object p0

    .line 139
    :pswitch_12
    const-string p0, "16bit"

    return-object p0

    nop

    :pswitch_data_16
    .packed-switch 0x1
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_b
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method public static bluetooth(J)Z
    .registers 4

    const-wide/16 v0, 0x80

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1f

    const-wide/16 v0, 0x100

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1f

    const-wide/16 v0, 0x200

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1f

    const-wide/32 v0, 0x20000000

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-eqz p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method public static channels(J)Ljava/lang/String;
    .registers 8

    .line 165
    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/AudioDump;->channels(J)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    const/16 v2, 0x1e

    ushr-long v2, p0, v2

    const-wide/16 v4, 0x3

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    if-nez v2, :cond_53

    const-wide/32 v4, 0x800008

    and-long/2addr v4, p0

    .line 171
    invoke-static {v4, v5}, Ljava/lang/Long;->bitCount(J)I

    move-result v2

    const-wide/32 v4, 0xff800

    and-long/2addr p0, v4

    .line 172
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    sub-int p1, v0, v2

    sub-int/2addr p1, p0

    if-le v0, v3, :cond_53

    .line 174
    const-string v1, "."

    if-lez p0, :cond_3c

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_3e

    :cond_3c
    const-string p0, ""

    :goto_3e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_53
    if-ne v0, v3, :cond_58

    .line 176
    const-string p0, "1\uff08\u5355\u58f0\u9053\uff09"

    return-object p0

    :cond_58
    const/4 p0, 0x2

    if-ne v0, p0, :cond_66

    .line 177
    const-string p0, "2.0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_66

    const-string p0, "2\uff08\u7acb\u4f53\u58f0\uff09"

    return-object p0

    :cond_66
    if-nez v1, :cond_6d

    .line 178
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6d
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\uff08"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\uff09"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static codecKind(Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 10
    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 11
    const-string v1, "encoder"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    .line 14
    :cond_13
    const-string v1, "c2.dolby.eac3.decoder"

    .line 15
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_53

    const/16 v1, 0x15

    .line 16
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 17
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v2, "AC3 / E-AC3"

    if-nez v1, :cond_52

    const-string v1, ".secure"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    goto :goto_52

    .line 18
    :cond_32
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v1, "_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4b

    return-object v0

    .line 19
    :cond_4b
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioNames;->suffixKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_52

    return-object p0

    :cond_52
    :goto_52
    return-object v2

    .line 23
    :cond_53
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 24
    const-string v2, "[._-]"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    :goto_61
    if-ge v4, v2, :cond_71

    aget-object v5, p0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6e

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6e
    add-int/lit8 v4, v4, 0x1

    goto :goto_61

    .line 25
    :cond_71
    const-string p0, "joc"

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    move v4, v3

    .line 26
    :goto_78
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1fd

    .line 27
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 28
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, 0x1

    const/4 v8, -0x1

    sparse-switch v6, :sswitch_data_1fe

    goto/16 :goto_19f

    :sswitch_92
    const-string v6, "mpegh"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_9c

    goto/16 :goto_19f

    :cond_9c
    const/16 v8, 0x14

    goto/16 :goto_19f

    :sswitch_a0
    const-string v6, "amrwb"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_aa

    goto/16 :goto_19f

    :cond_aa
    const/16 v8, 0x13

    goto/16 :goto_19f

    :sswitch_ae
    const-string v6, "amrnb"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b8

    goto/16 :goto_19f

    :cond_b8
    const/16 v8, 0x12

    goto/16 :goto_19f

    :sswitch_bc
    const-string v6, "xaac"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c6

    goto/16 :goto_19f

    :cond_c6
    const/16 v8, 0x11

    goto/16 :goto_19f

    :sswitch_ca
    const-string v6, "opus"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d4

    goto/16 :goto_19f

    :cond_d4
    const/16 v8, 0x10

    goto/16 :goto_19f

    :sswitch_d8
    const-string v6, "iamf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e2

    goto/16 :goto_19f

    :cond_e2
    const/16 v8, 0xf

    goto/16 :goto_19f

    :sswitch_e6
    const-string v6, "flac"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f0

    goto/16 :goto_19f

    :cond_f0
    const/16 v8, 0xe

    goto/16 :goto_19f

    :sswitch_f4
    const-string v6, "eac3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_fe

    goto/16 :goto_19f

    :cond_fe
    const/16 v8, 0xd

    goto/16 :goto_19f

    :sswitch_102
    const-string v6, "alac"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10c

    goto/16 :goto_19f

    :cond_10c
    const/16 v8, 0xc

    goto/16 :goto_19f

    :sswitch_110
    const-string v6, "wma"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11a

    goto/16 :goto_19f

    :cond_11a
    const/16 v8, 0xb

    goto/16 :goto_19f

    :sswitch_11e
    const-string v6, "raw"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_128

    goto/16 :goto_19f

    :cond_128
    const/16 v8, 0xa

    goto/16 :goto_19f

    :sswitch_12c
    const-string v6, "mp3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_136

    goto/16 :goto_19f

    :cond_136
    const/16 v8, 0x9

    goto/16 :goto_19f

    :sswitch_13a
    const-string v6, "ec3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_144

    goto/16 :goto_19f

    :cond_144
    const/16 v8, 0x8

    goto/16 :goto_19f

    :sswitch_148
    const-string v6, "dts"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_151

    goto :goto_19f

    :cond_151
    const/4 v8, 0x7

    goto :goto_19f

    :sswitch_153
    const-string v6, "dsd"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15c

    goto :goto_19f

    :cond_15c
    const/4 v8, 0x6

    goto :goto_19f

    :sswitch_15e
    const-string v6, "ape"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_167

    goto :goto_19f

    :cond_167
    const/4 v8, 0x5

    goto :goto_19f

    :sswitch_169
    const-string v6, "amr"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_172

    goto :goto_19f

    :cond_172
    const/4 v8, 0x4

    goto :goto_19f

    :sswitch_174
    const-string v6, "ac4"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17d

    goto :goto_19f

    :cond_17d
    const/4 v8, 0x3

    goto :goto_19f

    :sswitch_17f
    const-string v6, "ac3"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_188

    goto :goto_19f

    :cond_188
    const/4 v8, 0x2

    goto :goto_19f

    :sswitch_18a
    const-string v6, "aac"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_193

    goto :goto_19f

    :cond_193
    move v8, v7

    goto :goto_19f

    :sswitch_195
    const-string v6, "vorbis"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19e

    goto :goto_19f

    :cond_19e
    move v8, v3

    :goto_19f
    packed-switch v8, :pswitch_data_254

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_78

    .line 40
    :pswitch_1a6
    const-string p0, "MPEG-H"

    return-object p0

    .line 36
    :pswitch_1a9
    const-string p0, "Opus"

    return-object p0

    .line 44
    :pswitch_1ac
    const-string p0, "IAMF"

    return-object p0

    .line 32
    :pswitch_1af
    const-string p0, "FLAC"

    return-object p0

    .line 33
    :pswitch_1b2
    const-string p0, "ALAC"

    return-object p0

    .line 42
    :pswitch_1b5
    const-string p0, "WMA"

    return-object p0

    .line 45
    :pswitch_1b8
    const-string p0, "PCM"

    return-object p0

    .line 35
    :pswitch_1bb
    const-string p0, "MP3"

    return-object p0

    :pswitch_1be
    if-nez v2, :cond_1d7

    add-int/2addr v4, v7

    .line 29
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_1d4

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d4

    goto :goto_1d7

    :cond_1d4
    const-string p0, "E-AC3"

    return-object p0

    :cond_1d7
    :goto_1d7
    const-string p0, "E-AC3 JOC"

    return-object p0

    .line 43
    :pswitch_1da
    const-string p0, "hd"

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e5

    const-string p0, "DTS-HD"

    return-object p0

    :cond_1e5
    const-string p0, "DTS"

    return-object p0

    .line 39
    :pswitch_1e8
    const-string p0, "DSD"

    return-object p0

    .line 38
    :pswitch_1eb
    const-string p0, "APE"

    return-object p0

    .line 41
    :pswitch_1ee
    const-string p0, "AMR"

    return-object p0

    .line 30
    :pswitch_1f1
    const-string p0, "AC4"

    return-object p0

    .line 31
    :pswitch_1f4
    const-string p0, "AC3"

    return-object p0

    .line 34
    :pswitch_1f7
    const-string p0, "AAC"

    return-object p0

    .line 37
    :pswitch_1fa
    const-string p0, "Vorbis"

    return-object p0

    :cond_1fd
    return-object v0

    :sswitch_data_1fe
    .sparse-switch
        -0x3052a66d -> :sswitch_195
        0x17843 -> :sswitch_18a
        0x17851 -> :sswitch_17f
        0x17852 -> :sswitch_174
        0x179c6 -> :sswitch_169
        0x17a16 -> :sswitch_15e
        0x185b5 -> :sswitch_153
        0x185e3 -> :sswitch_148
        0x18755 -> :sswitch_13a
        0x1a6f0 -> :sswitch_12c
        0x1b828 -> :sswitch_11e
        0x1cc4b -> :sswitch_110
        0x2db98d -> :sswitch_102
        0x2f61cc -> :sswitch_f4
        0x2fff68 -> :sswitch_e6
        0x3134b1 -> :sswitch_d8
        0x34283f -> :sswitch_ca
        0x3804cb -> :sswitch_bc
        0x58a2dfa -> :sswitch_ae
        0x58a2f11 -> :sswitch_a0
        0x6347383 -> :sswitch_92
    .end sparse-switch

    :pswitch_data_254
    .packed-switch 0x0
        :pswitch_1fa
        :pswitch_1f7
        :pswitch_1f4
        :pswitch_1f1
        :pswitch_1ee
        :pswitch_1eb
        :pswitch_1e8
        :pswitch_1da
        :pswitch_1be
        :pswitch_1bb
        :pswitch_1b8
        :pswitch_1b5
        :pswitch_1b2
        :pswitch_1be
        :pswitch_1af
        :pswitch_1ac
        :pswitch_1a9
        :pswitch_1f7
        :pswitch_1ee
        :pswitch_1ee
        :pswitch_1a6
    .end packed-switch
.end method

.method public static compressed(I)Ljava/lang/String;
    .registers 2

    const v0, 0xa000001

    if-ne p0, v0, :cond_8

    .line 108
    const-string p0, "E-AC3 JOC"

    return-object p0

    :cond_8
    ushr-int/lit8 p0, p0, 0x18

    const/16 v0, 0x22

    if-eq p0, v0, :cond_64

    const/16 v0, 0x2c

    if-eq p0, v0, :cond_61

    const/16 v0, 0x24

    if-eq p0, v0, :cond_5e

    const/16 v0, 0x25

    if-eq p0, v0, :cond_5b

    packed-switch p0, :pswitch_data_68

    packed-switch p0, :pswitch_data_8a

    packed-switch p0, :pswitch_data_98

    .line 132
    const-string p0, "\u538b\u7f29\u683c\u5f0f"

    return-object p0

    .line 129
    :pswitch_26
    const-string p0, "APE"

    return-object p0

    .line 128
    :pswitch_29
    const-string p0, "ALAC"

    return-object p0

    .line 127
    :pswitch_2c
    const-string p0, "FLAC"

    return-object p0

    .line 126
    :pswitch_2f
    const-string p0, "DSD"

    return-object p0

    .line 125
    :pswitch_32
    const-string p0, "MP2"

    return-object p0

    .line 124
    :pswitch_35
    const-string p0, "WMA Pro"

    return-object p0

    .line 123
    :pswitch_38
    const-string p0, "WMA"

    return-object p0

    .line 121
    :pswitch_3b
    const-string p0, "TrueHD"

    return-object p0

    .line 120
    :pswitch_3e
    const-string p0, "IEC61937"

    return-object p0

    .line 119
    :pswitch_41
    const-string p0, "DTS-HD"

    return-object p0

    .line 118
    :pswitch_44
    const-string p0, "DTS"

    return-object p0

    .line 117
    :pswitch_47
    const-string p0, "E-AC3"

    return-object p0

    .line 116
    :pswitch_4a
    const-string p0, "AC3"

    return-object p0

    .line 115
    :pswitch_4d
    const-string p0, "Opus"

    return-object p0

    .line 114
    :pswitch_50
    const-string p0, "Vorbis"

    return-object p0

    .line 112
    :pswitch_53
    const-string p0, "AMR"

    return-object p0

    .line 111
    :pswitch_56
    const-string p0, "MP3"

    return-object p0

    :pswitch_59
    const/4 p0, 0x0

    return-object p0

    .line 113
    :cond_5b
    :pswitch_5b
    const-string p0, "AAC"

    return-object p0

    .line 122
    :cond_5e
    const-string p0, "MAT"

    return-object p0

    .line 131
    :cond_61
    const-string p0, "MPEG-H"

    return-object p0

    .line 130
    :cond_64
    const-string p0, "AC4"

    return-object p0

    nop

    :pswitch_data_68
    .packed-switch 0x0
        :pswitch_59
        :pswitch_56
        :pswitch_53
        :pswitch_53
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
        :pswitch_50
        :pswitch_4d
        :pswitch_4a
        :pswitch_47
        :pswitch_44
        :pswitch_41
        :pswitch_3e
        :pswitch_3b
    .end packed-switch

    :pswitch_data_8a
    .packed-switch 0x14
        :pswitch_5b
        :pswitch_38
        :pswitch_35
        :pswitch_53
        :pswitch_32
    .end packed-switch

    :pswitch_data_98
    .packed-switch 0x1a
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_5b
    .end packed-switch
.end method

.method public static device(J)[Ljava/lang/Object;
    .registers 6

    const-wide/16 v0, 0x1

    cmp-long v0, p0, v0

    if-nez v0, :cond_12

    const/4 p0, 0x1

    .line 183
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u542c\u7b52"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_12
    const-wide/16 v0, 0x2

    cmp-long v0, p0, v0

    if-nez v0, :cond_24

    const/4 p0, 0x2

    .line 184
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u624b\u673a\u626c\u58f0\u5668"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_24
    const-wide/16 v0, 0x4

    cmp-long v0, p0, v0

    .line 185
    const-string v1, "\u6709\u7ebf\u8033\u673a"

    if-nez v0, :cond_36

    const/4 p0, 0x3

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_36
    const-wide/16 v2, 0x8

    cmp-long v0, p0, v2

    if-nez v0, :cond_46

    const/4 p0, 0x4

    .line 186
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_46
    const-wide/16 v0, 0x10

    cmp-long v0, p0, v0

    if-eqz v0, :cond_125

    const-wide/16 v0, 0x20

    cmp-long v0, p0, v0

    if-eqz v0, :cond_125

    const-wide/16 v0, 0x40

    cmp-long v0, p0, v0

    if-nez v0, :cond_5a

    goto/16 :goto_125

    :cond_5a
    const-wide/16 v0, 0x80

    cmp-long v0, p0, v0

    const/16 v1, 0x8

    if-eqz v0, :cond_11a

    const-wide/16 v2, 0x100

    cmp-long v0, p0, v2

    if-nez v0, :cond_6a

    goto/16 :goto_11a

    :cond_6a
    const-wide/16 v2, 0x200

    cmp-long v0, p0, v2

    if-nez v0, :cond_7b

    .line 189
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u97f3\u7bb1"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_7b
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-nez v0, :cond_8e

    const/16 p0, 0x9

    .line 190
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "HDMI"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_8e
    const-wide/16 v0, 0x2000

    cmp-long v0, p0, v0

    if-nez v0, :cond_a1

    const/16 p0, 0xc

    .line 191
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "USB \u914d\u4ef6"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_a1
    const-wide/16 v0, 0x4000

    cmp-long v0, p0, v0

    if-nez v0, :cond_b4

    const/16 p0, 0xb

    .line 192
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "USB \u8bbe\u5907"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_b4
    const-wide/32 v0, 0x4000000

    cmp-long v0, p0, v0

    if-nez v0, :cond_c8

    const/16 p0, 0x16

    .line 193
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "USB \u8033\u673a"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_c8
    const-wide/32 v0, 0x20000000

    cmp-long v0, p0, v0

    if-nez v0, :cond_dc

    const/16 p0, 0x1a

    .line 194
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u8033\u673a\uff08LE\uff09"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_dc
    const-wide/32 v0, 0x20000001

    cmp-long v0, p0, v0

    if-nez v0, :cond_f0

    const/16 p0, 0x1b

    .line 195
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u97f3\u7bb1\uff08LE\uff09"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_f0
    const-wide/32 v0, 0x20000002

    cmp-long v0, p0, v0

    if-nez v0, :cond_104

    const/16 p0, 0x1e

    .line 196
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u5e7f\u64ad"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_104
    const-wide/32 v0, 0x8000000

    cmp-long p0, p0, v0

    if-nez p0, :cond_118

    const/16 p0, 0x17

    .line 197
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u52a9\u542c\u5668"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_118
    const/4 p0, 0x0

    return-object p0

    .line 188
    :cond_11a
    :goto_11a
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u8033\u673a"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_125
    :goto_125
    const/4 p0, 0x7

    .line 187
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "\u84dd\u7259\u901a\u8bdd"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static hardwareRate(Ljava/lang/String;J)I
    .registers 5

    const-wide/16 v0, 0x2

    cmp-long p1, p1, v0

    if-nez p1, :cond_12

    .line 206
    const-string p1, "PJZ110"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    const p0, 0xbb80

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static kbps(J)Ljava/lang/String;
    .registers 4

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-wide/16 v0, 0x1f4

    add-long/2addr p0, v0

    const-wide/16 v0, 0x3e8

    .line 160
    div-long/2addr p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " kbps"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static lossless(Ljava/lang/String;)Z
    .registers 2

    .line 103
    const-string v0, "FLAC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "ALAC"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "PCM"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "APE"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "DSD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    const-string v0, "TrueHD"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x0

    return p0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

.method public static mimeKind(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 70
    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x3b

    .line 71
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_1f

    .line 72
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 73
    :cond_1f
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v3, 0x6

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_21e

    :goto_2b
    move v2, v4

    goto/16 :goto_1c5

    :sswitch_2e
    const-string v1, "audio/true-hd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37

    goto :goto_2b

    :cond_37
    const/16 v2, 0x1e

    goto/16 :goto_1c5

    :sswitch_3b
    const-string v1, "audio/vnd.dts.hd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_44

    goto :goto_2b

    :cond_44
    const/16 v2, 0x1d

    goto/16 :goto_1c5

    :sswitch_48
    const-string v1, "audio/opus"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_51

    goto :goto_2b

    :cond_51
    const/16 v2, 0x1c

    goto/16 :goto_1c5

    :sswitch_55
    const-string v1, "audio/mpeg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    goto :goto_2b

    :cond_5e
    const/16 v2, 0x1b

    goto/16 :goto_1c5

    :sswitch_62
    const-string v1, "audio/flac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    goto :goto_2b

    :cond_6b
    const/16 v2, 0x1a

    goto/16 :goto_1c5

    :sswitch_6f
    const-string v1, "audio/eac3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_78

    goto :goto_2b

    :cond_78
    const/16 v2, 0x19

    goto/16 :goto_1c5

    :sswitch_7c
    const-string v1, "audio/alac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_85

    goto :goto_2b

    :cond_85
    const/16 v2, 0x18

    goto/16 :goto_1c5

    :sswitch_89
    const-string v1, "audio/ac-4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_92

    goto :goto_2b

    :cond_92
    const/16 v2, 0x17

    goto/16 :goto_1c5

    :sswitch_96
    const-string v1, "audio/ac-3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9f

    goto :goto_2b

    :cond_9f
    const/16 v2, 0x16

    goto/16 :goto_1c5

    :sswitch_a3
    const-string v1, "audio/3gpp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_ad

    goto/16 :goto_2b

    :cond_ad
    const/16 v2, 0x15

    goto/16 :goto_1c5

    :sswitch_b1
    const-string v1, "audio/vnd.wave"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_bb

    goto/16 :goto_2b

    :cond_bb
    const/16 v2, 0x14

    goto/16 :goto_1c5

    :sswitch_bf
    const-string v1, "audio/wav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c9

    goto/16 :goto_2b

    :cond_c9
    const/16 v2, 0x13

    goto/16 :goto_1c5

    :sswitch_cd
    const-string v1, "audio/raw"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d7

    goto/16 :goto_2b

    :cond_d7
    const/16 v2, 0x12

    goto/16 :goto_1c5

    :sswitch_db
    const-string v1, "audio/mp4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e5

    goto/16 :goto_2b

    :cond_e5
    const/16 v2, 0x11

    goto/16 :goto_1c5

    :sswitch_e9
    const-string v1, "audio/mlp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f3

    goto/16 :goto_2b

    :cond_f3
    const/16 v2, 0x10

    goto/16 :goto_1c5

    :sswitch_f7
    const-string v1, "audio/ape"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_101

    goto/16 :goto_2b

    :cond_101
    const/16 v2, 0xf

    goto/16 :goto_1c5

    :sswitch_105
    const-string v1, "audio/ac4"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_10f

    goto/16 :goto_2b

    :cond_10f
    const/16 v2, 0xe

    goto/16 :goto_1c5

    :sswitch_113
    const-string v1, "audio/ac3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11d

    goto/16 :goto_2b

    :cond_11d
    const/16 v2, 0xd

    goto/16 :goto_1c5

    :sswitch_121
    const-string v1, "audio/aac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12b

    goto/16 :goto_2b

    :cond_12b
    const/16 v2, 0xc

    goto/16 :goto_1c5

    :sswitch_12f
    const-string v1, "audio/mp4a-latm"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_139

    goto/16 :goto_2b

    :cond_139
    const/16 v2, 0xb

    goto/16 :goto_1c5

    :sswitch_13d
    const-string v1, "audio/x-wav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_147

    goto/16 :goto_2b

    :cond_147
    const/16 v2, 0xa

    goto/16 :goto_1c5

    :sswitch_14b
    const-string v1, "audio/x-ape"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_155

    goto/16 :goto_2b

    :cond_155
    const/16 v2, 0x9

    goto/16 :goto_1c5

    :sswitch_159
    const-string v1, "audio/e-ac-3-joc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_163

    goto/16 :goto_2b

    :cond_163
    const/16 v2, 0x8

    goto/16 :goto_1c5

    :sswitch_167
    const-string v1, "audio/vorbis"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_171

    goto/16 :goto_2b

    :cond_171
    const/4 v2, 0x7

    goto :goto_1c5

    :sswitch_173
    const-string v1, "audio/x-flac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17d

    goto/16 :goto_2b

    :cond_17d
    move v2, v3

    goto :goto_1c5

    :sswitch_17f
    const-string v1, "audio/truehd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_189

    goto/16 :goto_2b

    :cond_189
    const/4 v2, 0x5

    goto :goto_1c5

    :sswitch_18b
    const-string v1, "audio/vnd.dts"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_195

    goto/16 :goto_2b

    :cond_195
    const/4 v2, 0x4

    goto :goto_1c5

    :sswitch_197
    const-string v1, "audio/e-ac-3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a1

    goto/16 :goto_2b

    :cond_1a1
    const/4 v2, 0x3

    goto :goto_1c5

    :sswitch_1a3
    const-string v1, "audio/amr-wb"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ad

    goto/16 :goto_2b

    :cond_1ad
    const/4 v2, 0x2

    goto :goto_1c5

    :sswitch_1af
    const-string v1, "audio/x-ms-wma"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b9

    goto/16 :goto_2b

    :cond_1b9
    const/4 v2, 0x1

    goto :goto_1c5

    :sswitch_1bb
    const-string v1, "audio/eac3-joc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c5

    goto/16 :goto_2b

    .line 96
    :cond_1c5
    :goto_1c5
    const-string v1, "PCM"

    const-string v4, "AAC"

    const-string v5, "FLAC"

    packed-switch v2, :pswitch_data_29c

    const-string v1, "audio/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d7

    return-object v0

    .line 97
    :cond_1d7
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1e2

    return-object v0

    .line 98
    :cond_1e2
    invoke-virtual {p0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 89
    :pswitch_1ed
    const-string p0, "DTS-HD"

    return-object p0

    .line 83
    :pswitch_1f0
    const-string p0, "Opus"

    return-object p0

    .line 82
    :pswitch_1f3
    const-string p0, "MP3"

    return-object p0

    :pswitch_1f6
    return-object v5

    .line 79
    :pswitch_1f7
    const-string p0, "ALAC"

    return-object p0

    :pswitch_1fa
    return-object v1

    :pswitch_1fb
    return-object v0

    .line 74
    :pswitch_1fc
    const-string p0, "AC4"

    return-object p0

    .line 77
    :pswitch_1ff
    const-string p0, "AC3"

    return-object p0

    :pswitch_202
    return-object v4

    :pswitch_203
    return-object v1

    .line 91
    :pswitch_204
    const-string p0, "APE"

    return-object p0

    .line 84
    :pswitch_207
    const-string p0, "Vorbis"

    return-object p0

    :pswitch_20a
    return-object v5

    .line 90
    :pswitch_20b
    const-string p0, "TrueHD"

    return-object p0

    .line 88
    :pswitch_20e
    const-string p0, "DTS"

    return-object p0

    .line 75
    :pswitch_211
    const-string p0, "E-AC3"

    return-object p0

    .line 93
    :pswitch_214
    const-string p0, "AMR"

    return-object p0

    .line 92
    :pswitch_217
    const-string p0, "WMA"

    return-object p0

    .line 76
    :pswitch_21a
    const-string p0, "E-AC3 JOC"

    return-object p0

    nop

    :sswitch_data_21e
    .sparse-switch
        -0x7e929daa -> :sswitch_1bb
        -0x7309cb4e -> :sswitch_1af
        -0x5fc6f775 -> :sswitch_1a3
        -0x5c806df7 -> :sswitch_197
        -0x41455b98 -> :sswitch_18b
        -0x3f12409d -> :sswitch_17f
        -0x3c11ec0a -> :sswitch_173
        -0x3bd43e14 -> :sswitch_167
        -0x2a048a06 -> :sswitch_159
        -0x22f86438 -> :sswitch_14b
        -0x22f81362 -> :sswitch_13d
        -0x3313c2e -> :sswitch_12f
        0xb26968a -> :sswitch_121
        0xb269698 -> :sswitch_113
        0xb269699 -> :sswitch_105
        0xb26985d -> :sswitch_f7
        0xb26c4f8 -> :sswitch_e9
        0xb26c538 -> :sswitch_db
        0xb26d66f -> :sswitch_cd
        0xb26e933 -> :sswitch_bf
        0x18a24514 -> :sswitch_b1
        0x59976a2d -> :sswitch_a3
        0x59ac3be1 -> :sswitch_96
        0x59ac3be2 -> :sswitch_89
        0x59ac6426 -> :sswitch_7c
        0x59ae0c65 -> :sswitch_6f
        0x59aeaa01 -> :sswitch_62
        0x59b1e81e -> :sswitch_55
        0x59b2d2d8 -> :sswitch_48
        0x59c2dc42 -> :sswitch_3b
        0x5cc95062 -> :sswitch_2e
    .end sparse-switch

    :pswitch_data_29c
    .packed-switch 0x0
        :pswitch_21a
        :pswitch_217
        :pswitch_214
        :pswitch_211
        :pswitch_20e
        :pswitch_20b
        :pswitch_20a
        :pswitch_207
        :pswitch_21a
        :pswitch_204
        :pswitch_203
        :pswitch_202
        :pswitch_202
        :pswitch_1ff
        :pswitch_1fc
        :pswitch_204
        :pswitch_20b
        :pswitch_1fb
        :pswitch_1fa
        :pswitch_203
        :pswitch_203
        :pswitch_214
        :pswitch_1ff
        :pswitch_1fc
        :pswitch_1f7
        :pswitch_211
        :pswitch_1f6
        :pswitch_1f3
        :pswitch_1f0
        :pswitch_1ed
        :pswitch_20b
    .end packed-switch
.end method

.method public static rate(I)Ljava/lang/String;
    .registers 7

    if-gtz p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 151
    :cond_4
    rem-int/lit16 v0, p0, 0x3e8

    const-string v1, "kHz"

    if-nez v0, :cond_1c

    div-int/lit16 p0, p0, 0x3e8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :cond_1c
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-double v2, p0

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "%.2f"

    invoke-static {v0, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 153
    :goto_33
    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_47

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_33

    .line 154
    :cond_47
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 155
    :cond_59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static suffixKind(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    const-string v1, "[._-]"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_26

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_23

    const-string v5, "secure"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_23

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 57
    :cond_26
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v0, v2

    move v1, v0

    :cond_2c
    :goto_2c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_57

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 58
    const-string v4, "joc"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_43

    move v1, v5

    goto :goto_2c

    .line 59
    :cond_43
    const-string v4, "eac3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4d

    move v2, v5

    goto :goto_2c

    .line 60
    :cond_4d
    const-string v4, "ac3"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    move v0, v5

    goto :goto_2c

    :cond_57
    if-eqz v2, :cond_61

    if-eqz v1, :cond_5e

    .line 62
    const-string p0, "E-AC3 JOC"

    return-object p0

    :cond_5e
    const-string p0, "E-AC3"

    return-object p0

    :cond_61
    if-eqz v0, :cond_66

    .line 63
    const-string p0, "AC3"

    return-object p0

    :cond_66
    const/4 p0, 0x0

    return-object p0
.end method
