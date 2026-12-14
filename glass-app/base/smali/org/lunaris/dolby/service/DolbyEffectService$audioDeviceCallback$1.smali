.class public final Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;
.super Landroid/media/AudioDeviceCallback;
.source "DolbyEffectService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/service/DolbyEffectService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDolbyEffectService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DolbyEffectService.kt\norg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,417:1\n11705#2:418\n12052#2,3:419\n11705#2:422\n12052#2,3:423\n14060#2,2:426\n*S KotlinDebug\n*F\n+ 1 DolbyEffectService.kt\norg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1\n*L\n83#1:418\n83#1:419,3\n88#1:422\n88#1:423,3\n90#1:426,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001b\u0010\u0002\u001a\u00020\u00032\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007J\u001b\u0010\u0008\u001a\u00020\u00032\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "org/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1",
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
.field final synthetic this$0:Lorg/lunaris/dolby/service/DolbyEffectService;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V
    .registers 2

    iput-object p1, p0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    .line 81
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .registers 6

    const-string v0, "addedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 418
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 419
    array-length v1, p1

    const/4 v2, 0x0

    :goto_f
    if-ge v2, v1, :cond_1d

    aget-object v3, p1, v2

    .line 83
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v3

    .line 420
    invoke-interface {v0, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    .line 421
    :cond_1d
    check-cast v0, Ljava/util/List;

    .line 418
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Devices added: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 83
    const-string v0, "DolbyEffectService"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    # invokes: Lorg/lunaris/dolby/service/DolbyEffectService;->handleDeviceChange()V
    invoke-static {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$handleDeviceChange(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .registers 10

    const-string v0, "removedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 422
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 423
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_1e

    aget-object v4, p1, v3

    .line 88
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v4

    .line 424
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    .line 425
    :cond_1e
    check-cast v0, Ljava/util/List;

    .line 422
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Devices removed: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 88
    const-string v1, "DolbyEffectService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    # invokes: Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z
    invoke-static {v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$isDeviceStateMemoryEnabled(Lorg/lunaris/dolby/service/DolbyEffectService;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 90
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    .line 426
    array-length v1, p1

    :goto_3f
    if-ge v2, v1, :cond_71

    aget-object v3, p1, v2

    .line 91
    # getter for: Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;
    invoke-static {v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$getDeviceStateManager$p(Lorg/lunaris/dolby/service/DolbyEffectService;)Lorg/lunaris/dolby/data/DeviceStateManager;

    move-result-object v4

    const-string v5, "deviceStateManager"

    const/4 v6, 0x0

    if-nez v4, :cond_50

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v6

    .line 92
    :cond_50
    # getter for: Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;
    invoke-static {v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$getDeviceStateManager$p(Lorg/lunaris/dolby/service/DolbyEffectService;)Lorg/lunaris/dolby/data/DeviceStateManager;

    move-result-object v7

    if-nez v7, :cond_5a

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v7, v6

    :cond_5a
    invoke-virtual {v7, v3}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v3

    .line 93
    # getter for: Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;
    invoke-static {v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$getRepository$p(Lorg/lunaris/dolby/service/DolbyEffectService;)Lorg/lunaris/dolby/data/DolbyRepository;

    move-result-object v5

    if-nez v5, :cond_6a

    const-string v5, "repository"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_6b

    :cond_6a
    move-object v6, v5

    .line 91
    :goto_6b
    invoke-virtual {v4, v3, v6}, Lorg/lunaris/dolby/data/DeviceStateManager;->saveSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3f

    .line 97
    :cond_71
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;->this$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    # invokes: Lorg/lunaris/dolby/service/DolbyEffectService;->handleDeviceChange()V
    invoke-static {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->access$handleDeviceChange(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    return-void
.end method
