.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field public final synthetic f$1:Lorg/lunaris/dolby/headtrack/SpatialStatus;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Lorg/lunaris/dolby/headtrack/SpatialStatus;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$1:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iput-boolean p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$1:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;->f$2:Z

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$refreshSpatialStatusAsync$17$org-lunaris-dolby-headtrack-HeadTrackController(Lorg/lunaris/dolby/headtrack/SpatialStatus;Z)V

    return-void
.end method
