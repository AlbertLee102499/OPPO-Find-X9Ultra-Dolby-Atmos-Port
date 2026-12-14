.class public final Lorg/lunaris/dolby/service/DolbyNotificationListener;
.super Landroid/service/notification/NotificationListenerService;
.source "DolbyNotificationListener.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/service/DolbyNotificationListener$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0007\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0008\u001a\u00020\tH\u0016J\u0008\u0010\n\u001a\u00020\tH\u0016J\u0008\u0010\u000b\u001a\u00020\tH\u0016J\u0012\u0010\u000c\u001a\u00020\t2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016J\u0012\u0010\u000f\u001a\u00020\t2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016J\u0008\u0010\u0010\u001a\u00020\tH\u0002J\u0010\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0012\u001a\u00020\u0007H\u0002J\u0008\u0010\u0013\u001a\u00020\tH\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lorg/lunaris/dolby/service/DolbyNotificationListener;",
        "Landroid/service/notification/NotificationListenerService;",
        "<init>",
        "()V",
        "appProfileManager",
        "Lorg/lunaris/dolby/data/AppProfileManager;",
        "lastActivePackage",
        "",
        "onCreate",
        "",
        "onListenerConnected",
        "onListenerDisconnected",
        "onNotificationPosted",
        "sbn",
        "Landroid/service/notification/StatusBarNotification;",
        "onNotificationRemoved",
        "startAppProfileMonitoringIfEnabled",
        "handlePackageChange",
        "packageName",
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

.field public static final Companion:Lorg/lunaris/dolby/service/DolbyNotificationListener$Companion;

.field private static final TAG:Ljava/lang/String; = "DolbyNotificationListener"


# instance fields
.field private appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

.field private lastActivePackage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/service/DolbyNotificationListener$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/service/DolbyNotificationListener$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->Companion:Lorg/lunaris/dolby/service/DolbyNotificationListener$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Landroid/service/notification/NotificationListenerService;-><init>()V

    return-void
.end method

.method private final handlePackageChange(Ljava/lang/String;)V
    .registers 7

    .line 65
    const-string v0, "DolbyNotificationListener"

    .line 0
    const-string v1, "Package change detected: "

    .line 65
    const-string v2, "dolby_prefs"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 66
    const-string v4, "app_profile_monitoring_enabled"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_40

    .line 69
    :cond_14
    :try_start_14
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    if-nez p0, :cond_1e

    const-string p0, "appProfileManager"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p0, 0x0

    :cond_1e
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/AppProfileManager;->getAppProfile(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_40

    .line 71
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " -> profile "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_40} :catch_41

    :cond_40
    :goto_40
    return-void

    :catch_41
    move-exception p0

    .line 74
    const-string p1, "Error handling package change"

    check-cast p0, Ljava/lang/Throwable;

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final startAppProfileMonitoringIfEnabled()V
    .registers 4

    .line 56
    const-string v0, "dolby_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 57
    const-string v2, "app_profile_monitoring_enabled"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 59
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "DolbyNotificationListener"

    const-string v2, "Starting app profile monitoring"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    sget-object v0, Lorg/lunaris/dolby/service/AppProfileMonitorService;->Companion:Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService$Companion;->startMonitoring(Landroid/content/Context;)V

    :cond_1f
    return-void
.end method


# virtual methods
.method public onCreate()V
    .registers 8

    .line 21
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onCreate()V

    .line 22
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "DolbyNotificationListener"

    const-string v2, "NotificationListener created"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    new-instance v0, Lorg/lunaris/dolby/data/AppProfileManager;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v0, v2}, Lorg/lunaris/dolby/data/AppProfileManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->appProfileManager:Lorg/lunaris/dolby/data/AppProfileManager;

    .line 24
    sget-object v1, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v3, "notification-listener-create"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning$default(Lorg/lunaris/dolby/service/DolbyEffectService$Companion;Landroid/content/Context;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 25
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->startAppProfileMonitoringIfEnabled()V

    return-void
.end method

.method public onDestroy()V
    .registers 3

    .line 79
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onDestroy()V

    .line 80
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyNotificationListener"

    const-string v1, "NotificationListener destroyed"

    invoke-virtual {p0, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onListenerConnected()V
    .registers 10

    .line 29
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerConnected()V

    .line 30
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "DolbyNotificationListener"

    const-string v2, "NotificationListener connected"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    sget-object v3, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v5, "notification-listener-connected"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning$default(Lorg/lunaris/dolby/service/DolbyEffectService$Companion;Landroid/content/Context;Ljava/lang/String;ZILjava/lang/Object;)V

    .line 32
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->startAppProfileMonitoringIfEnabled()V

    return-void
.end method

.method public onListenerDisconnected()V
    .registers 4

    .line 36
    invoke-super {p0}, Landroid/service/notification/NotificationListenerService;->onListenerDisconnected()V

    .line 37
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "DolbyNotificationListener"

    const-string v2, "NotificationListener disconnected"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    new-instance v0, Landroid/content/ComponentName;

    check-cast p0, Landroid/content/Context;

    const-class v1, Lorg/lunaris/dolby/service/DolbyNotificationListener;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v0}, Landroid/service/notification/NotificationListenerService;->requestRebind(Landroid/content/ComponentName;)V

    return-void
.end method

.method public onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V
    .registers 3

    .line 42
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->onNotificationPosted(Landroid/service/notification/StatusBarNotification;)V

    if-eqz p1, :cond_22

    .line 43
    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_22

    .line 44
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->lastActivePackage:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    invoke-virtual {p0}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 45
    iput-object p1, p0, Lorg/lunaris/dolby/service/DolbyNotificationListener;->lastActivePackage:Ljava/lang/String;

    .line 46
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/service/DolbyNotificationListener;->handlePackageChange(Ljava/lang/String;)V

    :cond_22
    return-void
.end method

.method public onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V
    .registers 2

    .line 52
    invoke-super {p0, p1}, Landroid/service/notification/NotificationListenerService;->onNotificationRemoved(Landroid/service/notification/StatusBarNotification;)V

    return-void
.end method
