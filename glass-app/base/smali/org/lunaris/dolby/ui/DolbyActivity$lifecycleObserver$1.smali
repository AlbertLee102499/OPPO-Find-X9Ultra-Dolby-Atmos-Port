.class public final Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;
.super Ljava/lang/Object;
.source "DolbyActivity.kt"

# interfaces
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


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
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0006*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u000b"
    }
    d2 = {
        "org/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1",
        "Landroidx/lifecycle/DefaultLifecycleObserver;",
        "onCreate",
        "",
        "owner",
        "Landroidx/lifecycle/LifecycleOwner;",
        "onStart",
        "onResume",
        "onPause",
        "onStop",
        "onDestroy",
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

    iput-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 3

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onCreate(Landroidx/lifecycle/LifecycleOwner;)V

    .line 64
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string p1, "DolbyActivity"

    const-string v0, "Lifecycle: onCreate"

    invoke-virtual {p0, p1, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 96
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onDestroy(Landroidx/lifecycle/LifecycleOwner;)V

    .line 97
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Lifecycle: onDestroy"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->cleanupResources()V
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$cleanupResources(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    return-void
.end method

.method public onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 3

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onPause(Landroidx/lifecycle/LifecycleOwner;)V

    .line 83
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string p1, "DolbyActivity"

    const-string v0, "Lifecycle: onPause"

    invoke-virtual {p0, p1, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 76
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onResume(Landroidx/lifecycle/LifecycleOwner;)V

    .line 77
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Lifecycle: onResume"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getDolbyViewModel(Lorg/lunaris/dolby/ui/DolbyActivity;)Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->updateSpeakerState()V

    return-void
.end method

.method public onStart(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onStart(Landroidx/lifecycle/LifecycleOwner;)V

    .line 69
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Lifecycle: onStart"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$setActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;Z)V

    .line 71
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->registerAudioCallback()V
    invoke-static {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$registerAudioCallback(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    .line 72
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->getDolbyViewModel()Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$getDolbyViewModel(Lorg/lunaris/dolby/ui/DolbyActivity;)Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;->loadSettings()V

    return-void
.end method

.method public onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .registers 4

    const-string v0, "owner"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-super {p0, p1}, Landroidx/lifecycle/DefaultLifecycleObserver;->onStop(Landroidx/lifecycle/LifecycleOwner;)V

    .line 88
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyActivity"

    const-string v1, "Lifecycle: onStop"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$setActivityActive$p(Lorg/lunaris/dolby/ui/DolbyActivity;Z)V

    .line 90
    iget-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    invoke-virtual {p1}, Lorg/lunaris/dolby/ui/DolbyActivity;->isChangingConfigurations()Z

    move-result p1

    if-nez p1, :cond_24

    .line 91
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$lifecycleObserver$1;->this$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    # invokes: Lorg/lunaris/dolby/ui/DolbyActivity;->unregisterAudioCallback()V
    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->access$unregisterAudioCallback(Lorg/lunaris/dolby/ui/DolbyActivity;)V

    :cond_24
    return-void
.end method
