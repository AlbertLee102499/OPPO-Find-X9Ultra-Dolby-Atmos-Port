.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$fetchSensorNameOnceAsync$12$org-lunaris-dolby-headtrack-HeadTrackController(Ljava/lang/String;)V

    return-void
.end method
