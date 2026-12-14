.class Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;
.super Ljava/lang/Object;
.source "HeadTrackPageView.java"

# interfaces
.implements Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildHeroCard(Landroid/content/Context;)V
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

    .line 269
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSimEulerChanged(FFF)V
    .registers 6

    .line 272
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0, p1, p2, p3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$mupdateAngles(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;FFF)V

    .line 273
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$misSimulating(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z

    move-result v0

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetdriveHeadsetAudio(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 274
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 275
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgetctrl(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Lorg/lunaris/dolby/headtrack/HeadTrackController;

    move-result-object p1

    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F

    move-result-object p2

    const/4 p3, 0x0

    aget p2, p2, p3

    iget-object p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F

    move-result-object p3

    const/4 v0, 0x1

    aget p3, p3, v0

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F

    move-result-object v0

    const/4 v1, 0x2

    aget v0, v0, v1

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F

    move-result-object p0

    const/4 v1, 0x3

    aget p0, p0, v1

    invoke-virtual {p1, p2, p3, v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pushSimulatedPose(FFFF)V

    :cond_4b
    return-void
.end method

.method public onSpeakerSelected(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V
    .registers 3

    .line 281
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {v0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$fputselectedSpeaker(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V

    .line 282
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$mapplyHeadsetDrive(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    .line 283
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$mupdateStageHint(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    return-void
.end method
