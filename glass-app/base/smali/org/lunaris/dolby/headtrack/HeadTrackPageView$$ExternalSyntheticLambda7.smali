.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

.field public final synthetic f$1:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

.field public final synthetic f$2:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$1:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iput-object p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$2:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;

    return-void
.end method


# virtual methods
.method public final onChanged(Z)V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$1:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;->f$2:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;

    invoke-virtual {v0, v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->lambda$makeSwitchRow$12$org-lunaris-dolby-headtrack-HeadTrackPageView(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;Z)V

    return-void
.end method
