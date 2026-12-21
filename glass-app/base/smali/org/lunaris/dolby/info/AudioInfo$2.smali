.class Lorg/lunaris/dolby/info/AudioInfo$2;
.super Landroid/media/session/MediaController$Callback;
.source "AudioInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/AudioInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/info/AudioInfo;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/info/AudioInfo;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo$2;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-direct {p0}, Landroid/media/session/MediaController$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackStateChanged(Landroid/media/session/PlaybackState;)V
    .registers 2

    .line 185
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo$2;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$msessionsChanged(Lorg/lunaris/dolby/info/AudioInfo;)V

    return-void
.end method

.method public onSessionDestroyed()V
    .registers 1

    .line 186
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo$2;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$msessionsChanged(Lorg/lunaris/dolby/info/AudioInfo;)V

    return-void
.end method
