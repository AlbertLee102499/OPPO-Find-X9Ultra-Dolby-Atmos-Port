.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackController$3;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;->lambda$onDynamicSensorDisconnected$1$org-lunaris-dolby-headtrack-HeadTrackController$3()V

    return-void
.end method
