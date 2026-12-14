.class public final synthetic Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/OutputStream;

.field public final synthetic f$1:Landroid/net/LocalSocket;


# direct methods
.method public synthetic constructor <init>(Ljava/io/OutputStream;Landroid/net/LocalSocket;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;->f$0:Ljava/io/OutputStream;

    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;->f$1:Landroid/net/LocalSocket;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;->f$0:Ljava/io/OutputStream;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;->f$1:Landroid/net/LocalSocket;

    invoke-static {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lambda$stopSpatialBridge$11(Ljava/io/OutputStream;Landroid/net/LocalSocket;)V

    return-void
.end method
