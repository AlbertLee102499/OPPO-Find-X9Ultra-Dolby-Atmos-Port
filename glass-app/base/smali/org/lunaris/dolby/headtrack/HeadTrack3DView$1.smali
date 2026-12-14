.class Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;
.super Ljava/lang/Object;
.source "HeadTrack3DView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrack3DView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrack3DView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 153
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 155
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->-$$Nest$fgetactive(Lorg/lunaris/dolby/headtrack/HeadTrack3DView;)Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 156
    :cond_9
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    .line 157
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method
