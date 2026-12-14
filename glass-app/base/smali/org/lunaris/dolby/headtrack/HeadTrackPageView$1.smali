.class Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;
.super Ljava/lang/Object;
.source "HeadTrackPageView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 58
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetcalPanelOpen(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z

    move-result v0

    if-eqz v0, :cond_3c

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)I

    move-result v0

    if-gtz v0, :cond_11

    goto :goto_3c

    .line 59
    :cond_11
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fputcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;I)V

    .line 60
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)I

    move-result v0

    if-lez v0, :cond_37

    .line 61
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->performHapticFeedback(I)Z

    .line 62
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$mupdateCalibrationPanelUi(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    .line 63
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 65
    :cond_37
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$mbeginCalibrationCaptureNow(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    :cond_3c
    :goto_3c
    return-void
.end method
