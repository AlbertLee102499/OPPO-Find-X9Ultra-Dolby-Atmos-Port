.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;->f$0:Lorg/lunaris/dolby/headtrack/HeadTrackPageView;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;->f$1:I

    invoke-virtual {v0, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->lambda$buildControlCard$7$org-lunaris-dolby-headtrack-HeadTrackPageView(ILandroid/view/View;)V

    return-void
.end method
