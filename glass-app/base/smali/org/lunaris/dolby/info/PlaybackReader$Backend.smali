.class public interface abstract Lorg/lunaris/dolby/info/PlaybackReader$Backend;
.super Ljava/lang/Object;
.source "PlaybackReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/PlaybackReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Backend"
.end annotation


# virtual methods
.method public abstract read(Lorg/lunaris/dolby/info/AudioFiles$Entry;)Lorg/lunaris/dolby/info/AudioText$Source;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract text(Ljava/lang/String;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
