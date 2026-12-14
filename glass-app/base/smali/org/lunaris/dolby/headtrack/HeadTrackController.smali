.class public final Lorg/lunaris/dolby/headtrack/HeadTrackController;
.super Ljava/lang/Object;
.source "HeadTrackController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;,
        Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;
    }
.end annotation


# static fields
.field public static final PREF_ALWAYS_SHOW:Ljava/lang/String; = "head_track_always_show"

.field private static final PREF_CAL_PREFIX:Ljava/lang/String; = "head_track_cal_"

.field private static final TAG:Ljava/lang/String; = "DolbyHeadTrack"

.field private static final TYPE_HEAD_TRACKER:I = 0x25

.field private static volatile instance:Lorg/lunaris/dolby/headtrack/HeadTrackController;


# instance fields
.field private volatile activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

.field private volatile activeChannelMask:J

.field private volatile activeCodec:Ljava/lang/String;

.field private activeSensor:Landroid/hardware/Sensor;

.field private volatile activeSpatialThread:Z

.field private volatile activityResumed:Z

.field private volatile alwaysShow:Z

.field private final am:Landroid/media/AudioManager;

.field private autoRecentering:Z

.field private final bg:Ljava/util/concurrent/ExecutorService;

.field private final bridgeCmdExec:Ljava/util/concurrent/ExecutorService;

.field private volatile bridgeConnected:Z

.field private final bridgeExec:Ljava/util/concurrent/ExecutorService;

.field private volatile bridgeGen:I

.field private final bridgeIoLock:Ljava/lang/Object;

.field private volatile bridgeLoopRunning:Z

.field private bridgeOut:Ljava/io/OutputStream;

.field private bridgeSock:Landroid/net/LocalSocket;

.field private final ctx:Landroid/content/Context;

.field private final dynamicCb:Landroid/hardware/SensorManager$DynamicSensorCallback;

.field private final eulerDeg:[F

.field private hasRef:Z

.field private hasSample:Z

.field private heldPose:[F

.field private lastAutoRecenterMs:J

.field private lastDockVisible:Z

.field private lastSimPushMs:J

.field private lastSystemRecenterEvent:Ljava/lang/String;

.field private volatile livePaused:Z

.field private loadedCalKey:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

.field private volatile pollGen:I

.field private final pollTask:Ljava/lang/Runnable;

.field private polling:Z

.field private final poseExec:Ljava/util/concurrent/ExecutorService;

.field private volatile poseLoopRunning:Z

.field private final qRaw:[F

.field private final qRecenterTarget:[F

.field private final qRef:[F

.field private final qRel:[F

.field private final qSmooth:[F

.field private final qStillAnchor:[F

.field private volatile rawPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

.field private volatile screenVisible:Z

.field private final sensorListener:Landroid/hardware/SensorEventListener;

.field private volatile sensorName:Ljava/lang/String;

.field private sensorRegistered:Z

.field private volatile sensorStreaming:Z

.field private final simConjQ:[F

.field private final simVec3:[F

.field private final sm:Landroid/hardware/SensorManager;

.field private volatile spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

.field private final spatializer:Landroid/media/Spatializer;

.field private stillSinceMs:J

.field private volatile systemHeadTrackEnabled:Z

.field private final trailingPush:Ljava/lang/Runnable;

.field private trailingPushPosted:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lorg/lunaris/dolby/headtrack/HeadTrackController;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpolling(Lorg/lunaris/dolby/headtrack/HeadTrackController;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputactivityResumed(Lorg/lunaris/dolby/headtrack/HeadTrackController;Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyHeadTrackerSample(Lorg/lunaris/dolby/headtrack/HeadTrackController;FFFF)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->applyHeadTrackerSample(FFFF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshAudioAndSpatialAsync(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshAudioAndSpatialAsync()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSensor(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopSensor()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateLiveSession(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateLiveSession()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSensorName(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateSensorName(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 10

    .line 190
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    .line 68
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bg:Ljava/util/concurrent/ExecutorService;

    .line 73
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseExec:Ljava/util/concurrent/ExecutorService;

    .line 78
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeExec:Ljava/util/concurrent/ExecutorService;

    .line 83
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeCmdExec:Ljava/util/concurrent/ExecutorService;

    .line 96
    const-string v0, ""

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    .line 97
    new-instance v1, Lorg/lunaris/dolby/headtrack/SpatialStatus;

    invoke-direct {v1}, Lorg/lunaris/dolby/headtrack/SpatialStatus;-><init>()V

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    const-wide/16 v1, 0x0

    .line 98
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeChannelMask:J

    const/4 v3, 0x0

    .line 99
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCodec:Ljava/lang/String;

    const/4 v4, 0x0

    .line 100
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeSpatialThread:Z

    const/4 v5, 0x1

    .line 101
    iput-boolean v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    .line 102
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    .line 103
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    const/4 v5, 0x4

    .line 106
    new-array v6, v5, [F

    fill-array-data v6, :array_10c

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    .line 107
    new-array v6, v5, [F

    fill-array-data v6, :array_118

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    .line 108
    new-array v6, v5, [F

    fill-array-data v6, :array_124

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    .line 109
    new-array v6, v5, [F

    fill-array-data v6, :array_130

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    .line 110
    new-array v6, v5, [F

    fill-array-data v6, :array_13c

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    .line 111
    new-array v6, v5, [F

    fill-array-data v6, :array_148

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    const/4 v6, 0x3

    .line 112
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    .line 113
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    .line 114
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    .line 115
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 116
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    .line 117
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastAutoRecenterMs:J

    .line 118
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSystemRecenterEvent:Ljava/lang/String;

    .line 121
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    .line 122
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    .line 123
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeLoopRunning:Z

    .line 124
    iput v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    .line 125
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 126
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    .line 129
    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSimPushMs:J

    .line 130
    new-array v0, v5, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simConjQ:[F

    .line 131
    new-array v0, v6, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simVec3:[F

    .line 133
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    .line 134
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPushPosted:Z

    .line 135
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda4;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPush:Ljava/lang/Runnable;

    .line 139
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    .line 140
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastDockVisible:Z

    .line 144
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadedCalKey:Ljava/lang/String;

    .line 146
    iput v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    .line 148
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$1;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    .line 155
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$2;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$2;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorListener:Landroid/hardware/SensorEventListener;

    .line 166
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$3;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->dynamicCb:Landroid/hardware/SensorManager$DynamicSensorCallback;

    .line 191
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->ctx:Landroid/content/Context;

    .line 192
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    .line 193
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->am:Landroid/media/AudioManager;

    if-eqz p1, :cond_f1

    .line 194
    invoke-virtual {p1}, Landroid/media/AudioManager;->getSpatializer()Landroid/media/Spatializer;

    move-result-object v3

    :cond_f1
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    .line 195
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "head_track_always_show"

    invoke-interface {p1, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->alwaysShow:Z

    .line 197
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->registerLifecycle()V

    .line 198
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->registerSystemCallbacks()V

    .line 199
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadCalibrationForCurrentSensor()V

    .line 200
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    return-void

    :array_10c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_118
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_124
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_130
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_13c
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_148
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private applyCalibrationIfNeeded([F)V
    .registers 3

    .line 316
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    if-eqz p0, :cond_f

    .line 317
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 318
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    invoke-static {p0, p1, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->conjugateTransform([F[F[F)V

    :cond_f
    return-void
.end method

.method private applyHeadTrackerSample(FFFF)V
    .registers 26

    move-object/from16 v0, p0

    .line 762
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 763
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-static {v2, v3, v4, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromHeadTrackerVec(FFF[F)V

    .line 764
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    const/4 v8, 0x4

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-nez v1, :cond_33

    .line 765
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    invoke-static {v1, v10, v2, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 766
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    invoke-static {v1, v10, v2, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 767
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    invoke-static {v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 768
    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 769
    iput-boolean v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    .line 770
    iput-boolean v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    goto/16 :goto_c6

    .line 773
    :cond_33
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    if-eqz v1, :cond_42

    .line 774
    iget-wide v2, v1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterWindowMs:J

    const-wide/16 v4, 0x3e8

    cmp-long v2, v2, v4

    if-ltz v2, :cond_42

    iget-wide v2, v1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterWindowMs:J

    goto :goto_44

    :cond_42
    const-wide/16 v2, 0x1770

    :goto_44
    if-eqz v1, :cond_52

    .line 775
    iget v4, v1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterThresholdRad:F

    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_52

    iget v1, v1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterThresholdRad:F

    goto :goto_55

    :cond_52
    const v1, 0x3e3ba882    # 0.18326f

    .line 776
    :goto_55
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    invoke-static {v4, v5}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v4

    cmpl-float v4, v4, v1

    if-lez v4, :cond_7d

    .line 777
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    invoke-static {v2, v10, v3, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 778
    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 780
    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    if-eqz v2, :cond_9e

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    invoke-static {v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v2

    cmpl-float v1, v2, v1

    if-lez v1, :cond_9e

    .line 781
    iput-boolean v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    goto :goto_9e

    .line 783
    :cond_7d
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    if-nez v1, :cond_9e

    iget-wide v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    sub-long v4, v6, v4

    cmp-long v1, v4, v2

    if-ltz v1, :cond_9e

    .line 784
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    invoke-static {v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v1

    const v2, 0x3d54fdf4    # 0.052f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9c

    .line 785
    invoke-direct {v0, v6, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->beginSmoothRecenter(J)V

    goto :goto_9e

    .line 787
    :cond_9c
    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 792
    :cond_9e
    :goto_9e
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    if-eqz v1, :cond_c6

    .line 793
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    const v3, 0x3de147ae    # 0.11f

    invoke-static {v1, v2, v3, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->slerp([F[FF[F)V

    .line 794
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    invoke-static {v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v1

    const v2, 0x3c03126f    # 0.008f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_c6

    .line 795
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    invoke-static {v1, v10, v2, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 796
    iput-boolean v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    .line 797
    iput-wide v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 801
    :cond_c6
    :goto_c6
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    invoke-static {v1, v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->relative([F[F[F)V

    .line 802
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->rawPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eqz v1, :cond_e5

    .line 804
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    move-object v3, v2

    aget v2, v3, v10

    move-object v4, v3

    aget v3, v4, v9

    move-object v5, v4

    aget v4, v5, v12

    aget v5, v5, v11

    invoke-interface/range {v1 .. v7}, Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;->onRawRelativePose(FFFFJ)V

    .line 806
    :cond_e5
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->applyCalibrationIfNeeded([F)V

    .line 807
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    if-nez v1, :cond_f8

    .line 808
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    invoke-static {v1, v10, v2, v10, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 809
    iput-boolean v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    goto :goto_101

    .line 811
    :cond_f8
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    move/from16 v3, p4

    invoke-static {v1, v2, v3, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->slerp([F[FF[F)V

    .line 813
    :goto_101
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    invoke-static {v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->toEulerDeg([F[F)V

    .line 814
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    .line 815
    iput-boolean v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    .line 816
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz v13, :cond_12a

    if-nez v1, :cond_115

    .line 818
    invoke-interface {v13}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    .line 819
    :cond_115
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    aget v14, v1, v10

    aget v15, v1, v9

    aget v16, v1, v12

    aget v17, v1, v11

    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    aget v18, v0, v10

    aget v19, v0, v9

    aget v20, v0, v12

    invoke-interface/range {v13 .. v20}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onPoseChanged(FFFFFFF)V

    :cond_12a
    return-void
.end method

.method private applyNativeHeadToStageSample(FFF)V
    .registers 14

    .line 678
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-eqz v0, :cond_5

    goto :goto_70

    :cond_5
    neg-float p1, p1

    neg-float p2, p2

    neg-float p3, p3

    .line 680
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    invoke-static {p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromHeadTrackerVec(FFF[F)V

    .line 681
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->rawPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    const/4 p1, 0x3

    const/4 p2, 0x2

    const/4 p3, 0x1

    const/4 v0, 0x0

    if-eqz v1, :cond_29

    .line 683
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    move-object v3, v2

    aget v2, v3, v0

    move-object v4, v3

    aget v3, v4, p3

    move-object v5, v4

    aget v4, v5, p2

    aget v5, v5, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    invoke-interface/range {v1 .. v7}, Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;->onRawRelativePose(FFFFJ)V

    .line 685
    :cond_29
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->applyCalibrationIfNeeded([F)V

    .line 686
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    if-nez v1, :cond_3d

    .line 687
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    const/4 v3, 0x4

    invoke-static {v1, v0, v2, v0, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 688
    iput-boolean p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    goto :goto_47

    .line 690
    :cond_3d
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRel:[F

    const v3, 0x3f0ccccd    # 0.55f

    invoke-static {v1, v2, v3, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->slerp([F[FF[F)V

    .line 692
    :goto_47
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    invoke-static {v1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->toEulerDeg([F[F)V

    .line 693
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    .line 694
    iput-boolean p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    .line 695
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz v2, :cond_70

    if-nez v1, :cond_5b

    .line 697
    invoke-interface {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    .line 698
    :cond_5b
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    aget v3, v1, v0

    aget v4, v1, p3

    aget v5, v1, p2

    aget v6, v1, p1

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    aget v7, p0, v0

    aget v8, p0, p3

    aget v9, p0, p2

    invoke-interface/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onPoseChanged(FFFFFFF)V

    :cond_70
    :goto_70
    return-void
.end method

.method private beginSmoothRecenter(J)V
    .registers 7

    .line 489
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    if-nez v0, :cond_5

    return-void

    .line 490
    :cond_5
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRecenterTarget:[F

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 491
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    invoke-static {v0, v2, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x1

    .line 492
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    .line 493
    iput-wide p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 494
    iput-wide p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastAutoRecenterMs:J

    return-void
.end method

.method private currentCalibrationKey()Ljava/lang/String;
    .registers 3

    .line 294
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    goto :goto_d

    :cond_b
    const-string p0, ""

    .line 295
    :goto_d
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p0, "default"

    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "head_track_cal_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private fetchSensorNameOnceAsync()V
    .registers 3

    .line 653
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda5;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private findHeadTrackerSensor()Landroid/hardware/Sensor;
    .registers 5

    .line 825
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    :cond_6
    const/16 v2, 0x25

    .line 827
    :try_start_8
    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDynamicSensorList(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 828
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1c

    const/4 p0, 0x0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/Sensor;

    return-object p0

    .line 829
    :cond_1c
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    invoke-virtual {p0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0
    :try_end_22
    .catchall {:try_start_8 .. :try_end_22} :catchall_23

    return-object p0

    :catchall_23
    return-object v1
.end method

.method public static get(Landroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackController;
    .registers 3

    .line 56
    sget-object v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->instance:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    if-nez v0, :cond_1b

    .line 57
    const-class v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;

    monitor-enter v0

    .line 58
    :try_start_7
    sget-object v1, Lorg/lunaris/dolby/headtrack/HeadTrackController;->instance:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    if-nez v1, :cond_16

    .line 59
    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;-><init>(Landroid/content/Context;)V

    sput-object v1, Lorg/lunaris/dolby/headtrack/HeadTrackController;->instance:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    .line 61
    :cond_16
    monitor-exit v0

    goto :goto_1b

    :catchall_18
    move-exception p0

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_7 .. :try_end_1a} :catchall_18

    throw p0

    .line 63
    :cond_1b
    :goto_1b
    sget-object p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->instance:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    return-object p0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 69
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "dolby-headtrack"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 70
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 74
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "dolby-headpose"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 75
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$2(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 79
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "dolby-spatial-bridge"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 80
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$3(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 84
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "dolby-spatial-cmd"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 85
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$stopSpatialBridge$11(Ljava/io/OutputStream;Landroid/net/LocalSocket;)V
    .registers 4

    .line 645
    :try_start_0
    const-string v0, "C\nQ\n"

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write([B)V

    .line 646
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_e
    .catchall {:try_start_0 .. :try_end_e} :catchall_e

    .line 648
    :catchall_e
    :try_start_e
    invoke-virtual {p1}, Landroid/net/LocalSocket;->close()V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_11

    :catchall_11
    return-void
.end method

.method private loadCalibrationForCurrentSensor()V
    .registers 4

    .line 307
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->currentCalibrationKey()Ljava/lang/String;

    move-result-object v0

    .line 308
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadedCalKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    return-void

    .line 309
    :cond_d
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadedCalKey:Ljava/lang/String;

    .line 310
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 312
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->decode(Ljava/lang/String;)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    return-void
.end method

.method private notifyDockVisibility()V
    .registers 3

    .line 954
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isDockVisible()Z

    move-result v0

    .line 955
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastDockVisible:Z

    if-eq v0, v1, :cond_14

    .line 956
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastDockVisible:Z

    .line 957
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->onVisibilityChanged(Z)V

    .line 958
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_14

    .line 959
    invoke-interface {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onDockVisibilityChanged(Z)V

    :cond_14
    return-void
.end method

.method private prefs()Landroid/content/SharedPreferences;
    .registers 2

    .line 204
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/service/DolbyStateStore;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private querySpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;
    .registers 5

    .line 931
    :try_start_0
    const-string v0, "spatial"

    invoke-static {v0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v0

    iget-object v0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    if-eqz v0, :cond_17

    .line 932
    const-string v1, "Spatializer:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 933
    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->parse(Ljava/lang/String;)Lorg/lunaris/dolby/headtrack/SpatialStatus;

    move-result-object p0
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    return-object p0

    .line 938
    :catchall_17
    :cond_17
    new-instance v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/SpatialStatus;-><init>()V

    .line 939
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    if-eqz v1, :cond_63

    .line 941
    :try_start_20
    invoke-virtual {v1}, Landroid/media/Spatializer;->isAvailable()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_32

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    invoke-virtual {v1}, Landroid/media/Spatializer;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_32

    move v1, v2

    goto :goto_33

    :cond_32
    move v1, v3

    :goto_33
    iput-boolean v1, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->spatialEnabled:Z

    .line 942
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    invoke-virtual {v1}, Landroid/media/Spatializer;->isHeadTrackerAvailable()Z

    move-result v1

    iput-boolean v1, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingSupported:Z

    .line 943
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->spatialEnabled:Z

    if-eqz v1, :cond_4c

    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingSupported:Z

    if-eqz v1, :cond_4c

    .line 944
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->findHeadTrackerSensor()Landroid/hardware/Sensor;

    move-result-object p0

    if-eqz p0, :cond_4c

    goto :goto_4d

    :cond_4c
    move v2, v3

    :goto_4d
    iput-boolean v2, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingEnabled:Z

    .line 945
    iget-boolean p0, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingEnabled:Z
    :try_end_51
    .catchall {:try_start_20 .. :try_end_51} :catchall_63

    const-string v1, "DISABLED"

    if-eqz p0, :cond_58

    :try_start_55
    const-string p0, "WORLD_RELATIVE"

    goto :goto_59

    :cond_58
    move-object p0, v1

    :goto_59
    iput-object p0, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->desiredMode:Ljava/lang/String;

    .line 946
    iget-boolean p0, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingEnabled:Z

    if-eqz p0, :cond_61

    const-string v1, "RELATIVE_WORLD"

    :cond_61
    iput-object v1, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->actualMode:Ljava/lang/String;
    :try_end_63
    .catchall {:try_start_55 .. :try_end_63} :catchall_63

    :catchall_63
    :cond_63
    return-object v0
.end method

.method private refreshAudioAndSpatialAsync()V
    .registers 4

    .line 888
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    .line 889
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda7;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private registerLifecycle()V
    .registers 3

    .line 208
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->ctx:Landroid/content/Context;

    instance-of v1, v0, Landroid/app/Application;

    if-nez v1, :cond_7

    return-void

    .line 209
    :cond_7
    check-cast v0, Landroid/app/Application;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$4;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-virtual {v0, v1}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

.method private registerSystemCallbacks()V
    .registers 5

    .line 228
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    const-string v1, "DolbyHeadTrack"

    if-eqz v0, :cond_26

    .line 230
    :try_start_6
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->dynamicCb:Landroid/hardware/SensorManager$DynamicSensorCallback;

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/hardware/SensorManager;->registerDynamicSensorCallback(Landroid/hardware/SensorManager$DynamicSensorCallback;Landroid/os/Handler;)V

    .line 231
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->findHeadTrackerSensor()Landroid/hardware/Sensor;

    move-result-object v0

    if-eqz v0, :cond_26

    .line 232
    invoke-virtual {v0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_26

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;
    :try_end_1f
    .catchall {:try_start_6 .. :try_end_1f} :catchall_20

    goto :goto_26

    :catchall_20
    move-exception v0

    .line 234
    const-string v2, "dynamic sensor cb"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 237
    :cond_26
    :goto_26
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    if-eqz v0, :cond_57

    .line 239
    :try_start_2a
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda15;

    invoke-direct {v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda15;-><init>(Landroid/os/Handler;)V

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$5;

    invoke-direct {v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$5;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-virtual {v0, v3, v2}, Landroid/media/Spatializer;->addOnSpatializerStateChangedListener(Ljava/util/concurrent/Executor;Landroid/media/Spatializer$OnSpatializerStateChangedListener;)V

    .line 247
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatializer:Landroid/media/Spatializer;

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda15;

    invoke-direct {v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda15;-><init>(Landroid/os/Handler;)V

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda16;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-virtual {v0, v3, v2}, Landroid/media/Spatializer;->addOnHeadTrackerAvailableListener(Ljava/util/concurrent/Executor;Landroid/media/Spatializer$OnHeadTrackerAvailableListener;)V
    :try_end_50
    .catchall {:try_start_2a .. :try_end_50} :catchall_51

    goto :goto_57

    :catchall_51
    move-exception p0

    .line 249
    const-string v0, "spatializer listener"

    invoke-static {v1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_57
    :goto_57
    return-void
.end method

.method private sendBridgeCommand(Ljava/lang/String;)V
    .registers 4

    .line 476
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeCmdExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda9;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private sendHeldPose()V
    .registers 7

    .line 452
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    if-eqz v0, :cond_59

    .line 453
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez v1, :cond_9

    goto :goto_59

    .line 454
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSimPushMs:J

    .line 456
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simConjQ:[F

    const/4 v2, 0x0

    aget v3, v0, v2

    aput v3, v1, v2

    const/4 v3, 0x1

    aget v4, v0, v3

    neg-float v4, v4

    aput v4, v1, v3

    const/4 v4, 0x2

    aget v5, v0, v4

    neg-float v5, v5

    aput v5, v1, v4

    const/4 v5, 0x3

    aget v0, v0, v5

    neg-float v0, v0

    aput v0, v1, v5

    .line 457
    invoke-static {v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    .line 458
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simConjQ:[F

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simVec3:[F

    invoke-static {v0, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->toHeadTrackerVec([F[F)V

    .line 459
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simVec3:[F

    aget v1, v1, v2

    .line 460
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simVec3:[F

    aget v2, v2, v3

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->simVec3:[F

    aget v3, v3, v4

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    .line 459
    const-string v2, "G %.4f %.4f %.4f\n"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendBridgeCommand(Ljava/lang/String;)V

    :cond_59
    :goto_59
    return-void
.end method

.method private startPosePolling()V
    .registers 3

    .line 704
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 705
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    .line 706
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda6;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startSensor()V
    .registers 7

    .line 836
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez v0, :cond_51

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    if-nez v0, :cond_9

    goto :goto_51

    .line 837
    :cond_9
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->findHeadTrackerSensor()Landroid/hardware/Sensor;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 839
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    return-void

    .line 842
    :cond_13
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeSensor:Landroid/hardware/Sensor;

    .line 843
    invoke-virtual {v0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_22

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateSensorName(Ljava/lang/String;)V

    .line 845
    :cond_22
    :try_start_22
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    const/16 v5, 0x411b

    invoke-virtual {v2, v3, v0, v5, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    move-result v2

    iput-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez v2, :cond_4a

    .line 847
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorListener:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v0, v5, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z
    :try_end_3f
    .catchall {:try_start_22 .. :try_end_3f} :catchall_40

    goto :goto_4a

    :catchall_40
    move-exception v0

    .line 850
    const-string v2, "DolbyHeadTrack"

    const-string v3, "register head tracker"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 851
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    .line 853
    :cond_4a
    :goto_4a
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_51

    .line 854
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_51
    :goto_51
    return-void
.end method

.method private startSpatialBridge()V
    .registers 4

    .line 547
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeLoopRunning:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    .line 548
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeLoopRunning:Z

    .line 549
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    .line 550
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeExec:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda14;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private stopPosePolling()V
    .registers 2

    const/4 v0, 0x0

    .line 758
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    return-void
.end method

.method private stopSensor()V
    .registers 3

    .line 858
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sm:Landroid/hardware/SensorManager;

    if-eqz v0, :cond_d

    .line 860
    :try_start_8
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_d

    :catchall_d
    :cond_d
    const/4 v0, 0x0

    .line 864
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    .line 865
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    const/4 v0, 0x0

    .line 866
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeSensor:Landroid/hardware/Sensor;

    return-void
.end method

.method private stopSpatialBridge()V
    .registers 5

    const/4 v0, 0x0

    .line 630
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeLoopRunning:Z

    .line 631
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    .line 634
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v1

    .line 635
    :try_start_c
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 636
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 637
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    const/4 v3, 0x0

    .line 638
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 639
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    .line 640
    monitor-exit v1
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_26

    if-nez v0, :cond_1b

    return-void

    .line 643
    :cond_1b
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeCmdExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;

    invoke-direct {v1, v2, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda8;-><init>(Ljava/io/OutputStream;Landroid/net/LocalSocket;)V

    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_26
    move-exception p0

    .line 640
    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0
.end method

.method private syncSystemRecenter(Lorg/lunaris/dolby/headtrack/SpatialStatus;)V
    .registers 8

    if-eqz p1, :cond_52

    .line 498
    iget-object v0, p1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    if-eqz v0, :cond_52

    iget-object v0, p1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_52

    .line 499
    :cond_f
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSystemRecenterEvent:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 500
    iget-object p1, p1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSystemRecenterEvent:Ljava/lang/String;

    return-void

    .line 503
    :cond_1c
    iget-object v0, p1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSystemRecenterEvent:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 504
    iget-object p1, p1, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSystemRecenterEvent:Ljava/lang/String;

    .line 505
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 506
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    if-eqz p1, :cond_52

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    if-eqz p1, :cond_52

    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastAutoRecenterMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x898

    cmp-long p1, v2, v4

    if-lez p1, :cond_52

    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    .line 507
    invoke-static {p1, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result p1

    const v2, 0x3d3851ec    # 0.045f

    cmpl-float p1, p1, v2

    if-lez p1, :cond_52

    .line 508
    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->beginSmoothRecenter(J)V

    :cond_52
    :goto_52
    return-void
.end method

.method private updateLiveSession()V
    .registers 3

    .line 520
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3f

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    if-eqz v0, :cond_3f

    .line 522
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startSpatialBridge()V

    .line 523
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez v0, :cond_1f

    .line 524
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startSensor()V

    .line 525
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez v0, :cond_25

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startPosePolling()V

    goto :goto_25

    .line 527
    :cond_1f
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopSensor()V

    .line 528
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopPosePolling()V

    .line 530
    :cond_25
    :goto_25
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    if-nez v0, :cond_3e

    .line 531
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    .line 532
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    .line 533
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 534
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3e
    return-void

    .line 537
    :cond_3f
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopSpatialBridge()V

    .line 538
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopSensor()V

    .line 539
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopPosePolling()V

    const/4 v0, 0x0

    .line 540
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    .line 541
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    add-int/2addr v0, v1

    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    .line 542
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateSensorName(Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_7

    .line 299
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_9

    :cond_7
    const-string p1, ""

    .line 300
    :goto_9
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 301
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    .line 302
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadCalibrationForCurrentSensor()V

    :cond_16
    return-void
.end method


# virtual methods
.method public clearCalibration()V
    .registers 3

    const/4 v0, 0x0

    .line 284
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    .line 285
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->currentCalibrationKey()Ljava/lang/String;

    move-result-object v0

    .line 286
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadedCalKey:Ljava/lang/String;

    .line 287
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    .line 288
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    .line 289
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_22

    .line 290
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_22
    return-void
.end method

.method public clearSimulatedPose()V
    .registers 3

    const-wide/16 v0, 0x0

    .line 465
    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSimPushMs:J

    .line 466
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPush:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 467
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPushPosted:Z

    .line 468
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    if-nez v0, :cond_13

    goto :goto_1f

    :cond_13
    const/4 v0, 0x0

    .line 469
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    .line 470
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-eqz v0, :cond_1f

    .line 471
    const-string v0, "C\n"

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendBridgeCommand(Ljava/lang/String;)V

    :cond_1f
    :goto_1f
    return-void
.end method

.method public getActiveChannelMask()J
    .registers 3

    .line 376
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeChannelMask:J

    return-wide v0
.end method

.method public getActiveCodec()Ljava/lang/String;
    .registers 1

    .line 380
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCodec:Ljava/lang/String;

    return-object p0
.end method

.method public getCalibration()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
    .registers 1

    .line 263
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    return-object p0
.end method

.method public getSensorName()Ljava/lang/String;
    .registers 1

    .line 368
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    return-object p0
.end method

.method public getSpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;
    .registers 1

    .line 372
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    return-object p0
.end method

.method public hasCalibration()Z
    .registers 2

    .line 267
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    if-eqz v0, :cond_e

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public hasHeadTrackerSensor()Z
    .registers 2

    .line 361
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->findHeadTrackerSensor()Landroid/hardware/Sensor;

    move-result-object v0

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    if-nez v0, :cond_1f

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    .line 363
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    if-eqz v0, :cond_1d

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headSensorHandle:I

    if-lez p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    return p0

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    return p0
.end method

.method public isActiveSpatialThread()Z
    .registers 1

    .line 384
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeSpatialThread:Z

    return p0
.end method

.method public isAlwaysShow()Z
    .registers 1

    .line 334
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->alwaysShow:Z

    return p0
.end method

.method public isAudioPlaying()Z
    .registers 6

    const/4 v0, 0x0

    .line 390
    :try_start_1
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->am:Landroid/media/AudioManager;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Landroid/media/AudioManager;->isMusicActive()Z

    move-result v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_a

    goto :goto_b

    :catchall_a
    :cond_a
    move v1, v0

    :goto_b
    if-nez v1, :cond_1f

    .line 393
    iget-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeChannelMask:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1f

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    if-eqz v1, :cond_20

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->activeTracks:I

    if-lez p0, :cond_20

    :cond_1f
    const/4 v0, 0x1

    :cond_20
    return v0
.end method

.method public isBridgeConnected()Z
    .registers 1

    .line 357
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    return p0
.end method

.method public isDockVisible()Z
    .registers 2

    .line 349
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->systemHeadTrackEnabled:Z

    if-nez v0, :cond_b

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->alwaysShow:Z

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method public isSensorStreaming()Z
    .registers 1

    .line 353
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    return p0
.end method

.method public isSystemHeadTrackEnabled()Z
    .registers 1

    .line 345
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->systemHeadTrackEnabled:Z

    return p0
.end method

.method synthetic lambda$fetchSensorNameOnceAsync$12$org-lunaris-dolby-headtrack-HeadTrackController(Ljava/lang/String;)V
    .registers 2

    .line 662
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateSensorName(Ljava/lang/String;)V

    .line 663
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_a

    .line 664
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_a
    return-void
.end method

.method synthetic lambda$fetchSensorNameOnceAsync$13$org-lunaris-dolby-headtrack-HeadTrackController()V
    .registers 6

    .line 655
    :try_start_0
    const-string v0, "headpose"

    invoke-static {v0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v0

    iget-object v0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    if-eqz v0, :cond_3b

    .line 657
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_3b

    aget-object v3, v0, v2

    .line 658
    const-string v4, "name="

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_38

    const/4 v0, 0x5

    .line 659
    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 660
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3b

    .line 661
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda21;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_37
    .catchall {:try_start_0 .. :try_end_37} :catchall_3b

    return-void

    :cond_38
    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :catchall_3b
    :cond_3b
    return-void
.end method

.method synthetic lambda$new$4$org-lunaris-dolby-headtrack-HeadTrackController()V
    .registers 2

    .line 0
    const/4 v0, 0x0

    .line 136
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPushPosted:Z

    .line 137
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendHeldPose()V

    return-void
.end method

.method synthetic lambda$refreshAudioAndSpatialAsync$19$org-lunaris-dolby-headtrack-HeadTrackController(ILorg/lunaris/dolby/headtrack/SpatialStatus;JLjava/lang/String;Z)V
    .registers 8

    .line 909
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    if-eqz v0, :cond_3c

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    if-eq p1, v0, :cond_9

    goto :goto_3c

    .line 910
    :cond_9
    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    .line 911
    invoke-virtual {p2}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->shouldShowDock()Z

    move-result v0

    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->systemHeadTrackEnabled:Z

    .line 912
    invoke-direct {p0, p2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->syncSystemRecenter(Lorg/lunaris/dolby/headtrack/SpatialStatus;)V

    .line 913
    iput-wide p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeChannelMask:J

    .line 914
    iput-object p5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCodec:Ljava/lang/String;

    .line 915
    iput-boolean p6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeSpatialThread:Z

    .line 916
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->notifyDockVisibility()V

    .line 917
    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p2, :cond_24

    .line 918
    invoke-interface {p2}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    .line 920
    :cond_24
    iget-boolean p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    if-eqz p2, :cond_3c

    iget p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    if-ne p1, p2, :cond_3c

    .line 921
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 922
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollTask:Ljava/lang/Runnable;

    const-wide/16 p2, 0x7d0

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3c
    :goto_3c
    return-void
.end method

.method synthetic lambda$refreshAudioAndSpatialAsync$20$org-lunaris-dolby-headtrack-HeadTrackController(I)V
    .registers 11

    .line 890
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->polling:Z

    if-eqz v0, :cond_3c

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pollGen:I

    if-eq p1, v0, :cond_9

    goto :goto_3c

    .line 891
    :cond_9
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->querySpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;

    move-result-object v4

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    .line 896
    :try_start_11
    sget-object v5, Lorg/lunaris/dolby/info/PlaybackReader;->SYSTEM:Lorg/lunaris/dolby/info/PlaybackReader;

    invoke-virtual {v5}, Lorg/lunaris/dolby/info/PlaybackReader;->sample()Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    move-result-object v5

    .line 897
    iget-object v6, v5, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->playing:Lorg/lunaris/dolby/info/AudioDump$Playing;

    if-eqz v6, :cond_2d

    .line 898
    iget-object v7, v5, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->format:Lorg/lunaris/dolby/info/PlaybackFormat;

    if-eqz v7, :cond_2d

    .line 899
    iget-wide v1, v6, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    .line 900
    iget v6, v6, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v7, 0x7

    if-ne v6, v7, :cond_27

    const/4 v0, 0x1

    .line 901
    :cond_27
    iget-object v5, v5, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->format:Lorg/lunaris/dolby/info/PlaybackFormat;

    invoke-virtual {v5}, Lorg/lunaris/dolby/info/PlaybackFormat;->label()Ljava/lang/String;

    move-result-object v3
    :try_end_2d
    .catchall {:try_start_11 .. :try_end_2d} :catchall_2d

    :catchall_2d
    :cond_2d
    move v8, v0

    move-wide v5, v1

    move-object v7, v3

    .line 908
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;

    move-object v2, p0

    move v3, p1

    invoke-direct/range {v1 .. v8}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda13;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;ILorg/lunaris/dolby/headtrack/SpatialStatus;JLjava/lang/String;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3c
    :goto_3c
    return-void
.end method

.method synthetic lambda$refreshSpatialStatusAsync$17$org-lunaris-dolby-headtrack-HeadTrackController(Lorg/lunaris/dolby/headtrack/SpatialStatus;Z)V
    .registers 3

    .line 874
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->spatialStatus:Lorg/lunaris/dolby/headtrack/SpatialStatus;

    .line 875
    iput-boolean p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->systemHeadTrackEnabled:Z

    .line 876
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->syncSystemRecenter(Lorg/lunaris/dolby/headtrack/SpatialStatus;)V

    .line 877
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->notifyDockVisibility()V

    .line 878
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p1, :cond_11

    .line 879
    invoke-interface {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    .line 880
    :cond_11
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    if-eqz p1, :cond_28

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    if-eqz p1, :cond_28

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-nez p1, :cond_28

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez p1, :cond_28

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez p1, :cond_28

    .line 881
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startSensor()V

    :cond_28
    return-void
.end method

.method synthetic lambda$refreshSpatialStatusAsync$18$org-lunaris-dolby-headtrack-HeadTrackController()V
    .registers 5

    .line 871
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->querySpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;

    move-result-object v0

    .line 872
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->shouldShowDock()Z

    move-result v1

    .line 873
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda17;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Lorg/lunaris/dolby/headtrack/SpatialStatus;Z)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$registerSystemCallbacks$5$org-lunaris-dolby-headtrack-HeadTrackController(Landroid/media/Spatializer;Z)V
    .registers 3

    .line 247
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    return-void
.end method

.method synthetic lambda$sendBridgeCommand$6$org-lunaris-dolby-headtrack-HeadTrackController(Ljava/lang/String;)V
    .registers 5

    .line 477
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v0

    .line 478
    :try_start_3
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    if-nez v1, :cond_9

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_19

    return-void

    .line 480
    :cond_9
    :try_start_9
    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V

    .line 481
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_17
    .catchall {:try_start_9 .. :try_end_17} :catchall_17

    .line 484
    :catchall_17
    :try_start_17
    monitor-exit v0

    return-void

    :catchall_19
    move-exception p0

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_19

    throw p0
.end method

.method synthetic lambda$startPosePolling$14$org-lunaris-dolby-headtrack-HeadTrackController(Ljava/lang/String;)V
    .registers 2

    .line 734
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateSensorName(Ljava/lang/String;)V

    .line 735
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_a

    .line 736
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_a
    return-void
.end method

.method synthetic lambda$startPosePolling$15$org-lunaris-dolby-headtrack-HeadTrackController(FFF)V
    .registers 5

    .line 0
    const v0, 0x3ef5c28f    # 0.48f

    .line 742
    invoke-direct {p0, p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->applyHeadTrackerSample(FFFF)V

    return-void
.end method

.method synthetic lambda$startPosePolling$16$org-lunaris-dolby-headtrack-HeadTrackController()V
    .registers 20

    .line 0
    move-object/from16 v0, p0

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 708
    :cond_4
    :goto_4
    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    if-eqz v5, :cond_e4

    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    if-eqz v5, :cond_e4

    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    if-eqz v5, :cond_e4

    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-nez v5, :cond_e4

    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez v5, :cond_e4

    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez v5, :cond_e4

    .line 709
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 711
    :try_start_20
    const-string v5, "headpose"

    invoke-static {v5}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v5

    iget-object v5, v5, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    if-eqz v5, :cond_cc

    .line 712
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_cc

    .line 717
    const-string v9, "\n"

    invoke-virtual {v5, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    array-length v9, v5

    const/4 v10, 0x0

    const/4 v11, 0x0

    move v12, v10

    move-object v13, v11

    const/4 v14, 0x0

    const-wide/high16 v15, -0x4010000000000000L    # -1.0

    const/16 v17, 0x0

    move v11, v12

    :goto_41
    if-ge v14, v9, :cond_96

    aget-object v1, v5, v14

    .line 718
    const-string v2, "name="

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_4b
    .catchall {:try_start_20 .. :try_end_4b} :catchall_cc

    const/16 v18, 0x0

    const/4 v6, 0x5

    if-eqz v2, :cond_5a

    .line 719
    :try_start_50
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    move-object v13, v1

    goto :goto_93

    .line 720
    :cond_5a
    const-string v2, "pose="

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_93

    .line 721
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\\s+"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 722
    array-length v2, v1

    const/4 v6, 0x4

    if-lt v2, v6, :cond_93

    .line 723
    aget-object v2, v1, v18

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    const/16 v17, 0x1

    .line 724
    aget-object v2, v1, v17

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/4 v6, 0x2

    .line 725
    aget-object v6, v1, v6

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v10, 0x3

    .line 726
    aget-object v1, v1, v10

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    move v12, v1

    move v10, v2

    move v11, v6

    :cond_93
    :goto_93
    add-int/lit8 v14, v14, 0x1

    goto :goto_41

    :cond_96
    const/16 v18, 0x0

    if-eqz v13, :cond_b2

    .line 731
    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b2

    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b2

    .line 733
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda18;

    invoke-direct {v2, v0, v13}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda18;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_b2
    if-eqz v17, :cond_ce

    cmpl-double v1, v15, v3

    if-nez v1, :cond_c0

    .line 739
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    if-eqz v1, :cond_c0

    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z
    :try_end_be
    .catchall {:try_start_50 .. :try_end_be} :catchall_ce

    if-eqz v1, :cond_ce

    .line 742
    :cond_c0
    :try_start_c0
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda19;

    invoke-direct {v2, v0, v10, v11, v12}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda19;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;FFF)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_ca
    .catchall {:try_start_c0 .. :try_end_ca} :catchall_ca

    :catchall_ca
    move-wide v3, v15

    goto :goto_ce

    :catchall_cc
    :cond_cc
    const/16 v18, 0x0

    .line 747
    :catchall_ce
    :cond_ce
    :goto_ce
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long/2addr v1, v7

    const-wide/16 v5, 0x24

    sub-long/2addr v5, v1

    const-wide/16 v1, 0x4

    cmp-long v1, v5, v1

    if-lez v1, :cond_4

    .line 750
    :try_start_dc
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_df
    .catch Ljava/lang/InterruptedException; {:try_start_dc .. :try_end_df} :catch_e1

    goto/16 :goto_4

    :catch_e1
    move/from16 v1, v18

    goto :goto_e5

    :cond_e4
    const/4 v1, 0x0

    .line 753
    :goto_e5
    iput-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->poseLoopRunning:Z

    return-void
.end method

.method synthetic lambda$startSpatialBridge$10$org-lunaris-dolby-headtrack-HeadTrackController(I)V
    .registers 12

    .line 0
    const-string v0, "bridge handshake failed: "

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 553
    :try_start_4
    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_143

    if-eq p1, v3, :cond_1b

    .line 599
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v3

    .line 605
    :try_start_b
    monitor-exit v3
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_19

    .line 614
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    :goto_13
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 605
    :goto_17
    :try_start_17
    monitor-exit v3
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_19

    throw p0

    :catchall_19
    move-exception p0

    goto :goto_17

    .line 554
    :cond_1b
    :try_start_1b
    const-string v3, "spatial_bridge"

    invoke-static {v3}, Lorg/lunaris/dolby/info/InfoClient;->openStream(Ljava/lang/String;)Landroid/net/LocalSocket;

    move-result-object v3
    :try_end_21
    .catchall {:try_start_1b .. :try_end_21} :catchall_143

    .line 555
    :try_start_21
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    .line 556
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {v3}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v6, v7, v8}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 557
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_12f

    .line 558
    const-string v7, "OK"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12f

    .line 561
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_46
    .catchall {:try_start_21 .. :try_end_46} :catchall_141

    .line 562
    :try_start_46
    iget v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    if-eq p1, v6, :cond_81

    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_46 .. :try_end_4b} :catchall_12c

    .line 599
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v4

    .line 600
    :try_start_4e
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    if-ne v0, v3, :cond_5a

    if-eqz v3, :cond_5a

    .line 601
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    .line 602
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 603
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 605
    :cond_5a
    monitor-exit v4
    :try_end_5b
    .catchall {:try_start_4e .. :try_end_5b} :catchall_7e

    if-eqz v3, :cond_76

    .line 608
    :try_start_5d
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "C\nQ\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 609
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_73
    .catchall {:try_start_5d .. :try_end_73} :catchall_73

    .line 611
    :catchall_73
    :try_start_73
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_76
    .catchall {:try_start_73 .. :try_end_76} :catchall_76

    .line 614
    :catchall_76
    :cond_76
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    goto :goto_13

    :catchall_7e
    move-exception p0

    .line 605
    :try_start_7f
    monitor-exit v4
    :try_end_80
    .catchall {:try_start_7f .. :try_end_80} :catchall_7e

    throw p0

    .line 563
    :cond_81
    :try_start_81
    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 564
    iput-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    const/4 v4, 0x1

    .line 565
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 566
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_81 .. :try_end_89} :catchall_12c

    .line 568
    :try_start_89
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stopPosePolling()V

    .line 569
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda11;

    invoke-direct {v6, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda11;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 576
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a1

    .line 577
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->fetchSensorNameOnceAsync()V

    .line 581
    :catch_a1
    :cond_a1
    :goto_a1
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    if-ne p1, v0, :cond_f6

    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f6

    .line 582
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x2

    if-le v6, v7, :cond_a1

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v8, 0x50

    if-ne v6, v8, :cond_a1

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v8, 0x20

    if-ne v6, v8, :cond_a1

    .line 583
    iget-boolean v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-eqz v6, :cond_c7

    goto :goto_a1

    .line 584
    :cond_c7
    invoke-virtual {v0, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v6, "\\s+"

    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 585
    array-length v6, v0
    :try_end_d6
    .catchall {:try_start_89 .. :try_end_d6} :catchall_141

    const/4 v8, 0x3

    if-lt v6, v8, :cond_a1

    .line 587
    :try_start_d9
    aget-object v6, v0, v1

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    .line 588
    aget-object v8, v0, v4

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    .line 589
    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    .line 590
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v9, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;

    invoke-direct {v9, p0, v6, v8, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda12;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;FFF)V

    invoke-virtual {v7, v9}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_f5
    .catch Ljava/lang/NumberFormatException; {:try_start_d9 .. :try_end_f5} :catch_a1
    .catchall {:try_start_d9 .. :try_end_f5} :catchall_141

    goto :goto_a1

    .line 599
    :cond_f6
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v0

    .line 600
    :try_start_f9
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    if-ne v4, v3, :cond_105

    if-eqz v3, :cond_105

    .line 601
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    .line 602
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 603
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 605
    :cond_105
    monitor-exit v0
    :try_end_106
    .catchall {:try_start_f9 .. :try_end_106} :catchall_129

    if-eqz v3, :cond_121

    .line 608
    :try_start_108
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "C\nQ\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 609
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_11e
    .catchall {:try_start_108 .. :try_end_11e} :catchall_11e

    .line 611
    :catchall_11e
    :try_start_11e
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_121
    .catchall {:try_start_11e .. :try_end_121} :catchall_121

    .line 614
    :catchall_121
    :cond_121
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    goto :goto_191

    :catchall_129
    move-exception p0

    .line 605
    :try_start_12a
    monitor-exit v0
    :try_end_12b
    .catchall {:try_start_12a .. :try_end_12b} :catchall_129

    throw p0

    :catchall_12c
    move-exception v4

    .line 566
    :try_start_12d
    monitor-exit v0
    :try_end_12e
    .catchall {:try_start_12d .. :try_end_12e} :catchall_12c

    :try_start_12e
    throw v4

    .line 559
    :cond_12f
    new-instance v4, Ljava/io/IOException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_141
    .catchall {:try_start_12e .. :try_end_141} :catchall_141

    :catchall_141
    move-exception v0

    goto :goto_145

    :catchall_143
    move-exception v0

    move-object v3, v2

    .line 597
    :goto_145
    :try_start_145
    const-string v4, "DolbyHeadTrack"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "spatial_bridge ended: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15f
    .catchall {:try_start_145 .. :try_end_15f} :catchall_198

    .line 599
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v0

    .line 600
    :try_start_162
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    if-ne v4, v3, :cond_16e

    if-eqz v3, :cond_16e

    .line 601
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    .line 602
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 603
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 605
    :cond_16e
    monitor-exit v0
    :try_end_16f
    .catchall {:try_start_162 .. :try_end_16f} :catchall_195

    if-eqz v3, :cond_18a

    .line 608
    :try_start_171
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const-string v1, "C\nQ\n"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 609
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_187
    .catchall {:try_start_171 .. :try_end_187} :catchall_187

    .line 611
    :catchall_187
    :try_start_187
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_18a
    .catchall {:try_start_187 .. :try_end_18a} :catchall_18a

    .line 614
    :catchall_18a
    :cond_18a
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    :goto_191
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_195
    move-exception p0

    .line 605
    :try_start_196
    monitor-exit v0
    :try_end_197
    .catchall {:try_start_196 .. :try_end_197} :catchall_195

    throw p0

    :catchall_198
    move-exception v0

    .line 599
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeIoLock:Ljava/lang/Object;

    monitor-enter v4

    .line 600
    :try_start_19c
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    if-ne v5, v3, :cond_1a8

    if-eqz v3, :cond_1a8

    .line 601
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeOut:Ljava/io/OutputStream;

    .line 602
    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeSock:Landroid/net/LocalSocket;

    .line 603
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    .line 605
    :cond_1a8
    monitor-exit v4
    :try_end_1a9
    .catchall {:try_start_19c .. :try_end_1a9} :catchall_1cf

    if-eqz v3, :cond_1c4

    .line 608
    :try_start_1ab
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    const-string v2, "C\nQ\n"

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 609
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V
    :try_end_1c1
    .catchall {:try_start_1ab .. :try_end_1c1} :catchall_1c1

    .line 611
    :catchall_1c1
    :try_start_1c1
    invoke-virtual {v3}, Landroid/net/LocalSocket;->close()V
    :try_end_1c4
    .catchall {:try_start_1c1 .. :try_end_1c4} :catchall_1c4

    .line 614
    :catchall_1c4
    :cond_1c4
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 625
    throw v0

    :catchall_1cf
    move-exception p0

    .line 605
    :try_start_1d0
    monitor-exit v4
    :try_end_1d1
    .catchall {:try_start_1d0 .. :try_end_1d1} :catchall_1cf

    throw p0
.end method

.method synthetic lambda$startSpatialBridge$7$org-lunaris-dolby-headtrack-HeadTrackController(I)V
    .registers 3

    .line 570
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    if-eq p1, v0, :cond_5

    goto :goto_f

    .line 571
    :cond_5
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendHeldPose()V

    .line 572
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_f

    .line 573
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_f
    :goto_f
    return-void
.end method

.method synthetic lambda$startSpatialBridge$8$org-lunaris-dolby-headtrack-HeadTrackController(FFF)V
    .registers 4

    .line 590
    invoke-direct {p0, p1, p2, p3}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->applyNativeHeadToStageSample(FFF)V

    return-void
.end method

.method synthetic lambda$startSpatialBridge$9$org-lunaris-dolby-headtrack-HeadTrackController(I)V
    .registers 3

    .line 615
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeGen:I

    if-eq p1, v0, :cond_5

    goto :goto_29

    :cond_5
    const/4 p1, 0x0

    .line 616
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeLoopRunning:Z

    .line 617
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p1, :cond_f

    .line 618
    invoke-interface {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    .line 620
    :cond_f
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    if-eqz p1, :cond_29

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activityResumed:Z

    if-eqz p1, :cond_29

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-nez p1, :cond_29

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez p1, :cond_29

    .line 621
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startSensor()V

    .line 622
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorRegistered:Z

    if-nez p1, :cond_29

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->startPosePolling()V

    :cond_29
    :goto_29
    return-void
.end method

.method public pushSimulatedPose(FFFF)V
    .registers 7

    .line 436
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    if-nez v0, :cond_9

    const/4 v0, 0x4

    new-array v0, v0, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    .line 437
    :cond_9
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->heldPose:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p2, 0x2

    aput p3, v0, p2

    const/4 p2, 0x3

    aput p4, v0, p2

    .line 438
    iget-boolean p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    if-nez p2, :cond_1c

    goto :goto_39

    .line 439
    :cond_1c
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p2

    .line 440
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->lastSimPushMs:J

    sub-long/2addr p2, v0

    const-wide/16 v0, 0x1e

    sub-long/2addr v0, p2

    const-wide/16 p2, 0x0

    cmp-long p2, v0, p2

    if-lez p2, :cond_3a

    .line 442
    iget-boolean p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPushPosted:Z

    if-nez p2, :cond_39

    .line 443
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPushPosted:Z

    .line 444
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->main:Landroid/os/Handler;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->trailingPush:Ljava/lang/Runnable;

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_39
    :goto_39
    return-void

    .line 448
    :cond_3a
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendHeldPose()V

    return-void
.end method

.method public recenter()V
    .registers 14

    const/4 v0, 0x0

    .line 408
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->autoRecentering:Z

    .line 409
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->stillSinceMs:J

    .line 410
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bridgeConnected:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_32

    .line 411
    const-string v1, "R\n"

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sendBridgeCommand(Ljava/lang/String;)V

    .line 412
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    invoke-static {v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 413
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    aput v4, v1, v0

    aput v4, v1, v3

    aput v4, v1, v2

    .line 414
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz v5, :cond_63

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 415
    invoke-interface/range {v5 .. v12}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onPoseChanged(FFFFFFF)V

    return-void

    .line 418
    :cond_32
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->sensorStreaming:Z

    if-eqz v1, :cond_64

    .line 419
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRef:[F

    const/4 v6, 0x4

    invoke-static {v1, v0, v5, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 420
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qRaw:[F

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qStillAnchor:[F

    invoke-static {v1, v0, v5, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 421
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->qSmooth:[F

    invoke-static {v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 422
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->eulerDeg:[F

    aput v4, v1, v0

    aput v4, v1, v3

    aput v4, v1, v2

    .line 423
    iput-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    .line 424
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz v5, :cond_63

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 425
    invoke-interface/range {v5 .. v12}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onPoseChanged(FFFFFFF)V

    :cond_63
    return-void

    .line 427
    :cond_64
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    return-void
.end method

.method public refreshSpatialStatusAsync()V
    .registers 3

    .line 870
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->bg:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$$ExternalSyntheticLambda20;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackController;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public releaseObserver(Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;)V
    .registers 3

    .line 327
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eq v0, p1, :cond_5

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 328
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    .line 329
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->rawPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    const/4 p1, 0x0

    .line 330
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setScreenVisible(Z)V

    return-void
.end method

.method public setAlwaysShow(Z)V
    .registers 4

    .line 338
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->alwaysShow:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 339
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->alwaysShow:Z

    .line 340
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "head_track_always_show"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 341
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->notifyDockVisibility()V

    return-void
.end method

.method public setCalibration(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)V
    .registers 4

    if-eqz p1, :cond_2e

    .line 272
    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2e

    .line 273
    :cond_9
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->activeCalibration:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    .line 274
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->currentCalibrationKey()Ljava/lang/String;

    move-result-object v0

    .line 275
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->loadedCalKey:Ljava/lang/String;

    .line 276
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->encode(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    .line 277
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    .line 278
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    if-eqz p0, :cond_2e

    .line 279
    invoke-interface {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;->onStatusChanged()V

    :cond_2e
    :goto_2e
    return-void
.end method

.method public setLivePaused(Z)V
    .registers 3

    .line 514
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 515
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->livePaused:Z

    .line 516
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateLiveSession()V

    return-void
.end method

.method public setObserver(Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;)V
    .registers 2

    .line 255
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->observer:Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;

    return-void
.end method

.method public setRawPoseListener(Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;)V
    .registers 2

    .line 259
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->rawPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    return-void
.end method

.method public setScreenVisible(Z)V
    .registers 3

    .line 397
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 398
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->screenVisible:Z

    if-eqz p1, :cond_e

    const/4 p1, 0x0

    .line 400
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasRef:Z

    .line 401
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasSample:Z

    .line 403
    :cond_e
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->updateLiveSession()V

    return-void
.end method
