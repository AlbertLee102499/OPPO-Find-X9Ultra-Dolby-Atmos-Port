.class Lorg/lunaris/dolby/info/AudioInfo$2;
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

    .line 160
    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo$2;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 161
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo$2;->this$0:Lorg/lunaris/dolby/info/AudioInfo;

    const-wide/16 p1, 0x0

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/info/AudioInfo;->-$$Nest$mkick(Lorg/lunaris/dolby/info/AudioInfo;J)V

    return-void
.end method
