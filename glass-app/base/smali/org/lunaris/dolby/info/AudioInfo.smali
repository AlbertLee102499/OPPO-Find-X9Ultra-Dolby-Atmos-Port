.class public final Lorg/lunaris/dolby/info/AudioInfo;
.super Ljava/lang/Object;
.source "AudioInfo.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "dolby_audio_info"

.field private static final ID:I = 0xe76

.field private static final LISTENER:Ljava/lang/String; = "org.lunaris.dolby.service.DolbyNotificationListener"

.field private static final PREF:Ljava/lang/String; = "audio_info_notification"

.field private static final PREF_ASKED:Ljava/lang/String; = "audio_info_asked"

.field private static final PREF_QUIET:Ljava/lang/String; = "audio_info_keepalive_hidden"

.field private static final QUIET:J = 0x9c4L

.field private static final SLOW_AFTER:I = 0x3

.field private static final SLOW_TICK:J = 0x2710L

.field private static final TAG:Ljava/lang/String; = "DolbyAudioInfo"

.field private static final TICK:J = 0x7d0L

.field private static final TIMEOUT:J = 0x61a8L

.field private static volatile running:Lorg/lunaris/dolby/info/AudioInfo;


# instance fields
.field private final activeSessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

.field private final audio:Landroid/media/AudioManager;

.field private bt:Ljava/lang/String;

.field private btAt:J

.field private btDevice:J

.field private volatile closed:Z

.field private configsPlaying:Z

.field private final ctx:Landroid/content/Context;

.field private failures:J

.field private h:Landroid/os/Handler;

.field private lastApp:Ljava/lang/String;

.field private lastText:Ljava/lang/String;

.field private lastUid:I

.field private misses:I

.field private nextTickAt:J

.field private final nm:Landroid/app/NotificationManager;

.field private final playback:Landroid/media/AudioManager$AudioPlaybackCallback;

.field private playing:Z

.field private final power:Landroid/os/PowerManager;

.field private quietSince:J

.field private quietTries:J

.field private final reader:Lorg/lunaris/dolby/info/PlaybackReader;

.field private final screen:Landroid/content/BroadcastReceiver;

.field private final sessionState:Landroid/media/session/MediaController$Callback;

.field private sessions:Landroid/media/session/MediaSessionManager;

.field private sessionsPlaying:Z

.field private shown:Z

.field private shownAt:J

.field private final thread:Landroid/os/HandlerThread;

.field private final tick:Ljava/lang/Runnable;

.field private final watched:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$CSk0mW8HZDTm2gnKNNEr4wCdcS4(Lorg/lunaris/dolby/info/AudioInfo;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/info/AudioInfo;->watch(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_tIY87kQHeyFzYV6Wf80hIRx2IQ(Lorg/lunaris/dolby/info/AudioInfo;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->run()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mattachSessions(Lorg/lunaris/dolby/info/AudioInfo;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->attachSessions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mkick(Lorg/lunaris/dolby/info/AudioInfo;J)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msessionsChanged(Lorg/lunaris/dolby/info/AudioInfo;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->sessionsChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdate(Lorg/lunaris/dolby/info/AudioInfo;Ljava/util/List;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/info/AudioInfo;->update(Ljava/util/List;)V

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 169
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "dolby-audio-info"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->thread:Landroid/os/HandlerThread;

    .line 159
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    const-wide/16 v0, -0x1

    .line 163
    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nextTickAt:J

    const/4 v0, -0x1

    .line 165
    iput v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastUid:I

    .line 167
    sget-object v0, Lorg/lunaris/dolby/info/PlaybackReader;->SYSTEM:Lorg/lunaris/dolby/info/PlaybackReader;

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->reader:Lorg/lunaris/dolby/info/PlaybackReader;

    .line 176
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfo$1;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo$1;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->playback:Landroid/media/AudioManager$AudioPlaybackCallback;

    .line 182
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda2;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->activeSessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    .line 184
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfo$2;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo$2;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionState:Landroid/media/session/MediaController$Callback;

    .line 189
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfo$3;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo$3;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->screen:Landroid/content/BroadcastReceiver;

    .line 193
    new-instance v0, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda3;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->tick:Ljava/lang/Runnable;

    .line 170
    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    .line 171
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->audio:Landroid/media/AudioManager;

    .line 172
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nm:Landroid/app/NotificationManager;

    .line 173
    const-class v0, Landroid/os/PowerManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->power:Landroid/os/PowerManager;

    return-void
.end method

.method private app(I)Ljava/lang/String;
    .registers 6

    .line 415
    iget v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastUid:I

    if-ne p1, v0, :cond_7

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastApp:Ljava/lang/String;

    return-object p0

    .line 416
    :cond_7
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 417
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    .line 418
    array-length v3, v1

    if-nez v3, :cond_18

    goto :goto_2c

    :cond_18
    const/4 v3, 0x0

    .line 420
    :try_start_19
    aget-object v1, v1, v3

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 421
    iput p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastUid:I

    .line 422
    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastApp:Ljava/lang/String;
    :try_end_2b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_19 .. :try_end_2b} :catch_2c

    return-object v0

    :catch_2c
    :cond_2c
    :goto_2c
    return-object v2
.end method

.method private attachSessions()V
    .registers 5

    .line 234
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    if-nez v0, :cond_57

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_9

    goto :goto_57

    .line 235
    :cond_9
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    const-class v1, Landroid/media/session/MediaSessionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    if-nez v0, :cond_16

    goto :goto_57

    .line 237
    :cond_16
    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    const-string v3, "org.lunaris.dolby.service.DolbyNotificationListener"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 239
    :try_start_1f
    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->activeSessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    iget-object v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    invoke-virtual {v0, v2, v1, v3}, Landroid/media/session/MediaSessionManager;->addOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;Landroid/content/ComponentName;Landroid/os/Handler;)V

    .line 240
    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    .line 241
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/AudioInfo;->watch(Ljava/util/List;)V
    :try_end_2f
    .catch Ljava/lang/SecurityException; {:try_start_1f .. :try_end_2f} :catch_50
    .catch Ljava/lang/RuntimeException; {:try_start_1f .. :try_end_2f} :catch_30

    return-void

    :catch_30
    move-exception v0

    .line 245
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sessions: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DolbyAudioInfo"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 246
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_57

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->detachSessions()V

    goto :goto_57

    .line 243
    :catch_50
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_57

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->detachSessions()V

    :cond_57
    :goto_57
    return-void
.end method

.method public static canNotify(Landroid/content/Context;)Z
    .registers 2

    .line 84
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_18

    const-class v0, Landroid/app/NotificationManager;

    .line 85
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private changed()V
    .registers 8

    .line 297
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->configsPlaying:Z

    const-wide/16 v1, 0x0

    if-nez v0, :cond_2d

    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionsPlaying:Z

    if-eqz v0, :cond_b

    goto :goto_2d

    .line 303
    :cond_b
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->playing:Z

    if-eqz v0, :cond_2c

    .line 304
    iget-wide v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    cmp-long v0, v3, v1

    if-nez v0, :cond_1b

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    .line 306
    :cond_1b
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-wide v5, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x9c4

    sub-long/2addr v5, v3

    invoke-static {v1, v2, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    :cond_2c
    return-void

    :cond_2d
    :goto_2d
    const/4 v0, 0x0

    .line 299
    iput v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->misses:I

    .line 300
    iput-wide v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    const/4 v0, 0x1

    .line 301
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->playing:Z

    const-wide/16 v0, 0x12c

    .line 302
    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    return-void
.end method

.method private close()V
    .registers 3

    const/4 v0, 0x1

    .line 211
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    .line 212
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->audio:Landroid/media/AudioManager;

    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->playback:Landroid/media/AudioManager$AudioPlaybackCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;)V

    .line 213
    :try_start_a
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->screen:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_11} :catch_11

    .line 214
    :catch_11
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 215
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda4;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 216
    const-string p0, "DolbyAudioInfo"

    const-string v0, "stopped"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private detachSessions()V
    .registers 4

    .line 251
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    if-eqz v0, :cond_c

    .line 252
    :try_start_4
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->activeSessions:Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSessionManager;->removeOnActiveSessionsChangedListener(Landroid/media/session/MediaSessionManager$OnActiveSessionsChangedListener;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_9} :catch_9

    :catch_9
    const/4 v0, 0x0

    .line 253
    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessions:Landroid/media/session/MediaSessionManager;

    .line 255
    :cond_c
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 256
    :try_start_1e
    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionState:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_23
    .catch Ljava/lang/RuntimeException; {:try_start_1e .. :try_end_23} :catch_12

    goto :goto_12

    .line 258
    :cond_24
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionsPlaying:Z

    return-void
.end method

.method private device(J)Ljava/lang/String;
    .registers 11

    .line 393
    invoke-static {p1, p2}, Lorg/lunaris/dolby/info/AudioNames;->device(J)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_46

    .line 396
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v2, 0x1

    :goto_e
    const-wide/32 v4, 0x8000000

    cmp-long v4, v2, v4

    if-gtz v4, :cond_38

    and-long v4, p1, v2

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-eqz v4, :cond_36

    .line 398
    invoke-static {v2, v3}, Lorg/lunaris/dolby/info/AudioNames;->device(J)[Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_24

    goto :goto_36

    .line 399
    :cond_24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2f

    const-string v4, " + "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    :cond_2f
    invoke-direct {p0, v2, v3}, Lorg/lunaris/dolby/info/AudioInfo;->device(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_36
    :goto_36
    shl-long/2addr v2, v1

    goto :goto_e

    .line 402
    :cond_38
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_43

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_43
    const-string p0, "\u672a\u77e5\u8bbe\u5907"

    return-object p0

    :cond_46
    const/4 p1, 0x0

    .line 404
    aget-object p2, v0, p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v2, 0x2

    if-eq p2, v2, :cond_8c

    if-ne p2, v1, :cond_55

    goto :goto_8c

    .line 406
    :cond_55
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->audio:Landroid/media/AudioManager;

    invoke-virtual {p0, v2}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    array-length v2, p0

    :goto_5c
    if-ge p1, v2, :cond_87

    aget-object v3, p0, p1

    .line 407
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4

    if-eq v4, p2, :cond_67

    goto :goto_84

    .line 408
    :cond_67
    invoke-virtual {v3}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v3

    if-eqz v3, :cond_84

    .line 409
    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-lez v4, :cond_84

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_84

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_84
    :goto_84
    add-int/lit8 p1, p1, 0x1

    goto :goto_5c

    .line 411
    :cond_87
    aget-object p0, v0, v1

    check-cast p0, Ljava/lang/String;

    return-object p0

    .line 405
    :cond_8c
    :goto_8c
    aget-object p0, v0, v1

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private hide()V
    .registers 3

    .line 350
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->shown:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nm:Landroid/app/NotificationManager;

    const/16 v1, 0xe76

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    :cond_b
    const/4 v0, 0x0

    .line 351
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->shown:Z

    const/4 v0, 0x0

    .line 352
    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastText:Ljava/lang/String;

    return-void
.end method

.method private hideKeepAlive()V
    .registers 6

    .line 439
    iget-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietTries:J

    const-wide/16 v2, 0x3

    cmp-long v0, v0, v2

    if-gez v0, :cond_62

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioInfo;->canNotify(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "audio_info_keepalive_hidden"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_62

    .line 440
    :cond_20
    iget-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietTries:J

    const-wide/16 v3, 0x1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietTries:J

    .line 442
    :try_start_27
    const-string v0, "quiet"

    invoke-static {v0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v0

    iget-object v0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    const-string v1, "ok"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_62

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v0, 0x1

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_27 .. :try_end_49} :catch_4a

    return-void

    :catch_4a
    move-exception p0

    .line 444
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quiet: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyAudioInfo"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_62
    :goto_62
    return-void
.end method

.method public static isEnabled(Landroid/content/Context;)Z
    .registers 3

    .line 66
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "audio_info_notification"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static keep(Landroid/content/Context;Z)Z
    .registers 2

    if-nez p1, :cond_b

    .line 145
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->isEnabled(Landroid/content/Context;)Z

    move-result p0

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

.method private kick(J)V
    .registers 7

    .line 312
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    if-nez v0, :cond_2b

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    if-nez v0, :cond_9

    goto :goto_2b

    .line 313
    :cond_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 314
    iget-wide p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->nextTickAt:J

    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-ltz v2, :cond_1b

    cmp-long p1, p1, v0

    if-gtz p1, :cond_1b

    goto :goto_2b

    .line 315
    :cond_1b
    iget-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    iget-object p2, p0, Lorg/lunaris/dolby/info/AudioInfo;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 316
    iget-object p1, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    iget-object p2, p0, Lorg/lunaris/dolby/info/AudioInfo;->tick:Ljava/lang/Runnable;

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;J)Z

    .line 317
    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nextTickAt:J

    :cond_2b
    :goto_2b
    return-void
.end method

.method static synthetic lambda$resumed$0(Lorg/lunaris/dolby/info/AudioInfo;)V
    .registers 3

    .line 135
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    if-nez v0, :cond_f

    .line 136
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->attachSessions()V

    .line 137
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->hideKeepAlive()V

    const-wide/16 v0, 0x12c

    .line 138
    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    :cond_f
    return-void
.end method

.method private open()V
    .registers 10

    .line 196
    new-instance v0, Landroid/app/NotificationChannel;

    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "\u5f53\u524d\u97f3\u9891\u4fe1\u606f"

    goto :goto_d

    :cond_b
    const-string v1, "Current audio info"

    :goto_d
    const/4 v2, 0x2

    const-string v3, "dolby_audio_info"

    invoke-direct {v0, v3, v1, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v1, 0x0

    .line 197
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v2, 0x0

    .line 198
    invoke-virtual {v0, v2, v2}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 199
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    const/4 v1, 0x1

    .line 200
    invoke-virtual {v0, v1}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 201
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->nm:Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 202
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 203
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->thread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    .line 204
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->audio:Landroid/media/AudioManager;

    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->playback:Landroid/media/AudioManager$AudioPlaybackCallback;

    invoke-virtual {v1, v2, v0}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    .line 205
    iget-object v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lorg/lunaris/dolby/info/AudioInfo;->screen:Landroid/content/BroadcastReceiver;

    new-instance v5, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-direct {v5, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    const/4 v8, 0x4

    const/4 v6, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 206
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    new-instance v1, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 207
    const-string p0, "DolbyAudioInfo"

    const-string v0, "started"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 2

    .line 70
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    invoke-virtual {v0, p0}, Lorg/lunaris/dolby/service/DolbyStateStore;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private problem()V
    .registers 5

    .line 449
    iget-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->failures:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->failures:J

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    if-gez v0, :cond_e

    return-void

    .line 450
    :cond_e
    new-instance v0, Lorg/lunaris/dolby/info/AudioText;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioText;-><init>()V

    .line 451
    const-string v1, "\u8bfb\u4e0d\u5230\u5f53\u524d\u97f3\u9891\u4fe1\u606f"

    iput-object v1, v0, Lorg/lunaris/dolby/info/AudioText;->title:Ljava/lang/String;

    .line 452
    const-string v1, "\u6a21\u5757\u7684\u540e\u53f0\u5c0f\u7a0b\u5e8f\u6ca1\u6709\u56de\u5e94"

    iput-object v1, v0, Lorg/lunaris/dolby/info/AudioText;->summary:Ljava/lang/String;

    .line 453
    iget-object v1, v0, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    const-string v2, "\u8bf7\u5728 KernelSU \u91cc\u70b9\u8fd9\u4e2a\u6a21\u5757\u7684\u201c\u64cd\u4f5c\u201d\uff0c\u770b\u201c\u97f3\u9891\u4fe1\u606f\u201d\u4e00\u884c\u3002"

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/AudioInfo;->show(Lorg/lunaris/dolby/info/AudioText;)V

    return-void
.end method

.method private profileName(I)Ljava/lang/String;
    .registers 6

    .line 380
    const-string v0, "array"

    :try_start_2
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 381
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    .line 382
    const-string v2, "dolby_profile_entries"

    invoke-virtual {v1, v2, v0, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 383
    const-string v3, "dolby_profile_values"

    invoke-virtual {v1, v3, v0, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    .line 384
    :goto_23
    array-length v1, p0

    if-ge v0, v1, :cond_3b

    array-length v1, v2

    if-ge v0, v1, :cond_3b

    .line 385
    aget-object v1, p0, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-ne v1, p1, :cond_38

    aget-object p0, v2, v0
    :try_end_37
    .catchall {:try_start_2 .. :try_end_37} :catchall_3b

    return-object p0

    :cond_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :catchall_3b
    :cond_3b
    const/4 p0, 0x0

    return-object p0
.end method

.method private refresh()Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 357
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioInfo;->canNotify(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_a

    return v1

    .line 358
    :cond_a
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->reader:Lorg/lunaris/dolby/info/PlaybackReader;

    invoke-virtual {v0}, Lorg/lunaris/dolby/info/PlaybackReader;->sample()Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;

    move-result-object v0

    .line 359
    iget-object v2, v0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->playing:Lorg/lunaris/dolby/info/AudioDump$Playing;

    if-eqz v2, :cond_96

    .line 360
    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->format:Lorg/lunaris/dolby/info/PlaybackFormat;

    if-nez v3, :cond_1a

    goto/16 :goto_96

    .line 361
    :cond_1a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 362
    iget-wide v5, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    invoke-static {v5, v6}, Lorg/lunaris/dolby/info/AudioNames;->bluetooth(J)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_2a

    iput-object v6, p0, Lorg/lunaris/dolby/info/AudioInfo;->bt:Ljava/lang/String;

    goto :goto_4d

    .line 363
    :cond_2a
    iget-wide v7, p0, Lorg/lunaris/dolby/info/AudioInfo;->btDevice:J

    iget-wide v9, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    cmp-long v5, v7, v9

    if-nez v5, :cond_3d

    iget-wide v7, p0, Lorg/lunaris/dolby/info/AudioInfo;->btAt:J

    sub-long v7, v3, v7

    const-wide/32 v9, 0xea60

    cmp-long v5, v7, v9

    if-lez v5, :cond_4d

    .line 364
    :cond_3d
    const-string v5, "bluetooth"

    invoke-static {v5}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v5

    iget-object v5, v5, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    invoke-static {v5}, Lorg/lunaris/dolby/info/AudioDump;->bluetooth(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lorg/lunaris/dolby/info/AudioInfo;->bt:Ljava/lang/String;

    .line 365
    iput-wide v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->btAt:J

    .line 367
    :cond_4d
    :goto_4d
    iget-wide v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    iput-wide v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->btDevice:J

    .line 368
    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iget-wide v4, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    invoke-static {v3, v4, v5}, Lorg/lunaris/dolby/info/AudioNames;->hardwareRate(Ljava/lang/String;J)I

    move-result v3

    iput v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->hardRate:I

    .line 369
    sget-object v3, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    iget-object v4, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {v3, v4}, Lorg/lunaris/dolby/service/DolbyStateStore;->isEnabled(Landroid/content/Context;)Z

    move-result v7

    .line 370
    iget-object v3, v0, Lorg/lunaris/dolby/info/PlaybackReader$Snapshot;->format:Lorg/lunaris/dolby/info/PlaybackFormat;

    iget-wide v4, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    invoke-direct {p0, v4, v5}, Lorg/lunaris/dolby/info/AudioInfo;->device(J)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lorg/lunaris/dolby/info/AudioInfo;->bt:Ljava/lang/String;

    move-object v0, v6

    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->spat()Ljava/lang/String;

    move-result-object v6

    iget v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->uid:I

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/AudioInfo;->app(I)Ljava/lang/String;

    move-result-object v8

    if-eqz v7, :cond_86

    .line 371
    sget-object v0, Lorg/lunaris/dolby/service/DolbyStateStore;->INSTANCE:Lorg/lunaris/dolby/service/DolbyStateStore;

    iget-object v9, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v9}, Lorg/lunaris/dolby/service/DolbyStateStore;->currentProfile(Landroid/content/Context;)I

    move-result v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/AudioInfo;->profileName(I)Ljava/lang/String;

    move-result-object v0

    :cond_86
    move-object v9, v0

    .line 370
    invoke-static/range {v2 .. v9}, Lorg/lunaris/dolby/info/AudioText;->of(Lorg/lunaris/dolby/info/AudioDump$Playing;Lorg/lunaris/dolby/info/PlaybackFormat;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioText;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/AudioInfo;->show(Lorg/lunaris/dolby/info/AudioText;)V

    const-wide/16 v2, 0x0

    .line 372
    iput-wide v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->failures:J

    .line 373
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->hideKeepAlive()V

    return v1

    .line 360
    :cond_96
    :goto_96
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->hide()V

    const/4 p0, 0x0

    return p0
.end method

.method private static requestPermission(Landroid/content/Context;)V
    .registers 5

    .line 90
    const-string v0, "audio_info_asked"

    move-object v1, p0

    .line 91
    :goto_3
    instance-of v2, v1, Landroid/app/Activity;

    if-nez v2, :cond_12

    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_12

    check-cast v1, Landroid/content/ContextWrapper;

    invoke-virtual {v1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_3

    .line 93
    :cond_12
    :try_start_12
    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_3f

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_3f

    .line 94
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v2, 0x1

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 95
    check-cast v1, Landroid/app/Activity;

    const-string p0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xe76

    invoke-virtual {v1, p0, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    return-void

    .line 97
    :cond_3f
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.provider.extra.APP_PACKAGE"

    .line 98
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 97
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_59
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_59} :catch_5a

    return-void

    :catch_5a
    move-exception p0

    .line 101
    const-string v0, "DolbyAudioInfo"

    const-string v1, "request permission"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public static resumed()V
    .registers 3

    .line 131
    const-class v0, Lorg/lunaris/dolby/info/AudioInfo;

    monitor-enter v0

    .line 132
    :try_start_3
    sget-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;

    .line 133
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_13

    if-eqz v1, :cond_12

    .line 134
    iget-object v0, v1, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lorg/lunaris/dolby/info/AudioInfo$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/info/AudioInfo;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_12
    return-void

    :catchall_13
    move-exception v1

    .line 133
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v1
.end method

.method private run()V
    .registers 9

    const-wide/16 v0, -0x1

    .line 321
    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nextTickAt:J

    .line 322
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    if-eqz v0, :cond_9

    goto :goto_40

    .line 323
    :cond_9
    iget-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_3c

    .line 324
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-wide v6, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x992

    cmp-long v0, v4, v6

    if-ltz v0, :cond_2a

    .line 325
    iput-boolean v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->playing:Z

    .line 326
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->hide()V

    .line 327
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->reader:Lorg/lunaris/dolby/info/PlaybackReader;

    invoke-virtual {p0}, Lorg/lunaris/dolby/info/PlaybackReader;->invalidate()V

    return-void

    .line 330
    :cond_2a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v4, p0, Lorg/lunaris/dolby/info/AudioInfo;->quietSince:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x9c4

    sub-long/2addr v4, v0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    return-void

    .line 333
    :cond_3c
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->playing:Z

    if-nez v0, :cond_41

    :goto_40
    return-void

    .line 335
    :cond_41
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->power:Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_52

    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->hide()V

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->reader:Lorg/lunaris/dolby/info/PlaybackReader;

    invoke-virtual {p0}, Lorg/lunaris/dolby/info/PlaybackReader;->invalidate()V

    return-void

    .line 338
    :cond_52
    :try_start_52
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->refresh()Z

    move-result v0
    :try_end_56
    .catchall {:try_start_52 .. :try_end_56} :catchall_57

    goto :goto_73

    :catchall_57
    move-exception v0

    .line 340
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "refresh: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "DolbyAudioInfo"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->problem()V

    move v0, v1

    :goto_73
    if-nez v0, :cond_81

    .line 344
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->configsPlaying:Z

    if-eqz v0, :cond_7a

    goto :goto_81

    .line 345
    :cond_7a
    iget v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->misses:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->misses:I

    goto :goto_83

    .line 344
    :cond_81
    :goto_81
    iput v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->misses:I

    .line 346
    :goto_83
    iget v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->misses:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_8b

    const-wide/16 v0, 0x2710

    goto :goto_8d

    :cond_8b
    const-wide/16 v0, 0x7d0

    :goto_8d
    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/info/AudioInfo;->kick(J)V

    return-void
.end method

.method private sessionsChanged()V
    .registers 4

    .line 281
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_6
    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 283
    :try_start_12
    invoke-virtual {v1}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v1
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_16} :catch_6

    if-nez v1, :cond_19

    goto :goto_6

    .line 285
    :cond_19
    invoke-virtual {v1}, Landroid/media/session/PlaybackState;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_29

    const/4 v2, 0x6

    if-eq v1, v2, :cond_29

    const/4 v2, 0x4

    if-eq v1, v2, :cond_29

    const/4 v2, 0x5

    if-ne v1, v2, :cond_6

    :cond_29
    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    .line 290
    :goto_2c
    iget-boolean v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionsPlaying:Z

    if-ne v0, v1, :cond_31

    return-void

    .line 291
    :cond_31
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionsPlaying:Z

    .line 292
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->changed()V

    return-void
.end method

.method public static setEnabled(Landroid/content/Context;Z)V
    .registers 4

    .line 75
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "audio_info_notification"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p1, :cond_1c

    .line 76
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->canNotify(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->requestPermission(Landroid/content/Context;)V

    :cond_1c
    if-eqz p1, :cond_22

    .line 77
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->start(Landroid/content/Context;)V

    goto :goto_25

    .line 78
    :cond_22
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->stop()V

    .line 80
    :goto_25
    sget-object p1, Lorg/lunaris/dolby/service/DolbyEffectService;->Companion:Lorg/lunaris/dolby/service/DolbyEffectService$Companion;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "audio-info"

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v0, v1}, Lorg/lunaris/dolby/service/DolbyEffectService$Companion;->ensureRunning(Landroid/content/Context;Ljava/lang/String;Z)V

    return-void
.end method

.method private show(Lorg/lunaris/dolby/info/AudioText;)V
    .registers 11

    .line 458
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 459
    iget-object v2, p1, Lorg/lunaris/dolby/info/AudioText;->title:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/info/AudioText;->summary:Ljava/lang/String;

    iget-object v4, p1, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    const-string v5, "\n"

    invoke-static {v5, v4}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 461
    iget-boolean v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->shown:Z

    if-eqz v3, :cond_3f

    iget-object v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastText:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3f

    iget-wide v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->shownAt:J

    sub-long v3, v0, v3

    const-wide/16 v6, 0x30d4

    cmp-long v3, v3, v6

    if-gez v3, :cond_3f

    return-void

    .line 462
    :cond_3f
    iput-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->lastText:Ljava/lang/String;

    .line 463
    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    new-instance v3, Landroid/content/Intent;

    iget-object v4, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    const-class v6, Lorg/lunaris/dolby/ui/DolbyActivity;

    invoke-direct {v3, v4, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v4, 0x34000000

    .line 464
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0xc000000

    const/16 v6, 0xe76

    .line 463
    invoke-static {v2, v6, v3, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 465
    iget-object v3, p0, Lorg/lunaris/dolby/info/AudioInfo;->nm:Landroid/app/NotificationManager;

    new-instance v4, Landroid/app/Notification$Builder;

    iget-object v7, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    const-string v8, "dolby_audio_info"

    invoke-direct {v4, v7, v8}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v7, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    sget v8, Lorg/lunaris/dolby/R$drawable;->ic_dolby_qs:I

    .line 466
    invoke-static {v7, v8}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setSmallIcon(Landroid/graphics/drawable/Icon;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v7, p1, Lorg/lunaris/dolby/info/AudioText;->title:Ljava/lang/String;

    .line 467
    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    iget-object v7, p1, Lorg/lunaris/dolby/info/AudioText;->summary:Ljava/lang/String;

    .line 468
    invoke-virtual {v4, v7}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v4

    new-instance v7, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v7}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object p1, p1, Lorg/lunaris/dolby/info/AudioText;->lines:Ljava/util/List;

    .line 469
    invoke-static {v5, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 470
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v2, 0x1

    .line 471
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 472
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v4, 0x0

    .line 473
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    const-string v4, "status"

    .line 474
    invoke-virtual {p1, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 475
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object p1

    const-wide/16 v4, 0x61a8

    .line 476
    invoke-virtual {p1, v4, v5}, Landroid/app/Notification$Builder;->setTimeoutAfter(J)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 477
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 465
    invoke-virtual {v3, v6, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 478
    iput-boolean v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->shown:Z

    .line 479
    iput-wide v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->shownAt:J

    return-void
.end method

.method private static spat()Ljava/lang/String;
    .registers 3

    .line 431
    :try_start_0
    const-string v0, "android.os.SystemProperties"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const-class v2, Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const-string v1, "debug.mio.dolby.spat"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_0 .. :try_end_1f} :catch_20

    return-object v0

    .line 433
    :catch_20
    const-string v0, ""

    return-object v0
.end method

.method public static start(Landroid/content/Context;)V
    .registers 4

    .line 107
    invoke-static {p0}, Lorg/lunaris/dolby/info/AudioInfo;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_28

    .line 108
    :cond_7
    const-class v0, Lorg/lunaris/dolby/info/AudioInfo;

    monitor-enter v0

    .line 109
    :try_start_a
    sget-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;

    if-eqz v1, :cond_10

    monitor-exit v0

    return-void

    .line 110
    :cond_10
    new-instance v1, Lorg/lunaris/dolby/info/AudioInfo;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/info/AudioInfo;-><init>(Landroid/content/Context;)V
    :try_end_19
    .catchall {:try_start_a .. :try_end_19} :catchall_29

    .line 112
    :try_start_19
    invoke-direct {v1}, Lorg/lunaris/dolby/info/AudioInfo;->open()V

    .line 113
    sput-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;
    :try_end_1e
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_1e} :catch_1f
    .catchall {:try_start_19 .. :try_end_1e} :catchall_29

    goto :goto_27

    :catch_1f
    move-exception p0

    .line 116
    :try_start_20
    const-string v1, "DolbyAudioInfo"

    const-string v2, "start"

    invoke-static {v1, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 118
    :goto_27
    monitor-exit v0

    :goto_28
    return-void

    :catchall_29
    move-exception p0

    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_20 .. :try_end_2b} :catchall_29

    throw p0
.end method

.method public static stop()V
    .registers 2

    .line 122
    const-class v0, Lorg/lunaris/dolby/info/AudioInfo;

    monitor-enter v0

    .line 123
    :try_start_3
    sget-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;

    if-eqz v1, :cond_c

    sget-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;

    invoke-direct {v1}, Lorg/lunaris/dolby/info/AudioInfo;->close()V

    :cond_c
    const/4 v1, 0x0

    .line 124
    sput-object v1, Lorg/lunaris/dolby/info/AudioInfo;->running:Lorg/lunaris/dolby/info/AudioInfo;

    .line 125
    monitor-exit v0

    return-void

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method private update(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 221
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioPlaybackConfiguration;

    .line 222
    invoke-virtual {v1}, Landroid/media/AudioPlaybackConfiguration;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes;->getUsage()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_22

    const/16 v3, 0xe

    if-eq v1, v3, :cond_22

    if-nez v1, :cond_5

    :cond_22
    move v0, v2

    goto :goto_5

    .line 225
    :cond_24
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->configsPlaying:Z

    .line 226
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->changed()V

    return-void
.end method

.method private watch(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/session/MediaController;",
            ">;)V"
        }
    .end annotation

    .line 264
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/session/MediaController;

    .line 265
    :try_start_12
    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionState:Landroid/media/session/MediaController$Callback;

    invoke-virtual {v1, v2}, Landroid/media/session/MediaController;->unregisterCallback(Landroid/media/session/MediaController$Callback;)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_17} :catch_6

    goto :goto_6

    .line 267
    :cond_18
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 268
    iget-boolean v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->closed:Z

    if-eqz v0, :cond_22

    return-void

    :cond_22
    if-eqz p1, :cond_52

    .line 270
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_28
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_52

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaController;

    .line 271
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_45

    goto :goto_28

    .line 272
    :cond_45
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->sessionState:Landroid/media/session/MediaController$Callback;

    iget-object v2, p0, Lorg/lunaris/dolby/info/AudioInfo;->h:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/session/MediaController;->registerCallback(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V

    .line 273
    iget-object v1, p0, Lorg/lunaris/dolby/info/AudioInfo;->watched:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_28

    .line 276
    :cond_52
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->sessionsChanged()V

    return-void
.end method

.method public static zh()Z
    .registers 2

    .line 483
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zh"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method synthetic lambda$close$2$org-lunaris-dolby-info-AudioInfo()V
    .registers 3

    .line 215
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->detachSessions()V

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->nm:Landroid/app/NotificationManager;

    const/16 v1, 0xe76

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioInfo;->thread:Landroid/os/HandlerThread;

    invoke-virtual {p0}, Landroid/os/HandlerThread;->quitSafely()Z

    return-void
.end method

.method synthetic lambda$open$1$org-lunaris-dolby-info-AudioInfo()V
    .registers 2

    .line 206
    invoke-direct {p0}, Lorg/lunaris/dolby/info/AudioInfo;->attachSessions()V

    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioInfo;->audio:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getActivePlaybackConfigurations()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/AudioInfo;->update(Ljava/util/List;)V

    return-void
.end method
