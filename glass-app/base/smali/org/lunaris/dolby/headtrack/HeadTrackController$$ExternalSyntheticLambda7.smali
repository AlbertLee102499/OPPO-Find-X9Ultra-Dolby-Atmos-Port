.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;->f$1:I

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$refreshAudioAndSpatialAsync$20$org-lunaris-dolby-headtrack-HeadTrackController(I)V

    return-void
.end method
