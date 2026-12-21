.class Lorg/lunaris/dolby/info/AudioInfo$3;
.super Landroid/content/BroadcastReceiver;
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

    .line 189
    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo$3;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 190
    iget-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo$3;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-static {p1}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$mattachSessions(Lorg/lunaris/dolby/info/AudioInfo;)V

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo$3;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    const-wide/16 p1, 0x0

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$mkick(Lorg/lunaris/dolby/info/AudioInfo;J)V

    return-void
.end method
