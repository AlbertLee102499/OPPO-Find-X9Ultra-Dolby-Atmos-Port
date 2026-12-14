.class public final Lorg/lunaris/dolby/data/DeviceStateManager;
.super Ljava/lang/Object;
.source "DeviceStateManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/DeviceStateManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDeviceStateManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceStateManager.kt\norg/lunaris/dolby/data/DeviceStateManager\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,240:1\n1#2:241\n1#2:253\n1642#3,10:242\n1915#3:252\n1916#3:254\n1652#3:255\n1596#3:256\n1629#3,4:257\n1586#3:264\n1661#3,3:265\n3938#4:261\n4474#4,2:262\n*S KotlinDebug\n*F\n+ 1 DeviceStateManager.kt\norg/lunaris/dolby/data/DeviceStateManager\n*L\n131#1:253\n131#1:242,10\n131#1:252\n131#1:254\n131#1:255\n133#1:256\n133#1:257,4\n206#1:264\n206#1:265,3\n205#1:261\n205#1:262,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u000e\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u000e\u0010\n\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tJ\u0016\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000eJ\u0016\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u0011\u001a\u00020\u00102\u0006\u0010\u0006\u001a\u00020\u0007J\u000e\u0010\u0012\u001a\u00020\u000c2\u0006\u0010\u0006\u001a\u00020\u0007J\u000c\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0014J\u0010\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0006\u001a\u00020\u0007H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/DeviceStateManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "deviceKey",
        "",
        "device",
        "Landroid/media/AudioDeviceInfo;",
        "deviceDisplayName",
        "saveSnapshot",
        "",
        "repository",
        "Lorg/lunaris/dolby/data/DolbyRepository;",
        "restoreSnapshot",
        "",
        "hasSnapshot",
        "clearSnapshot",
        "getAllDeviceKeys",
        "",
        "getDevicePrefs",
        "Landroid/content/SharedPreferences;",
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

.field public static final Companion:Lorg/lunaris/dolby/data/DeviceStateManager$Companion;

.field private static final KEY_BASS_CURVE:Ljava/lang/String; = "bass_curve"

.field private static final KEY_BASS_ENABLED:Ljava/lang/String; = "bass_enabled"

.field private static final KEY_BASS_LEVEL:Ljava/lang/String; = "bass_level"

.field private static final KEY_DIALOGUE:Ljava/lang/String; = "dialogue"

.field private static final KEY_DIALOGUE_AMT:Ljava/lang/String; = "dialogue_amt"

.field private static final KEY_DOLBY_ENABLED:Ljava/lang/String; = "enabled"

.field private static final KEY_EQ_BAND_COUNT:Ljava/lang/String; = "eq_band_count"

.field private static final KEY_EQ_GAINS:Ljava/lang/String; = "eq_gains"

.field private static final KEY_HP_VIRT:Ljava/lang/String; = "hp_virt"

.field private static final KEY_IEQ:Ljava/lang/String; = "ieq"

.field private static final KEY_MID_ENABLED:Ljava/lang/String; = "mid_enabled"

.field private static final KEY_MID_LEVEL:Ljava/lang/String; = "mid_level"

.field private static final KEY_PROFILE:Ljava/lang/String; = "profile"

.field private static final KEY_SPK_VIRT:Ljava/lang/String; = "spk_virt"

.field private static final KEY_STEREO:Ljava/lang/String; = "stereo"

.field private static final KEY_TREBLE_ENABLED:Ljava/lang/String; = "treble_enabled"

.field private static final KEY_TREBLE_LEVEL:Ljava/lang/String; = "treble_level"

.field private static final KEY_VERSION:Ljava/lang/String; = "snapshot_version"

.field private static final KEY_VOLUME:Ljava/lang/String; = "volume"

.field private static final KEY_VOLUME_AMOUNT:Ljava/lang/String; = "volume_amount"

.field public static final SNAPSHOT_VERSION:I = 0x2

.field private static final TAG:Ljava/lang/String; = "DeviceStateManager"


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/data/DeviceStateManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DeviceStateManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/DeviceStateManager;->Companion:Lorg/lunaris/dolby/data/DeviceStateManager$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/data/DeviceStateManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/data/DeviceStateManager;->context:Landroid/content/Context;

    return-void
.end method

.method private final getDevicePrefs(Ljava/lang/String;)Landroid/content/SharedPreferences;
    .registers 4

    .line 211
    iget-object p0, p0, Lorg/lunaris/dolby/data/DeviceStateManager;->context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "device_state_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "getSharedPreferences(...)"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method static final saveSnapshot$lambda$0(Lorg/lunaris/dolby/domain/models/BandGain;)Ljava/lang/CharSequence;
    .registers 2

    const-string v0, "it"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    check-cast p0, Ljava/lang/CharSequence;

    return-object p0
.end method


# virtual methods
.method public final clearSnapshot(Ljava/lang/String;)V
    .registers 4

    const-string v0, "deviceKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/data/DeviceStateManager;->getDevicePrefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 197
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Snapshot cleared for device="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "DeviceStateManager"

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final deviceDisplayName(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;
    .registers 4

    const-string p0, "device"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1c

    move-object v1, p0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1c

    move-object v0, p0

    .line 39
    :cond_1c
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    const/4 p1, 0x2

    if-eq p0, p1, :cond_59

    const/4 p1, 0x3

    if-eq p0, p1, :cond_53

    const/4 p1, 0x4

    if-eq p0, p1, :cond_53

    const/4 p1, 0x7

    if-eq p0, p1, :cond_4e

    const/16 p1, 0x8

    if-eq p0, p1, :cond_4e

    const/16 p1, 0xb

    if-eq p0, p1, :cond_49

    const/16 p1, 0x16

    if-eq p0, p1, :cond_49

    const/16 p1, 0x1e

    if-eq p0, p1, :cond_4e

    const/16 p1, 0x1a

    if-eq p0, p1, :cond_4e

    const/16 p1, 0x1b

    if-eq p0, p1, :cond_4e

    if-nez v0, :cond_58

    .line 50
    const-string p0, "Audio Device"

    return-object p0

    :cond_49
    if-nez v0, :cond_58

    .line 44
    const-string p0, "USB Audio"

    return-object p0

    :cond_4e
    if-nez v0, :cond_58

    .line 49
    const-string p0, "Bluetooth Device"

    return-object p0

    :cond_53
    if-nez v0, :cond_58

    .line 42
    const-string p0, "Wired Headphones"

    return-object p0

    :cond_58
    return-object v0

    .line 40
    :cond_59
    const-string p0, "Phone Speaker"

    return-object p0
.end method

.method public final deviceKey(Landroid/media/AudioDeviceInfo;)Ljava/lang/String;
    .registers 8

    const-string p0, "device"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    const/4 v0, 0x2

    if-eq p0, v0, :cond_75

    const/4 v0, 0x3

    if-eq p0, v0, :cond_72

    const/4 v0, 0x4

    if-eq p0, v0, :cond_72

    const/4 v0, 0x7

    if-eq p0, v0, :cond_41

    const/16 v0, 0x8

    if-eq p0, v0, :cond_41

    const/16 v0, 0xb

    if-eq p0, v0, :cond_72

    const/16 v0, 0x16

    if-eq p0, v0, :cond_72

    const/16 v0, 0x1e

    if-eq p0, v0, :cond_41

    const/16 v0, 0x1a

    if-eq p0, v0, :cond_41

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_41

    .line 33
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "device_type_"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 25
    :cond_41
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_54

    move-object p1, p0

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_51

    goto :goto_52

    :cond_51
    const/4 p0, 0x0

    :goto_52
    if-nez p0, :cond_56

    :cond_54
    const-string p0, "unknown"

    :cond_56
    move-object v0, p0

    const/4 v4, 0x4

    const/4 v5, 0x0

    .line 26
    const-string v1, ":"

    const-string v2, "_"

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "bt_"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :cond_72
    const-string p0, "wired_headphones"

    return-object p0

    .line 32
    :cond_75
    const-string p0, "builtin_speaker"

    return-object p0
.end method

.method public final getAllDeviceKeys()Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 201
    iget-object p0, p0, Lorg/lunaris/dolby/data/DeviceStateManager;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_83

    .line 202
    new-instance v0, Ljava/io/File;

    const-string v1, "shared_prefs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 204
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_7e

    .line 261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/Collection;

    .line 262
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_23
    const-string v4, "device_state_"

    const-string v5, "getName(...)"

    if-ge v3, v1, :cond_40

    aget-object v6, p0, v3

    .line 205
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v5, 0x2

    const/4 v8, 0x0

    invoke-static {v7, v4, v2, v5, v8}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3d

    .line 262
    invoke-interface {v0, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3d
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 263
    :cond_40
    check-cast v0, Ljava/util/List;

    .line 204
    check-cast v0, Ljava/lang/Iterable;

    .line 264
    new-instance p0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p0, Ljava/util/Collection;

    .line 265
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_55
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 266
    check-cast v1, Ljava/io/File;

    .line 206
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v4

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".xml"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->removeSuffix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 266
    invoke-interface {p0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_55

    .line 267
    :cond_7b
    check-cast p0, Ljava/util/List;

    return-object p0

    .line 207
    :cond_7e
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 203
    :cond_83
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final hasSnapshot(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "deviceKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/data/DeviceStateManager;->getDevicePrefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 191
    const-string p1, "snapshot_version"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v0, -0x1

    .line 192
    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x2

    if-ne p0, p1, :cond_1b

    const/4 p0, 0x1

    return p0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method public final restoreSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)Z
    .registers 4

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/data/DeviceStateManager;->getDevicePrefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/lunaris/dolby/fix/DeviceMemoryFix;->restore(Landroid/content/SharedPreferences;Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)Z

    move-result v0

    return v0
.end method

.method public final saveSnapshot(Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V
    .registers 4

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/data/DeviceStateManager;->getDevicePrefs(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v0, p1, p2}, Lorg/lunaris/dolby/fix/DeviceMemoryFix;->save(Landroid/content/SharedPreferences;Ljava/lang/String;Lorg/lunaris/dolby/data/DolbyRepository;)V

    return-void
.end method
