.class Lorg/lunaris/dolby/info/AudioInfo$1;
.super Landroid/media/AudioManager$AudioPlaybackCallback;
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

    .line 176
    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo$1;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-direct {p0}, Landroid/media/AudioManager$AudioPlaybackCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onPlaybackConfigChanged(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 178
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo$1;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$mupdate(Lorg/lunaris/dolby/info/AudioInfo;Ljava/util/List;)V

    return-void
.end method
