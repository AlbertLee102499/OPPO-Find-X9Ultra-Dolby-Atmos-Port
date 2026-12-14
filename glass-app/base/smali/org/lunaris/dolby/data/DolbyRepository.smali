.class public final Lorg/lunaris/dolby/data/DolbyRepository;
.super Ljava/lang/Object;
.source "DolbyRepository.kt"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/DolbyRepository$Companion;,
        Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDolbyRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DolbyRepository.kt\norg/lunaris/dolby/data/DolbyRepository\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,1161:1\n13225#2,2:1162\n14125#2,2:1183\n14127#2:1189\n11705#2:1241\n12052#2,3:1242\n1642#3,10:1164\n1915#3:1174\n1916#3:1176\n1652#3:1177\n1586#3:1179\n1661#3,3:1180\n1586#3:1185\n1661#3,3:1186\n788#3:1192\n800#3:1193\n1924#3,2:1194\n801#3,2:1196\n1926#3:1198\n803#3:1199\n1596#3:1200\n1629#3,4:1201\n1586#3:1205\n1661#3,2:1206\n363#3,7:1208\n1663#3:1215\n1786#3,3:1216\n1586#3:1233\n1661#3,3:1234\n1586#3:1237\n1661#3,3:1238\n1915#3,2:1245\n1596#3:1247\n1629#3,3:1248\n1632#3:1252\n1924#3,3:1253\n1924#3,3:1256\n777#3:1259\n873#3,2:1260\n1915#3:1262\n777#3:1263\n873#3,2:1264\n777#3:1266\n873#3,2:1267\n1916#3:1269\n1924#3,3:1270\n1#4:1175\n1#4:1178\n1#4:1230\n1#4:1251\n221#5,2:1190\n139#5,10:1219\n221#5:1229\n222#5:1231\n149#5:1232\n*S KotlinDebug\n*F\n+ 1 DolbyRepository.kt\norg/lunaris/dolby/data/DolbyRepository\n*L\n157#1:1162,2\n718#1:1183,2\n718#1:1189\n950#1:1241\n950#1:1242,3\n248#1:1164,10\n248#1:1174\n248#1:1176\n248#1:1177\n693#1:1179\n693#1:1180,3\n719#1:1185\n719#1:1186,3\n792#1:1192\n792#1:1193\n792#1:1194,2\n792#1:1196,2\n792#1:1198\n792#1:1199\n816#1:1200\n816#1:1201,4\n829#1:1205\n829#1:1206,2\n830#1:1208,7\n829#1:1215\n856#1:1216,3\n884#1:1233\n884#1:1234,3\n892#1:1237\n892#1:1238,3\n951#1:1245,2\n971#1:1247\n971#1:1248,3\n971#1:1252\n982#1:1253,3\n995#1:1256,3\n1000#1:1259\n1000#1:1260,2\n1001#1:1262\n1002#1:1263\n1002#1:1264,2\n1003#1:1266\n1003#1:1267,2\n1001#1:1269\n1016#1:1270,3\n248#1:1175\n864#1:1230\n729#1:1190,2\n864#1:1219,10\n864#1:1229\n864#1:1231\n864#1:1232\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0080\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\t\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0012\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u0015\n\u0002\u0008\u001b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u001b\u0008\u0007\u0018\u0000 \u007f2\u00060\u0001j\u0002`\u0002:\u0001\u007fB\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010$\u001a\u00020\u000bH\u0002J\u0008\u0010%\u001a\u00020&H\u0002J\u000f\u0010\'\u001a\u0004\u0018\u00010\u0016H\u0002\u00a2\u0006\u0002\u0010(J\u0008\u0010)\u001a\u00020&H\u0002J\u0010\u0010*\u001a\u00020&2\u0006\u0010+\u001a\u00020\u0016H\u0002J\u0006\u0010,\u001a\u00020&J\u0008\u0010-\u001a\u00020\u0011H\u0002J\u0006\u0010.\u001a\u00020&J\u0006\u0010/\u001a\u00020\u0011J\u0006\u00100\u001a\u00020\u0011J\u000e\u00101\u001a\u00020&2\u0006\u00102\u001a\u00020\u0011J\u0006\u0010\u0018\u001a\u00020\u0016J\u000e\u00103\u001a\u00020&2\u0006\u0010+\u001a\u00020\u0016J\u0010\u00104\u001a\u00020&2\u0006\u0010+\u001a\u00020\u0016H\u0002J\u000e\u00105\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0015\u00106\u001a\u00020\r2\u0006\u0010+\u001a\u00020\u0016H\u0000\u00a2\u0006\u0002\u00087J\u0006\u00108\u001a\u000209J\u000e\u0010:\u001a\u00020&2\u0006\u0010;\u001a\u000209J\u000e\u0010<\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010=\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010>\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u000e\u0010?\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010@\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010A\u001a\u00020\u0016J(\u0010B\u001a\u00020&2\u0006\u0010C\u001a\u00020D2\u0006\u0010E\u001a\u00020\u00162\u0006\u0010A\u001a\u00020\u00162\u0006\u0010F\u001a\u00020\u0016H\u0002J\u0016\u0010G\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010E\u001a\u00020\u0016J\u000e\u0010H\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010I\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010J\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010K\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010E\u001a\u00020\u0016J\u000e\u0010L\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u000e\u0010M\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u000e\u0010N\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010O\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010P\u001a\u00020\u0016J\u0016\u0010Q\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010R\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010S\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010T\u001a\u00020\u0016J\u000e\u0010U\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010V\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010W\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010X\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010Y\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010Z\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010P\u001a\u00020\u0016J\u000e\u0010[\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010\\\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010]\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010^\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010P\u001a\u00020\u0016J\u001c\u0010_\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010a\u001a\u000209J$\u0010b\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u000c\u0010c\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010a\u001a\u000209J\u0018\u0010d\u001a\u00020e2\u0006\u0010+\u001a\u00020\u00162\u0008\u0008\u0002\u0010a\u001a\u000209J\u0018\u0010f\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010P\u001a\u00020\u0016H\u0002J$\u0010g\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u000c\u0010C\u001a\u0008\u0012\u0004\u0012\u00020\u00160 2\u0006\u0010a\u001a\u000209H\u0002J,\u0010h\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u000c\u0010c\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010i\u001a\u0002092\u0006\u0010j\u001a\u000209H\u0002J\u0016\u0010k\u001a\u0008\u0012\u0004\u0012\u00020\u00160 2\u0006\u0010a\u001a\u000209H\u0002J\u0018\u0010l\u001a\u00020\u00112\u0006\u0010m\u001a\u00020D2\u0006\u0010n\u001a\u00020DH\u0002J\u000c\u0010o\u001a\u0008\u0012\u0004\u0012\u00020!0 J\u001a\u0010p\u001a\u0004\u0018\u00010!2\u0006\u0010q\u001a\u00020e2\u0006\u0010r\u001a\u00020eH\u0002J$\u0010s\u001a\u00020&2\u0006\u0010q\u001a\u00020e2\u000c\u0010c\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010a\u001a\u000209J\u000e\u0010t\u001a\u00020&2\u0006\u0010q\u001a\u00020eJ\u000e\u0010u\u001a\u00020&2\u0006\u0010+\u001a\u00020\u0016J\u0006\u0010v\u001a\u00020&J\u001e\u0010w\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010C\u001a\u00020D2\u0006\u0010a\u001a\u000209H\u0002J\u001e\u0010x\u001a\u00020D2\u000c\u0010c\u001a\u0008\u0012\u0004\u0012\u00020`0 2\u0006\u0010a\u001a\u000209H\u0002J\u000e\u0010y\u001a\u00020\u00112\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010z\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u00102\u001a\u00020\u0011J\u000e\u0010{\u001a\u00020\u00162\u0006\u0010+\u001a\u00020\u0016J\u0016\u0010|\u001a\u00020&2\u0006\u0010+\u001a\u00020\u00162\u0006\u0010E\u001a\u00020\u0016J\u0008\u0010}\u001a\u00020&H\u0002J\u0008\u0010~\u001a\u00020&H\u0016R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0007\u001a\n \t*\u0004\u0018\u00010\u00080\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000c\u001a\n \t*\u0004\u0018\u00010\r0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \t*\u0004\u0018\u00010\r0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0012\u001a\u0008\u0012\u0004\u0012\u00020\u00110\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0014R\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0010X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0014R\u0011\u0010\u0019\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR\u0011\u0010\u001c\u001a\u00020\u0011\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u001bR\u000e\u0010\u001e\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u001f\u001a\n\u0012\u0004\u0012\u00020!\u0018\u00010 X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020#X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0080\u0001"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/DolbyRepository;",
        "Ljava/lang/AutoCloseable;",
        "Lkotlin/AutoCloseable;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "audioManager",
        "Landroid/media/AudioManager;",
        "kotlin.jvm.PlatformType",
        "dolbyEffect",
        "Lorg/lunaris/dolby/audio/DolbyAudioEffect;",
        "defaultPrefs",
        "Landroid/content/SharedPreferences;",
        "presetsPrefs",
        "_isOnSpeaker",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "",
        "isOnSpeaker",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "_currentProfile",
        "",
        "currentProfile",
        "getCurrentProfile",
        "stereoWideningSupported",
        "getStereoWideningSupported",
        "()Z",
        "volumeLevelerSupported",
        "getVolumeLevelerSupported",
        "isReleased",
        "cachedPresets",
        "",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        "presetCacheLock",
        "",
        "createDolbyEffect",
        "checkEffect",
        "",
        "readSavedProfile",
        "()Ljava/lang/Integer;",
        "restoreSavedProfileIfNeeded",
        "applyProfileSettings",
        "profile",
        "applySavedState",
        "checkIsOnSpeaker",
        "updateSpeakerState",
        "getDolbyEnabled",
        "getSavedDolbyEnabled",
        "setDolbyEnabled",
        "enabled",
        "setCurrentProfile",
        "restoreProfilePreset",
        "verifyProfileSaved",
        "getProfilePrefs",
        "getProfilePrefs$app",
        "getBandMode",
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        "setBandMode",
        "mode",
        "getBassEnhancerEnabled",
        "setBassEnhancerEnabled",
        "getBassLevel",
        "getBassCurve",
        "setBassCurve",
        "curve",
        "applyBassCurve",
        "gains",
        "",
        "level",
        "direction",
        "setBassLevel",
        "getTrebleEnhancerEnabled",
        "setTrebleEnhancerEnabled",
        "getTrebleLevel",
        "setTrebleLevel",
        "getSavedVolumeLevelerEnabled",
        "getVolumeLevelerAmount",
        "getSavedVolumeLevelerAmount",
        "setVolumeLevelerAmount",
        "amount",
        "setVolumeLevelerEnabled",
        "getIeqPreset",
        "setIeqPreset",
        "preset",
        "getHeadphoneVirtualizerEnabled",
        "setHeadphoneVirtualizerEnabled",
        "getSpeakerVirtualizerEnabled",
        "setSpeakerVirtualizerEnabled",
        "getStereoWideningAmount",
        "setStereoWideningAmount",
        "getDialogueEnhancerEnabled",
        "setDialogueEnhancerEnabled",
        "getDialogueEnhancerAmount",
        "setDialogueEnhancerAmount",
        "getEqualizerGains",
        "Lorg/lunaris/dolby/domain/models/BandGain;",
        "bandMode",
        "setEqualizerGains",
        "bandGains",
        "getPresetName",
        "",
        "applyVolumeLevelerTuning",
        "builtInPresetForBandMode",
        "convertBandGains",
        "sourceMode",
        "targetMode",
        "frequenciesForBandMode",
        "gainsMatch",
        "expected",
        "actual",
        "getUserPresets",
        "parsePreset",
        "name",
        "valueStr",
        "addUserPreset",
        "deleteUserPreset",
        "resetProfile",
        "resetAllProfiles",
        "deserializeGains",
        "serializeGains",
        "getMidEnhancerEnabled",
        "setMidEnhancerEnabled",
        "getMidLevel",
        "setMidLevel",
        "release",
        "close",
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

.field private static final ATTRIBUTES_MEDIA:Landroid/media/AudioAttributes;

.field private static final BAND_FREQUENCIES_10:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final BAND_FREQUENCIES_15:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final BAND_FREQUENCIES_20:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final BASS_CURVES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation
.end field

.field private static final BASS_GAIN_MULTIPLIER:F = 1.4f

.field public static final Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

.field private static final DEFAULT_VOLUME_LEVELER_AMOUNT:I = 0x1

.field private static final DEFAULT_VOLUME_LEVELER_TARGET:I = -0x100

.field private static final EFFECT_PRIORITY:I = 0x64

.field private static final FIFTEEN_BAND_INDICES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final GENTLE_VOLUME_LEVELER_OUT_TARGET:I = -0x140

.field private static final MAX_VOLUME_LEVELER_AMOUNT:I = 0xa

.field private static final MID_GAIN_MULTIPLIER:F = 1.3f

.field private static final MIN_VOLUME_LEVELER_AMOUNT:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DolbyRepository"

.field private static final TEN_BAND_INDICES:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TREBLE_GAIN_MULTIPLIER:F = 1.5f


# instance fields
.field private final _currentProfile:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _isOnSpeaker:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final audioManager:Landroid/media/AudioManager;

.field private cachedPresets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final currentProfile:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final defaultPrefs:Landroid/content/SharedPreferences;

.field private dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

.field private final isOnSpeaker:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private isReleased:Z

.field private final presetCacheLock:Ljava/lang/Object;

.field private final presetsPrefs:Landroid/content/SharedPreferences;

.field private final stereoWideningSupported:Z

.field private final volumeLevelerSupported:Z


# direct methods
.method static constructor <clinit>()V
    .registers 27

    new-instance v0, Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    const/16 v0, 0x8

    .line 1141
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 0
    sput v0, Lorg/lunaris/dolby/data/DolbyRepository;->$stable:I

    .line 1126
    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v3, 0x1

    .line 1127
    invoke-virtual {v2, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v2

    .line 1128
    invoke-virtual {v2}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v2

    sput-object v2, Lorg/lunaris/dolby/data/DolbyRepository;->ATTRIBUTES_MEDIA:Landroid/media/AudioAttributes;

    const/16 v2, 0xa

    .line 1130
    new-array v4, v2, [Ljava/lang/Integer;

    const/16 v5, 0x20

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x0

    .line 1141
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 1130
    aput-object v5, v4, v6

    const/16 v8, 0x40

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v4, v3

    const/16 v8, 0x7d

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v9, 0x2

    .line 1141
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 1130
    aput-object v8, v4, v9

    const/16 v8, 0xfa

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v11, 0x3

    aput-object v8, v4, v11

    const/16 v8, 0x1f4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v12, 0x4

    .line 1141
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    .line 1130
    aput-object v8, v4, v12

    const/16 v8, 0x3e8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v14, 0x5

    aput-object v8, v4, v14

    const/16 v8, 0x8ca

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/4 v15, 0x6

    .line 1141
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    .line 1130
    aput-object v8, v4, v15

    const/16 v17, 0x1388

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v18, 0x7

    aput-object v17, v4, v18

    const/16 v17, 0x2710

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v4, v0

    const/16 v17, 0x4ce8

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 v19, 0x9

    aput-object v17, v4, v19

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    sput-object v4, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;

    const/16 v4, 0xf

    move/from16 v20, v0

    .line 1133
    new-array v0, v4, [Ljava/lang/Integer;

    aput-object v5, v0, v6

    const/16 v21, 0x2f

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v3

    const/16 v21, 0x5e

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v9

    const/16 v21, 0x8d

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v11

    const/16 v21, 0xea

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v12

    const/16 v21, 0x1d5

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v14

    const/16 v21, 0x34c

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v15

    const/16 v21, 0x521

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v18

    aput-object v8, v0, v20

    const/16 v21, 0xea6

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v19

    const/16 v21, 0x16b5

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v0, v2

    const/16 v21, 0x2328

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v22, 0xb

    aput-object v21, v0, v22

    const/16 v21, 0x2bf2

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v23, 0xc

    .line 1141
    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    .line 1133
    aput-object v21, v0, v23

    const/16 v21, 0x3633

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    const/16 v25, 0xd

    aput-object v21, v0, v25

    const/16 v21, 0xe

    .line 1141
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    .line 1133
    aput-object v17, v0, v21

    .line 1132
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;

    const/16 v0, 0x14

    move/from16 v26, v3

    .line 1137
    new-array v3, v0, [Ljava/lang/Integer;

    aput-object v5, v3, v6

    const/16 v5, 0x2f

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v26

    const/16 v5, 0x8d

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v9

    const/16 v5, 0xea

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v11

    const/16 v5, 0x148

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v12

    const/16 v5, 0x1d5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v14

    const/16 v5, 0x290

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v15

    const/16 v5, 0x34c

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v18

    const/16 v5, 0x407

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v20

    const/16 v5, 0x521

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v19

    const/16 v5, 0x698

    .line 1138
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v2

    aput-object v8, v3, v22

    const/16 v5, 0xbb8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v23

    const/16 v5, 0xea6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v8, 0xd

    aput-object v5, v3, v8

    const/16 v5, 0x1250

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v21

    const/16 v5, 0x16b5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v4

    const/16 v5, 0x1bd5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v8, 0x10

    aput-object v5, v3, v8

    const/16 v5, 0x2328

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v8, 0x11

    aput-object v5, v3, v8

    const/16 v5, 0x2bf2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v8, 0x12

    aput-object v5, v3, v8

    const/16 v5, 0x13

    aput-object v17, v3, v5

    .line 1136
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sput-object v3, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;

    .line 1141
    new-array v3, v2, [Ljava/lang/Integer;

    aput-object v7, v3, v6

    aput-object v10, v3, v26

    aput-object v13, v3, v9

    aput-object v16, v3, v11

    aput-object v1, v3, v12

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v14

    aput-object v24, v3, v15

    aput-object v25, v3, v18

    const/16 v5, 0x10

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v20

    const/16 v5, 0x12

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v19

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sput-object v3, Lorg/lunaris/dolby/data/DolbyRepository;->TEN_BAND_INDICES:Ljava/util/List;

    .line 1143
    new-array v3, v4, [Ljava/lang/Integer;

    aput-object v7, v3, v6

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v26

    aput-object v10, v3, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v11

    aput-object v13, v3, v12

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v3, v14

    aput-object v16, v3, v15

    aput-object v1, v3, v18

    invoke-static/range {v22 .. v22}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v20

    aput-object v24, v3, v19

    aput-object v25, v3, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v22

    const/16 v1, 0x11

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v23

    const/16 v1, 0x12

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xd

    aput-object v1, v3, v2

    const/16 v1, 0x13

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v21

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    .line 1148
    new-array v1, v0, [F

    fill-array-data v1, :array_250

    .line 1152
    new-array v2, v0, [F

    fill-array-data v2, :array_27c

    .line 1156
    new-array v0, v0, [F

    fill-array-data v0, :array_2a8

    .line 1155
    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    .line 1146
    check-cast v0, [Ljava/lang/Object;

    .line 1145
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->BASS_CURVES:Ljava/util/List;

    return-void

    :array_250
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f733333    # 0.95f
        0x3f666666    # 0.9f
        0x3f4ccccd    # 0.8f
        0x3f333333    # 0.7f
        0x3f0ccccd    # 0.55f
        0x3ecccccd    # 0.4f
        0x3e800000    # 0.25f
        0x3e19999a    # 0.15f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_27c
    .array-data 4
        0x3f99999a    # 1.2f
        0x3f933333    # 1.15f
        0x3f866666    # 1.05f
        0x3f666666    # 0.9f
        0x3f333333    # 0.7f
        0x3f0ccccd    # 0.55f
        0x3ecccccd    # 0.4f
        0x3e800000    # 0.25f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data

    :array_2a8
    .array-data 4
        0x3f666666    # 0.9f
        0x3f733333    # 0.95f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f400000    # 0.75f
        0x3f19999a    # 0.6f
        0x3ee66666    # 0.45f
        0x3e99999a    # 0.3f
        0x3e4ccccd    # 0.2f
        0x3dcccccd    # 0.1f
        0x3d4ccccd    # 0.05f
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    .line 24
    const-class v0, Landroid/media/AudioManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->audioManager:Landroid/media/AudioManager;

    .line 25
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->createDolbyEffect()Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 27
    const-string v0, "dolby_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    .line 28
    const-string v0, "presets"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetsPrefs:Landroid/content/SharedPreferences;

    .line 30
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkIsOnSpeaker()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->_isOnSpeaker:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 31
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isOnSpeaker:Lkotlinx/coroutines/flow/StateFlow;

    .line 33
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->_currentProfile:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 34
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->currentProfile:Lkotlinx/coroutines/flow/StateFlow;

    .line 36
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lorg/lunaris/dolby/R$bool;->dolby_stereo_widening_supported:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->stereoWideningSupported:Z

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v0, Lorg/lunaris/dolby/R$bool;->dolby_volume_leveler_supported:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    .line 42
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetCacheLock:Ljava/lang/Object;

    return-void
.end method

.method public static final synthetic access$getBAND_FREQUENCIES_10$cp()Ljava/util/List;
    .registers 1

    .line 22
    sget-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getBAND_FREQUENCIES_15$cp()Ljava/util/List;
    .registers 1

    .line 22
    sget-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getBAND_FREQUENCIES_20$cp()Ljava/util/List;
    .registers 1

    .line 22
    sget-object v0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;

    return-object v0
.end method

.method private final applyBassCurve([IIII)V
    .registers 9

    .line 343
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BASS_CURVES:Ljava/util/List;

    const/4 v0, 0x0

    if-ltz p3, :cond_10

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p3, v1, :cond_10

    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    goto :goto_16

    :cond_10
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    :goto_16
    check-cast p0, [F

    int-to-float p2, p2

    const p3, 0x3fb33333    # 1.4f

    mul-float/2addr p2, p3

    .line 345
    array-length p3, p0

    :goto_1e
    if-ge v0, p3, :cond_39

    .line 346
    array-length v1, p1

    if-ge v0, v1, :cond_39

    .line 347
    aget v1, p0, v0

    mul-float/2addr v1, p2

    int-to-float v2, p4

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 348
    aget v2, p1, v0

    add-int/2addr v2, v1

    const/16 v1, -0x96

    const/16 v3, 0x96

    invoke-static {v2, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    aput v1, p1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1e

    :cond_39
    return-void
.end method

.method private final applyProfileSettings(I)V
    .registers 6

    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    iget-boolean v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->stereoWideningSupported:Z

    iget-boolean v3, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    invoke-static {v0, v1, p1, v2, v3}, Lorg/lunaris/dolby/fix/SceneFix;->apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/Context;IZZ)V

    return-void
.end method

.method private final applyVolumeLevelerTuning(II)V
    .registers 7

    const/16 v0, -0x100

    if-nez p2, :cond_7

    const/16 v1, -0x140

    goto :goto_8

    :cond_7
    move v1, v0

    .line 758
    :goto_8
    iget-object v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 759
    sget-object v3, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_IN_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 758
    invoke-virtual {v2, v3, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 775
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    if-nez p2, :cond_20

    .line 765
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 764
    invoke-virtual {v0, v2, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 769
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 770
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 769
    invoke-virtual {p0, v0, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    return-void

    .line 776
    :cond_20
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 775
    invoke-virtual {v0, v2, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 780
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 781
    sget-object p2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_OUT_TARGET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 780
    invoke-virtual {p0, p2, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    return-void
.end method

.method private final builtInPresetForBandMode(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    .line 792
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .line 1192
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/Collection;

    .line 1195
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    .line 796
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move v4, v2

    .line 1195
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-gez v4, :cond_25

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .line 1196
    :cond_25
    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 792
    rem-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_32

    .line 1196
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_32
    move v4, v6

    goto :goto_14

    .line 1199
    :cond_34
    check-cast v1, Ljava/util/List;

    .line 793
    sget-object v0, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v4

    aget v0, v0, v4

    const/16 v4, 0xa

    const/4 v5, 0x1

    if-eq v0, v5, :cond_1b4

    const/4 v6, 0x3

    const/4 v7, 0x2

    if-eq v0, v7, :cond_51

    if-ne v0, v6, :cond_4b

    goto/16 :goto_1b5

    :cond_4b
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    :cond_51
    const/16 p1, 0xf

    .line 796
    new-array p1, p1, [Ljava/lang/Integer;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_60

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_61

    :cond_60
    move-object v0, v3

    :goto_61
    aput-object v0, p1, v2

    .line 797
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6e

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_6f

    :cond_6e
    move-object v0, v3

    :goto_6f
    aput-object v0, p1, v5

    .line 798
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_7c

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_7d

    :cond_7c
    move-object v0, v3

    :goto_7d
    aput-object v0, p1, v7

    .line 799
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_8a

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_8b

    :cond_8a
    move-object v0, v3

    :goto_8b
    aput-object v0, p1, v6

    .line 800
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v7, v0, :cond_98

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_99

    :cond_98
    move-object v0, v3

    :goto_99
    const/4 v5, 0x4

    aput-object v0, p1, v5

    .line 801
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_a7

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_a8

    :cond_a7
    move-object v0, v3

    :goto_a8
    const/4 v6, 0x5

    aput-object v0, p1, v6

    .line 802
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_b6

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_b7

    :cond_b6
    move-object v0, v3

    :goto_b7
    const/4 v8, 0x6

    aput-object v0, p1, v8

    .line 803
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_c5

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_c6

    :cond_c5
    move-object v0, v3

    :goto_c6
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v6, v5, :cond_d7

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    goto :goto_d8

    :cond_d7
    move-object v5, v3

    :goto_d8
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    add-int/2addr v0, v5

    div-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x7

    aput-object v0, p1, v5

    .line 804
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_f2

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_f3

    :cond_f2
    move-object v0, v3

    :goto_f3
    const/16 v9, 0x8

    aput-object v0, p1, v9

    .line 805
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_102

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_103

    :cond_102
    move-object v0, v3

    :goto_103
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v8, v6, :cond_114

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    goto :goto_115

    :cond_114
    move-object v6, v3

    :goto_115
    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    add-int/2addr v0, v6

    div-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v6, 0x9

    aput-object v0, p1, v6

    .line 806
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_130

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_131

    :cond_130
    move-object v0, v3

    :goto_131
    aput-object v0, p1, v4

    .line 807
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v8, v0, :cond_13e

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_13f

    :cond_13e
    move-object v0, v3

    :goto_13f
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v8

    if-ge v5, v8, :cond_150

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    goto :goto_151

    :cond_150
    move-object v8, v3

    :goto_151
    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    add-int/2addr v0, v8

    div-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v8, 0xb

    aput-object v0, p1, v8

    .line 808
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_16c

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_16d

    :cond_16c
    move-object v0, v3

    :goto_16d
    const/16 v8, 0xc

    aput-object v0, p1, v8

    .line 809
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v5, v0, :cond_17c

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_17d

    :cond_17c
    move-object v0, v3

    :goto_17d
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v9, v5, :cond_18e

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    goto :goto_18f

    :cond_18e
    move-object v5, v3

    :goto_18f
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    add-int/2addr v0, v5

    div-int/2addr v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v5, 0xd

    aput-object v0, p1, v5

    .line 810
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    if-ge v6, v0, :cond_1aa

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_1ab

    :cond_1aa
    move-object v0, v3

    :goto_1ab
    const/16 v1, 0xe

    aput-object v0, p1, v1

    .line 795
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    goto :goto_1b5

    :cond_1b4
    move-object p1, v1

    .line 815
    :goto_1b5
    invoke-direct {p0, p2}, Lorg/lunaris/dolby/data/DolbyRepository;->frequenciesForBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p0

    .line 816
    check-cast p0, Ljava/lang/Iterable;

    .line 1200
    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p2, Ljava/util/Collection;

    .line 1202
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1ca
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1ff

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v1, v2, 0x1

    if-gez v2, :cond_1db

    .line 1203
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1db
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ltz v2, :cond_1ee

    .line 817
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_1ee

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_1ef

    :cond_1ee
    move-object v2, v3

    :goto_1ef
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    new-instance v4, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v4, v0, v2}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 1203
    invoke-interface {p2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v2, v1

    goto :goto_1ca

    .line 1204
    :cond_1ff
    check-cast p2, Ljava/util/List;

    return-object p2
.end method

.method private final checkEffect()V
    .registers 5

    .line 54
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    const-string v1, "DolbyRepository"

    if-eqz v0, :cond_e

    .line 55
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "Repository released, skipping effect check"

    invoke-virtual {p0, v1, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 60
    :cond_e
    :try_start_e
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->hasControl()Z

    move-result v0

    if-nez v0, :cond_2b

    .line 61
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v2, "Lost audio effect control, recreating"

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->release()V

    .line 63
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->createDolbyEffect()Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 64
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->restoreSavedProfileIfNeeded()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_2b} :catch_2c

    :cond_2b
    return-void

    :catch_2c
    move-exception p0

    .line 67
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error checking effect: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final checkIsOnSpeaker()Z
    .registers 7

    const/4 v0, 0x0

    .line 156
    :try_start_1
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->audioManager:Landroid/media/AudioManager;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object p0

    .line 157
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 1162
    array-length v1, p0

    move v2, v0

    :goto_d
    const/4 v3, 0x1

    if-ge v2, v1, :cond_3b

    aget-object v4, p0, v2

    .line 158
    invoke-virtual {v4}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v4
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_16} :catch_3e

    const/4 v5, 0x3

    if-eq v4, v5, :cond_3a

    const/4 v5, 0x4

    if-eq v4, v5, :cond_3a

    const/4 v5, 0x7

    if-eq v4, v5, :cond_3a

    const/16 v5, 0x8

    if-eq v4, v5, :cond_3a

    const/16 v5, 0xb

    if-eq v4, v5, :cond_3a

    const/16 v5, 0x16

    if-eq v4, v5, :cond_3a

    const/16 v5, 0x17

    if-eq v4, v5, :cond_3a

    const/16 v5, 0x1a

    if-eq v4, v5, :cond_3a

    const/16 v5, 0x1b

    if-eq v4, v5, :cond_3a

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_3a
    move v0, v3

    :cond_3b
    xor-int/lit8 p0, v0, 0x1

    return p0

    :catch_3e
    move-exception p0

    .line 173
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Error checking speaker state: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v2, "DolbyRepository"

    invoke-virtual {v1, v2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private final convertBandGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    if-ne p2, p3, :cond_3

    return-object p1

    .line 828
    :cond_3
    invoke-direct {p0, p2}, Lorg/lunaris/dolby/data/DolbyRepository;->frequenciesForBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p2

    .line 829
    invoke-direct {p0, p3}, Lorg/lunaris/dolby/data/DolbyRepository;->frequenciesForBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1205
    new-instance p3, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p3, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p3, Ljava/util/Collection;

    .line 1206
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_af

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 1207
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 1209
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_34
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1210
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-lt v4, v0, :cond_47

    goto :goto_4b

    :cond_47
    add-int/lit8 v3, v3, 0x1

    goto :goto_34

    :cond_4a
    const/4 v3, -0x1

    :goto_4b
    if-gez v3, :cond_5a

    .line 832
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    goto :goto_a5

    :cond_5a
    if-nez v3, :cond_69

    .line 833
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    goto :goto_a5

    :cond_69
    add-int/lit8 v1, v3, -0x1

    .line 835
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 836
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 837
    invoke-static {p1, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v1, :cond_8c

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v1

    goto :goto_8d

    :cond_8c
    move v1, v2

    .line 838
    :goto_8d
    invoke-static {p1, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v3, :cond_99

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    :cond_99
    sub-int v3, v0, v4

    int-to-float v3, v3

    sub-int/2addr v5, v4

    int-to-float v4, v5

    div-float/2addr v3, v4

    int-to-float v4, v1

    sub-int/2addr v2, v1

    int-to-float v1, v2

    mul-float/2addr v3, v1

    add-float/2addr v4, v3

    float-to-int v2, v4

    .line 844
    :cond_a5
    :goto_a5
    new-instance v1, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v1, v0, v2}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 1207
    invoke-interface {p3, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1e

    .line 1215
    :cond_af
    check-cast p3, Ljava/util/List;

    return-object p3
.end method

.method private final createDolbyEffect()Lorg/lunaris/dolby/audio/DolbyAudioEffect;
    .registers 5

    .line 46
    :try_start_0
    new-instance p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    const/16 v0, 0x64

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;-><init>(II)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception p0

    .line 48
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to create Dolby effect: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DolbyRepository"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    throw p0
.end method

.method private final deserializeGains([ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    .line 959
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v0

    aget p0, p0, v0

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v2, :cond_1d

    if-eq p0, v1, :cond_1a

    if-ne p0, v0, :cond_14

    .line 962
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;

    goto :goto_1f

    .line 959
    :cond_14
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 961
    :cond_1a
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;

    goto :goto_1f

    .line 960
    :cond_1d
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;

    .line 965
    :goto_1f
    sget-object v3, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p2

    aget p2, v3, p2

    const/4 v3, 0x0

    if-eq p2, v2, :cond_45

    if-eq p2, v1, :cond_42

    if-ne p2, v0, :cond_3c

    .line 968
    new-instance p2, Lkotlin/ranges/IntRange;

    const/16 v0, 0x13

    invoke-direct {p2, v3, v0}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    goto :goto_47

    .line 965
    :cond_3c
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 967
    :cond_42
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    goto :goto_47

    .line 966
    :cond_45
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->TEN_BAND_INDICES:Ljava/util/List;

    .line 971
    :goto_47
    check-cast p0, Ljava/lang/Iterable;

    .line 1247
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 1249
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v1, v3

    :goto_5b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_91

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v4, v1, 0x1

    if-gez v1, :cond_6c

    .line 1250
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_6c
    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .line 972
    invoke-static {p2, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_7e

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_7e
    if-ltz v1, :cond_86

    .line 973
    array-length v5, p1

    if-ge v1, v5, :cond_86

    aget v1, p1, v1

    goto :goto_87

    :cond_86
    move v1, v3

    :goto_87
    new-instance v5, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v5, v2, v1}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 1250
    invoke-interface {v0, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v1, v4

    goto :goto_5b

    .line 1252
    :cond_91
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final frequenciesForBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 848
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_1d

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1a

    const/4 p1, 0x3

    if-ne p0, p1, :cond_14

    .line 851
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;

    return-object p0

    .line 848
    :cond_14
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 850
    :cond_1a
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;

    return-object p0

    .line 849
    :cond_1d
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;

    return-object p0
.end method

.method private final gainsMatch([I[I)Z
    .registers 5

    .line 855
    array-length p0, p1

    array-length v0, p2

    const/4 v1, 0x0

    if-eq p0, v0, :cond_6

    return v1

    .line 856
    :cond_6
    invoke-static {p1, p2}, Lkotlin/collections/ArraysKt;->zip([I[I)Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    .line 1216
    instance-of p1, p0, Ljava/util/Collection;

    const/4 p2, 0x1

    if-eqz p1, :cond_1b

    move-object p1, p0

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1b

    return p2

    .line 1217
    :cond_1b
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_48

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Pair;

    invoke-virtual {p1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    sub-int/2addr v0, p1

    .line 856
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-gt p1, p2, :cond_47

    goto :goto_1f

    :cond_47
    return v1

    :cond_48
    return p2
.end method

.method public static synthetic getPresetName$default(Lorg/lunaris/dolby/data/DolbyRepository;ILorg/lunaris/dolby/domain/models/BandMode;ILjava/lang/Object;)Ljava/lang/String;
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_8

    .line 711
    invoke-virtual {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p2

    :cond_8
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/DolbyRepository;->getPresetName(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final parsePreset(Ljava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;
    .registers 20

    move-object/from16 v0, p0

    .line 880
    const-string v1, "|"

    const/4 v2, 0x0

    .line 881
    :try_start_5
    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v3, v4, v6, v5, v2}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v3
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_12} :catch_e1

    const/16 v4, 0xa

    const-string v5, ","

    const/4 v7, 0x1

    if-eqz v3, :cond_8b

    .line 882
    :try_start_19
    move-object/from16 v8, p2

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v7, [Ljava/lang/String;

    aput-object v1, v9, v6

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 883
    sget-object v3, Lorg/lunaris/dolby/domain/models/BandMode;->Companion:Lorg/lunaris/dolby/domain/models/BandMode$Companion;

    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v3, v8}, Lorg/lunaris/dolby/domain/models/BandMode$Companion;->fromValue(Ljava/lang/String;)Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v14

    .line 884
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v7, [Ljava/lang/String;

    aput-object v5, v9, v6

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1233
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1234
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_59
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_71

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1235
    check-cast v4, Ljava/lang/String;

    .line 884
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1235
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_59

    .line 1236
    :cond_71
    check-cast v3, Ljava/util/List;

    .line 1233
    check-cast v3, Ljava/util/Collection;

    .line 884
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v1

    .line 885
    new-instance v9, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 887
    invoke-direct {v0, v1, v14}, Lorg/lunaris/dolby/data/DolbyRepository;->deserializeGains([ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object v11

    const/16 v15, 0x8

    const/16 v16, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    move-object/from16 v10, p1

    .line 885
    invoke-direct/range {v9 .. v16}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;-><init>(Ljava/lang/String;Ljava/util/List;ZZLorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v9

    .line 892
    :cond_8b
    move-object/from16 v8, p2

    check-cast v8, Ljava/lang/CharSequence;

    new-array v9, v7, [Ljava/lang/String;

    aput-object v5, v9, v6

    const/4 v12, 0x6

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 1237
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .line 1238
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ac
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1239
    check-cast v4, Ljava/lang/String;

    .line 892
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 1239
    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_ac

    .line 1240
    :cond_c4
    check-cast v3, Ljava/util/List;

    .line 1237
    check-cast v3, Ljava/util/Collection;

    .line 892
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v1

    .line 893
    new-instance v3, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 895
    sget-object v4, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-direct {v0, v1, v4}, Lorg/lunaris/dolby/data/DolbyRepository;->deserializeGains([ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object v5

    .line 897
    sget-object v8, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    const/16 v9, 0x8

    const/4 v10, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    move-object/from16 v4, p1

    .line 893
    invoke-direct/range {v3 .. v10}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;-><init>(Ljava/lang/String;Ljava/util/List;ZZLorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_e0
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_e0} :catch_e1

    return-object v3

    :catch_e1
    move-exception v0

    .line 901
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error parsing preset value: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "DolbyRepository"

    invoke-virtual {v1, v3, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method

.method private final readSavedProfile()Ljava/lang/Integer;
    .registers 3

    .line 72
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    const-string v0, "dolby_profile"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 73
    invoke-static {p0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_10
    return-object v1
.end method

.method private final release()V
    .registers 5

    .line 1098
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-nez v0, :cond_2f

    .line 1099
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v1, "Releasing repository resources"

    const-string v2, "DolbyRepository"

    invoke-virtual {v0, v2, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1100
    iput-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    .line 1102
    :try_start_10
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->release()V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 1104
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Error releasing effect: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2f
    return-void
.end method

.method private final restoreProfilePreset(I)V
    .registers 10

    .line 243
    const-string v1, "DolbyRepository"

    .line 244
    :try_start_2
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 245
    const-string v2, "dolby_preset"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_71

    .line 248
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/String;

    const-string v0, ","

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 1164
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1174
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2f
    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 1173
    check-cast v3, Ljava/lang/String;

    .line 248
    invoke-static {v3}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_2f

    .line 1173
    invoke-interface {v2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2f

    .line 1177
    :cond_45
    check-cast v2, Ljava/util/List;

    .line 1164
    check-cast v2, Ljava/util/Collection;

    .line 248
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v0

    .line 249
    array-length v2, v0

    const/16 v3, 0x14

    if-ne v2, v3, :cond_71

    .line 250
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v2, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 251
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restored preset for profile "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_71} :catch_72

    :cond_71
    return-void

    :catch_72
    move-exception v0

    move-object p0, v0

    .line 255
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to restore preset for profile "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ": "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final restoreSavedProfileIfNeeded()V
    .registers 3

    .line 77
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->readSavedProfile()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 78
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result v1

    if-eq v1, v0, :cond_17

    .line 79
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setProfile(I)V

    .line 81
    :cond_17
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->restoreProfilePreset(I)V

    .line 82
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->applyProfileSettings(I)V

    :cond_1d
    return-void
.end method

.method private final serializeGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)[I
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")[I"
        }
    .end annotation

    const/16 p0, 0x14

    .line 978
    new-array v0, p0, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_6
    if-ge v2, p0, :cond_d

    aput v1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 980
    :cond_d
    sget-object v2, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p2

    aget p2, v2, p2

    const/16 v2, 0x13

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eq p2, v4, :cond_15f

    if-eq p2, v3, :cond_49

    const/4 v2, 0x3

    if-ne p2, v2, :cond_43

    .line 1016
    check-cast p1, Ljava/lang/Iterable;

    .line 1271
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_26
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_15e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    add-int/lit8 v2, v1, 0x1

    if-gez v1, :cond_37

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_37
    check-cast p2, Lorg/lunaris/dolby/domain/models/BandGain;

    if-ge v1, p0, :cond_41

    .line 1018
    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result p2

    aput p2, v0, v1

    :cond_41
    move v1, v2

    goto :goto_26

    .line 980
    :cond_43
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 995
    :cond_49
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    check-cast p2, Ljava/lang/Iterable;

    .line 1257
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v3, v1

    :goto_52
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    if-gez v3, :cond_63

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_63
    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 996
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_7d

    if-ge v4, p0, :cond_7d

    .line 997
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-virtual {v3}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v3

    aput v3, v0, v4

    :cond_7d
    move v3, v5

    goto :goto_52

    .line 1000
    :cond_7f
    new-instance p1, Lkotlin/ranges/IntRange;

    invoke-direct {p1, v1, v2}, Lkotlin/ranges/IntRange;-><init>(II)V

    check-cast p1, Ljava/lang/Iterable;

    .line 1259
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    check-cast p2, Ljava/util/Collection;

    .line 1260
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_91
    :goto_91
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    .line 1000
    sget-object v5, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_91

    .line 1260
    invoke-interface {p2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_91

    .line 1261
    :cond_b2
    check-cast p2, Ljava/util/List;

    .line 1001
    check-cast p2, Ljava/lang/Iterable;

    .line 1262
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_ba
    :goto_ba
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_15e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    .line 1002
    sget-object v3, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .line 1263
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 1264
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_d9
    :goto_d9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-ge v6, p2, :cond_d9

    invoke-interface {v4, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d9

    .line 1265
    :cond_f0
    check-cast v4, Ljava/util/List;

    .line 1002
    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_101

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_102

    :cond_101
    move v3, v1

    .line 1003
    :goto_102
    sget-object v4, Lorg/lunaris/dolby/data/DolbyRepository;->FIFTEEN_BAND_INDICES:Ljava/util/List;

    check-cast v4, Ljava/lang/Iterable;

    .line 1266
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1267
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_111
    :goto_111
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_128

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-le v7, p2, :cond_111

    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_111

    .line 1268
    :cond_128
    check-cast v5, Ljava/util/List;

    .line 1003
    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->minOrNull(Ljava/lang/Iterable;)Ljava/lang/Comparable;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_139

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_13a

    :cond_139
    move v4, v2

    :goto_13a
    if-ge v3, p2, :cond_156

    if-le v4, p2, :cond_156

    if-ge v3, p0, :cond_156

    if-ge v4, p0, :cond_156

    .line 1006
    aget v5, v0, v3

    .line 1007
    aget v6, v0, v4

    sub-int v7, p2, v3

    int-to-float v7, v7

    sub-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v7, v3

    int-to-float v3, v5

    sub-int/2addr v6, v5

    int-to-float v4, v6

    mul-float/2addr v7, v4

    add-float/2addr v3, v7

    float-to-int v3, v3

    .line 1009
    aput v3, v0, p2

    goto/16 :goto_ba

    :cond_156
    if-ge v3, p0, :cond_ba

    .line 1011
    aget v3, v0, v3

    aput v3, v0, p2

    goto/16 :goto_ba

    :cond_15e
    return-object v0

    .line 982
    :cond_15f
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->TEN_BAND_INDICES:Ljava/util/List;

    check-cast p2, Ljava/lang/Iterable;

    .line 1254
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v4, v1

    :goto_168
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_195

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-gez v4, :cond_179

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_179
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 983
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v7

    if-ge v4, v7, :cond_193

    if-ge v5, p0, :cond_193

    .line 984
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v4

    aput v4, v0, v5

    :cond_193
    move v4, v6

    goto :goto_168

    .line 987
    :cond_195
    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object p1

    check-cast p1, Lkotlin/ranges/IntProgression;

    invoke-static {p1, v3}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object p1

    invoke-virtual {p1}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result p2

    invoke-virtual {p1}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v1

    invoke-virtual {p1}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result p1

    if-lez p1, :cond_1af

    if-le p2, v1, :cond_1b3

    :cond_1af
    if-gez p1, :cond_1c5

    if-gt v1, p2, :cond_1c5

    :cond_1b3
    :goto_1b3
    add-int/lit8 v4, p2, 0x2

    if-ge v4, p0, :cond_1c1

    add-int/lit8 v5, p2, 0x1

    .line 989
    aget v6, v0, p2

    aget v4, v0, v4

    add-int/2addr v6, v4

    div-int/2addr v6, v3

    aput v6, v0, v5

    :cond_1c1
    if-eq p2, v1, :cond_1c5

    add-int/2addr p2, p1

    goto :goto_1b3

    :cond_1c5
    const/16 p0, 0x12

    .line 992
    aget p0, v0, p0

    aput p0, v0, v2

    return-object v0
.end method


# virtual methods
.method public final addUserPreset(Ljava/lang/String;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")V"
        }
    .end annotation

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bandGains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bandMode"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 908
    :try_start_f
    invoke-direct {p0, p2, p3}, Lorg/lunaris/dolby/data/DolbyRepository;->serializeGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)[I

    move-result-object v1

    const-string p2, ","

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v8, 0x3e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 909
    invoke-virtual {p3}, Lorg/lunaris/dolby/domain/models/BandMode;->getValue()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "|"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 910
    iget-object p3, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetsPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 912
    iget-object p1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetCacheLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_4f} :catch_5a

    const/4 p2, 0x0

    .line 913
    :try_start_50
    iput-object p2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->cachedPresets:Ljava/util/List;

    .line 914
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_54
    .catchall {:try_start_50 .. :try_end_54} :catchall_56

    .line 912
    :try_start_54
    monitor-exit p1

    return-void

    :catchall_56
    move-exception v0

    move-object p0, v0

    monitor-exit p1

    throw p0
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_5a} :catch_5a

    :catch_5a
    move-exception v0

    move-object p0, v0

    .line 916
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string p2, "DolbyRepository"

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Error adding user preset: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final applySavedState()V
    .registers 4

    .line 146
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 147
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    const-string v1, "dolby_enable"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 148
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDsOn(Z)V

    if-eqz v0, :cond_16

    .line 150
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->restoreSavedProfileIfNeeded()V

    :cond_16
    return-void
.end method

.method public close()V
    .registers 1

    .line 1110
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->release()V

    return-void
.end method

.method public final deleteUserPreset(Ljava/lang/String;)V
    .registers 5

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 922
    :try_start_5
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetsPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 924
    iget-object p1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetCacheLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_15} :catch_1f

    const/4 v0, 0x0

    .line 925
    :try_start_16
    iput-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->cachedPresets:Ljava/util/List;

    .line 926
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1a
    .catchall {:try_start_16 .. :try_end_1a} :catchall_1c

    .line 924
    :try_start_1a
    monitor-exit p1

    return-void

    :catchall_1c
    move-exception p0

    monitor-exit p1

    throw p0
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1f} :catch_1f

    :catch_1f
    move-exception p0

    .line 928
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "DolbyRepository"

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error deleting user preset: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 4

    .line 271
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    const-string v0, "dolby_band_mode"

    const-string v1, "10"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3e

    .line 272
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v2, 0x61f

    if-eq v0, v2, :cond_35

    const/16 v1, 0x624

    if-eq v0, v1, :cond_29

    const/16 v1, 0x63e

    if-eq v0, v1, :cond_1d

    goto :goto_3e

    :cond_1d
    const-string v0, "20"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_26

    goto :goto_3e

    .line 275
    :cond_26
    sget-object p0, Lorg/lunaris/dolby/domain/models/BandMode;->TWENTY_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0

    .line 272
    :cond_29
    const-string v0, "15"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_32

    goto :goto_3e

    .line 274
    :cond_32
    sget-object p0, Lorg/lunaris/dolby/domain/models/BandMode;->FIFTEEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0

    .line 272
    :cond_35
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3e

    .line 273
    sget-object p0, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0

    .line 276
    :cond_3e
    :goto_3e
    sget-object p0, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public final getBassCurve(I)I
    .registers 3

    .line 311
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 312
    const-string p1, "dolby_bass_curve"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public final getBassEnhancerEnabled(I)Z
    .registers 4

    .line 286
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 288
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting bass enhancer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getBassLevel(I)I
    .registers 3

    .line 306
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 307
    const-string p1, "dolby_bass_level"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public final getCurrentProfile()I
    .registers 4

    .line 215
    :try_start_0
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 216
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->restoreSavedProfileIfNeeded()V

    .line 217
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getProfile()I

    move-result p0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return p0

    :catch_d
    move-exception p0

    .line 219
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error getting current profile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "DolbyRepository"

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getCurrentProfile()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 34
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->currentProfile:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getDialogueEnhancerAmount(I)I
    .registers 4

    .line 663
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 665
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting dialogue enhancer amount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x6

    return p0
.end method

.method public final getDialogueEnhancerEnabled(I)Z
    .registers 4

    .line 642
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 644
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting dialogue enhancer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getDolbyEnabled()Z
    .registers 4

    .line 186
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {p0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDsOn()Z

    move-result p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return p0

    :catch_7
    move-exception p0

    .line 188
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error getting Dolby enabled state: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "DolbyRepository"

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getEqualizerGains(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    const-string v0, "bandMode"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 684
    :try_start_5
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object p1

    .line 685
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/data/DolbyRepository;->deserializeGains([ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception p0

    .line 687
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting equalizer gains: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 688
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const/4 p1, 0x1

    if-eq p0, p1, :cond_4a

    const/4 p1, 0x2

    if-eq p0, p1, :cond_47

    const/4 p1, 0x3

    if-ne p0, p1, :cond_41

    .line 691
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_20:Ljava/util/List;

    goto :goto_4c

    .line 688
    :cond_41
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 690
    :cond_47
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_15:Ljava/util/List;

    goto :goto_4c

    .line 689
    :cond_4a
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->BAND_FREQUENCIES_10:Ljava/util/List;

    .line 693
    :goto_4c
    check-cast p0, Ljava/lang/Iterable;

    .line 1179
    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0xa

    invoke-static {p0, p2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p1, Ljava/util/Collection;

    .line 1180
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_79

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 1181
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    .line 693
    new-instance v0, Lorg/lunaris/dolby/domain/models/BandGain;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 1181
    invoke-interface {p1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    .line 1182
    :cond_79
    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public final getHeadphoneVirtualizerEnabled(I)Z
    .registers 4

    .line 578
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 580
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting headphone virtualizer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getIeqPreset(I)I
    .registers 4

    .line 557
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 559
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting IEQ preset: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getMidEnhancerEnabled(I)Z
    .registers 3

    .line 1028
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1029
    const-string p1, "dolby_mid"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final getMidLevel(I)I
    .registers 3

    .line 1037
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 1038
    const-string p1, "dolby_mid_level"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public final getPresetName(ILorg/lunaris/dolby/domain/models/BandMode;)Ljava/lang/String;
    .registers 20

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const-string v2, "getStringArray(...)"

    const-string v3, "bandMode"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 713
    :try_start_b
    iget-object v3, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    move/from16 v5, p1

    invoke-virtual {v3, v4, v5}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v3

    .line 715
    iget-object v4, v1, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lorg/lunaris/dolby/R$array;->dolby_preset_values:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 716
    iget-object v5, v1, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lorg/lunaris/dolby/R$array;->dolby_preset_entries:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1184
    array-length v2, v4

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_37
    if-ge v7, v2, :cond_ac

    aget-object v9, v4, v7

    add-int/lit8 v10, v8, 0x1

    .line 719
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    const/4 v9, 0x1

    new-array v12, v9, [Ljava/lang/String;

    const-string v9, ","

    aput-object v9, v12, v6

    const/4 v15, 0x6

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .line 1185
    new-instance v11, Ljava/util/ArrayList;

    const/16 v12, 0xa

    invoke-static {v9, v12}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v11, Ljava/util/Collection;

    .line 1186
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_66
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_90

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .line 1187
    check-cast v12, Ljava/lang/String;

    .line 719
    check-cast v12, Ljava/lang/CharSequence;

    invoke-static {v12}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    if-eqz v12, :cond_87

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    goto :goto_88

    :cond_87
    move v12, v6

    :goto_88
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    .line 1187
    invoke-interface {v11, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_66

    .line 1188
    :cond_90
    check-cast v11, Ljava/util/List;

    .line 721
    invoke-direct {v1, v11, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->builtInPresetForBandMode(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object v9

    .line 720
    invoke-direct {v1, v9, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->serializeGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)[I

    move-result-object v9

    .line 724
    invoke-direct {v1, v9, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->gainsMatch([I[I)Z

    move-result v9

    if-eqz v9, :cond_a8

    .line 725
    aget-object v0, v5, v8

    const-string v2, "get(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_a8
    add-int/lit8 v7, v7, 0x1

    move v8, v10

    goto :goto_37

    .line 729
    :cond_ac
    iget-object v2, v1, Lorg/lunaris/dolby/data/DolbyRepository;->presetsPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    const-string v4, "getAll(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1190
    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_bf
    :goto_bf
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_105

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 730
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v5, v4}, Lorg/lunaris/dolby/data/DolbyRepository;->parsePreset(Ljava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v4

    if-nez v4, :cond_e3

    goto :goto_bf

    .line 731
    :cond_e3
    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v6

    if-ne v6, v0, :cond_ee

    .line 732
    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v4

    goto :goto_fa

    .line 734
    :cond_ee
    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v6

    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v4

    invoke-direct {v1, v6, v4, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->convertBandGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object v4

    .line 736
    :goto_fa
    invoke-direct {v1, v4, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->serializeGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)[I

    move-result-object v4

    invoke-direct {v1, v4, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->gainsMatch([I[I)Z

    move-result v4

    if-eqz v4, :cond_bf

    return-object v5

    .line 741
    :cond_105
    iget-object v0, v1, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    sget v2, Lorg/lunaris/dolby/R$string;->dolby_preset_custom:I

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 729
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_110
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_110} :catch_111

    return-object v0

    :catch_111
    move-exception v0

    .line 743
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error getting preset name: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "DolbyRepository"

    invoke-virtual {v2, v3, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 744
    iget-object v0, v1, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    sget v1, Lorg/lunaris/dolby/R$string;->dolby_preset_custom:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 742
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    return-object v0
.end method

.method public final getProfilePrefs$app(I)Landroid/content/SharedPreferences;
    .registers 4

    .line 267
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "profile_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

.method public final getSavedDolbyEnabled()Z
    .registers 3

    .line 194
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    const-string v0, "dolby_enable"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final getSavedVolumeLevelerAmount(I)I
    .registers 6

    .line 500
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    .line 501
    :cond_6
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 502
    const-string v2, "dolby_volume_amount"

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    .line 503
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    const/4 p1, 0x0

    const/16 v0, 0xa

    .line 506
    invoke-static {p0, p1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    return p0

    .line 511
    :cond_1e
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getVolumeLevelerAmount(I)I

    move-result p0

    return p0
.end method

.method public final getSavedVolumeLevelerEnabled(I)Z
    .registers 4

    .line 470
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 471
    :cond_6
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string p1, "dolby_volume"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final getSpeakerVirtualizerEnabled(I)Z
    .registers 4

    .line 599
    :try_start_0
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterBool(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)Z

    move-result p0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p0

    .line 601
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting speaker virtualizer: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public final getStereoWideningAmount(I)I
    .registers 4

    .line 619
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->stereoWideningSupported:Z

    if-nez v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 621
    :cond_6
    :try_start_6
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v0, Lorg/lunaris/dolby/DolbyConstants$DsParam;->STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I

    move-result p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_e} :catch_f

    return p0

    :catch_f
    move-exception p0

    .line 623
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error getting stereo widening: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p0, 0x20

    return p0
.end method

.method public final getStereoWideningSupported()Z
    .registers 1

    .line 36
    iget-boolean p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->stereoWideningSupported:Z

    return p0
.end method

.method public final getTrebleEnhancerEnabled(I)Z
    .registers 3

    .line 400
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 401
    const-string p1, "dolby_treble"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final getTrebleLevel(I)I
    .registers 3

    .line 409
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 410
    const-string p1, "dolby_treble_level"

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public final getUserPresets()Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation

    .line 860
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetCacheLock:Ljava/lang/Object;

    monitor-enter v0

    .line 861
    :try_start_3
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->cachedPresets:Ljava/util/List;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_86

    if-eqz v1, :cond_9

    .line 860
    monitor-exit v0

    return-object v1

    .line 863
    :cond_9
    :try_start_9
    invoke-virtual {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    .line 864
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->presetsPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    const-string v2, "getAll(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1219
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 1229
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_26
    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_80

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 1228
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3
    :try_end_3c
    .catchall {:try_start_9 .. :try_end_3c} :catchall_86

    const/4 v5, 0x0

    .line 866
    :try_start_3d
    instance-of v6, v3, Ljava/lang/String;

    if-eqz v6, :cond_44

    check-cast v3, Ljava/lang/String;

    goto :goto_45

    :cond_44
    move-object v3, v5

    :goto_45
    if-nez v3, :cond_48

    goto :goto_7a

    .line 867
    :cond_48
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v4, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->parsePreset(Ljava/lang/String;Ljava/lang/String;)Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v3
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_4f} :catch_51
    .catchall {:try_start_3d .. :try_end_4f} :catchall_86

    move-object v5, v3

    goto :goto_7a

    :catch_51
    move-exception v3

    .line 869
    :try_start_52
    sget-object v6, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v7, "DolbyRepository"

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Error parsing preset "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ": "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v7, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :goto_7a
    if-eqz v5, :cond_26

    .line 1228
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_26

    .line 1232
    :cond_80
    check-cast v2, Ljava/util/List;

    .line 874
    iput-object v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->cachedPresets:Ljava/util/List;
    :try_end_84
    .catchall {:try_start_52 .. :try_end_84} :catchall_86

    .line 860
    monitor-exit v0

    return-object v2

    :catchall_86
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final getVolumeLevelerAmount(I)I
    .registers 9

    .line 475
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/16 v0, 0xa

    const/4 v2, 0x0

    .line 477
    :try_start_9
    iget-object v3, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    .line 478
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    .line 477
    invoke-virtual {v3, v4, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameterInt(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)I

    move-result v3

    .line 480
    invoke-static {v3, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_15} :catch_16

    return p0

    :catch_16
    move-exception v3

    .line 485
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    .line 487
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Error getting volume leveler amount: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 485
    const-string v5, "DolbyRepository"

    invoke-virtual {v4, v5, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 490
    const-string p1, "dolby_volume_amount"

    .line 489
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 492
    invoke-static {p0, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p0

    return p0
.end method

.method public final getVolumeLevelerSupported()Z
    .registers 1

    .line 37
    iget-boolean p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    return p0
.end method

.method public final isOnSpeaker()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isOnSpeaker:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final resetAllProfiles()V
    .registers 7

    .line 945
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 948
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 949
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lorg/lunaris/dolby/R$array;->dolby_profile_values:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    const-string v1, "getStringArray(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, [Ljava/lang/Object;

    .line 1241
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .line 1242
    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_26
    if-ge v4, v2, :cond_3d

    aget-object v5, v0, v4

    .line 1243
    check-cast v5, Ljava/lang/String;

    .line 950
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 1243
    invoke-interface {v1, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_26

    .line 1244
    :cond_3d
    check-cast v1, Ljava/util/List;

    .line 1241
    check-cast v1, Ljava/lang/Iterable;

    .line 1245
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 951
    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/data/DolbyRepository;->resetProfile(I)V

    goto :goto_45

    .line 952
    :cond_59
    invoke-virtual {p0, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->setCurrentProfile(I)V
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5c} :catch_5d

    return-void

    :catch_5d
    move-exception p0

    .line 954
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error resetting all profiles: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "DolbyRepository"

    invoke-virtual {v0, v1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final resetProfile(I)V
    .registers 4

    const-string v0, "profile_"

    .line 933
    iget-boolean v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v1, :cond_7

    return-void

    .line 936
    :cond_7
    :try_start_7
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 937
    iget-object v1, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->resetProfileSpecificSettings(I)V

    .line 938
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->context:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p0

    .line 940
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error resetting profile: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 3

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 281
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "dolby_band_mode"

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/BandMode;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setBassCurve(II)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 316
    const-string v3, "dolby_bass_curve"

    iget-boolean v4, v0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v4, :cond_d

    goto :goto_2c

    .line 319
    :cond_d
    :try_start_d
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v4

    const/4 v5, 0x0

    .line 320
    invoke-interface {v4, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 321
    const-string v7, "dolby_bass_level"

    invoke-interface {v4, v7, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-ne v6, v2, :cond_1f

    goto :goto_2c

    .line 324
    :cond_1f
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-gtz v5, :cond_2d

    :goto_2c
    return-void

    .line 327
    :cond_2d
    invoke-direct {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 328
    iget-object v3, v0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v3, v7, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v3

    .line 329
    array-length v7, v3

    invoke-static {v3, v7}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v8

    const-string v3, "copyOf(...)"

    invoke-static {v8, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, -0x1

    .line 330
    invoke-direct {v0, v8, v5, v6, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->applyBassCurve([IIII)V

    const/4 v3, 0x1

    .line 331
    invoke-direct {v0, v8, v5, v2, v3}, Lorg/lunaris/dolby/data/DolbyRepository;->applyBassCurve([IIII)V

    .line 332
    iget-object v0, v0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v2, v8, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 334
    const-string v0, ","

    move-object v9, v0

    check-cast v9, Ljava/lang/CharSequence;

    const/16 v15, 0x3e

    const/16 v16, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v8 .. v16}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 335
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "dolby_preset"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_70} :catch_71

    return-void

    :catch_71
    move-exception v0

    .line 337
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error setting bass curve: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "DolbyRepository"

    invoke-virtual {v1, v3, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 338
    throw v0
.end method

.method public final setBassEnhancerEnabled(IZ)V
    .registers 5

    .line 294
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 297
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 298
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 299
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_bass"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 301
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting bass enhancer: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setBassLevel(II)V
    .registers 23

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v0, p2

    .line 353
    const-string v3, "dolby_bass_level"

    iget-boolean v4, v1, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v4, :cond_d

    return-void

    .line 355
    :cond_d
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setBassLevel: profile="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " level="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DolbyRepository"

    invoke-virtual {v4, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v0, :cond_e9

    const/16 v4, 0x65

    if-ge v0, v4, :cond_e9

    const/4 v4, 0x0

    .line 363
    :try_start_34
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 364
    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 366
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v8, 0x1

    if-lez v0, :cond_4c

    move v9, v8

    goto :goto_4d

    :cond_4c
    move v9, v4

    .line 368
    :goto_4d
    invoke-virtual {v1, v2, v9}, Lorg/lunaris/dolby/data/DolbyRepository;->setBassEnhancerEnabled(IZ)V

    .line 370
    invoke-direct {v1}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 371
    iget-object v9, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v10, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v9, v10, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v9

    .line 372
    array-length v10, v9

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v11

    const-string v9, "copyOf(...)"

    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 374
    const-string v9, "dolby_bass_curve"

    invoke-interface {v5, v9, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v9

    if-lez v7, :cond_71

    const/4 v10, -0x1

    .line 376
    invoke-direct {v1, v11, v7, v9, v10}, Lorg/lunaris/dolby/data/DolbyRepository;->applyBassCurve([IIII)V

    :cond_71
    if-lez v0, :cond_76

    .line 380
    invoke-direct {v1, v11, v0, v9, v8}, Lorg/lunaris/dolby/data/DolbyRepository;->applyBassCurve([IIII)V

    .line 382
    :cond_76
    iget-object v0, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v7, v11, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 384
    const-string v0, ","

    move-object v12, v0

    check-cast v12, Ljava/lang/CharSequence;

    const/16 v18, 0x3e

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v11 .. v19}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 385
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v7, "dolby_preset"

    invoke-interface {v5, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 387
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v5, "setBassLevel: success"

    invoke-virtual {v0, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_a5} :catch_c0
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_a5} :catch_a6

    return-void

    :catch_a6
    move-exception v0

    .line 394
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setBassLevel: unexpected error - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    throw v0

    :catch_c0
    move-exception v0

    .line 389
    sget-object v5, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "setBassLevel: validation error - "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 391
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 392
    throw v0

    .line 358
    :cond_e9
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setBassLevel: invalid level "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Bass level must be between 0 and 100"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setCurrentProfile(I)V
    .registers 7

    .line 225
    const-string v0, "DolbyRepository"

    .line 0
    const-string v1, "Profile set to: "

    .line 225
    iget-boolean v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v2, :cond_9

    return-void

    .line 228
    :cond_9
    :try_start_9
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 229
    iget-object v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {v2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setProfile(I)V

    .line 230
    iget-object v2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "dolby_profile"

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 231
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->verifyProfileSaved(I)Z

    move-result v2

    if-nez v2, :cond_31

    .line 232
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v3, "WARNING: Profile may not have been saved correctly!"

    invoke-virtual {v2, v0, v3}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 234
    :cond_31
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->restoreProfilePreset(I)V

    .line 235
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->_currentProfile:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 236
    sget-object p0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_4f} :catch_50

    return-void

    :catch_50
    move-exception p0

    .line 238
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error setting current profile: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setDialogueEnhancerAmount(II)V
    .registers 5

    .line 671
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 674
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 675
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 676
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_dialogue_amount"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 678
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting dialogue enhancer amount: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setDialogueEnhancerEnabled(IZ)V
    .registers 5

    .line 650
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 653
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 654
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 655
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_dialogue_enabled"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 657
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting dialogue enhancer: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setDolbyEnabled(Z)V
    .registers 4

    .line 197
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 201
    :cond_5
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 202
    const-string v1, "dolby_enable"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 203
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 206
    :try_start_14
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 207
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDsOn(Z)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception p0

    .line 209
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error setting Dolby enabled: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setEqualizerGains(ILjava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")V"
        }
    .end annotation

    const-string v0, "bandGains"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bandMode"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 698
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_f

    return-void

    .line 701
    :cond_f
    :try_start_f
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 702
    invoke-direct {p0, p2, p3}, Lorg/lunaris/dolby/data/DolbyRepository;->serializeGains(Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)[I

    move-result-object v1

    .line 703
    iget-object p2, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object p3, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p2, p3, v1, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 704
    const-string p2, ","

    move-object v2, p2

    check-cast v2, Ljava/lang/CharSequence;

    const/16 v8, 0x3e

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    .line 705
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_preset"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_3f} :catch_40

    return-void

    :catch_40
    move-exception v0

    move-object p0, v0

    .line 707
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Error setting equalizer gains: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setHeadphoneVirtualizerEnabled(IZ)V
    .registers 5

    .line 586
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 589
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 590
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 591
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_virtualizer"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 593
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting headphone virtualizer: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setIeqPreset(II)V
    .registers 5

    .line 565
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 568
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 569
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 570
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_ieq"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p0

    .line 572
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting IEQ preset: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setMidEnhancerEnabled(IZ)V
    .registers 3

    .line 1033
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_mid"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setMidLevel(II)V
    .registers 22

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v0, p2

    .line 1042
    const-string v3, "dolby_mid_level"

    iget-boolean v4, v1, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v4, :cond_d

    return-void

    .line 1044
    :cond_d
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setMidLevel: profile="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " level="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DolbyRepository"

    invoke-virtual {v4, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v0, :cond_10d

    const/16 v4, 0x65

    if-ge v0, v4, :cond_10d

    const/4 v4, 0x0

    .line 1052
    :try_start_34
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 1053
    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 1055
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-lez v0, :cond_4b

    const/4 v8, 0x1

    goto :goto_4c

    :cond_4b
    move v8, v4

    .line 1056
    :goto_4c
    invoke-virtual {v1, v2, v8}, Lorg/lunaris/dolby/data/DolbyRepository;->setMidEnhancerEnabled(IZ)V

    .line 1058
    invoke-direct {v1}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 1059
    iget-object v8, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v9, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v8, v9, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v8

    .line 1060
    array-length v9, v8

    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v10

    const-string v8, "copyOf(...)"

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0x96

    const/16 v9, -0x96

    const/16 v11, 0xe

    const/4 v12, 0x5

    const v13, 0x3fa66666    # 1.3f

    if-lez v7, :cond_85

    int-to-float v7, v7

    mul-float/2addr v7, v13

    float-to-int v7, v7

    move v14, v12

    :goto_74
    if-ge v14, v11, :cond_85

    .line 1065
    array-length v15, v10

    if-ge v14, v15, :cond_82

    .line 1066
    aget v15, v10, v14

    sub-int/2addr v15, v7

    invoke-static {v15, v9, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v15

    aput v15, v10, v14

    :cond_82
    add-int/lit8 v14, v14, 0x1

    goto :goto_74

    :cond_85
    if-lez v0, :cond_9b

    int-to-float v0, v0

    mul-float/2addr v0, v13

    float-to-int v0, v0

    :goto_8a
    if-ge v12, v11, :cond_9b

    .line 1074
    array-length v7, v10

    if-ge v12, v7, :cond_98

    .line 1075
    aget v7, v10, v12

    add-int/2addr v7, v0

    invoke-static {v7, v9, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    aput v7, v10, v12

    :cond_98
    add-int/lit8 v12, v12, 0x1

    goto :goto_8a

    .line 1080
    :cond_9b
    iget-object v0, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v7, v10, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 1082
    const-string v0, ","

    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1083
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v7, "dolby_preset"

    invoke-interface {v5, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1085
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v5, "setMidLevel: success"

    invoke-virtual {v0, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_c9} :catch_e4
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_c9} :catch_ca

    return-void

    :catch_ca
    move-exception v0

    .line 1092
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setMidLevel: unexpected error - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 1093
    throw v0

    :catch_e4
    move-exception v0

    .line 1087
    sget-object v5, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "setMidLevel: validation error - "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 1088
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1089
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1090
    throw v0

    .line 1047
    :cond_10d
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setMidLevel: invalid level "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 1048
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Mid level must be between 0 and 100"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setSpeakerVirtualizerEnabled(IZ)V
    .registers 5

    .line 607
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_5

    return-void

    .line 610
    :cond_5
    :try_start_5
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 611
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 612
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_spk_virtualizer"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_20} :catch_21

    return-void

    :catch_21
    move-exception p0

    .line 614
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting speaker virtualizer: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setStereoWideningAmount(II)V
    .registers 5

    .line 629
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->stereoWideningSupported:Z

    if-eqz v0, :cond_40

    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_9

    goto :goto_40

    .line 632
    :cond_9
    :try_start_9
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 633
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 634
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_stereo_widening"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_24} :catch_25

    return-void

    :catch_25
    move-exception p0

    .line 636
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting stereo widening: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_40
    :goto_40
    return-void
.end method

.method public final setTrebleEnhancerEnabled(IZ)V
    .registers 3

    .line 405
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_treble"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final setTrebleLevel(II)V
    .registers 22

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v0, p2

    .line 414
    const-string v3, "dolby_treble_level"

    iget-boolean v4, v1, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v4, :cond_d

    return-void

    .line 416
    :cond_d
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "setTrebleLevel: profile="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " level="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "DolbyRepository"

    invoke-virtual {v4, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    if-ltz v0, :cond_10d

    const/16 v4, 0x65

    if-ge v0, v4, :cond_10d

    const/4 v4, 0x0

    .line 424
    :try_start_34
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 425
    invoke-interface {v5, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 427
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-lez v0, :cond_4b

    const/4 v8, 0x1

    goto :goto_4c

    :cond_4b
    move v8, v4

    .line 428
    :goto_4c
    invoke-virtual {v1, v2, v8}, Lorg/lunaris/dolby/data/DolbyRepository;->setTrebleEnhancerEnabled(IZ)V

    .line 430
    invoke-direct {v1}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 431
    iget-object v8, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v9, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v8, v9, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v8

    .line 432
    array-length v9, v8

    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v10

    const-string v8, "copyOf(...)"

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v8, 0x96

    const/16 v9, -0x96

    const/16 v11, 0x14

    const/16 v12, 0xe

    const/high16 v13, 0x3fc00000    # 1.5f

    if-lez v7, :cond_85

    int-to-float v7, v7

    mul-float/2addr v7, v13

    float-to-int v7, v7

    move v14, v12

    :goto_74
    if-ge v14, v11, :cond_85

    .line 437
    array-length v15, v10

    if-ge v14, v15, :cond_82

    .line 438
    aget v15, v10, v14

    sub-int/2addr v15, v7

    invoke-static {v15, v9, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v15

    aput v15, v10, v14

    :cond_82
    add-int/lit8 v14, v14, 0x1

    goto :goto_74

    :cond_85
    if-lez v0, :cond_9b

    int-to-float v0, v0

    mul-float/2addr v0, v13

    float-to-int v0, v0

    :goto_8a
    if-ge v12, v11, :cond_9b

    .line 446
    array-length v7, v10

    if-ge v12, v7, :cond_98

    .line 447
    aget v7, v10, v12

    add-int/2addr v7, v0

    invoke-static {v7, v9, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v7

    aput v7, v10, v12

    :cond_98
    add-int/lit8 v12, v12, 0x1

    goto :goto_8a

    .line 452
    :cond_9b
    iget-object v0, v1, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v7, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v7, v10, v2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 454
    const-string v0, ","

    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/ArraysKt;->joinToString$default([ILjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 455
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v7, "dolby_preset"

    invoke-interface {v5, v7, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 457
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v5, "setTrebleLevel: success"

    invoke-virtual {v0, v6, v5}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_c9
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_c9} :catch_e4
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_c9} :catch_ca

    return-void

    :catch_ca
    move-exception v0

    .line 464
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setTrebleLevel: unexpected error - "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 465
    throw v0

    :catch_e4
    move-exception v0

    .line 459
    sget-object v5, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "setTrebleLevel: validation error - "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 460
    invoke-virtual/range {p0 .. p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 461
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 462
    throw v0

    .line 419
    :cond_10d
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setTrebleLevel: invalid level "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Treble level must be between 0 and 100"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setVolumeLevelerAmount(II)V
    .registers 5

    .line 516
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    if-eqz v0, :cond_4f

    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_9

    goto :goto_4f

    :cond_9
    if-ltz p2, :cond_43

    const/16 v0, 0xb

    if-ge p2, v0, :cond_43

    .line 523
    :try_start_f
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    .line 524
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/data/DolbyRepository;->applyVolumeLevelerTuning(II)V

    .line 525
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 526
    const-string p1, "dolby_volume_amount"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 527
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_26} :catch_27

    return-void

    :catch_27
    move-exception p0

    .line 529
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    .line 531
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error setting volume leveler amount: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 529
    const-string v0, "DolbyRepository"

    invoke-virtual {p1, v0, p2}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    throw p0

    .line 517
    :cond_43
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Volume leveler amount must be between 0 and 10"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4f
    :goto_4f
    return-void
.end method

.method public final setVolumeLevelerEnabled(IZ)V
    .registers 5

    .line 538
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->volumeLevelerSupported:Z

    if-eqz v0, :cond_49

    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-eqz v0, :cond_9

    goto :goto_49

    .line 541
    :cond_9
    :try_start_9
    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkEffect()V

    if-eqz p2, :cond_15

    .line 545
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getSavedVolumeLevelerAmount(I)I

    move-result v0

    .line 543
    invoke-direct {p0, p1, v0}, Lorg/lunaris/dolby/data/DolbyRepository;->applyVolumeLevelerTuning(II)V

    .line 548
    :cond_15
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->dolbyEffect:Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {v0, v1, p2, p1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 549
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_volume"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_2d} :catch_2e

    return-void

    :catch_2e
    move-exception p0

    .line 551
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error setting volume leveler: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "DolbyRepository"

    invoke-virtual {p1, p2, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    :cond_49
    :goto_49
    return-void
.end method

.method public final updateSpeakerState()V
    .registers 2

    .line 179
    iget-boolean v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->isReleased:Z

    if-nez v0, :cond_11

    .line 180
    iget-object v0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->_isOnSpeaker:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-direct {p0}, Lorg/lunaris/dolby/data/DolbyRepository;->checkIsOnSpeaker()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_11
    return-void
.end method

.method public final verifyProfileSaved(I)Z
    .registers 6

    .line 260
    iget-object p0, p0, Lorg/lunaris/dolby/data/DolbyRepository;->defaultPrefs:Landroid/content/SharedPreferences;

    const-string v0, "dolby_profile"

    const-string v1, "0"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    invoke-static {p0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    if-nez p0, :cond_15

    goto :goto_1d

    .line 261
    :cond_15
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1d

    const/4 v0, 0x1

    goto :goto_1e

    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    .line 262
    :goto_1e
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Profile verification: requested="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ", saved="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", match="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DolbyRepository"

    invoke-virtual {v1, p1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method
