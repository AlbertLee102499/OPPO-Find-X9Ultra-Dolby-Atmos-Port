.class Lorg/lunaris/dolby/info/PlaybackReader$1;
.super Ljava/lang/Object;
.source "PlaybackReader.java"

# interfaces
.implements Lorg/lunaris/dolby/info/PlaybackReader$Backend;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/PlaybackReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public read(Lorg/lunaris/dolby/info/AudioFiles$Entry;)Lorg/lunaris/dolby/info/AudioText$Source;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    iget p0, p1, Lorg/lunaris/dolby/info/AudioFiles$Entry;->pid:I

    iget v0, p1, Lorg/lunaris/dolby/info/AudioFiles$Entry;->fd:I

    iget-wide v1, p1, Lorg/lunaris/dolby/info/AudioFiles$Entry;->inode:J

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "open "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object p0

    .line 48
    :try_start_26
    iget-object v0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;
    :try_end_28
    .catchall {:try_start_26 .. :try_end_28} :catchall_3f

    if-nez v0, :cond_31

    .line 51
    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;

    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->close(Ljava/io/FileDescriptor;)V

    const/4 p0, 0x0

    return-object p0

    .line 49
    :cond_31
    :try_start_31
    iget-object v0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;

    iget-wide v1, p1, Lorg/lunaris/dolby/info/AudioFiles$Entry;->size:J

    invoke-static {v0, v1, v2}, Lorg/lunaris/dolby/info/PlaybackSources;->read(Ljava/io/FileDescriptor;J)Lorg/lunaris/dolby/info/AudioText$Source;

    move-result-object p1
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_3f

    .line 51
    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;

    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->close(Ljava/io/FileDescriptor;)V

    return-object p1

    :catchall_3f
    move-exception p1

    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;

    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->close(Ljava/io/FileDescriptor;)V

    .line 52
    throw p1
.end method

.method public text(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    invoke-static {p1}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object p0

    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    return-object p0
.end method
