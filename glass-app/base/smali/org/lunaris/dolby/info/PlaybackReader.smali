.class public final Lorg/lunaris/dolby/info/PlaybackReader;
.super Ljava/lang/Object;
.source "PlaybackReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/PlaybackReader$Backend;,
        Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    }
.end annotation


# static fields
.field private static final PROBE_TTL:J = 0x7d0L

.field private static final SNAP_TTL:J = 0xfaL

.field public static final SYSTEM:Lorg/lunaris/dolby/info/PlaybackReader;


# instance fields
.field private final clock:Ljava/util/function/LongSupplier;

.field private filesBefore:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

.field private lastKey:Ljava/lang/String;

.field private owner:I

.field private final probe:Lorg/lunaris/dolby/info/Ac4Probe;

.field private readKey:Ljava/lang/String;

.field private readSource:Lorg/lunaris/dolby/info/AudioText$Source;

.field private snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

.field private snapAt:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 40
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackReader;

    new-instance v1, Lorg/lunaris/dolby/info/PlaybackReader$1;

    invoke-direct {v1}, Lorg/lunaris/dolby/info/PlaybackReader$1;-><init>()V

    new-instance v2, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/info/PlaybackReader;-><init>(Lorg/lunaris/dolby/info/PlaybackReader$Backend;Ljava/util/function/LongSupplier;)V

    sput-object v0, Lorg/lunaris/dolby/info/PlaybackReader;->SYSTEM:Lorg/lunaris/dolby/info/PlaybackReader;

    return-void
.end method

.method public constructor <init>(Lorg/lunaris/dolby/info/PlaybackReader$Backend;Ljava/util/function/LongSupplier;)V
    .registers 6

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Lorg/lunaris/dolby/info/Ac4Probe;

    const-wide/16 v1, 0x7d0

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/info/Ac4Probe;-><init>(J)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    const/4 v0, -0x1

    .line 64
    iput v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->owner:I

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 72
    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    .line 73
    iput-object p2, p0, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    return-void
.end method

.method private owner(I)I
    .registers 4

    const-string v0, "owner "

    .line 257
    :try_start_2
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 258
    array-length v0, p0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_37

    const/4 v0, 0x0

    aget-object v0, p0, v0

    const-string v1, "owner"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    const/4 v0, 0x1

    .line 259
    aget-object p0, p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_34} :catch_37
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_34} :catch_37

    if-le p0, v0, :cond_37

    return p0

    :catch_37
    :cond_37
    return p1
.end method

.method private reset()V
    .registers 3

    const/4 v0, 0x0

    .line 272
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    const/4 v1, -0x1

    .line 273
    iput v1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->owner:I

    .line 274
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 275
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 276
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    .line 277
    iget-object v1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v1}, Lorg/lunaris/dolby/info/Ac4Probe;->reset()V

    .line 278
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    const-wide/16 v0, 0x0

    .line 279
    iput-wide v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    return-void
.end method


# virtual methods
.method public declared-synchronized invalidate()V
    .registers 2

    monitor-enter p0

    .line 268
    :try_start_1
    invoke-direct {p0}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 269
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method synthetic lambda$sample$0$org-lunaris-dolby-info-PlaybackReader()Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v0, "ac4"

    invoke-interface {p0, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized sample()Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "files "

    monitor-enter p0

    .line 78
    :try_start_5
    iget-object v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v2}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v6

    .line 79
    iget-object v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    if-eqz v2, :cond_1b

    iget-wide v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_37f

    sub-long v3, v6, v3

    const-wide/16 v8, 0xfa

    cmp-long v3, v3, v8

    if-gtz v3, :cond_1b

    monitor-exit p0

    return-object v2

    .line 81
    :cond_1b
    :try_start_1b
    iget-object v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v3, "flinger"

    invoke-interface {v2, v3}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lorg/lunaris/dolby/info/AudioDump;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lorg/lunaris/dolby/info/AudioDump;->main(Ljava/util/List;)Lorg/lunaris/dolby/info/AudioDump$Playing;

    move-result-object v2

    const/4 v9, 0x0

    if-nez v2, :cond_44

    .line 83
    invoke-direct {v1}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V

    .line 84
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    invoke-direct {v0, v9, v9}, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;-><init>(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;)V

    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    .line 85
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v0}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    .line 86
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    :try_end_42
    .catchall {:try_start_1b .. :try_end_42} :catchall_37f

    monitor-exit p0

    return-object v0

    .line 88
    :cond_44
    :try_start_44
    invoke-static {v2}, Lorg/lunaris/dolby/info/AudioDump;->key(Lorg/lunaris/dolby/info/AudioDump$Playing;)Ljava/lang/String;

    move-result-object v3

    .line 89
    iget-object v4, v1, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_55

    .line 90
    invoke-direct {v1}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V

    .line 91
    iput-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    .line 93
    :cond_55
    iget v4, v1, Lorg/lunaris/dolby/info/PlaybackReader;->owner:I

    if-gtz v4, :cond_61

    iget v4, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    invoke-direct {v1, v4}, Lorg/lunaris/dolby/info/PlaybackReader;->owner(I)I

    move-result v4

    iput v4, v1, Lorg/lunaris/dolby/info/PlaybackReader;->owner:I

    .line 94
    :cond_61
    iget v4, v1, Lorg/lunaris/dolby/info/PlaybackReader;->owner:I

    .line 97
    new-instance v5, Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    invoke-direct {v5}, Lorg/lunaris/dolby/info/AudioDump$CodecClients;-><init>()V
    :try_end_68
    .catchall {:try_start_44 .. :try_end_68} :catchall_37f

    .line 99
    :try_start_68
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v10, "codecs"

    invoke-interface {v8, v10}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v4}, Lorg/lunaris/dolby/info/AudioDump;->codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    move-result-object v5
    :try_end_74
    .catch Ljava/io/IOException; {:try_start_68 .. :try_end_74} :catch_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_37f

    :catch_74
    move-object v10, v5

    .line 101
    :try_start_75
    iget-object v5, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;
    :try_end_77
    .catchall {:try_start_75 .. :try_end_77} :catchall_37f

    .line 106
    :try_start_77
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v11, "extractor"

    invoke-interface {v8, v11}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lorg/lunaris/dolby/info/AudioDump;->extractors(Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioDump$Extractors;

    move-result-object v8
    :try_end_83
    .catch Ljava/io/IOException; {:try_start_77 .. :try_end_83} :catch_84
    .catchall {:try_start_77 .. :try_end_83} :catchall_37f

    goto :goto_85

    :catch_84
    move-object v8, v9

    .line 111
    :goto_85
    :try_start_85
    iget-object v13, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v13, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioFiles;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_9b
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_9b} :catch_9d
    .catchall {:try_start_85 .. :try_end_9b} :catchall_37f

    const/4 v13, 0x0

    goto :goto_9f

    :catch_9d
    move-object v0, v9

    const/4 v13, 0x1

    :goto_9f
    if-eqz v13, :cond_ac

    .line 116
    :try_start_a1
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    iput-object v13, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 117
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 118
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    :cond_ac
    if-nez v8, :cond_b0

    move-object v13, v9

    goto :goto_b4

    .line 121
    :cond_b0
    invoke-static {v8, v4}, Lorg/lunaris/dolby/info/AudioDump;->uniqueExtractor(Lorg/lunaris/dolby/info/AudioDump$Extractors;I)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v13

    :goto_b4
    if-eqz v8, :cond_c4

    .line 122
    iget-object v14, v8, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-interface {v14, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_c4

    const/4 v14, 0x1

    goto :goto_c5

    :cond_c4
    const/4 v14, 0x0

    :goto_c5
    if-eqz v0, :cond_f2

    .line 125
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    :cond_cf
    :goto_cf
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_f6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v11, v18

    check-cast v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    .line 126
    iget v12, v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    if-ne v12, v4, :cond_e3

    const/16 v17, 0x1

    :cond_e3
    if-eqz v8, :cond_cf

    .line 127
    iget v12, v8, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    if-lez v12, :cond_cf

    iget v11, v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v12, v8, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    if-ne v11, v12, :cond_cf

    const/16 v16, 0x1

    goto :goto_cf

    :cond_f2
    const/16 v16, 0x0

    const/16 v17, 0x0

    :cond_f6
    if-nez v14, :cond_11e

    if-eqz v8, :cond_104

    .line 135
    invoke-static {v8}, Lorg/lunaris/dolby/info/AudioDump;->systemHasActive(Lorg/lunaris/dolby/info/AudioDump$Extractors;)Z

    move-result v11
    :try_end_fe
    .catchall {:try_start_a1 .. :try_end_fe} :catchall_37f

    if-nez v11, :cond_102

    if-eqz v16, :cond_104

    :cond_102
    const/4 v11, 0x1

    goto :goto_105

    :cond_104
    const/4 v11, 0x0

    :goto_105
    if-eqz v13, :cond_10c

    if-nez v17, :cond_10a

    goto :goto_10c

    :cond_10a
    const/4 v12, 0x0

    goto :goto_10d

    :cond_10c
    :goto_10c
    const/4 v12, 0x1

    :goto_10d
    if-eqz v11, :cond_11e

    if-eqz v12, :cond_11e

    .line 139
    :try_start_111
    iget-object v11, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v12, "player"

    invoke-interface {v11, v12}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lorg/lunaris/dolby/info/AudioDump;->playerExclusive(Ljava/lang/String;I)Z

    move-result v11
    :try_end_11d
    .catch Ljava/io/IOException; {:try_start_111 .. :try_end_11d} :catch_11e
    .catchall {:try_start_111 .. :try_end_11d} :catchall_37f

    goto :goto_11f

    :catch_11e
    :cond_11e
    const/4 v11, 0x0

    :goto_11f
    if-nez v14, :cond_12d

    if-nez v13, :cond_12d

    if-eqz v11, :cond_12d

    if-eqz v8, :cond_12d

    .line 144
    :try_start_127
    iget v12, v8, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    invoke-static {v8, v12}, Lorg/lunaris/dolby/info/AudioDump;->uniqueExtractor(Lorg/lunaris/dolby/info/AudioDump$Extractors;I)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v13

    :cond_12d
    if-eqz v0, :cond_1a4

    .line 150
    iget-object v12, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    if-nez v14, :cond_13a

    if-eqz v11, :cond_13a

    if-eqz v8, :cond_13a

    iget v8, v8, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    goto :goto_13b

    :cond_13a
    const/4 v8, -0x1

    :goto_13b
    invoke-static {v0, v12, v4, v8}, Lorg/lunaris/dolby/info/AudioFiles;->pick(Ljava/util/List;Ljava/util/List;II)Lorg/lunaris/dolby/info/AudioFiles$Entry;

    move-result-object v4

    .line 151
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    if-nez v4, :cond_149

    .line 153
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 154
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    move-object v0, v9

    goto :goto_1a6

    .line 156
    :cond_149
    iget v0, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v8, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->fd:I

    iget-wide v11, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    iget-wide v14, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 157
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_181

    .line 158
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;
    :try_end_17f
    .catchall {:try_start_127 .. :try_end_17f} :catchall_37f

    :cond_17f
    const/4 v9, 0x0

    goto :goto_1a6

    .line 163
    :cond_181
    :try_start_181
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    invoke-interface {v8, v4}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->read(Lorg/lunaris/dolby/info/AudioFiles$Entry;)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v8
    :try_end_187
    .catch Ljava/io/IOException; {:try_start_181 .. :try_end_187} :catch_189
    .catchall {:try_start_181 .. :try_end_187} :catchall_37f

    const/4 v9, 0x0

    goto :goto_18b

    :catch_189
    const/4 v8, 0x0

    const/4 v9, 0x1

    :goto_18b
    if-eqz v8, :cond_193

    .line 169
    :try_start_18d
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 170
    iput-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    move-object v0, v8

    goto :goto_195

    :cond_193
    const/4 v0, 0x0

    const/4 v9, 0x1

    :goto_195
    if-eqz v9, :cond_17f

    .line 175
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    const/4 v9, 0x0

    .line 176
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 177
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    goto :goto_1a6

    :cond_1a4
    move-object v0, v9

    move-object v4, v0

    .line 185
    :goto_1a6
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1aa
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1be

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1aa

    const/4 v8, 0x1

    goto :goto_1bf

    :cond_1be
    const/4 v8, 0x0

    .line 186
    :goto_1bf
    iget v11, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v11}, Lorg/lunaris/dolby/info/AudioNames;->compressed(I)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1c9

    const/4 v11, 0x1

    goto :goto_1ca

    :cond_1c9
    const/4 v11, 0x0

    :goto_1ca
    if-eqz v13, :cond_1fa

    .line 188
    iget-object v12, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v12, :cond_1fa

    iget-object v12, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v14, "AC4"

    invoke-virtual {v12, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_1fa

    .line 189
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_1de
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1fa

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 190
    invoke-static {v14}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_1de

    .line 191
    iget-object v15, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {v14, v15}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1de

    const/4 v12, 0x1

    goto :goto_1fb

    :cond_1fa
    const/4 v12, 0x0

    :goto_1fb
    if-eqz v0, :cond_20f

    if-eqz v13, :cond_20f

    .line 195
    iget v14, v0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v14, :cond_20f

    iget v14, v13, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v14, :cond_20f

    iget v14, v0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    iget v15, v13, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-eq v14, v15, :cond_20f

    const/4 v14, 0x1

    goto :goto_210

    :cond_20f
    const/4 v14, 0x0

    :goto_210
    if-eqz v0, :cond_23e

    .line 197
    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v15, :cond_23e

    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v9, "AC4"

    invoke-virtual {v15, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23e

    if-eqz v13, :cond_23e

    iget-object v9, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v9, :cond_23e

    iget-object v9, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v15, "AC4"

    .line 198
    invoke-virtual {v9, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23e

    iget-object v9, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 199
    invoke-static {v9, v15}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23e

    if-nez v14, :cond_23e

    const/4 v9, 0x1

    goto :goto_23f

    :cond_23e
    const/4 v9, 0x0

    :goto_23f
    if-nez v11, :cond_247

    if-nez v12, :cond_247

    if-nez v9, :cond_247

    if-nez v8, :cond_24c

    .line 202
    :cond_247
    iget-object v14, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v14}, Lorg/lunaris/dolby/info/Ac4Probe;->reset()V

    :cond_24c
    if-eqz v8, :cond_2c7

    if-nez v11, :cond_2c7

    if-nez v12, :cond_2c7

    if-nez v9, :cond_2c7

    .line 206
    iget-object v8, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->signature:Ljava/lang/String;

    if-nez v4, :cond_25b

    const-string v4, "-"

    goto :goto_273

    :cond_25b
    iget-wide v11, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    iget-wide v14, v4, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_273
    if-nez v13, :cond_278

    .line 207
    const-string v9, "-"

    goto :goto_27a

    :cond_278
    iget-object v9, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    :goto_27a
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, v5

    move-object v5, v3

    .line 208
    iget-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    new-instance v8, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;

    invoke-direct {v8, v1}, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/info/PlaybackReader;)V

    invoke-virtual/range {v3 .. v8}, Lorg/lunaris/dolby/info/Ac4Probe;->filter(Ljava/util/List;Ljava/lang/String;JLorg/lunaris/dolby/info/Ac4Probe$Asker;)Ljava/util/List;

    move-result-object v5

    .line 211
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2af
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2c3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2af

    const/4 v11, 0x0

    goto :goto_2c4

    :cond_2c3
    const/4 v11, 0x1

    :goto_2c4
    const/16 v19, 0x1

    goto :goto_2cc

    :cond_2c7
    move-object v4, v5

    move-object v5, v4

    const/4 v11, 0x0

    const/16 v19, 0x0

    :goto_2cc
    if-eqz v11, :cond_310

    .line 218
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2d2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2ed

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 219
    invoke-static {v4}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2d2

    .line 220
    const-string v6, "AC4"

    invoke-virtual {v4, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d2

    goto :goto_310

    :cond_2ed
    if-eqz v13, :cond_2fe

    .line 223
    iget-object v3, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v3, :cond_2fe

    iget-object v3, v13, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v4, "AC4"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2fe

    const/4 v13, 0x0

    :cond_2fe
    if-eqz v0, :cond_310

    .line 224
    iget-object v3, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v3, :cond_310

    iget-object v3, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v4, "AC4"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_310

    const/4 v9, 0x0

    goto :goto_311

    :cond_310
    :goto_310
    move-object v9, v0

    .line 228
    :goto_311
    iget v0, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v0, v5, v9, v13}, Lorg/lunaris/dolby/info/PlaybackFormat;->resolve(ILjava/util/List;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    .line 234
    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    if-eqz v3, :cond_36c

    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    const-string v4, "AC4"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36c

    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    if-eqz v3, :cond_36c

    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->decoder:Ljava/lang/String;

    .line 235
    invoke-static {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36c

    iget v3, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    if-nez v3, :cond_36c

    if-eqz v19, :cond_36c

    .line 237
    iget-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->answer()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/lunaris/dolby/info/AudioDump;->ac4DecoderKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_348

    .line 239
    invoke-static {v0, v3}, Lorg/lunaris/dolby/info/PlaybackFormat;->byDecoder(Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    goto :goto_36c

    .line 240
    :cond_348
    const-string v3, "AC4"

    iget-object v4, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36c

    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    if-eqz v3, :cond_35c

    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackFormat;->source:Lorg/lunaris/dolby/info/AudioText$Source;

    iget-boolean v3, v3, Lorg/lunaris/dolby/info/AudioText$Source;->header:Z

    if-nez v3, :cond_36c

    :cond_35c
    iget-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    .line 241
    invoke-virtual {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->answer()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/lunaris/dolby/info/AudioDump;->ac4SoleNoObjects(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36c

    .line 242
    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackFormat;->asInferredIms(Lorg/lunaris/dolby/info/PlaybackFormat;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    .line 245
    :cond_36c
    :goto_36c
    new-instance v3, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    invoke-direct {v3, v2, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;-><init>(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;)V

    iput-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    .line 246
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v0}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    .line 247
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    :try_end_37d
    .catchall {:try_start_18d .. :try_end_37d} :catchall_37f

    monitor-exit p0

    return-object v0

    :catchall_37f
    move-exception v0

    :try_start_380
    monitor-exit p0
    :try_end_381
    .catchall {:try_start_380 .. :try_end_381} :catchall_37f

    throw v0
.end method
