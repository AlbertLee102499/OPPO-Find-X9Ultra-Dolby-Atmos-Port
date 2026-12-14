.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

.field public final synthetic f$1:Landroid/hardware/Sensor;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController$3;Landroid/hardware/Sensor;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/Sensor;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda0;->f$1:Landroid/hardware/Sensor;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->lambda$onDynamicSensorConnected$0$org-lunaris-dolby-headtrack-HeadTrackController$3(Landroid/hardware/Sensor;)V

    return-void
.end method
