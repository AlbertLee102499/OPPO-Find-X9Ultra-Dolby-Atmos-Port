.class public final Lorg/lunaris/dolby/service/DolbyEffectService$Companion;
.super Ljava/lang/Object;
.source "DolbyEffectService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/service/DolbyEffectService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\u000e\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0011J\"\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0008\u0002\u0010\u0014\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0015\u001a\u00020\u0016J\u001e\u0010\u0017\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0018\u001a\u00020\u00162\u0006\u0010\u0014\u001a\u00020\u0005J\u0016\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u0005J(\u0010\u001a\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u001d\u001a\u00020\u00162\u0006\u0010\u0015\u001a\u00020\u0016H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lorg/lunaris/dolby/service/DolbyEffectService$Companion;",
        "",
        "<init>",
        "()V",
        "ACTION_SET_ENABLED",
        "",
        "ACTION_TOGGLE",
        "ACTION_REAPPLY",
        "TAG",
        "NOTIFICATION_CHANNEL",
        "NOTIFICATION_ID",
        "",
        "SNAPSHOT_SAVE_DELAY_MS",
        "",
        "start",
        "",
        "context",
        "Landroid/content/Context;",
        "stop",
        "ensureRunning",
        "reason",
        "retryOnFailure",
        "",
        "setEnabled",
        "enabled",
        "toggle",
        "startCommand",
        "intent",
        "Landroid/content/Intent;",
        "foreground",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 343
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;-><init>()V

    return-void
.end method

.method public static synthetic ensureRunning$default(Lorg/lunaris/dolby/service/DolbyEffectService$Companion;Landroid/content/Context;Ljava/lang/String;ZILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_6

    .line 363
    const-string p2, "ensure"

    :cond_6
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_b

    const/4 p3, 0x1

    .line 361
    :cond_b
    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private final startCommand(Landroid/content/Context;Landroid/content/Intent;ZZ)V
    .registers 5

    invoke-static {p1, p3}, Lorg/lunaris/dolby/info/AudioInfo;->keep(Landroid/content/Context;Z)Z

    move-result p3

    .line 399
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    if-eqz p3, :cond_e

    .line 402
    :try_start_a
    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->startForegroundService(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    .line 404
    :cond_e
    invoke-virtual {p0, p2}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    .line 407
    const-string p2, "Unable to start Dolby effect service"

    check-cast p1, Ljava/lang/Throwable;

    const-string p3, "DolbyEffectService"

    invoke-static {p3, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz p4, :cond_28

    .line 411
    sget-object p1, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 p2, 0x5dc

    invoke-virtual {p1, p0, p2, p3}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->schedule(Landroid/content/Context;J)V

    :cond_28
    return-void
.end method


# virtual methods
.method public final ensureRunning(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 368
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/lunaris/dolby/service/DolbyEffectService;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 369
    const-string v2, "org.lunaris.dolby.action.REAPPLY"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 370
    invoke-virtual {v1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    const-string v0, "putExtra(...)"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 371
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {v0, p1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    .line 366
    invoke-direct {p0, p1, p2, v0, p3}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->startCommand(Landroid/content/Context;Landroid/content/Intent;ZZ)V

    return-void
.end method

.method public final setEnabled(Landroid/content/Context;ZLjava/lang/String;)V
    .registers 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 379
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/lunaris/dolby/service/DolbyEffectService;

    invoke-direct {v1, p1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 380
    const-string v2, "org.lunaris.dolby.action.SET_ENABLED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 381
    const-string v2, "enabled"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v1

    .line 382
    invoke-virtual {v1, v0, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p3

    const-string v0, "putExtra(...)"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    if-nez p2, :cond_34

    .line 383
    sget-object p2, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {p2, p1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_32

    goto :goto_34

    :cond_32
    const/4 p2, 0x0

    goto :goto_35

    :cond_34
    :goto_34
    move p2, v0

    .line 377
    :goto_35
    invoke-direct {p0, p1, p3, p2, v0}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->startCommand(Landroid/content/Context;Landroid/content/Intent;ZZ)V

    return-void
.end method

.method public final start(Landroid/content/Context;)V
    .registers 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x4

    const/4 v6, 0x0

    .line 354
    const-string v3, "legacy-start"

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning$default(Lorg/lunaris/dolby/service/DolbyEffectService$Companion;Landroid/content/Context;Ljava/lang/String;ZILjava/lang/Object;)V

    return-void
.end method

.method public final stop(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 358
    const-string v1, "legacy-stop"

    invoke-virtual {p0, p1, v0, v1}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->setEnabled(Landroid/content/Context;ZLjava/lang/String;)V

    return-void
.end method

.method public final toggle(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reason"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 389
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {v0, p1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 390
    invoke-virtual {p0, p1, v0, p2}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->setEnabled(Landroid/content/Context;ZLjava/lang/String;)V

    return-void
.end method
