.class public final Lorg/lunaris/dolby/fix/SoundField;
.super Ljava/lang/Object;
.source "SoundField.java"


# static fields
.field public static final BASS:Ljava/lang/String; = "dolby_virtual_bass"

.field public static final BASS_LEVEL:Ljava/lang/String; = "dolby_virtual_bass_level"

.field public static final BASS_LEVELS:I = 0x3

.field static final BASS_SCENES:I = 0x3

.field static final CARRIER:I = 0x71

.field static final CODE_HEADPHONE:I = 0x78

.field static final CODE_SPEAKER:I = 0x64

.field public static final HEADPHONE:Ljava/lang/String; = "dolby_headphone_width"

.field static final PORT_HEADPHONE:I = 0x3

.field static final PORT_SPEAKER:I = 0x0

.field public static final SPEAKER:Ljava/lang/String; = "dolby_speaker_width"

.field static final VIRTUAL_BASS:I = 0x70

.field public static final WIDTHS:I = 0x4


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;I)Ljava/lang/String;
    .registers 9

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 46
    const-string v1, "dolby_virtual_bass"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1c

    .line 47
    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/16 v2, 0x70

    invoke-virtual {p0, v2, v1, p2, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapPort(IIII)V

    .line 48
    const-string v1, " vbass"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    :cond_1c
    const-string v1, "dolby_speaker_width"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const-string v4, "dolby_virtual_bass_level"

    const/16 v5, 0x71

    if-nez v2, :cond_2e

    invoke-interface {p1, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 51
    :cond_2e
    invoke-static {p1, v1}, Lorg/lunaris/dolby/fix/SoundField;->level(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x4

    add-int/lit8 v1, v1, 0x64

    invoke-static {p1, v4}, Lorg/lunaris/dolby/fix/SoundField;->level(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0, v5, v1, p2, v3}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapPort(IIII)V

    .line 52
    const-string v1, " spkfield"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    :cond_43
    const-string v1, "dolby_headphone_width"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 55
    invoke-static {p1, v1}, Lorg/lunaris/dolby/fix/SoundField;->level(Landroid/content/SharedPreferences;Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x78

    const/4 v1, 0x3

    invoke-virtual {p0, v5, p1, p2, v1}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapPort(IIII)V

    .line 56
    const-string p0, " hpfield"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    :cond_5a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static bassOn(Landroid/content/SharedPreferences;I)Z
    .registers 3

    const/4 v0, 0x3

    if-ge p1, v0, :cond_5

    const/4 p1, 0x1

    goto :goto_6

    :cond_5
    const/4 p1, 0x0

    .line 35
    :goto_6
    const-string v0, "dolby_bass"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "dolby_virtual_bass"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 80
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    .line 81
    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 82
    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static level(Landroid/content/SharedPreferences;Ljava/lang/String;)I
    .registers 4

    .line 39
    const-string v0, "dolby_virtual_bass_level"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x3

    goto :goto_b

    :cond_a
    const/4 v0, 0x4

    :goto_b
    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    .line 40
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static set(Ljava/lang/Object;Landroid/content/SharedPreferences;ILjava/lang/String;Ljava/lang/Object;)Z
    .registers 7

    .line 63
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 64
    instance-of v1, p4, Ljava/lang/Boolean;

    if-eqz v1, :cond_12

    check-cast p4, Ljava/lang/Boolean;

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p4

    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    goto :goto_1b

    :cond_12
    check-cast p4, Ljava/lang/Integer;

    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    move-result p4

    invoke-interface {v0, p3, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 65
    :goto_1b
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 67
    :try_start_1e
    const-string p3, "repository"

    invoke-static {p0, p3}, Lorg/lunaris/dolby/fix/SoundField;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/data/DolbyRepository;

    .line 68
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p3

    const-string p4, "checkEffect"

    const/4 v0, 0x0

    invoke-virtual {p3, p4, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p3

    const/4 p4, 0x1

    .line 69
    invoke-virtual {p3, p4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 70
    invoke-virtual {p3, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    const-string p3, "dolbyEffect"

    invoke-static {p0, p3}, Lorg/lunaris/dolby/fix/SoundField;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/audio/DolbyAudioEffect;

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/fix/SoundField;->apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;I)Ljava/lang/String;
    :try_end_43
    .catchall {:try_start_1e .. :try_end_43} :catchall_44

    return p4

    :catchall_44
    move-exception p0

    .line 74
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "sound field: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "DolbySceneFix"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method
