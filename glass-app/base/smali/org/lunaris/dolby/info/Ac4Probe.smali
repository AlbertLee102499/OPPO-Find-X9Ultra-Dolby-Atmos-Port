.class public final Lorg/lunaris/dolby/info/Ac4Probe;
.super Ljava/lang/Object;
.source "Ac4Probe.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/Ac4Probe$Asker;
    }
.end annotation


# instance fields
.field private answer:Ljava/lang/String;

.field private at:J

.field private key:Ljava/lang/String;

.field private final ttl:J


# direct methods
.method public constructor <init>(J)V
    .registers 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-wide p1, p0, Lorg/lunaris/dolby/info/Ac4Probe;->ttl:J

    return-void
.end method

.method public static probedCodec(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 47
    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 48
    const-string v1, ".secure"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x7

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 49
    :cond_1c
    const-string v1, "c2.dolby.ac4.decoder"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    const-string v1, "omx.dolby.ac4.decoder"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2d

    goto :goto_2e

    :cond_2d
    return v0

    :cond_2e
    :goto_2e
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public declared-synchronized answer()Ljava/lang/String;
    .registers 2

    monitor-enter p0

    .line 30
    :try_start_1
    iget-object v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized filter(Ljava/util/List;Ljava/lang/String;JLorg/lunaris/dolby/info/Ac4Probe$Asker;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "J",
            "Lorg/lunaris/dolby/info/Ac4Probe$Asker;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 59
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 65
    iget-object v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->key:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-wide v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->at:J

    sub-long v0, p3, v0

    iget-wide v2, p0, Lorg/lunaris/dolby/info/Ac4Probe;->ttl:J
    :try_end_29
    .catchall {:try_start_1 .. :try_end_29} :catchall_50

    cmp-long v0, v0, v2

    if-ltz v0, :cond_3c

    .line 67
    :cond_2d
    :try_start_2d
    invoke-interface {p5}, Lorg/lunaris/dolby/info/Ac4Probe$Asker;->ask()Ljava/lang/String;

    move-result-object p5

    iput-object p5, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_33} :catch_34
    .catchall {:try_start_2d .. :try_end_33} :catchall_50

    goto :goto_38

    .line 69
    :catch_34
    :try_start_34
    const-string p5, ""

    iput-object p5, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;

    .line 71
    :goto_38
    iput-object p2, p0, Lorg/lunaris/dolby/info/Ac4Probe;->key:Ljava/lang/String;

    .line 72
    iput-wide p3, p0, Lorg/lunaris/dolby/info/Ac4Probe;->at:J

    .line 74
    :cond_3c
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object p1, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;

    invoke-static {p2, p1}, Lorg/lunaris/dolby/info/AudioDump;->dropIdleAc4(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1
    :try_end_47
    .catchall {:try_start_34 .. :try_end_47} :catchall_50

    monitor-exit p0

    return-object p1

    :cond_49
    const/4 p2, 0x0

    .line 61
    :try_start_4a
    iput-object p2, p0, Lorg/lunaris/dolby/info/Ac4Probe;->key:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;
    :try_end_4e
    .catchall {:try_start_4a .. :try_end_4e} :catchall_50

    .line 63
    monitor-exit p0

    return-object p1

    :catchall_50
    move-exception p1

    :try_start_51
    monitor-exit p0
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    throw p1
.end method

.method public declared-synchronized reset()V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 35
    :try_start_2
    iput-object v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->key:Ljava/lang/String;

    .line 36
    iput-object v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->answer:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lorg/lunaris/dolby/info/Ac4Probe;->at:J
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_c

    .line 38
    monitor-exit p0

    return-void

    :catchall_c
    move-exception v0

    :try_start_d
    monitor-exit p0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v0
.end method
