.class Lorg/lunaris/dolby/headtrack/HeadTrackController$1;
.super Ljava/lang/Object;
.source "HeadTrackController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 148
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 150
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$fgetpolling(Lorg/lunaris/dolby/headtrack/HeadTrackController;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 151
    :cond_9
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mrefreshAudioAndSpatialAsync(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    return-void
.end method
