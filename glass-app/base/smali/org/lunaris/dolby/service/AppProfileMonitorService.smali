.class public final Lorg/lunaris/dolby/service/AppProfileMonitorService;
.super Landroid/app/Service;
.source "AppProfileMonitorService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nAppProfileMonitorService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AppProfileMonitorService.kt\norg/lunaris/dolby/service/AppProfileMonitorService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,289:1\n1#2:290\n13225#3,2:291\n1791#3,6:293\n*S KotlinDebug\n*F\n+ 1 AppProfileMonitorService.kt\norg/lunaris/dolby/service/AppProfileMonitorService\n*L\n123#1:291,2\n240#1:293,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000i\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u001a\u0008\u0007\u0018\u0000 /2\u00020\u0001:\u0001/B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u001c\u001a\u00020\u001dH\u0016J\"\u0010\u001e\u001a\u00020\u00112\u0008\u0010\u001f\u001a\u0004\u0018\u00010 2\u0006\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u0011H\u0016J\u0008\u0010#\u001a\u00020\u001dH\u0002J\u0008\u0010$\u001a\u00020\u001dH\u0002J\u0008\u0010%\u001a\u00020\u0013H\u0002J\u0008\u0010&\u001a\u00020\u001dH\u0002J\n\u0010\'\u001a\u0004\u0018\u00010\u000fH\u0002J\u0010\u0010(\u001a\u00020\u000f2\u0006\u0010)\u001a\u00020\u0011H\u0002J\u0010\u0010*\u001a\u00020\u000f2\u0006\u0010+\u001a\u00020\u000fH\u0002J\u0014\u0010,\u001a\u0004\u0018\u00010-2\u0008\u0010\u001f\u001a\u0004\u0018\u00010 H\u0016J\u0008\u0010.\u001a\u00020\u001dH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u0016\u0010\r\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u000f0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u00020\u001aX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001b\u00a8\u00060"
    }
    d2 = {
        "Lorg/lunaris/dolby/service/AppProfileMonitorService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "handler",
        "Landroid/os/Handler;",
        "switchHandler",
        "appProfileManager",
        "Lorg/lunaris/dolby/data/AppProfileManager;",
        "dolbyRepository",
        "Lorg/lunaris/dolby/data/DolbyRepository;",
        "audioManager",
        "Landroid/media/AudioManager;",
        "lastPackageName",
        "Ljava/util/concurrent/atomic/AtomicReference;",
        "",
        "originalProfile",
        "",
        "isMonitoring",
        "",
        "pendingSwitchRunnable",
        "Ljava/lang/Runnable;",
        "hasOriginalProfile",
        "lastProfileChangeTime",
        "",
        "checkForegroundAppRunnable",
        "org/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1",
        "Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;",
        "onCreate",
        "",
        "onStartCommand",
        "intent",
        "Landroid/content/Intent;",
        "flags",
        "startId",
        "startMonitoring",
        "stopMonitoring",
        "isHeadphoneConnected",
        "checkForegroundApp",
        "getForegroundPackage",
        "getProfileName",
        "profile",
        "getAppName",
        "packageName",
        "onBind",
        "Landroid/os/IBinder;",
        "onDestroy",
        "Companion",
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
.field public static final $stable:I

.field public static final ACTION_START_MONITORING:Ljava/lang/String; = "org.lunaris.dolby.START_MONITORING"

.field public static final ACTION_STOP_MONITORING:Ljava/lang/String; = "org.lunaris.dolby.STOP_MONITORING"

.field private static final CHECK_INTERVAL:J = 0x7d0L

.field public static final Companion:Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;

.field private static final SWITCH_DELAY:J = 0x12cL

.field private static final TAG:Ljava/lang/String; = "AppProfileMonitor"


# instance fields
.field private appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

.field private audioManager:Landroid/media/AudioManager;

.field private final checkForegroundAppRunnable:Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;

.field private dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

.field private final handler:Landroid/os/Handler;

.field private hasOriginalProfile:Z

.field private isMonitoring:Z

.field private final lastPackageName:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private lastProfileChangeTime:J

.field private originalProfile:I

.field private pendingSwitchRunnable:Ljava/lang/Runnable;

.field private final switchHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$pSDEtz653cwv--d-FgBnF4frUJw(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundApp$lambda$0$1(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->Companion:Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->handler:Landroid/os/Handler;

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->switchHandler:Landroid/os/Handler;

    .line 33
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->lastPackageName:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    .line 40
    new-instance v0, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;-><init>(Lorg/lunaris/dolby/service/AppProfileMonitorService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundAppRunnable:Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;

    return-void
.end method

.method public static final synthetic access$checkForegroundApp(Lorg/lunaris/dolby/service/AppProfileMonitorService;)V
    .registers 1

    .line 26
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundApp()V

    return-void
.end method

.method public static final synthetic access$getHandler$p(Lorg/lunaris/dolby/service/AppProfileMonitorService;)Landroid/os/Handler;
    .registers 1

    .line 26
    iget-object p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method public static final synthetic access$isMonitoring$p(Lorg/lunaris/dolby/service/AppProfileMonitorService;)Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z

    return p0
.end method

.method private final checkForegroundApp()V
    .registers 9

    const-string v0, "Foreground app changed: "

    .line 140
    :try_start_2
    const-string v1, "dolby_prefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 141
    const-string v3, "app_profile_headphone_only"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 143
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isHeadphoneConnected()Z

    move-result v3

    if-nez v3, :cond_21

    .line 144
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "AppProfileMonitor"

    const-string v1, "Headphone-only mode enabled but no headphones connected, skipping profile switch"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 148
    :cond_21
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getForegroundPackage()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lorg/lunaris/dolby/fix/AppProfileSource;->pick(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2c

    goto :goto_3a

    .line 150
    :cond_2c
    iget-object v4, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->lastPackageName:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 151
    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3b

    :goto_3a
    return-void

    .line 155
    :cond_3b
    sget-object v5, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v6, "AppProfileMonitor"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " -> "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v6, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    monitor-enter p0
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5a} :catch_79

    .line 158
    :try_start_5a
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_63

    iget-object v4, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->switchHandler:Landroid/os/Handler;

    invoke-virtual {v4, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 160
    :cond_63
    new-instance v0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v2, v3, v1}, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;

    .line 208
    iget-object v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->switchHandler:Landroid/os/Handler;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_74
    .catchall {:try_start_5a .. :try_end_74} :catchall_76

    .line 157
    :try_start_74
    monitor-exit p0

    return-void

    :catchall_76
    move-exception v0

    monitor-exit p0

    throw v0
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_74 .. :try_end_79} :catch_79

    :catch_79
    move-exception p0

    .line 212
    const-string v0, "AppProfileMonitor"

    const-string v1, "Error checking foreground app"

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static final checkForegroundApp$lambda$0$1(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p3

    const-string v3, "Dolby: "

    const-string v4, "App profile active - original profile remains: "

    const-string v5, "Restoring original profile "

    const-string v6, "Already on original profile "

    const-string v7, "No original profile to restore (hasOriginal="

    const-string v8, "Switching to profile "

    .line 161
    monitor-enter p0

    const/4 v9, 0x0

    if-eqz p1, :cond_29

    .line 163
    :try_start_16
    invoke-direct {v1}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isHeadphoneConnected()Z

    move-result v10

    if-nez v10, :cond_29

    .line 164
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v2, "AppProfileMonitor"

    const-string v3, "Headphones disconnected, aborting profile switch"

    invoke-virtual {v0, v2, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_25} :catch_16d
    .catchall {:try_start_16 .. :try_end_25} :catchall_16b

    .line 203
    :try_start_25
    iput-object v9, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;
    :try_end_27
    .catchall {:try_start_25 .. :try_end_27} :catchall_17f

    .line 161
    monitor-exit p0

    return-void

    .line 168
    :cond_29
    :try_start_29
    iget-object v10, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    if-nez v10, :cond_33

    const-string v10, "appProfileManager"

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v10, v9

    :cond_33
    invoke-virtual {v10, v0}, Lorg/lunaris/dolby/data/AppProfileManager;->getAppProfile(Ljava/lang/String;)I

    move-result v10

    .line 169
    const-string v11, "app_profile_show_toasts"

    const/4 v12, 0x1

    invoke-interface {v2, v11, v12}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v11

    if-ltz v10, :cond_bb

    .line 172
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v5, "AppProfileMonitor"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 173
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->lastProfileChangeTime:J

    .line 174
    iget-object v2, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v2, :cond_6e

    const-string v2, "dolbyRepository"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v9

    :cond_6e
    invoke-virtual {v2, v10}, Lorg/lunaris/dolby/data/DolbyRepository;->setCurrentProfile(I)V

    .line 175
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v5, "AppProfileMonitor"

    iget v6, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v5, v4}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v11, :cond_168

    .line 178
    invoke-direct {v1, v10}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getProfileName(I)Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-direct {v1, v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getAppName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 180
    sget-object v10, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    .line 181
    move-object v11, v1

    check-cast v11, Landroid/content/Context;

    .line 182
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/4 v13, 0x0

    .line 180
    invoke-static/range {v10 .. v15}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V

    goto/16 :goto_168

    .line 186
    :cond_bb
    iget-boolean v3, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    if-eqz v3, :cond_140

    iget v3, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    if-ltz v3, :cond_140

    .line 187
    const-string v3, "dolby_profile"

    const-string v4, "0"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_d8

    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_d8

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_d9

    :cond_d8
    const/4 v2, 0x0

    .line 189
    :goto_d9
    iget v3, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    if-eq v2, v3, :cond_123

    .line 190
    sget-object v3, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v4, "AppProfileMonitor"

    iget v6, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " (current: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->lastProfileChangeTime:J

    .line 192
    iget-object v0, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v0, :cond_11d

    const-string v0, "dolbyRepository"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v9

    :cond_11d
    iget v2, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    invoke-virtual {v0, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->setCurrentProfile(I)V

    goto :goto_168

    .line 194
    :cond_123
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v2, "AppProfileMonitor"

    iget v3, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", no change needed"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_168

    .line 197
    :cond_140
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v2, "AppProfileMonitor"

    iget-boolean v3, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    iget v4, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ", profile="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_168
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_168} :catch_16d
    .catchall {:try_start_29 .. :try_end_168} :catchall_16b

    .line 203
    :cond_168
    :goto_168
    :try_start_168
    iput-object v9, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;
    :try_end_16a
    .catchall {:try_start_168 .. :try_end_16a} :catchall_17f

    goto :goto_178

    :catchall_16b
    move-exception v0

    goto :goto_17c

    :catch_16d
    move-exception v0

    .line 201
    :try_start_16e
    const-string v2, "AppProfileMonitor"

    const-string v3, "Error switching profile"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_177
    .catchall {:try_start_16e .. :try_end_177} :catchall_16b

    goto :goto_168

    .line 205
    :goto_178
    :try_start_178
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_17a
    .catchall {:try_start_178 .. :try_end_17a} :catchall_17f

    .line 161
    monitor-exit p0

    return-void

    .line 203
    :goto_17c
    :try_start_17c
    iput-object v9, v1, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;

    throw v0
    :try_end_17f
    .catchall {:try_start_17c .. :try_end_17f} :catchall_17f

    :catchall_17f
    move-exception v0

    .line 161
    monitor-exit p0

    throw v0
.end method

.method private final getAppName(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 249
    :try_start_0
    invoke-virtual {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    const-string v1, "getApplicationInfo(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 250
    invoke-virtual {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    return-object p1
.end method

.method private final getForegroundPackage()Ljava/lang/String;
    .registers 5

    .line 217
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.app.usage.UsageStatsManager"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/app/usage/UsageStatsManager;

    .line 218
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    sub-long v2, v0, v2

    .line 220
    invoke-virtual {p0, v2, v3, v0, v1}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object p0

    .line 221
    new-instance v0, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v0}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    const/4 v1, 0x0

    .line 225
    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v2

    if-eqz v2, :cond_34

    .line 226
    invoke-virtual {p0, v0}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 227
    invoke-virtual {v0}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1f

    .line 228
    invoke-virtual {v0}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v1

    goto :goto_1f

    :cond_34
    return-object v1
.end method

.method private final getProfileName(I)Ljava/lang/String;
    .registers 7

    .line 236
    const-string v0, "Unknown"

    invoke-virtual {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lorg/lunaris/dolby/R$array;->dolby_profile_entries:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "getStringArray(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    invoke-virtual {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v3, Lorg/lunaris/dolby/R$array;->dolby_profile_values:I

    invoke-virtual {p0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 293
    :try_start_1e
    array-length v2, p0

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v2, :cond_31

    .line 294
    aget-object v4, p0, v3

    .line 240
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    if-ne v4, p1, :cond_2e

    goto :goto_32

    :cond_2e
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    :cond_31
    const/4 v3, -0x1

    :goto_32
    if-ltz v3, :cond_37

    .line 241
    aget-object p0, v1, v3

    goto :goto_38

    :cond_37
    move-object p0, v0

    .line 239
    :goto_38
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_3b
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_3b} :catch_3c

    return-object p0

    :catch_3c
    return-object v0
.end method

.method private final isHeadphoneConnected()Z
    .registers 7

    const/4 v0, 0x0

    .line 122
    :try_start_1
    iget-object p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->audioManager:Landroid/media/AudioManager;

    if-nez p0, :cond_b

    const-string p0, "audioManager"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_b
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 123
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 291
    array-length v1, p0

    move v2, v0

    :goto_15
    if-ge v2, v1, :cond_54

    aget-object v3, p0, v2

    .line 124
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/4 v5, 0x3

    if-eq v4, v5, :cond_52

    .line 125
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_52

    .line 126
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_52

    .line 127
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/4 v5, 0x7

    if-eq v4, v5, :cond_52

    .line 128
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/16 v5, 0x16

    if-eq v4, v5, :cond_52

    .line 129
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    const/16 v5, 0x1a

    if-eq v4, v5, :cond_52

    .line 130
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v3
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_4a} :catch_55

    const/16 v4, 0x1b

    if-ne v3, v4, :cond_4f

    goto :goto_52

    :cond_4f
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_52
    :goto_52
    const/4 p0, 0x1

    return p0

    :cond_54
    return v0

    :catch_55
    move-exception p0

    .line 133
    const-string v1, "Error checking headphone connection"

    check-cast p0, Ljava/lang/Throwable;

    const-string v2, "AppProfileMonitor"

    invoke-static {v2, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v0
.end method

.method private final startMonitoring()V
    .registers 7

    .line 76
    iget-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z

    if-nez v0, :cond_6a

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z

    invoke-static {p0}, Lorg/lunaris/dolby/fix/AppProfileSource;->onMonitoringStart(Ljava/lang/Object;)V

    .line 79
    iget-boolean v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    const-string v2, "AppProfileMonitor"

    if-nez v1, :cond_45

    .line 80
    const-string v1, "dolby_prefs"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 81
    const-string v4, "dolby_profile"

    const-string v5, "0"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_2b
    iput v3, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    .line 82
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    .line 83
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    iget v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Re-initialized original profile on start: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    :cond_45
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    iget v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Started monitoring foreground app (original profile: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundAppRunnable:Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;

    check-cast p0, Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_6a
    return-void
.end method

.method private final stopMonitoring()V
    .registers 8

    .line 92
    iget-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z

    if-eqz v0, :cond_d2

    const/4 v0, 0x0

    .line 93
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z

    .line 94
    iget-object v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundAppRunnable:Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;

    check-cast v2, Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 96
    monitor-enter p0

    .line 97
    :try_start_11
    iget-object v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;

    if-eqz v1, :cond_1a

    iget-object v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->switchHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1a
    const/4 v1, 0x0

    .line 98
    iput-object v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->pendingSwitchRunnable:Ljava/lang/Runnable;

    .line 99
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1f
    .catchall {:try_start_11 .. :try_end_1f} :catchall_cf

    .line 96
    monitor-exit p0

    .line 101
    iget-boolean v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    if-eqz v2, :cond_9b

    iget v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    if-ltz v2, :cond_9b

    .line 102
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v3, "AppProfileMonitor"

    iget v4, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Restoring original profile: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    iget-object v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v2, :cond_4a

    const-string v2, "dolbyRepository"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4b

    :cond_4a
    move-object v1, v2

    :goto_4b
    iget v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->setCurrentProfile(I)V

    .line 105
    const-string v1, "dolby_prefs"

    invoke-virtual {p0, v1, v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 106
    const-string v2, "dolby_profile"

    const-string v3, "0"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6a

    invoke-static {v1}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_6a

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 107
    :cond_6a
    iget v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    if-eq v0, v1, :cond_91

    .line 108
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v2, "AppProfileMonitor"

    iget p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "WARNING: Profile restoration mismatch! Expected: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, ", Got: "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c5

    .line 110
    :cond_91
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "AppProfileMonitor"

    const-string v1, "Profile restored successfully"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_c5

    .line 113
    :cond_9b
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "AppProfileMonitor"

    iget-boolean v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    iget p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "No valid original profile to restore (hasOriginal="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", profile="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ")"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    :goto_c5
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "AppProfileMonitor"

    const-string v1, "Stopped monitoring foreground app"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_cf
    move-exception v0

    .line 96
    monitor-exit p0

    throw v0

    :cond_d2
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .registers 5

    .line 50
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 51
    new-instance v0, Lorg/lunaris/dolby/data/AppProfileManager;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/AppProfileManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    .line 52
    new-instance v0, Lorg/lunaris/dolby/data/DolbyRepository;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DolbyRepository;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

    .line 53
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.media.AudioManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->audioManager:Landroid/media/AudioManager;

    .line 55
    const-string v0, "dolby_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 56
    const-string v2, "dolby_profile"

    const-string v3, "0"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3e

    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 58
    :cond_3e
    iget-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    const-string v2, "AppProfileMonitor"

    if-nez v0, :cond_60

    .line 59
    iput v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    const/4 v0, 0x1

    .line 60
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    .line 61
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    iget p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Service created - saved original profile: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 63
    :cond_60
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    iget p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->originalProfile:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Service created - keeping existing original profile: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .registers 4

    .line 259
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 260
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "AppProfileMonitor"

    const-string v2, "Service destroyed"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->stopMonitoring()V

    .line 262
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->dolbyRepository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v0, :cond_19

    const-string v0, "dolbyRepository"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_19
    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->close()V

    const/4 v0, 0x0

    .line 263
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->hasOriginalProfile:Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    if-eqz p1, :cond_7

    .line 68
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    if-eqz p1, :cond_31

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const p3, -0x6a40ae6d

    if-eq p2, p3, :cond_26

    const p3, 0x5ec4bdb7

    if-eq p2, p3, :cond_19

    goto :goto_31

    :cond_19
    const-string p2, "org.lunaris.dolby.STOP_MONITORING"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    goto :goto_31

    .line 70
    :cond_22
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->stopMonitoring()V

    goto :goto_31

    .line 68
    :cond_26
    const-string p2, "org.lunaris.dolby.START_MONITORING"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 69
    invoke-direct {p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->startMonitoring()V

    :cond_31
    :goto_31
    const/4 p0, 0x1

    return p0
.end method
