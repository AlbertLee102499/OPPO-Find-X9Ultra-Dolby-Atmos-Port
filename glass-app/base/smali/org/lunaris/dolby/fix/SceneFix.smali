.class public final Lorg/lunaris/dolby/fix/SceneFix;
.super Ljava/lang/Object;
.source "SceneFix.java"


# static fields
.field static final FLAG:Ljava/lang/String; = "scenes_restored_1"

.field static final FLAG_FILE:Ljava/lang/String; = "dolby_fix"

.field static final INTERNAL:Ljava/lang/String; = "dolby_fix_"

.field static final LEVELER:Ljava/lang/String; = "leveler_levels_2"

.field static final LOCK:Ljava/lang/Object;

.field static final RESET:Ljava/lang/String; = "dolby_fix_reset"

.field static final SCENES:I = 0x7

.field static final TAG:Ljava/lang/String; = "DolbySceneFix"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/fix/SceneFix;->LOCK:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/Context;IZZ)V
    .registers 13

    .line 37
    const-string v1, "DolbySceneFix"

    :try_start_2
    new-instance v3, Lorg/lunaris/dolby/fix/SceneFix$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1}, Lorg/lunaris/dolby/fix/SceneFix$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    const-string v0, "dolby_fix"

    const/4 v2, 0x0

    .line 38
    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4
    :try_end_e
    .catchall {:try_start_2 .. :try_end_e} :catchall_22

    move-object v2, p0

    move v5, p2

    move v6, p3

    move v7, p4

    .line 37
    :try_start_12
    invoke-static/range {v2 .. v7}, Lorg/lunaris/dolby/fix/SceneFix;->run(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;IZZ)Ljava/lang/String;

    move-result-object p0

    .line 39
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_42

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catchall {:try_start_12 .. :try_end_1f} :catchall_20

    return-void

    :catchall_20
    move-exception v0

    goto :goto_24

    :catchall_22
    move-exception v0

    move v5, p2

    :goto_24
    move-object p0, v0

    .line 41
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "scene "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_42
    return-void
.end method

.method static applyUserSet(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;IZZ)Ljava/lang/String;
    .registers 9

    .line 136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 137
    const-string v1, "dolby_ieq"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_21

    .line 138
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->IEQ_PRESET:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const-string v3, "0"

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/lunaris/dolby/fix/SceneFix;->toInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p0, v2, v1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 139
    const-string v1, " ieq"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    :cond_21
    const-string v1, "dolby_virtualizer"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_38

    .line 142
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->HEADPHONE_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v2, v1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 143
    const-string v1, " hpvirt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 145
    :cond_38
    const-string v1, "dolby_spk_virtualizer"

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 146
    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->SPEAKER_VIRTUALIZER:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {p0, v2, v1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 147
    const-string v1, " spkvirt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4e
    if-eqz p3, :cond_68

    .line 149
    const-string p3, "dolby_stereo_widening"

    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 150
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->STEREO_WIDENING_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/16 v2, 0x20

    invoke-interface {p1, p3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p0, v1, p3, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 151
    const-string p3, " widening"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    :cond_68
    const-string p3, "dolby_dialogue_enabled"

    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7e

    .line 154
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-interface {p1, p3, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {p0, v1, p3, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 155
    const-string p3, " dialog"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    :cond_7e
    const-string p3, "dolby_dialogue_amount"

    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_95

    .line 158
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->DIALOGUE_ENHANCER_AMOUNT:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    const/4 v2, 0x6

    invoke-interface {p1, p3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    invoke-virtual {p0, v1, p3, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;II)V

    .line 159
    const-string p3, " dialogamount"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    :cond_95
    const-string p3, "dolby_bass"

    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_ab

    .line 162
    sget-object v1, Lorg/lunaris/dolby/DolbyConstants$DsParam;->BASS_ENHANCER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-interface {p1, p3, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {p0, v1, p3, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 163
    const-string p3, " bass"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_ab
    if-eqz p4, :cond_d9

    .line 165
    const-string p3, "dolby_volume"

    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p4

    const-string v1, "dolby_volume_amount"

    if-nez p4, :cond_bd

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_d9

    :cond_bd
    const/4 p4, 0x3

    .line 166
    invoke-interface {p1, v1, p4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p4

    invoke-static {p0, p2, p4}, Lorg/lunaris/dolby/fix/LevelerTuning;->apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;II)V

    .line 167
    const-string p4, " leveler"

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-interface {p1, p3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_d9

    sget-object p4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->VOLUME_LEVELER_ENABLE:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-interface {p1, p3, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p3

    invoke-virtual {p0, p4, p3, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;ZI)V

    .line 170
    :cond_d9
    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/fix/SoundField;->apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 171
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static gains(Ljava/lang/String;)[I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_6

    .line 124
    new-array p0, v0, [I

    return-object p0

    .line 125
    :cond_6
    const-string v1, ","

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 126
    array-length v1, p0

    new-array v1, v1, [I

    .line 128
    array-length v2, p0

    move v3, v0

    :goto_12
    if-ge v0, v2, :cond_21

    aget-object v4, p0, v0

    .line 129
    :try_start_16
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v1, v3
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_1c} :catch_1e

    add-int/lit8 v3, v3, 0x1

    :catch_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    .line 131
    :cond_21
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$apply$0(Landroid/content/Context;I)Landroid/content/SharedPreferences;
    .registers 4

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "profile_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static resetScene(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;ILjava/lang/StringBuilder;)V
    .registers 7

    .line 110
    const-string v0, "device reset scene "

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_d

    const-string v1, "; "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    :cond_d
    :try_start_d
    invoke-virtual {p0, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->resetProfileSpecificSettings(I)V

    .line 113
    const-string v1, "dolby_preset"

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/lunaris/dolby/fix/SceneFix;->gains(Ljava/lang/String;)[I

    move-result-object v1

    .line 114
    array-length v2, v1

    if-lez v2, :cond_23

    sget-object v2, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v2, v1, p2}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 115
    :cond_23
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "dolby_fix_reset"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 116
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    array-length p0, v1

    if-lez p0, :cond_3c

    const-string p0, " eq"

    goto :goto_3e

    :cond_3c
    const-string p0, ""

    :goto_3e
    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_41} :catch_42

    return-void

    :catch_42
    move-exception p0

    .line 118
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " fail("

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void
.end method

.method static restoreAll(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;ZZLjava/lang/StringBuilder;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/audio/DolbyAudioEffect;",
            "Ljava/util/function/IntFunction<",
            "Landroid/content/SharedPreferences;",
            ">;",
            "Landroid/content/SharedPreferences;",
            "ZZ",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 64
    const-string v0, "restore scenes:"

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    move v1, v0

    :goto_7
    const/4 v2, 0x7

    if-ge v0, v2, :cond_72

    const/16 v2, 0x29

    const/16 v3, 0x20

    .line 68
    :try_start_e
    sget-object v4, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v4, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->getDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;I)[I

    move-result-object v4
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_14} :catch_59

    if-eqz v4, :cond_4d

    .line 73
    array-length v5, v4

    const/16 v6, 0x14

    if-eq v5, v6, :cond_1c

    goto :goto_4d

    .line 78
    :cond_1c
    :try_start_1c
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->resetProfileSpecificSettings(I)V

    .line 79
    sget-object v5, Lorg/lunaris/dolby/DolbyConstants$DsParam;->GEQ_BAND_GAINS:Lorg/lunaris/dolby/DolbyConstants$DsParam;

    invoke-virtual {p0, v5, v4, v0}, Lorg/lunaris/dolby/audio/DolbyAudioEffect;->setDapParameter(Lorg/lunaris/dolby/DolbyConstants$DsParam;[II)V

    .line 80
    invoke-interface {p1, v0}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/SharedPreferences;

    invoke-static {p0, v4, v0, p3, p4}, Lorg/lunaris/dolby/fix/SceneFix;->applyUserSet(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;IZZ)Ljava/lang/String;

    .line 81
    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_33
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_33} :catch_36

    add-int/lit8 v1, v1, 0x1

    goto :goto_6f

    :catch_36
    move-exception v4

    .line 84
    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " fail("

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6f

    .line 74
    :cond_4d
    :goto_4d
    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " skip"

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6f

    :catch_59
    move-exception v4

    .line 70
    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " skip("

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_6f
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_72
    if-lez v1, :cond_88

    .line 87
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "scenes_restored_1"

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "leveler_levels_2"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_88
    return-void
.end method

.method static retuneLeveler(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/audio/DolbyAudioEffect;",
            "Ljava/util/function/IntFunction<",
            "Landroid/content/SharedPreferences;",
            ">;",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x7

    if-ge v1, v2, :cond_4e

    .line 94
    invoke-interface {p1, v1}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/SharedPreferences;

    .line 95
    const-string v3, "dolby_volume"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "dolby_volume_amount"

    if-nez v3, :cond_20

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_30

    :cond_20
    const/4 v3, 0x3

    .line 97
    :try_start_21
    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {p0, v1, v2}, Lorg/lunaris/dolby/fix/LevelerTuning;->apply(Lorg/lunaris/dolby/audio/DolbyAudioEffect;II)V
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_28} :catch_33

    const/16 v2, 0x20

    .line 102
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_30
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :catch_33
    move-exception p0

    .line 99
    const-string p1, "retune leveler: scene "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " fail("

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    .line 104
    :cond_4e
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "leveler_levels_2"

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 105
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_6a

    const-string p0, "retune leveler: scenes"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_6a
    return-void
.end method

.method static run(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;IZZ)Ljava/lang/String;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/audio/DolbyAudioEffect;",
            "Ljava/util/function/IntFunction<",
            "Landroid/content/SharedPreferences;",
            ">;",
            "Landroid/content/SharedPreferences;",
            "IZZ)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 48
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    sget-object v6, Lorg/lunaris/dolby/fix/SceneFix;->LOCK:Ljava/lang/Object;

    monitor-enter v6

    .line 50
    :try_start_8
    const-string v0, "scenes_restored_1"

    const/4 v7, 0x0

    invoke-interface {p2, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1a

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move v4, p5

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/fix/SceneFix;->restoreAll(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;ZZLjava/lang/StringBuilder;)V

    goto :goto_2c

    :cond_1a
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p4

    move v4, p5

    if-eqz v4, :cond_2c

    .line 51
    const-string p0, "leveler_levels_2"

    invoke-interface {v2, p0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-nez p0, :cond_2c

    invoke-static {v0, v1, v2, v5}, Lorg/lunaris/dolby/fix/SceneFix;->retuneLeveler(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Ljava/util/function/IntFunction;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;)V

    .line 52
    :cond_2c
    :goto_2c
    monitor-exit v6
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_6b

    .line 53
    invoke-interface {v1, p3}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    .line 54
    const-string p1, "dolby_fix_reset"

    invoke-interface {p0, p1, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3e

    invoke-static {v0, p0, p3, v5}, Lorg/lunaris/dolby/fix/SceneFix;->resetScene(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;ILjava/lang/StringBuilder;)V

    .line 55
    :cond_3e
    invoke-static {v0, p0, p3, v3, v4}, Lorg/lunaris/dolby/fix/SceneFix;->applyUserSet(Lorg/lunaris/dolby/audio/DolbyAudioEffect;Landroid/content/SharedPreferences;IZZ)Ljava/lang/String;

    move-result-object p0

    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_66

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_51

    const-string p1, "; "

    goto :goto_53

    :cond_51
    const-string p1, ""

    :goto_53
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "scene "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " user:"

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    :cond_66
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_6b
    move-exception v0

    move-object p0, v0

    .line 52
    :try_start_6d
    monitor-exit v6
    :try_end_6e
    .catchall {:try_start_6d .. :try_end_6e} :catchall_6b

    throw p0
.end method

.method static toInt(Ljava/lang/String;)I
    .registers 2

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 175
    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_c
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_c} :catch_d

    return p0

    :catch_d
    return v0
.end method
