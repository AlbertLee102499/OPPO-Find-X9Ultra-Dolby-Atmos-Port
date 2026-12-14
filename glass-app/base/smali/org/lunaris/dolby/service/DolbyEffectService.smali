.class public final Lorg/lunaris/dolby/service/DolbyEffectService;
.super Landroid/app/Service;
.source "DolbyEffectService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/service/DolbyEffectService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDolbyEffectService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DolbyEffectService.kt\norg/lunaris/dolby/service/DolbyEffectService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,417:1\n1586#2:418\n1661#2,3:419\n1915#2,2:422\n1401#3,2:424\n1#4:426\n*S KotlinDebug\n*F\n+ 1 DolbyEffectService.kt\norg/lunaris/dolby/service/DolbyEffectService\n*L\n211#1:418\n211#1:419,3\n224#1:422,2\n257#1:424,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0085\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001%\u0008\u0007\u0018\u0000 B2\u00020\u0001:\u0001BB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\'\u001a\u00020(H\u0016J\"\u0010)\u001a\u00020*2\u0008\u0010+\u001a\u0004\u0018\u00010,2\u0006\u0010-\u001a\u00020*2\u0006\u0010.\u001a\u00020*H\u0016J\u0018\u0010/\u001a\u00020(2\u0006\u00100\u001a\u00020\u00112\u0006\u00101\u001a\u000202H\u0002J\u0010\u00103\u001a\u00020(2\u0006\u00101\u001a\u000202H\u0002J\u0008\u00104\u001a\u00020(H\u0002J\u0008\u00105\u001a\u00020(H\u0002J\u0008\u00106\u001a\u00020(H\u0002J\u0008\u00107\u001a\u00020(H\u0002J\n\u00108\u001a\u0004\u0018\u00010\u001aH\u0002J\u0008\u00109\u001a\u00020(H\u0002J\u0008\u0010:\u001a\u00020;H\u0002J\u0010\u0010<\u001a\u00020(2\u0006\u00100\u001a\u00020\u0011H\u0002J\u0012\u0010=\u001a\u00020(2\u0008\u0010>\u001a\u0004\u0018\u00010,H\u0016J\u0008\u0010?\u001a\u00020(H\u0016J\u0014\u0010@\u001a\u0004\u0018\u00010A2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0016R#\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u001b\u0010\u000b\u001a\u00020\u000c8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u000f\u0010\n\u001a\u0004\u0008\r\u0010\u000eR\u0014\u0010\u0010\u001a\u00020\u00118BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008\u0010\u0010\u0012R\u000e\u0010\u0013\u001a\u00020\u0014X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0015\u001a\u00020\u0016X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020 X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010!\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010#\u001a\u00020\"X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010$\u001a\u00020%X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010&\u00a8\u0006C"
    }
    d2 = {
        "Lorg/lunaris/dolby/service/DolbyEffectService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "audioManager",
        "Landroid/media/AudioManager;",
        "kotlin.jvm.PlatformType",
        "getAudioManager",
        "()Landroid/media/AudioManager;",
        "audioManager$delegate",
        "Lkotlin/Lazy;",
        "dolbyPrefs",
        "Landroid/content/SharedPreferences;",
        "getDolbyPrefs",
        "()Landroid/content/SharedPreferences;",
        "dolbyPrefs$delegate",
        "isDeviceStateMemoryEnabled",
        "",
        "()Z",
        "handler",
        "Landroid/os/Handler;",
        "repository",
        "Lorg/lunaris/dolby/data/DolbyRepository;",
        "deviceStateManager",
        "Lorg/lunaris/dolby/data/DeviceStateManager;",
        "previousActiveDevice",
        "Landroid/media/AudioDeviceInfo;",
        "profilePreferences",
        "",
        "callbacksRegistered",
        "isForeground",
        "saveCurrentDeviceSnapshot",
        "Ljava/lang/Runnable;",
        "profilePreferenceListener",
        "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
        "statePreferenceListener",
        "audioDeviceCallback",
        "org/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1",
        "Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;",
        "onCreate",
        "",
        "onStartCommand",
        "",
        "intent",
        "Landroid/content/Intent;",
        "flags",
        "startId",
        "setEnabledInternal",
        "enabled",
        "reason",
        "",
        "applyDesiredState",
        "handleDeviceChange",
        "registerPreferenceListeners",
        "unregisterPreferenceListeners",
        "scheduleCurrentDeviceSnapshot",
        "getCurrentOutputDevice",
        "createNotificationChannel",
        "buildNotification",
        "Landroid/app/Notification;",
        "updateForeground",
        "onTaskRemoved",
        "rootIntent",
        "onDestroy",
        "onBind",
        "Landroid/os/IBinder;",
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

.field public static final ACTION_REAPPLY:Ljava/lang/String; = "org.lunaris.dolby.action.REAPPLY"

.field public static final ACTION_SET_ENABLED:Ljava/lang/String; = "org.lunaris.dolby.action.SET_ENABLED"

.field public static final ACTION_TOGGLE:Ljava/lang/String; = "org.lunaris.dolby.action.TOGGLE"

.field public static final Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

.field private static final NOTIFICATION_CHANNEL:Ljava/lang/String; = "dolby_keepalive"

.field private static final NOTIFICATION_ID:I = 0xe75

.field private static final SNAPSHOT_SAVE_DELAY_MS:J = 0xfaL

.field private static final TAG:Ljava/lang/String; = "DolbyEffectService"


# instance fields
.field private final audioDeviceCallback:Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;

.field private final audioManager$delegate:Lkotlin/Lazy;

.field private callbacksRegistered:Z

.field private deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

.field private final dolbyPrefs$delegate:Lkotlin/Lazy;

.field private final handler:Landroid/os/Handler;

.field private isForeground:Z

.field private previousActiveDevice:Landroid/media/AudioDeviceInfo;

.field private final profilePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private profilePreferences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/content/SharedPreferences;",
            ">;"
        }
    .end annotation
.end field

.field private repository:Lorg/lunaris/dolby/data/DolbyRepository;

.field private final saveCurrentDeviceSnapshot:Ljava/lang/Runnable;

.field private final statePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/service/DolbyEffectService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 38
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 40
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->audioManager$delegate:Lkotlin/Lazy;

    .line 41
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->dolbyPrefs$delegate:Lkotlin/Lazy;

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->handler:Landroid/os/Handler;

    .line 50
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferences:Ljava/util/List;

    .line 54
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda2;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->saveCurrentDeviceSnapshot:Ljava/lang/Runnable;

    .line 69
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda3;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 74
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda4;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->statePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 81
    new-instance v0, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;-><init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->audioDeviceCallback:Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;

    return-void
.end method

.method public static final synthetic access$getDeviceStateManager$p(Lorg/lunaris/dolby/service/DolbyEffectService;)Lorg/lunaris/dolby/data/DeviceStateManager;
    .registers 1

    .line 38
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    return-object p0
.end method

.method public static final synthetic access$getRepository$p(Lorg/lunaris/dolby/service/DolbyEffectService;)Lorg/lunaris/dolby/data/DolbyRepository;
    .registers 1

    .line 38
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    return-object p0
.end method

.method public static final synthetic access$handleDeviceChange(Lorg/lunaris/dolby/service/DolbyEffectService;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->handleDeviceChange()V

    return-void
.end method

.method public static final synthetic access$isDeviceStateMemoryEnabled(Lorg/lunaris/dolby/service/DolbyEffectService;)Z
    .registers 1

    .line 38
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result p0

    return p0
.end method

.method private final applyDesiredState(Ljava/lang/String;)V
    .registers 7

    .line 170
    const-string v0, "DolbyEffectService"

    sget-object v1, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 172
    :try_start_b
    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v3, :cond_15

    const-string v3, "repository"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_15
    invoke-virtual {v3}, Lorg/lunaris/dolby/data/DolbyRepository;->applySavedState()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_18} :catch_19

    goto :goto_21

    :catch_19
    move-exception v3

    .line 174
    const-string v4, "Failed to reapply persisted Dolby state"

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v0, v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    :goto_21
    invoke-direct {p0, v1}, Lorg/lunaris/dolby/service/DolbyEffectService;->updateForeground(Z)V

    .line 177
    sget-object p0, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->cancel(Landroid/content/Context;)V

    .line 178
    sget-object p0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {p0, v2, p1}, Lorg/lunaris/dolby/service/DolbyStateStore;->notifyChanged(Landroid/content/Context;Ljava/lang/String;)V

    .line 179
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "Reapplied Dolby desired="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " reason="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static final audioManager_delegate$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;)Landroid/media/AudioManager;
    .registers 2

    .line 40
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final buildNotification()Landroid/app/Notification;
    .registers 5

    .line 277
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    .line 279
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lorg/lunaris/dolby/ui/DolbyActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x14000000

    .line 280
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0xc000000

    const/4 v3, 0x0

    .line 276
    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 283
    new-instance v2, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "dolby_keepalive"

    invoke-direct {v2, v0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 284
    sget v0, Lorg/lunaris/dolby/R$drawable;->ic_dolby_qs:I

    invoke-virtual {v2, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 285
    sget v2, Lorg/lunaris/dolby/R$string;->dolby_keepalive_title:I

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/service/DolbyEffectService;->getString(I)Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 286
    sget v2, Lorg/lunaris/dolby/R$string;->dolby_keepalive_text:I

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/service/DolbyEffectService;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v0, p0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 287
    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v0, 0x1

    .line 288
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 289
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setSilent(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 290
    const-string v1, "service"

    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setCategory(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    const/4 v1, -0x1

    .line 291
    invoke-virtual {p0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 292
    invoke-virtual {p0, v0}, Landroidx/core/app/NotificationCompat$Builder;->setForegroundServiceBehavior(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p0

    .line 293
    invoke-virtual {p0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    const-string v0, "build(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final createNotificationChannel()V
    .registers 5

    .line 263
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 264
    new-instance v1, Landroid/app/NotificationChannel;

    .line 266
    sget v2, Lorg/lunaris/dolby/R$string;->dolby_keepalive_channel:I

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/service/DolbyEffectService;->getString(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    const/4 v2, 0x2

    .line 264
    const-string v3, "dolby_keepalive"

    invoke-direct {v1, v3, p0, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 p0, 0x0

    .line 269
    invoke-virtual {v1, p0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 p0, -0x1

    .line 270
    invoke-virtual {v1, p0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 263
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static final dolbyPrefs_delegate$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;)Landroid/content/SharedPreferences;
    .registers 2

    .line 42
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    check-cast p0, Landroid/content/Context;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/service/DolbyStateStore;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private final getAudioManager()Landroid/media/AudioManager;
    .registers 1

    .line 40
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->audioManager$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    return-object p0
.end method

.method private final getCurrentOutputDevice()Landroid/media/AudioDeviceInfo;
    .registers 9

    .line 243
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getAudioManager()Landroid/media/AudioManager;

    move-result-object p0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    const/16 v1, 0xa

    .line 245
    new-array v1, v1, [Ljava/lang/Integer;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    const/16 v3, 0x1a

    .line 246
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v1, v5

    const/16 v3, 0x1b

    .line 247
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v0

    const/16 v3, 0x1e

    .line 248
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x3

    aput-object v3, v1, v5

    const/4 v3, 0x7

    .line 249
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v1, v7

    const/4 v6, 0x5

    .line 250
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v1, v6

    const/4 v6, 0x6

    .line 251
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v6

    const/16 v5, 0x16

    .line 252
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v3

    const/16 v3, 0xb

    .line 253
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/16 v2, 0x9

    .line 254
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v1, v2

    .line 244
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 256
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 257
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 424
    array-length v2, p0

    move v3, v4

    :goto_7b
    if-ge v3, v2, :cond_89

    aget-object v5, p0, v3

    .line 257
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v6

    if-ne v6, v1, :cond_86

    goto :goto_8a

    :cond_86
    add-int/lit8 v3, v3, 0x1

    goto :goto_7b

    :cond_89
    const/4 v5, 0x0

    :goto_8a
    if-eqz v5, :cond_66

    return-object v5

    .line 259
    :cond_8d
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0}, Lkotlin/collections/ArraysKt;->firstOrNull([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioDeviceInfo;

    return-object p0
.end method

.method private final getDolbyPrefs()Landroid/content/SharedPreferences;
    .registers 1

    .line 41
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->dolbyPrefs$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final handleDeviceChange()V
    .registers 8

    .line 183
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getCurrentOutputDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v0

    .line 184
    iget-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    .line 186
    const-string v2, "deviceStateManager"

    const-string v3, "repository"

    const/4 v4, 0x0

    if-eqz v1, :cond_32

    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v5

    if-eqz v5, :cond_32

    .line 187
    iget-object v5, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v5, :cond_1b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    .line 188
    :cond_1b
    iget-object v6, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v6, :cond_23

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v4

    :cond_23
    invoke-virtual {v6, v1}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v1

    .line 189
    iget-object v6, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v6, :cond_2f

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v4

    .line 187
    :cond_2f
    invoke-virtual {v5, v1, v6}, Lorg/lunaris/dolby/data/DeviceStateManager;->saveSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V

    :cond_32
    if-eqz v0, :cond_6a

    .line 194
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v1

    if-eqz v1, :cond_5b

    .line 195
    iget-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v1, :cond_42

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v4

    .line 196
    :cond_42
    iget-object v5, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v5, :cond_4a

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_4a
    invoke-virtual {v5, v0}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v2

    .line 197
    iget-object v5, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v5, :cond_56

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_57

    :cond_56
    move-object v4, v5

    .line 195
    :goto_57
    invoke-virtual {v1, v2, v4}, Lorg/lunaris/dolby/data/DeviceStateManager;->restoreSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)Z

    goto :goto_67

    .line 200
    :cond_5b
    iget-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v1, :cond_63

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_64

    :cond_63
    move-object v4, v1

    :goto_64
    invoke-virtual {v4}, Lorg/lunaris/dolby/data/DolbyRepository;->updateSpeakerState()V

    .line 202
    :goto_67
    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    goto :goto_77

    .line 204
    :cond_6a
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v0, :cond_72

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v4

    :cond_72
    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->updateSpeakerState()V

    .line 205
    iput-object v4, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    .line 207
    :goto_77
    const-string v0, "audio-device"

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->applyDesiredState(Ljava/lang/String;)V

    return-void
.end method

.method private final isDeviceStateMemoryEnabled()Z
    .registers 3

    .line 45
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getDolbyPrefs()Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "device_state_memory_enabled"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static final profilePreferenceListener$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 70
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->scheduleCurrentDeviceSnapshot()V

    return-void
.end method

.method private final registerPreferenceListeners()V
    .registers 5

    .line 211
    new-instance v0, Lkotlin/ranges/IntRange;

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast v0, Ljava/lang/Iterable;

    .line 418
    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 419
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    move-object v2, v0

    check-cast v2, Lkotlin/collections/IntIterator;

    invoke-virtual {v2}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v2

    .line 212
    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v3, :cond_31

    const-string v3, "repository"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_31
    invoke-virtual {v3, v2}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 214
    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 213
    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 420
    invoke-interface {v1, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    .line 421
    :cond_3e
    check-cast v1, Ljava/util/List;

    .line 211
    iput-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferences:Ljava/util/List;

    .line 218
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getDolbyPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 219
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->statePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 218
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method static final saveCurrentDeviceSnapshot$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;)V
    .registers 6

    .line 55
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 56
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-eqz v0, :cond_36

    .line 57
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v0, :cond_f

    goto :goto_36

    .line 60
    :cond_f
    iget-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    if-eqz v1, :cond_36

    .line 61
    const-string v2, "deviceStateManager"

    const/4 v3, 0x0

    if-nez v0, :cond_1c

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    .line 62
    :cond_1c
    iget-object v4, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v4, :cond_24

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v3

    :cond_24
    invoke-virtual {v4, v1}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v1

    .line 63
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez p0, :cond_32

    const-string p0, "repository"

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_33

    :cond_32
    move-object v3, p0

    .line 61
    :goto_33
    invoke-virtual {v0, v1, v3}, Lorg/lunaris/dolby/data/DeviceStateManager;->saveSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V

    :cond_36
    :goto_36
    return-void
.end method

.method private final scheduleCurrentDeviceSnapshot()V
    .registers 4

    .line 236
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->saveCurrentDeviceSnapshot:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 237
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 238
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->handler:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->saveCurrentDeviceSnapshot:Ljava/lang/Runnable;

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_16
    return-void
.end method

.method private final setEnabledInternal(ZLjava/lang/String;)V
    .registers 10

    .line 157
    const-string v0, "repository"

    const-string v1, "DolbyEffectService"

    sget-object v2, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3, p1}, Lorg/lunaris/dolby/service/DolbyStateStore;->setEnabled(Landroid/content/Context;Z)Z

    const/4 v2, 0x0

    .line 159
    :try_start_d
    iget-object v4, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v4, :cond_15

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    :cond_15
    invoke-virtual {v4, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->setDolbyEnabled(Z)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_18} :catch_19

    goto :goto_2e

    :catch_19
    move-exception v4

    .line 161
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Failed to set Dolby="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v1, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    :goto_2e
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/service/DolbyEffectService;->updateForeground(Z)V

    .line 164
    sget-object v4, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    invoke-virtual {v4, v3}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->cancel(Landroid/content/Context;)V

    .line 165
    sget-object v4, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {v4, v3, p2}, Lorg/lunaris/dolby/service/DolbyStateStore;->notifyChanged(Landroid/content/Context;Ljava/lang/String;)V

    .line 166
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez p0, :cond_43

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_44

    :cond_43
    move-object v2, p0

    :goto_44
    invoke-virtual {v2}, Lorg/lunaris/dolby/data/DolbyRepository;->getDolbyEnabled()Z

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Dolby desired="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " actual="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " reason="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static final statePreferenceListener$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 4

    if-eqz p2, :cond_25

    .line 75
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    const v0, -0x63435e46

    if-eq p1, v0, :cond_1a

    const v0, 0x64449dc2

    if-eq p1, v0, :cond_11

    goto :goto_25

    :cond_11
    const-string p1, "dolby_profile"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    goto :goto_25

    :cond_1a
    const-string p1, "device_state_memory_enabled"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_25

    .line 77
    :cond_22
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->scheduleCurrentDeviceSnapshot()V

    :cond_25
    :goto_25
    return-void
.end method

.method private final unregisterPreferenceListeners()V
    .registers 4

    .line 224
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferences:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .line 422
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/SharedPreferences;

    .line 226
    iget-object v2, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 225
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    goto :goto_8

    .line 229
    :cond_1a
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferences:Ljava/util/List;

    .line 230
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getDolbyPrefs()Landroid/content/SharedPreferences;

    move-result-object v0

    .line 231
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->statePreferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 230
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method private final updateForeground(Z)V
    .registers 5

    const/4 v0, 0x1

    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/AudioInfo;->keep(Landroid/content/Context;Z)Z

    move-result p1

    if-eqz p1, :cond_15

    .line 300
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->buildNotification()Landroid/app/Notification;

    move-result-object p1

    const/high16 v1, 0x40000000    # 2.0f

    const/16 v2, 0xe75

    .line 298
    invoke-virtual {p0, v2, p1, v1}, Lorg/lunaris/dolby/service/DolbyEffectService;->startForeground(ILandroid/app/Notification;I)V

    .line 303
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->isForeground:Z

    return-void

    .line 304
    :cond_15
    iget-boolean p1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->isForeground:Z

    if-eqz p1, :cond_1f

    .line 305
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->stopForeground(I)V

    const/4 p1, 0x0

    .line 306
    iput-boolean p1, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->isForeground:Z

    :cond_1f
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .registers 7

    .line 102
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 103
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->createNotificationChannel()V

    .line 104
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->updateForeground(Z)V

    .line 106
    new-instance v0, Lorg/lunaris/dolby/data/DolbyRepository;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DolbyRepository;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    .line 107
    new-instance v0, Lorg/lunaris/dolby/data/DeviceStateManager;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DeviceStateManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    .line 109
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getCurrentOutputDevice()Landroid/media/AudioDeviceInfo;

    move-result-object v0

    if-eqz v0, :cond_53

    .line 111
    iput-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    .line 112
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v2

    if-eqz v2, :cond_53

    .line 113
    iget-object v2, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    const-string v3, "deviceStateManager"

    const/4 v4, 0x0

    if-nez v2, :cond_39

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    .line 114
    :cond_39
    iget-object v5, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v5, :cond_41

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v4

    :cond_41
    invoke-virtual {v5, v0}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v0

    .line 115
    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v3, :cond_4f

    const-string v3, "repository"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_50

    :cond_4f
    move-object v4, v3

    .line 113
    :goto_50
    invoke-virtual {v2, v0, v4}, Lorg/lunaris/dolby/data/DeviceStateManager;->restoreSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)Z

    .line 122
    :cond_53
    const-string v0, "create"

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->applyDesiredState(Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->registerPreferenceListeners()V

    .line 124
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->scheduleCurrentDeviceSnapshot()V

    .line 126
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    iget-object v2, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->audioDeviceCallback:Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;

    check-cast v2, Landroid/media/AudioDeviceCallback;

    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->callbacksRegistered:Z

    .line 129
    sget-object p0, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->cancel(Landroid/content/Context;)V

    .line 130
    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioInfo;->start(Landroid/content/Context;)V

    const-string p0, "DolbyEffectService"

    const-string v0, "Dolby effect service created"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDestroy()V
    .registers 7

    .line 319
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    const-string v1, "repository"

    const/4 v2, 0x0

    if-eqz v0, :cond_32

    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->isDeviceStateMemoryEnabled()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 320
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->previousActiveDevice:Landroid/media/AudioDeviceInfo;

    if-eqz v0, :cond_32

    .line 321
    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    const-string v4, "deviceStateManager"

    if-nez v3, :cond_1b

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v2

    .line 322
    :cond_1b
    iget-object v5, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->deviceStateManager:Lorg/lunaris/dolby/data/DeviceStateManager;

    if-nez v5, :cond_23

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_23
    invoke-virtual {v5, v0}, Lorg/lunaris/dolby/data/DeviceStateManager;->deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;

    move-result-object v0

    .line 323
    iget-object v4, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-nez v4, :cond_2f

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v4, v2

    .line 321
    :cond_2f
    invoke-virtual {v3, v0, v4}, Lorg/lunaris/dolby/data/DeviceStateManager;->saveSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V

    .line 327
    :cond_32
    iget-boolean v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->callbacksRegistered:Z

    if-eqz v0, :cond_44

    .line 328
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->getAudioManager()Landroid/media/AudioManager;

    move-result-object v0

    iget-object v3, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->audioDeviceCallback:Lorg/lunaris/dolby/service/DolbyEffectService$audioDeviceCallback$1;

    check-cast v3, Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    const/4 v0, 0x0

    .line 329
    iput-boolean v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->callbacksRegistered:Z

    .line 331
    :cond_44
    invoke-direct {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->unregisterPreferenceListeners()V

    .line 332
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 333
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v0, v3}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 334
    sget-object v0, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    const-wide/16 v4, 0x5dc

    invoke-virtual {v0, v3, v4, v5}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->schedule(Landroid/content/Context;J)V

    .line 336
    :cond_5e
    iget-object v0, p0, Lorg/lunaris/dolby/service/DolbyEffectService;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    if-eqz v0, :cond_6c

    if-nez v0, :cond_68

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_69

    :cond_68
    move-object v2, v0

    :goto_69
    invoke-virtual {v2}, Lorg/lunaris/dolby/data/DolbyRepository;->close()V

    .line 337
    :cond_6c
    const-string v0, "DolbyEffectService"

    const-string v1, "Dolby effect service destroyed; restart scheduled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 7

    if-eqz p1, :cond_7

    .line 134
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    goto :goto_8

    :cond_7
    const/4 p2, 0x0

    :goto_8
    const/4 p3, 0x1

    const-string v0, "reason"

    if-eqz p2, :cond_56

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x8384de6

    if-eq v1, v2, :cond_3b

    const v2, 0x17b6379e

    if-eq v1, v2, :cond_1c

    goto :goto_56

    :cond_1c
    const-string v1, "org.lunaris.dolby.action.TOGGLE"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_25

    goto :goto_56

    .line 143
    :cond_25
    sget-object p2, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {p2, v1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result p2

    xor-int/2addr p2, p3

    .line 144
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_37

    const-string p1, "toggle"

    .line 142
    :cond_37
    invoke-direct {p0, p2, p1}, Lorg/lunaris/dolby/service/DolbyEffectService;->setEnabledInternal(ZLjava/lang/String;)V

    goto :goto_63

    .line 134
    :cond_3b
    const-string v1, "org.lunaris.dolby.action.SET_ENABLED"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_56

    .line 137
    const-string p2, "enabled"

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 138
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_52

    const-string p1, "set"

    .line 136
    :cond_52
    invoke-direct {p0, p2, p1}, Lorg/lunaris/dolby/service/DolbyEffectService;->setEnabledInternal(ZLjava/lang/String;)V

    goto :goto_63

    :cond_56
    :goto_56
    if-eqz p1, :cond_5e

    .line 148
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_60

    :cond_5e
    const-string p1, "start"

    .line 147
    :cond_60
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/service/DolbyEffectService;->applyDesiredState(Ljava/lang/String;)V

    :goto_63
    return p3
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .registers 6

    .line 311
    const-string v0, "task-removed"

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/service/DolbyEffectService;->applyDesiredState(Ljava/lang/String;)V

    .line 312
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 313
    sget-object v0, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver;->Companion:Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Lorg/lunaris/dolby/service/DolbyKeepAliveReceiver$Companion;->schedule(Landroid/content/Context;J)V

    .line 315
    :cond_17
    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    return-void
.end method
