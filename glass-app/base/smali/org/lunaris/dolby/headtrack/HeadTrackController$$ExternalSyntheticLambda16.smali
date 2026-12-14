.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/media/Spatializer$OnHeadTrackerAvailableListener;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda16;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    return-void
.end method


# virtual methods
.method public final onHeadTrackerAvailableChanged(Landroid/media/Spatializer;Z)V
    .registers 3

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda16;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$registerSystemCallbacks$5$org-lunaris-dolby-headtrack-HeadTrackController(Landroid/media/Spatializer;Z)V

    return-void
.end method
