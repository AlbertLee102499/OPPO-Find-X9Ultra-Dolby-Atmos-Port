.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/lunaris/dolby/headtrack/SpatialStatus;

.field public final synthetic f$3:J

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;ILorg/lunaris/dolby/headtrack/SpatialStatus;JLjava/lang/String;Z)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$1:I

    iput-object p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$2:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iput-wide p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$3:J

    iput-object p6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iput-boolean p7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$5:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$1:I

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$2:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iget-wide v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$3:J

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iget-boolean v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;->f$5:Z

    invoke-virtual/range {v0 .. v6}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$refreshAudioAndSpatialAsync$19$org-lunaris-dolby-headtrack-HeadTrackController(ILorg/lunaris/dolby/headtrack/SpatialStatus;JLjava/lang/String;Z)V

    return-void
.end method
