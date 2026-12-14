.class public final Lorg/lunaris/dolby/tile/DolbyTileService;
.super Landroid/service/quicksettings/TileService;
.source "DolbyTileService.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0004*\u0001\u0007\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0008\u0010\u000b\u001a\u00020\nH\u0016J\u0008\u0010\u000c\u001a\u00020\nH\u0016J\u0012\u0010\r\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0005H\u0002J\u0008\u0010\u000f\u001a\u00020\u0010H\u0002J\u0008\u0010\u0011\u001a\u00020\nH\u0002J\u0008\u0010\u0012\u001a\u00020\nH\u0002J\u0008\u0010\u0013\u001a\u00020\nH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0008\u00a8\u0006\u0014"
    }
    d2 = {
        "Lorg/lunaris/dolby/tile/DolbyTileService;",
        "Landroid/service/quicksettings/TileService;",
        "<init>",
        "()V",
        "receiverRegistered",
        "",
        "stateReceiver",
        "org/lunaris/dolby/tile/DolbyTileService$stateReceiver$1",
        "Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;",
        "onStartListening",
        "",
        "onStopListening",
        "onClick",
        "updateTile",
        "enabled",
        "getProfileName",
        "",
        "registerStateReceiver",
        "unregisterStateReceiver",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private receiverRegistered:Z

.field private final stateReceiver:Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 19
    invoke-direct {p0}, Landroid/service/quicksettings/TileService;-><init>()V

    .line 22
    new-instance v0, Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;-><init>(Lorg/lunaris/dolby/tile/DolbyTileService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->stateReceiver:Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;

    return-void
.end method

.method private final getProfileName()Ljava/lang/String;
    .registers 6

    .line 56
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/service/DolbyStateStore;->currentProfile(Landroid/content/Context;)I

    move-result v0

    .line 57
    invoke-virtual {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lorg/lunaris/dolby/R$array;->dolby_profile_entries:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "getStringArray(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lorg/lunaris/dolby/R$array;->dolby_profile_values:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    :try_start_25
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lkotlin/collections/ArraysKt;->indexOf([Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_33

    .line 61
    aget-object v0, v1, v0

    goto :goto_39

    :cond_33
    sget v0, Lorg/lunaris/dolby/R$string;->dolby_unknown:I

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 59
    :goto_39
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_3c} :catch_3d

    return-object v0

    .line 63
    :catch_3d
    sget v0, Lorg/lunaris/dolby/R$string;->dolby_unknown:I

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 62
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object p0
.end method

.method private final registerStateReceiver()V
    .registers 5

    .line 68
    iget-boolean v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->receiverRegistered:Z

    if-eqz v0, :cond_5

    return-void

    .line 70
    :cond_5
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 71
    iget-object v1, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->stateReceiver:Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;

    check-cast v1, Landroid/content/BroadcastReceiver;

    .line 72
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "org.lunaris.dolby.action.STATE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    .line 69
    invoke-static {v0, v1, v2, v3}, Landroidx/core/content/ContextCompat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    const/4 v0, 0x1

    .line 75
    iput-boolean v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->receiverRegistered:Z

    return-void
.end method

.method private final unregisterStateReceiver()V
    .registers 2

    .line 79
    iget-boolean v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->receiverRegistered:Z

    if-nez v0, :cond_5

    return-void

    .line 81
    :cond_5
    :try_start_5
    iget-object v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->stateReceiver:Lorg/lunaris/dolby/tile/DolbyTileService$stateReceiver$1;

    check-cast v0, Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/tile/DolbyTileService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_c} :catch_c

    :catch_c
    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lorg/lunaris/dolby/tile/DolbyTileService;->receiverRegistered:Z

    return-void
.end method

.method private final updateTile(Z)V
    .registers 3

    .line 48
    invoke-virtual {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getQsTile()Landroid/service/quicksettings/Tile;

    move-result-object v0

    if-eqz v0, :cond_1a

    if-eqz p1, :cond_a

    const/4 p1, 0x2

    goto :goto_b

    :cond_a
    const/4 p1, 0x1

    .line 49
    :goto_b
    invoke-virtual {v0, p1}, Landroid/service/quicksettings/Tile;->setState(I)V

    .line 50
    invoke-direct {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->getProfileName()Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroid/service/quicksettings/Tile;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {v0}, Landroid/service/quicksettings/Tile;->updateTile()V

    :cond_1a
    return-void
.end method

.method static synthetic updateTile$default(Lorg/lunaris/dolby/tile/DolbyTileService;ZILjava/lang/Object;)V
    .registers 4

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_d

    .line 47
    sget-object p1, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object p2, p0

    check-cast p2, Landroid/content/Context;

    invoke-virtual {p1, p2}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result p1

    :cond_d
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/tile/DolbyTileService;->updateTile(Z)V

    return-void
.end method


# virtual methods
.method public onClick()V
    .registers 4

    .line 40
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onClick()V

    .line 41
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 43
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/tile/DolbyTileService;->updateTile(Z)V

    .line 44
    sget-object p0, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    const-string v2, "quick-settings"

    invoke-virtual {p0, v1, v0, v2}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->setEnabled(Landroid/content/Context;ZLjava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    .line 89
    invoke-direct {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->unregisterStateReceiver()V

    .line 90
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onDestroy()V

    return-void
.end method

.method public onStartListening()V
    .registers 4

    .line 29
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onStartListening()V

    .line 30
    invoke-direct {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->registerStateReceiver()V

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 31
    invoke-static {p0, v2, v0, v1}, Lorg/lunaris/dolby/tile/DolbyTileService;->updateTile$default(Lorg/lunaris/dolby/tile/DolbyTileService;ZILjava/lang/Object;)V

    return-void
.end method

.method public onStopListening()V
    .registers 1

    .line 35
    invoke-direct {p0}, Lorg/lunaris/dolby/tile/DolbyTileService;->unregisterStateReceiver()V

    .line 36
    invoke-super {p0}, Landroid/service/quicksettings/TileService;->onStopListening()V

    return-void
.end method
