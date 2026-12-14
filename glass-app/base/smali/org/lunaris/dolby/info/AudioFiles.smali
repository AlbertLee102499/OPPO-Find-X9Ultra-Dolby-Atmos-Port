.class public final Lorg/lunaris/dolby/info/AudioFiles;
.super Ljava/lang/Object;
.source "AudioFiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/AudioFiles$Entry;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static moving(Lorg/lunaris/dolby/info/AudioFiles$Entry;Ljava/util/List;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;)Z"
        }
    .end annotation

    .line 71
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    .line 72
    invoke-virtual {v0}, Lorg/lunaris/dolby/info/AudioFiles$Entry;->key()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lorg/lunaris/dolby/info/AudioFiles$Entry;->key()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-wide v2, v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pos:J

    iget-wide p0, p0, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pos:J

    cmp-long p0, v2, p0

    if-eqz p0, :cond_29

    const/4 p0, 0x1

    return p0

    :cond_29
    return v1
.end method

.method public static parse(Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;"
        }
    .end annotation

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_58

    aget-object v4, p0, v3

    .line 22
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 23
    array-length v5, v4

    const/4 v6, 0x5

    if-eq v5, v6, :cond_21

    goto :goto_55

    .line 25
    :cond_21
    :try_start_21
    new-instance v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    invoke-direct {v5}, Lorg/lunaris/dolby/info/AudioFiles$Entry;-><init>()V

    .line 26
    aget-object v6, v4, v2

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    const/4 v6, 0x1

    .line 27
    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->fd:I

    const/4 v6, 0x2

    .line 28
    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    const/4 v6, 0x3

    .line 29
    aget-object v6, v4, v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    const/4 v6, 0x4

    .line 30
    aget-object v4, v4, v6

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    iput-wide v6, v5, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pos:J

    .line 31
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_55
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_55} :catch_55

    :catch_55
    :goto_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    :cond_58
    return-object v0
.end method

.method public static pick(Ljava/util/List;Ljava/util/List;II)Lorg/lunaris/dolby/info/AudioFiles$Entry;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;II)",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;"
        }
    .end annotation

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_e
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    .line 50
    iget v3, v2, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    if-ne v3, p2, :cond_22

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_22
    if-lez p3, :cond_e

    .line 51
    iget v3, v2, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    if-ne v3, p3, :cond_e

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 54
    :cond_2c
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 55
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_35
    :goto_35
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_51

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    invoke-static {p3, p1}, Lorg/lunaris/dolby/info/AudioFiles;->moving(Lorg/lunaris/dolby/info/AudioFiles$Entry;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_35

    iget-wide v2, p3, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_35

    .line 56
    :cond_51
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_55
    :goto_55
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_71

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    invoke-static {p3, p1}, Lorg/lunaris/dolby/info/AudioFiles;->moving(Lorg/lunaris/dolby/info/AudioFiles$Entry;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_55

    iget-wide v2, p3, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p0, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 57
    :cond_71
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p1

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-ne p1, p3, :cond_b6

    .line 58
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    .line 59
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_8b
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9e

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    iget-wide v2, v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    cmp-long v2, v2, p0

    if-nez v2, :cond_8b

    return-object v0

    .line 60
    :cond_9e
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_a2
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    iget-wide v1, v0, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    cmp-long v1, v1, p0

    if-nez v1, :cond_a2

    return-object v0

    :cond_b5
    return-object p2

    .line 63
    :cond_b6
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result p0

    if-le p0, p3, :cond_bd

    return-object p2

    .line 66
    :cond_bd
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_c8

    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioFiles;->single(Ljava/util/List;)Lorg/lunaris/dolby/info/AudioFiles$Entry;

    move-result-object p0

    return-object p0

    .line 67
    :cond_c8
    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioFiles;->single(Ljava/util/List;)Lorg/lunaris/dolby/info/AudioFiles$Entry;

    move-result-object p0

    return-object p0
.end method

.method private static single(Ljava/util/List;)Lorg/lunaris/dolby/info/AudioFiles$Entry;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;",
            ">;)",
            "Lorg/lunaris/dolby/info/AudioFiles$Entry;"
        }
    .end annotation

    .line 78
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 79
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    iget-wide v2, v2, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 80
    :cond_1f
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_34

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_34

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/info/AudioFiles$Entry;

    return-object p0

    :cond_34
    const/4 p0, 0x0

    return-object p0
.end method
