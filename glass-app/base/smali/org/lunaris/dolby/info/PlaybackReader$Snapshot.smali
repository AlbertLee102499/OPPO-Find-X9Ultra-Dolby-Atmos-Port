.class public final Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;
.super Ljava/lang/Object;
.source "PlaybackReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/PlaybackReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final format:Lorg/lunaris/dolby/info/PlaybackFormat;

.field public final playing:Lorg/lunaris/dolby/info/AudioDump$Playing;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->playing:Lorg/lunaris/dolby/info/AudioDump$Playing;

    .line 35
    iput-object p2, p0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->format:Lorg/lunaris/dolby/info/PlaybackFormat;

    return-void
.end method
