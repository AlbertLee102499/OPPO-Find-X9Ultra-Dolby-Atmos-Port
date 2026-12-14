.class Lorg/lunaris/dolby/headtrack/HeadTrackController$4;
.super Ljava/lang/Object;
.source "HeadTrackController.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackController;->registerLifecycle()V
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

    .line 209
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 3

    .line 216
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$fputactivityResumed(Lorg/lunaris/dolby/headtrack/HeadTrackController;Z)V

    .line 217
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mupdateLiveSession(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 3

    .line 211
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$fputactivityResumed(Lorg/lunaris/dolby/headtrack/HeadTrackController;Z)V

    .line 212
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    .line 213
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;->this$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->-$$Nest$mupdateLiveSession(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method
