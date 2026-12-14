.class Lorg/lunaris/dolby/headtrack/HeadTrackController$2;
.super Ljava/lang/Object;
.source "HeadTrackController.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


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

    .line 155
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 5

    if-eqz p1, :cond_24

    .line 158
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    if-eqz v0, :cond_24

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    array-length v0, v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_d

    goto :goto_24

    .line 159
    :cond_d
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$2;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x2

    aget p1, p1, v2

    const v2, 0x3eb851ec    # 0.36f

    invoke-static {p0, v0, v1, p1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mapplyHeadTrackerSample(Lorg/lunaris/dolby/headtrack/HeadTrackController;FFFF)V

    :cond_24
    :goto_24
    return-void
.end method
