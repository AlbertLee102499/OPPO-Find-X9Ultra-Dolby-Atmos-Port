.class Lorg/lunaris/dolby/headtrack/HeadTrackController$3;
.super Landroid/hardware/SensorManager$DynamicSensorCallback;
.source "HeadTrackController.java"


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

    .line 166
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-direct {p0}, Landroid/hardware/SensorManager$DynamicSensorCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onDynamicSensorConnected$0$org-lunaris-dolby-headtrack-HeadTrackController$3(Landroid/hardware/Sensor;)V
    .registers 4

    .line 171
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {p1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object p1

    goto :goto_f

    :cond_d
    const-string p1, ""

    :goto_f
    invoke-static {v0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mupdateSensorName(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V

    .line 172
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    .line 173
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mupdateLiveSession(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    return-void
.end method

.method synthetic lambda$onDynamicSensorDisconnected$1$org-lunaris-dolby-headtrack-HeadTrackController$3()V
    .registers 3

    .line 182
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mstopSensor(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    .line 183
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    const-string v1, ""

    invoke-static {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mupdateSensorName(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V

    .line 184
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    return-void
.end method

.method public onDynamicSensorConnected(Landroid/hardware/Sensor;)V
    .registers 4

    if-eqz p1, :cond_18

    .line 169
    invoke-virtual {p1}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0x25

    if-ne v0, v1, :cond_18

    .line 170
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$fgetmain(Lorg/lunaris/dolby/headtrack/HeadTrackController;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController$3;Landroid/hardware/Sensor;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_18
    return-void
.end method

.method public onDynamicSensorDisconnected(Landroid/hardware/Sensor;)V
    .registers 3

    if-eqz p1, :cond_18

    .line 180
    invoke-virtual {p1}, Landroid/hardware/Sensor;->getType()I

    move-result p1

    const/16 v0, 0x25

    if-ne p1, v0, :cond_18

    .line 181
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$fgetmain(Lorg/lunaris/dolby/headtrack/HeadTrackController;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController$3;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_18
    return-void
.end method
