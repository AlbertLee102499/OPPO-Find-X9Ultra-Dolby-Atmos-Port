.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field public final synthetic f$1:F

.field public final synthetic f$2:F

.field public final synthetic f$3:F


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;FFF)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$1:F

    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$2:F

    iput p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$3:F

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$1:F

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$2:F

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;->f$3:F

    invoke-virtual {v0, v1, v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$startSpatialBridge$8$org-lunaris-dolby-headtrack-HeadTrackController(FFF)V

    return-void
.end method
