.class public final Lorg/lunaris/dolby/fix/AppProfileSource;
.super Ljava/lang/Object;
.source "AppProfileSource.java"


# static fields
.field static final DEFAULT_KEY:Ljava/lang/String; = "fix_default_profile"

.field static final IDLE_MS:J = 0x2710L

.field private static final LISTENER:Ljava/lang/String; = "org.lunaris.dolby.service.DolbyNotificationListener"

.field private static final TAG:Ljava/lang/String; = "AppProfileSource"

.field private static defaultTime:Z = false

.field private static lastActiveMs:J = 0x0L

.field private static lastChosen:Ljava/lang/String; = null

.field private static lastChosenProfile:I = -0x80000000

.field private static lastForeground:Ljava/lang/String;

.field private static lastQueryMs:J

.field private static service:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choose(Ljava/lang/String;Ljava/util/List;Ljava/util/function/Predicate;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/function/Predicate<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_9

    .line 107
    invoke-interface {p2, p0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-object p0

    .line 108
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2e

    .line 109
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    return-object v0

    :cond_26
    const/4 p0, 0x0

    .line 110
    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static defaultProfile(Landroid/content/Context;)I
    .registers 4

    .line 136
    const-string v0, "dolby_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 137
    const-string v0, "fix_default_profile"

    const/4 v2, -0x1

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_16

    .line 138
    const-string v0, "app_profile_original_profile"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :cond_16
    if-gez v0, :cond_2a

    .line 141
    :try_start_18
    const-string v0, "dolby_profile"

    const-string v2, "0"

    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_29

    goto :goto_2a

    :catchall_29
    move v0, v1

    .line 146
    :cond_2a
    :goto_2a
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static forgetLastPackage(Ljava/lang/Object;)V
    .registers 3

    .line 183
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "lastPackageName"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 184
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 185
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V
    :try_end_18
    .catchall {:try_start_0 .. :try_end_18} :catchall_18

    :catchall_18
    return-void
.end method

.method static synthetic lambda$pick$0(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    .registers 3

    const/4 v0, -0x1

    .line 69
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private static latestForeground(Landroid/content/Context;)Ljava/lang/String;
    .registers 10

    .line 192
    const-class v0, Landroid/app/usage/UsageStatsManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/usage/UsageStatsManager;

    const/4 v0, 0x0

    if-nez p0, :cond_c

    return-object v0

    .line 194
    :cond_c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 195
    sget-wide v3, Lorg/lunaris/dolby/fix/AppProfileSource;->lastQueryMs:J

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_22

    sub-long v5, v1, v3

    const-wide/32 v7, 0xea60

    cmp-long v5, v5, v7

    if-gez v5, :cond_22

    goto :goto_26

    :cond_22
    const-wide/16 v3, 0x1388

    sub-long v3, v1, v3

    .line 196
    :goto_26
    sput-wide v1, Lorg/lunaris/dolby/fix/AppProfileSource;->lastQueryMs:J

    .line 197
    invoke-virtual {p0, v3, v4, v1, v2}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object p0

    if-nez p0, :cond_2f

    return-object v0

    .line 199
    :cond_2f
    new-instance v1, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v1}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 201
    :cond_34
    :goto_34
    invoke-virtual {p0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v2

    if-eqz v2, :cond_49

    .line 202
    invoke-virtual {p0, v1}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 203
    invoke-virtual {v1}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_34

    invoke-virtual {v1}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v0

    goto :goto_34

    :cond_49
    return-object v0
.end method

.method public static onMonitoringStart(Ljava/lang/Object;)V
    .registers 4

    .line 120
    invoke-static {p0}, Lorg/lunaris/dolby/fix/AppProfileSource;->forgetLastPackage(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 121
    sput-boolean v0, Lorg/lunaris/dolby/fix/AppProfileSource;->defaultTime:Z

    .line 125
    :try_start_6
    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-string v2, "dolby_prefs"

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 126
    const-string v1, "fix_default_profile"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_1b

    .line 127
    invoke-static {p0, v0, v1}, Lorg/lunaris/dolby/fix/AppProfileSource;->setOriginal(Ljava/lang/Object;Landroid/content/SharedPreferences;I)V
    :try_end_1b
    .catchall {:try_start_6 .. :try_end_1b} :catchall_1b

    :catchall_1b
    :cond_1b
    const/4 p0, 0x0

    .line 130
    sput-object p0, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosen:Ljava/lang/String;

    const/high16 p0, -0x80000000

    .line 131
    sput p0, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosenProfile:I

    return-void
.end method

.method public static pick(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 15

    .line 63
    const-string v0, "AppProfileSource"

    .line 0
    const-string v1, "foreground="

    .line 63
    :try_start_4
    invoke-static {p0}, Lorg/lunaris/dolby/fix/AppProfileSource;->latestForeground(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_b

    move-object v2, p1

    :cond_b
    if-eqz v2, :cond_f

    .line 65
    sput-object v2, Lorg/lunaris/dolby/fix/AppProfileSource;->lastForeground:Ljava/lang/String;

    .line 66
    :cond_f
    invoke-static {p0}, Lorg/lunaris/dolby/fix/AppProfileSource;->playingPackages(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_17

    goto/16 :goto_9c

    .line 68
    :cond_17
    const-string v3, "app_profiles"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    .line 69
    sget-object v5, Lorg/lunaris/dolby/fix/AppProfileSource;->lastForeground:Ljava/lang/String;

    new-instance v6, Lorg/lunaris/dolby/fix/AppProfileSource$$ExternalSyntheticLambda0;

    invoke-direct {v6, v3}, Lorg/lunaris/dolby/fix/AppProfileSource$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;)V

    invoke-static {v5, v2, v6}, Lorg/lunaris/dolby/fix/AppProfileSource;->choose(Ljava/lang/String;Ljava/util/List;Ljava/util/function/Predicate;)Ljava/lang/String;

    move-result-object v7

    const/4 v5, -0x1

    if-eqz v7, :cond_48

    .line 71
    invoke-interface {v3, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 72
    sget-object v8, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosen:Ljava/lang/String;

    sget v9, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosenProfile:I

    invoke-static {v8, v9, v7, v6}, Lorg/lunaris/dolby/fix/AppProfileSource;->settingChanged(Ljava/lang/String;ILjava/lang/String;I)Z

    move-result v8

    if-eqz v8, :cond_3d

    invoke-static {p0}, Lorg/lunaris/dolby/fix/AppProfileSource;->forgetLastPackage(Ljava/lang/Object;)V

    .line 73
    :cond_3d
    sput-object v7, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosen:Ljava/lang/String;

    .line 74
    sput v6, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosenProfile:I

    .line 75
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    sput-wide v8, Lorg/lunaris/dolby/fix/AppProfileSource;->lastActiveMs:J

    goto :goto_4f

    :cond_48
    const/4 v6, 0x0

    .line 77
    sput-object v6, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosen:Ljava/lang/String;

    const/high16 v6, -0x80000000

    .line 78
    sput v6, Lorg/lunaris/dolby/fix/AppProfileSource;->lastChosenProfile:I

    .line 80
    :goto_4f
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    sget-wide v11, Lorg/lunaris/dolby/fix/AppProfileSource;->lastActiveMs:J

    invoke-static/range {v7 .. v12}, Lorg/lunaris/dolby/fix/AppProfileSource;->settle(Ljava/lang/String;Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x3

    .line 81
    invoke-static {v0, v7}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v7

    if-eqz v7, :cond_89

    .line 82
    sget-object v7, Lorg/lunaris/dolby/fix/AppProfileSource;->lastForeground:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " playing="

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    :cond_89
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/lunaris/dolby/fix/AppProfileSource;->service:Ljava/lang/ref/WeakReference;

    if-eqz v6, :cond_99

    .line 86
    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-gez p0, :cond_99

    const/4 v4, 0x1

    :cond_99
    sput-boolean v4, Lorg/lunaris/dolby/fix/AppProfileSource;->defaultTime:Z
    :try_end_9b
    .catchall {:try_start_4 .. :try_end_9b} :catchall_9c

    return-object v6

    :catchall_9c
    :goto_9c
    return-object p1
.end method

.method private static playingPackages(Landroid/content/Context;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 210
    const-class v0, Landroid/media/session/MediaSessionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/session/MediaSessionManager;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 214
    :cond_c
    :try_start_c
    new-instance v2, Landroid/content/ComponentName;

    const-string v3, "org.lunaris.dolby.service.DolbyNotificationListener"

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/media/session/MediaSessionManager;->getActiveSessions(Landroid/content/ComponentName;)Ljava/util/List;

    move-result-object v0
    :try_end_17
    .catch Ljava/lang/SecurityException; {:try_start_c .. :try_end_17} :catch_60

    .line 218
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez v0, :cond_1f

    goto :goto_60

    .line 220
    :cond_1f
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/session/MediaController;

    .line 221
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPlaybackState()Landroid/media/session/PlaybackState;

    move-result-object v3

    if-nez v3, :cond_36

    goto :goto_23

    .line 223
    :cond_36
    invoke-virtual {v3}, Landroid/media/session/PlaybackState;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_46

    const/4 v4, 0x6

    if-eq v3, v4, :cond_46

    const/4 v4, 0x4

    if-eq v3, v4, :cond_46

    const/4 v4, 0x5

    if-ne v3, v4, :cond_23

    .line 226
    :cond_46
    invoke-virtual {v2}, Landroid/media/session/MediaController;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_23

    .line 227
    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :catch_60
    :cond_60
    :goto_60
    return-object v1
.end method

.method public static setDefault(Landroid/content/Context;I)V
    .registers 4

    .line 151
    const-string v0, "dolby_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 152
    sget-object v0, Lorg/lunaris/dolby/fix/AppProfileSource;->service:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    if-eqz v0, :cond_20

    .line 154
    invoke-static {v0, p0, p1}, Lorg/lunaris/dolby/fix/AppProfileSource;->setOriginal(Ljava/lang/Object;Landroid/content/SharedPreferences;I)V

    .line 155
    sget-boolean p0, Lorg/lunaris/dolby/fix/AppProfileSource;->defaultTime:Z

    if-eqz p0, :cond_1f

    invoke-static {v0}, Lorg/lunaris/dolby/fix/AppProfileSource;->forgetLastPackage(Ljava/lang/Object;)V

    :cond_1f
    return-void

    .line 157
    :cond_20
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "fix_default_profile"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private static setOriginal(Ljava/lang/Object;Landroid/content/SharedPreferences;I)V
    .registers 6

    .line 164
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "originalProfile"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 165
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 166
    invoke-virtual {v0, p0, p2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 167
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "hasOriginalProfile"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 168
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 169
    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_21
    .catchall {:try_start_0 .. :try_end_21} :catchall_21

    .line 172
    :catchall_21
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "app_profile_original_profile"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fix_default_profile"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static settingChanged(Ljava/lang/String;ILjava/lang/String;I)Z
    .registers 4

    .line 177
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    if-eq p1, p3, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method static settle(Ljava/lang/String;Ljava/lang/String;JJ)Ljava/lang/String;
    .registers 8

    if-eqz p0, :cond_3

    return-object p0

    :cond_3
    const-wide/16 v0, 0x0

    cmp-long p0, p4, v0

    if-lez p0, :cond_12

    sub-long/2addr p2, p4

    const-wide/16 p4, 0x2710

    cmp-long p0, p2, p4

    if-gez p0, :cond_12

    const/4 p0, 0x0

    return-object p0

    :cond_12
    return-object p1
.end method
