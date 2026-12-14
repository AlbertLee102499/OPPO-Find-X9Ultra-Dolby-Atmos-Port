.class public final Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;
.super Landroid/media/AudioDeviceCallback;
.source "DolbyActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/DolbyActivity;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001b\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007J\u001b\u0010\u0008\u001a\u00020\u00032\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "org/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1",
        "Landroid/media/AudioDeviceCallback;",
        "onAudioDevicesAdded",
        "",
        "addedDevices",
        "",
        "Landroid/media/AudioDeviceInfo;",
        "([Landroid/media/AudioDeviceInfo;)V",
        "onAudioDevicesRemoved",
        "removedDevices",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/ui/DolbyActivity;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 2

    iput-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    .line 40
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method

.method static final onAudioDevicesAdded$lambda$0(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 1

    .line 45
    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getDolbyViewModel(Lorg/lunaris/dolby/ui/DolbyActivity;)Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->updateSpeakerState()V

    return-void
.end method

.method static final onAudioDevicesRemoved$lambda$1(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 1

    .line 54
    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getDolbyViewModel(Lorg/lunaris/dolby/ui/DolbyActivity;)Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->updateSpeakerState()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .registers 4

    const-string v0, "addedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # getter for: Lorg/lunaris/dolby/ui/DolbyActivity;->isActivityActive:Z
    invoke-static {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$isActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 43
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Audio device added"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # getter for: Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getHandler$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_26
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .registers 4

    const-string v0, "removedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # getter for: Lorg/lunaris/dolby/ui/DolbyActivity;->isActivityActive:Z
    invoke-static {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$isActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Z

    move-result p1

    if-eqz p1, :cond_26

    .line 52
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Audio device removed"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # getter for: Lorg/lunaris/dolby/ui/DolbyActivity;->handler:Landroid/os/Handler;
    invoke-static {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getHandler$p(Lorg/lunaris/dolby/ui/DolbyActivity;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    new-instance v0, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/ui/DolbyActivity$audioDeviceCallback$1$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_26
    return-void
.end method
