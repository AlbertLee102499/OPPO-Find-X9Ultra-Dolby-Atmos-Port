.class Lorg/lunaris/dolby/info/PlaybackSources$1;
.super Landroid/media/MediaDataSource;
.source "PlaybackSources.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/info/PlaybackSources;->data(Ljava/io/FileDescriptor;J)Landroid/media/MediaDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fd:Ljava/io/FileDescriptor;

.field final synthetic val$size:J


# direct methods
.method constructor <init>(Ljava/io/FileDescriptor;J)V
    .registers 4

    .line 28
    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackSources$1;->val$fd:Ljava/io/FileDescriptor;

    iput-wide p2, p0, Lorg/lunaris/dolby/info/PlaybackSources$1;->val$size:J

    invoke-direct {p0}, Landroid/media/MediaDataSource;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public getSize()J
    .registers 3

    .line 38
    iget-wide v0, p0, Lorg/lunaris/dolby/info/PlaybackSources$1;->val$size:J

    return-wide v0
.end method

.method public readAt(J[BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p5, :cond_4

    const/4 p0, 0x0

    return p0

    .line 32
    :cond_4
    :try_start_4
    iget-object v0, p0, Lorg/lunaris/dolby/info/PlaybackSources$1;->val$fd:Ljava/io/FileDescriptor;

    move-wide v4, p1

    move-object v1, p3

    move v2, p4

    move v3, p5

    invoke-static/range {v0 .. v5}, Landroid/system/Os;->pread(Ljava/io/FileDescriptor;[BIIJ)I

    move-result p0
    :try_end_e
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_e} :catch_12

    if-gtz p0, :cond_11

    const/4 p0, -0x1

    :cond_11
    return p0

    :catch_12
    move-exception v0

    move-object p0, v0

    .line 35
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
