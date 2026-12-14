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

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Lorg/lunaris/dolby/info/Ac4Probe;

    const-wide/16 v1, 0x7d0

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/info/Ac4Probe;-><init>(J)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 71
    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    .line 72
    iput-object p2, p0, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    return-void
.end method

.method private reset()V
    .registers 3

    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    .line 254
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 255
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 256
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    .line 257
    iget-object v1, p0, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v1}, Lorg/lunaris/dolby/info/Ac4Probe;->reset()V

    .line 258
    iput-object v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    const-wide/16 v0, 0x0

    .line 259
    iput-wide v0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    return-void
.end method


# virtual methods
.method public declared-synchronized invalidate()V
    .registers 2

    monitor-enter p0

    .line 249
    :try_start_1
    invoke-direct {p0}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 250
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

    .line 205
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v0, "ac4"

    invoke-interface {p0, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public declared-synchronized sample()Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "files "

    monitor-enter p0

    .line 77
    :try_start_5
    iget-object v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v2}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v6

    .line 78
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

    .line 80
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

    .line 82
    invoke-direct {v1}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V

    .line 83
    new-instance v0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    invoke-direct {v0, v9, v9}, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;-><init>(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;)V

    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    .line 84
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v0}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    .line 85
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
    :try_end_42
    .catchall {:try_start_1b .. :try_end_42} :catchall_37f

    monitor-exit p0

    return-object v0

    .line 87
    :cond_44
    :try_start_44
    invoke-static {v2}, Lorg/lunaris/dolby/info/AudioDump;->key(Lorg/lunaris/dolby/info/AudioDump$Playing;)Ljava/lang/String;

    move-result-object v3

    .line 88
    iget-object v4, v1, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_55

    .line 89
    invoke-direct {v1}, Lorg/lunaris/dolby/info/PlaybackReader;->reset()V

    .line 90
    iput-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->lastKey:Ljava/lang/String;

    .line 94
    :cond_55
    new-instance v4, Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    invoke-direct {v4}, Lorg/lunaris/dolby/info/AudioDump$CodecClients;-><init>()V
    :try_end_5a
    .catchall {:try_start_44 .. :try_end_5a} :catchall_37f

    .line 96
    :try_start_5a
    iget-object v5, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v8, "codecs"

    invoke-interface {v5, v8}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    invoke-static {v5, v8}, Lorg/lunaris/dolby/info/AudioDump;->codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    move-result-object v4
    :try_end_68
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_68} :catch_68
    .catchall {:try_start_5a .. :try_end_68} :catchall_37f

    :catch_68
    move-object v10, v4

    .line 98
    :try_start_69
    iget-object v4, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;
    :try_end_6b
    .catchall {:try_start_69 .. :try_end_6b} :catchall_37f

    .line 103
    :try_start_6b
    iget-object v5, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v8, "extractor"

    invoke-interface {v5, v8}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioDump;->extractors(Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioDump$Extractors;

    move-result-object v5
    :try_end_77
    .catch Ljava/io/IOException; {:try_start_6b .. :try_end_77} :catch_78
    .catchall {:try_start_6b .. :try_end_77} :catchall_37f

    goto :goto_79

    :catch_78
    move-object v5, v9

    .line 108
    :goto_79
    :try_start_79
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    iget v13, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioFiles;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0
    :try_end_91
    .catch Ljava/io/IOException; {:try_start_79 .. :try_end_91} :catch_93
    .catchall {:try_start_79 .. :try_end_91} :catchall_37f

    const/4 v8, 0x0

    goto :goto_95

    :catch_93
    move-object v0, v9

    const/4 v8, 0x1

    :goto_95
    if-eqz v8, :cond_a2

    .line 113
    :try_start_97
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    .line 114
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 115
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    :cond_a2
    if-nez v5, :cond_a6

    move-object v8, v9

    goto :goto_ac

    .line 118
    :cond_a6
    iget v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    invoke-static {v5, v8}, Lorg/lunaris/dolby/info/AudioDump;->uniqueExtractor(Lorg/lunaris/dolby/info/AudioDump$Extractors;I)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v8

    :goto_ac
    if-eqz v5, :cond_be

    .line 119
    iget-object v13, v5, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    iget v14, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_be

    const/4 v13, 0x1

    goto :goto_bf

    :cond_be
    const/4 v13, 0x0

    :goto_bf
    if-eqz v0, :cond_ed

    .line 122
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v16, 0x0

    :goto_c8
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_f0

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v11, v17

    check-cast v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    .line 123
    iget v12, v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v9, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    if-ne v12, v9, :cond_de

    const/16 v16, 0x1

    :cond_de
    if-eqz v5, :cond_eb

    .line 124
    iget v9, v5, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    if-lez v9, :cond_eb

    iget v9, v11, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v11, v5, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    if-ne v9, v11, :cond_eb

    const/4 v15, 0x1

    :cond_eb
    const/4 v9, 0x0

    goto :goto_c8

    :cond_ed
    const/4 v15, 0x0

    const/16 v16, 0x0

    :cond_f0
    if-nez v13, :cond_11a

    if-eqz v5, :cond_fe

    .line 132
    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioDump;->systemHasActive(Lorg/lunaris/dolby/info/AudioDump$Extractors;)Z

    move-result v9
    :try_end_f8
    .catchall {:try_start_97 .. :try_end_f8} :catchall_37f

    if-nez v9, :cond_fc

    if-eqz v15, :cond_fe

    :cond_fc
    const/4 v9, 0x1

    goto :goto_ff

    :cond_fe
    const/4 v9, 0x0

    :goto_ff
    if-eqz v8, :cond_106

    if-nez v16, :cond_104

    goto :goto_106

    :cond_104
    const/4 v11, 0x0

    goto :goto_107

    :cond_106
    :goto_106
    const/4 v11, 0x1

    :goto_107
    if-eqz v9, :cond_11a

    if-eqz v11, :cond_11a

    .line 136
    :try_start_10b
    iget-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    const-string v11, "player"

    invoke-interface {v9, v11}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iget v11, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    invoke-static {v9, v11}, Lorg/lunaris/dolby/info/AudioDump;->playerExclusive(Ljava/lang/String;I)Z

    move-result v9
    :try_end_119
    .catch Ljava/io/IOException; {:try_start_10b .. :try_end_119} :catch_11a
    .catchall {:try_start_10b .. :try_end_119} :catchall_37f

    goto :goto_11b

    :catch_11a
    :cond_11a
    const/4 v9, 0x0

    :goto_11b
    if-nez v13, :cond_129

    if-nez v8, :cond_129

    if-eqz v9, :cond_129

    if-eqz v5, :cond_129

    .line 141
    :try_start_123
    iget v8, v5, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    invoke-static {v5, v8}, Lorg/lunaris/dolby/info/AudioDump;->uniqueExtractor(Lorg/lunaris/dolby/info/AudioDump$Extractors;I)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object v8

    :cond_129
    move-object v11, v8

    if-eqz v0, :cond_1a4

    .line 147
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    iget v12, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    if-nez v13, :cond_139

    if-eqz v9, :cond_139

    if-eqz v5, :cond_139

    iget v5, v5, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    goto :goto_13a

    :cond_139
    const/4 v5, -0x1

    :goto_13a
    invoke-static {v0, v8, v12, v5}, Lorg/lunaris/dolby/info/AudioFiles;->pick(Ljava/util/List;Ljava/util/List;II)Lorg/lunaris/dolby/info/AudioFiles$Entry;

    move-result-object v5

    .line 148
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    if-nez v5, :cond_14a

    const/4 v0, 0x0

    .line 150
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 151
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    const/4 v0, 0x0

    :cond_148
    :goto_148
    const/4 v9, 0x0

    goto :goto_1a7

    .line 153
    :cond_14a
    iget v0, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v8, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->fd:I

    iget-wide v12, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    iget-wide v14, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 154
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_181

    .line 155
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;
    :try_end_180
    .catchall {:try_start_123 .. :try_end_180} :catchall_37f

    goto :goto_148

    .line 160
    :cond_181
    :try_start_181
    iget-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->io:Lorg/lunaris/dolby/info/PlaybackReader$Backend;

    invoke-interface {v8, v5}, Lorg/lunaris/dolby/info/PlaybackReader$Backend;->read(Lorg/lunaris/dolby/info/AudioFiles$Entry;)Lorg/lunaris/dolby/info/AudioText$Source;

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

    .line 166
    :try_start_18d
    iput-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 167
    iput-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    move-object v0, v8

    goto :goto_195

    :cond_193
    const/4 v0, 0x0

    const/4 v9, 0x1

    :goto_195
    if-eqz v9, :cond_148

    .line 172
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v1, Lorg/lunaris/dolby/info/PlaybackReader;->filesBefore:Ljava/util/List;

    const/4 v9, 0x0

    .line 173
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readKey:Ljava/lang/String;

    .line 174
    iput-object v9, v1, Lorg/lunaris/dolby/info/PlaybackReader;->readSource:Lorg/lunaris/dolby/info/AudioText$Source;

    goto :goto_1a7

    :cond_1a4
    const/4 v9, 0x0

    move-object v0, v9

    move-object v5, v0

    .line 182
    :goto_1a7
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1ab
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1bf

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1ab

    const/4 v8, 0x1

    goto :goto_1c0

    :cond_1bf
    const/4 v8, 0x0

    .line 183
    :goto_1c0
    iget v12, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v12}, Lorg/lunaris/dolby/info/AudioNames;->compressed(I)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_1ca

    const/4 v12, 0x1

    goto :goto_1cb

    :cond_1ca
    const/4 v12, 0x0

    :goto_1cb
    if-eqz v11, :cond_1fb

    .line 185
    iget-object v13, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v13, :cond_1fb

    iget-object v13, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v14, "AC4"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_1fb

    .line 186
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_1df
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1fb

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 187
    invoke-static {v14}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_1df

    .line 188
    iget-object v15, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    invoke-static {v14, v15}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_1df

    const/4 v13, 0x1

    goto :goto_1fc

    :cond_1fb
    const/4 v13, 0x0

    :goto_1fc
    if-eqz v0, :cond_210

    if-eqz v11, :cond_210

    .line 192
    iget v14, v0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v14, :cond_210

    iget v14, v11, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-lez v14, :cond_210

    iget v14, v0, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    iget v15, v11, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    if-eq v14, v15, :cond_210

    const/4 v14, 0x1

    goto :goto_211

    :cond_210
    const/4 v14, 0x0

    :goto_211
    if-eqz v0, :cond_23f

    .line 194
    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v15, :cond_23f

    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v9, "AC4"

    invoke-virtual {v15, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23f

    if-eqz v11, :cond_23f

    iget-object v9, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v9, :cond_23f

    iget-object v9, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v15, "AC4"

    .line 195
    invoke-virtual {v9, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23f

    iget-object v9, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    iget-object v15, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 196
    invoke-static {v9, v15}, Lorg/lunaris/dolby/info/PlaybackFormat;->compat(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_23f

    if-nez v14, :cond_23f

    const/4 v9, 0x1

    goto :goto_240

    :cond_23f
    const/4 v9, 0x0

    :goto_240
    if-nez v12, :cond_248

    if-nez v13, :cond_248

    if-nez v9, :cond_248

    if-nez v8, :cond_24d

    .line 199
    :cond_248
    iget-object v14, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v14}, Lorg/lunaris/dolby/info/Ac4Probe;->reset()V

    :cond_24d
    if-eqz v8, :cond_2c8

    if-nez v12, :cond_2c8

    if-nez v13, :cond_2c8

    if-nez v9, :cond_2c8

    .line 203
    iget-object v8, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->signature:Ljava/lang/String;

    if-nez v5, :cond_25c

    const-string v5, "-"

    goto :goto_274

    :cond_25c
    iget-wide v12, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    iget-wide v14, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_274
    if-nez v11, :cond_279

    .line 204
    const-string v9, "-"

    goto :goto_27b

    :cond_279
    iget-object v9, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    :goto_27b
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "|"

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 205
    iget-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    new-instance v8, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;

    invoke-direct {v8, v1}, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/info/PlaybackReader;)V

    invoke-virtual/range {v3 .. v8}, Lorg/lunaris/dolby/info/Ac4Probe;->filter(Ljava/util/List;Ljava/lang/String;JLorg/lunaris/dolby/info/Ac4Probe$Asker;)Ljava/util/List;

    move-result-object v4

    .line 208
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2ae
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2c3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2ae

    const/16 v17, 0x0

    goto :goto_2c5

    :cond_2c3
    const/16 v17, 0x1

    :goto_2c5
    const/16 v18, 0x1

    goto :goto_2cc

    :cond_2c8
    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_2cc
    if-eqz v17, :cond_310

    .line 215
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2d2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2ed

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 216
    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2d2

    .line 217
    const-string v6, "AC4"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2d2

    goto :goto_310

    :cond_2ed
    if-eqz v11, :cond_2fe

    .line 220
    iget-object v3, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v3, :cond_2fe

    iget-object v3, v11, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v5, "AC4"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2fe

    const/4 v11, 0x0

    :cond_2fe
    if-eqz v0, :cond_310

    .line 221
    iget-object v3, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    if-eqz v3, :cond_310

    iget-object v3, v0, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    const-string v5, "AC4"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_310

    const/4 v9, 0x0

    goto :goto_311

    :cond_310
    :goto_310
    move-object v9, v0

    .line 225
    :goto_311
    iget v0, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    invoke-static {v0, v4, v9, v11}, Lorg/lunaris/dolby/info/PlaybackFormat;->resolve(ILjava/util/List;Lorg/lunaris/dolby/info/AudioText$Source;Lorg/lunaris/dolby/info/AudioText$Source;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    .line 231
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

    .line 232
    invoke-static {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36c

    iget v3, v10, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    if-nez v3, :cond_36c

    if-eqz v18, :cond_36c

    .line 234
    iget-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->probe:Lorg/lunaris/dolby/info/Ac4Probe;

    invoke-virtual {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->answer()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/lunaris/dolby/info/AudioDump;->ac4DecoderKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_348

    .line 236
    invoke-static {v0, v3}, Lorg/lunaris/dolby/info/PlaybackFormat;->byDecoder(Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    goto :goto_36c

    .line 237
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

    .line 238
    invoke-virtual {v3}, Lorg/lunaris/dolby/info/Ac4Probe;->answer()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lorg/lunaris/dolby/info/AudioDump;->ac4SoleNoObjects(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_36c

    .line 239
    invoke-static {v0}, Lorg/lunaris/dolby/info/PlaybackFormat;->asInferredIms(Lorg/lunaris/dolby/info/PlaybackFormat;)Lorg/lunaris/dolby/info/PlaybackFormat;

    move-result-object v0

    .line 242
    :cond_36c
    :goto_36c
    new-instance v3, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    invoke-direct {v3, v2, v0}, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;-><init>(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;)V

    iput-object v3, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snap:Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    .line 243
    iget-object v0, v1, Lorg/lunaris/dolby/info/PlaybackReader;->clock:Ljava/util/function/LongSupplier;

    invoke-interface {v0}, Ljava/util/function/LongSupplier;->getAsLong()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/lunaris/dolby/info/PlaybackReader;->snapAt:J

    .line 244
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
