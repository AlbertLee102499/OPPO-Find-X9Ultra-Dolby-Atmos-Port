.class Lorg/lunaris/dolby/headtrack/HeadTrackController$5;
.super Ljava/lang/Object;
.source "HeadTrackController.java"

# interfaces
.implements Landroid/media/Spatializer$OnSpatializerStateChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackController;->registerSystemCallbacks()V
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

    .line 239
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$5;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSpatializerAvailableChanged(Landroid/media/Spatializer;Z)V
    .registers 3

    .line 244
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$5;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    return-void
.end method

.method public onSpatializerEnabledChanged(Landroid/media/Spatializer;Z)V
    .registers 3

    .line 241
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$5;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    return-void
.end method
