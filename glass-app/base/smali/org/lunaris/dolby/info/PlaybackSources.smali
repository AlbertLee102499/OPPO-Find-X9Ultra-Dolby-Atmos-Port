.class public final Lorg/lunaris/dolby/info/PlaybackSources;
.super Ljava/lang/Object;
.source "PlaybackSources.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "DolbyPlaybackSources"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static data(Ljava/io/FileDescriptor;J)Landroid/media/MediaDataSource;
    .registers 4

    .line 28
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackSources$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/lunaris/dolby/info/PlaybackSources$1;-><init>(Ljava/io/FileDescriptor;J)V

    return-object v0
.end method

.method static synthetic lambda$read$0(Ljava/io/FileDescriptor;J[BII)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-wide v1, p1

    move-object p1, p3

    move p2, p4

    move p3, p5

    move-wide p4, v1

    .line 82
    :try_start_5
    invoke-static/range {p0 .. p5}, Landroid/system/Os;->pread(Ljava/io/FileDescriptor;[BIIJ)I

    move-result p0
    :try_end_9
    .catch Landroid/system/ErrnoException; {:try_start_5 .. :try_end_9} :catch_a

    return p0

    :catch_a
    move-exception v0

    move-object p0, v0

    .line 84
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static num(Ljava/lang/String;)I
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 138
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_c} :catch_d

    return p0

    :catch_d
    return v0
.end method

.method private static pcmBits(I)I
    .registers 2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1c

    const/4 v0, 0x3

    if-eq p0, v0, :cond_19

    const/4 v0, 0x4

    if-eq p0, v0, :cond_16

    const/16 v0, 0x15

    if-eq p0, v0, :cond_13

    const/16 v0, 0x16

    if-eq p0, v0, :cond_16

    const/4 p0, 0x0

    return p0

    :cond_13
    const/16 p0, 0x18

    return p0

    :cond_16
    const/16 p0, 0x20

    return p0

    :cond_19
    const/16 p0, 0x8

    return p0

    :cond_1c
    const/16 p0, 0x10

    return p0
.end method

.method public static read(Ljava/io/FileDescriptor;J)Lorg/lunaris/dolby/info/AudioText$Source;
    .registers 19

    move-wide/from16 v1, p1

    .line 45
    const-string v3, "FLAC"

    const-string v4, "DolbyPlaybackSources"

    .line 48
    new-instance v5, Landroid/media/MediaExtractor;

    invoke-direct {v5}, Landroid/media/MediaExtractor;-><init>()V

    const/4 v6, 0x0

    .line 50
    :try_start_c
    invoke-static/range {p0 .. p2}, Lorg/lunaris/dolby/info/PlaybackSources;->data(Ljava/io/FileDescriptor;J)Landroid/media/MediaDataSource;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/media/MediaExtractor;->setDataSource(Landroid/media/MediaDataSource;)V

    .line 51
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v0
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_17} :catch_1d3
    .catchall {:try_start_c .. :try_end_17} :catchall_1d1

    const/4 v7, 0x0

    move-object v10, v6

    move v8, v7

    move v9, v8

    move v11, v9

    .line 52
    :goto_1c
    const-string v12, "mime"

    const/4 v13, 0x1

    if-ge v8, v0, :cond_44

    .line 53
    :try_start_21
    invoke-virtual {v5, v8}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v14

    .line 54
    invoke-virtual {v14, v12}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_2c

    goto :goto_41

    .line 56
    :cond_2c
    const-string v15, "video/"

    invoke-virtual {v12, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_36

    move v11, v13

    goto :goto_41

    .line 57
    :cond_36
    const-string v13, "audio/"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_3c} :catch_1d3
    .catchall {:try_start_21 .. :try_end_3c} :catchall_1d1

    if-eqz v12, :cond_41

    add-int/lit8 v9, v9, 0x1

    move-object v10, v14

    :cond_41
    :goto_41
    add-int/lit8 v8, v8, 0x1

    goto :goto_1c

    .line 63
    :cond_44
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V

    if-ne v9, v13, :cond_1d0

    if-nez v10, :cond_4d

    goto/16 :goto_1d0

    .line 67
    :cond_4d
    new-instance v5, Lorg/lunaris/dolby/info/AudioText$Source;

    invoke-direct {v5}, Lorg/lunaris/dolby/info/AudioText$Source;-><init>()V

    .line 68
    iput-boolean v13, v5, Lorg/lunaris/dolby/info/AudioText$Source;->header:Z

    .line 69
    invoke-virtual {v10, v12}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioNames;->mimeKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 70
    const-string v0, "channel-count"

    invoke-virtual {v10, v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    .line 71
    const-string v0, "sample-rate"

    invoke-virtual {v10, v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    .line 72
    const-string v0, "bits-per-sample"

    invoke-virtual {v10, v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    .line 73
    iget v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    if-gtz v0, :cond_86

    const-string v0, "pcm-encoding"

    invoke-virtual {v10, v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackSources;->pcmBits(I)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    .line 74
    :cond_86
    const-string v0, "bitrate"

    invoke-virtual {v10, v0, v7}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;I)I

    move-result v0

    int-to-long v7, v0

    iput-wide v7, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    .line 75
    const-string v0, "durationUs"

    const-wide/16 v7, 0x0

    invoke-virtual {v10, v0, v7, v8}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;J)J

    move-result-wide v9

    .line 78
    iget-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v12, "AC4"

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af

    const-string v0, "E-AC3"

    iget-object v14, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    goto :goto_af

    :cond_ac
    move-object/from16 v14, p0

    goto :goto_111

    .line 80
    :cond_af
    :goto_af
    :try_start_af
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackSources$$ExternalSyntheticLambda0;
    :try_end_b1
    .catch Ljava/lang/Exception; {:try_start_af .. :try_end_b1} :catch_f9

    move-object/from16 v14, p0

    :try_start_b3
    invoke-direct {v0, v14}, Lorg/lunaris/dolby/info/PlaybackSources$$ExternalSyntheticLambda0;-><init>(Ljava/io/FileDescriptor;)V

    .line 87
    iget-object v15, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_e2

    .line 88
    const-string v12, "ac-4"

    const-string v15, "dac4"

    invoke-static {v0, v1, v2, v12, v15}, Lorg/lunaris/dolby/info/Ac4Dsi;->find(Lorg/lunaris/dolby/info/Ac4Dsi$In;JLjava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_111

    .line 90
    invoke-static {v0}, Lorg/lunaris/dolby/info/Ac4Dsi;->parse([B)Lorg/lunaris/dolby/info/Ac4Dsi$Info;

    move-result-object v0

    .line 91
    iget-boolean v12, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ims:Z

    if-eqz v12, :cond_d5

    const-string v0, "AC4 IMS"

    iput-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    goto :goto_111

    .line 92
    :cond_d5
    iget-boolean v12, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->ajoc:Z

    if-eqz v12, :cond_111

    const-string v12, "AC4 A-JOC"

    iput-object v12, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    iget v0, v0, Lorg/lunaris/dolby/info/Ac4Dsi$Info;->objects:I

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->objects:I

    goto :goto_111

    .line 95
    :cond_e2
    const-string v12, "ec-3"

    const-string v15, "dec3"

    invoke-static {v0, v1, v2, v12, v15}, Lorg/lunaris/dolby/info/Ac4Dsi;->find(Lorg/lunaris/dolby/info/Ac4Dsi$In;JLjava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_111

    .line 96
    invoke-static {v0}, Lorg/lunaris/dolby/info/Ac4Dsi;->dec3Joc([B)Z

    move-result v0

    if-eqz v0, :cond_111

    const-string v0, "E-AC3 JOC"

    iput-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;
    :try_end_f6
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_f6} :catch_f7

    goto :goto_111

    :catch_f7
    move-exception v0

    goto :goto_fc

    :catch_f9
    move-exception v0

    move-object/from16 v14, p0

    .line 99
    :goto_fc
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "dac4/dec3: "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_111
    :goto_111
    if-nez v11, :cond_1c4

    .line 104
    new-instance v11, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v11}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 106
    :try_start_118
    invoke-static/range {p0 .. p2}, Lorg/lunaris/dolby/info/PlaybackSources;->data(Ljava/io/FileDescriptor;J)Landroid/media/MediaDataSource;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/media/MediaDataSource;)V

    .line 107
    iget v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    if-gtz v0, :cond_12f

    const/16 v0, 0x27

    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackSources;->num(Ljava/lang/String;)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    .line 108
    :cond_12f
    iget v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-gtz v0, :cond_13f

    const/16 v0, 0x26

    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackSources;->num(Ljava/lang/String;)I

    move-result v0

    iput v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    .line 109
    :cond_13f
    iget-wide v14, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    cmp-long v0, v14, v7

    if-gtz v0, :cond_152

    const/16 v0, 0x14

    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackSources;->num(Ljava/lang/String;)I

    move-result v0

    int-to-long v14, v0

    iput-wide v14, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    :cond_152
    cmp-long v0, v9, v7

    if-gtz v0, :cond_164

    const/16 v0, 0x9

    .line 110
    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackSources;->num(Ljava/lang/String;)I

    move-result v0

    int-to-long v9, v0

    const-wide/16 v14, 0x3e8

    mul-long/2addr v9, v14

    :cond_164
    const/16 v0, 0xc

    .line 111
    invoke-virtual {v11, v0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioNames;->mimeKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 112
    iget-object v12, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-nez v12, :cond_175

    iput-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    goto :goto_187

    .line 113
    :cond_175
    const-string v12, "PCM"

    iget-object v14, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_187

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_187

    iput-object v3, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;
    :try_end_187
    .catch Ljava/lang/Exception; {:try_start_118 .. :try_end_187} :catch_18d
    .catchall {:try_start_118 .. :try_end_187} :catchall_18b

    .line 117
    :cond_187
    :goto_187
    :try_start_187
    invoke-virtual {v11}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_18a
    .catch Ljava/lang/Exception; {:try_start_187 .. :try_end_18a} :catch_1a7

    goto :goto_1a7

    :catchall_18b
    move-exception v0

    goto :goto_1c0

    :catch_18d
    move-exception v0

    .line 115
    :try_start_18e
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "retriever: "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a6
    .catchall {:try_start_18e .. :try_end_1a6} :catchall_18b

    goto :goto_187

    .line 119
    :catch_1a7
    :goto_1a7
    iget-wide v3, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    cmp-long v0, v3, v7

    if-gtz v0, :cond_1c4

    cmp-long v0, v9, v7

    if-lez v0, :cond_1c4

    cmp-long v0, v1, v7

    if-lez v0, :cond_1c4

    const-wide/32 v3, 0x7a1200

    mul-long v0, v1, v3

    .line 120
    div-long/2addr v0, v9

    iput-wide v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    .line 121
    iput-boolean v13, v5, Lorg/lunaris/dolby/info/AudioText$Source;->average:Z

    goto :goto_1c4

    .line 117
    :goto_1c0
    :try_start_1c0
    invoke-virtual {v11}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1c3
    .catch Ljava/lang/Exception; {:try_start_1c0 .. :try_end_1c3} :catch_1c3

    .line 118
    :catch_1c3
    throw v0

    .line 124
    :cond_1c4
    :goto_1c4
    iget-object v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-nez v0, :cond_1cf

    iget-wide v0, v5, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    cmp-long v0, v0, v7

    if-gtz v0, :cond_1cf

    goto :goto_1d0

    :cond_1cf
    move-object v6, v5

    :cond_1d0
    :goto_1d0
    return-object v6

    :catchall_1d1
    move-exception v0

    goto :goto_1f0

    :catch_1d3
    move-exception v0

    .line 60
    :try_start_1d4
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "extractor: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1ec
    .catchall {:try_start_1d4 .. :try_end_1ec} :catchall_1d1

    .line 63
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V

    return-object v6

    :goto_1f0
    invoke-virtual {v5}, Landroid/media/MediaExtractor;->release()V

    .line 64
    throw v0
.end method
