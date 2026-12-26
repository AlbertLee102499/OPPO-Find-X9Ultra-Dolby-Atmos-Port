.class public final Lorg/lunaris/dolby/info/HrirRow;
.super Ljava/lang/Object;
.source "HrirRow.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/HrirRow$PickerView;
    }
.end annotation


# static fields
.field private static final CONTENT:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Object;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field public static final ITEM:Lkotlin/jvm/functions/Function3;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function3<",
            "Ljava/lang/Object;",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAIN:Landroid/os/Handler;

.field private static final WORKER:Ljava/util/concurrent/ExecutorService;

.field private static changedState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static errState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static initialized:Z

.field private static nowState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static wantState:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smselect(I)V
    .registers 1

    invoke-static {p0}, Lorg/lunaris/dolby/info/HrirRow;->select(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 37
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->MAIN:Landroid/os/Handler;

    .line 38
    new-instance v0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    const/4 v0, 0x0

    .line 49
    sput-boolean v0, Lorg/lunaris/dolby/info/HrirRow;->initialized:Z

    .line 205
    new-instance v0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda3;-><init>()V

    const v1, 0x2d51a709

    const/4 v2, 0x1

    .line 206
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    .line 245
    new-instance v0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda4;-><init>()V

    const v1, 0x2d51a708

    .line 246
    invoke-static {v1, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function3;

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->ITEM:Lkotlin/jvm/functions/Function3;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static desc(IIIZZ)Ljava/lang/String;
    .registers 8

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_21

    if-eq p0, v0, :cond_19

    const/4 v2, 0x3

    if-eq p0, v2, :cond_11

    if-eqz p4, :cond_e

    .line 114
    const-string v2, "\u539f\u5382\uff1a\u624b\u673a\u81ea\u5e26\u7684\u5934\u90e8\u6a21\u578b\u3002\u9ad8\u9891\u504f\u6697\uff0c\u8f6c\u5934\u65f6\u76f8\u90bb\u65b9\u5411\u97f3\u8272\u53d8\u5316\u8f83\u5927\uff0c\u58f0\u50cf\u5bb9\u6613\u4e00\u683c\u4e00\u683c\u5730\u8df3\u3002"

    goto :goto_28

    .line 115
    :cond_e
    const-string v2, "Stock: the phone\'s own head model. Darker highs; larger tonal steps between directions when turning."

    goto :goto_28

    :cond_11
    if-eqz p4, :cond_16

    .line 110
    const-string v2, "FABIAN\uff1a\u6309\u771f\u4eba\u5934\u578b\u53d6\u6a21\u7684\u4eba\u5de5\u5934\uff0c\u5e26\u8eaf\u5e72\u3002\u4e0a\u4e0b\u65b9\u5411\u611f\u66f4\u50cf\u771f\u4eba\uff0c\u97f3\u8272\u5728 8 kHz \u9644\u8fd1\u7a0d\u6697\uff1b\u8f6c\u5934\u5e73\u6ed1\u5ea6\u4ecb\u4e8e KU100 \u548c KEMAR \u4e4b\u95f4\u3002\u6570\u636e\u4ec5\u9650\u975e\u5546\u4e1a\u4f7f\u7528\u3002"

    goto :goto_28

    .line 111
    :cond_16
    const-string v2, "FABIAN: head cast from a real person, with torso. More human-like up/down cues, slightly darker around 8 kHz; smoothness between KU100 and KEMAR. Non-commercial data."

    goto :goto_28

    :cond_19
    if-eqz p4, :cond_1e

    .line 106
    const-string v2, "KEMAR\uff08SADIE II D2\uff0c\u63a8\u8350\uff09\uff1a\u6309\u6210\u5e74\u4eba\u5e73\u5747\u4f53\u578b\u505a\u7684\u4eba\u5de5\u5934\uff0c\u5e26\u8eaf\u5e72\uff0c\u6700\u901a\u7528\u3002\u8f6c\u5934\u65f6\u58f0\u50cf\u53d8\u5316\u6700\u5e73\u6ed1\u3001\u8ddf\u5f97\u6700\u7d27\u3002"

    goto :goto_28

    .line 107
    :cond_1e
    const-string v2, "KEMAR (SADIE II D2, default): average-adult head and torso, the most universal fit. Smoothest, tightest image when turning."

    goto :goto_28

    :cond_21
    if-eqz p4, :cond_26

    .line 102
    const-string v2, "KU100\uff08SADIE II D1\uff09\uff1a\u5f55\u97f3\u68da\u5e38\u7528\u7684\u4eba\u5de5\u5934\uff0c\u53ea\u6709\u5934\u6ca1\u6709\u8eaf\u5e72\u3002\u97f3\u8272\u81ea\u7136\u3001\u901a\u900f\uff0c\u524d\u540e\u548c\u4fa7\u65b9\u5206\u5f97\u6e05\uff1b\u8f6c\u5934\u5e73\u6ed1\u5ea6\u4e2d\u7b49\u3002"

    goto :goto_28

    .line 103
    :cond_26
    const-string v2, "KU100 (SADIE II D1): studio dummy head, no torso. Natural, open tone with clear front/back cues; medium smoothness when turning."

    :goto_28
    if-ne p2, v1, :cond_36

    if-eqz p4, :cond_2f

    .line 118
    const-string p0, "\n\u540e\u53f0\u670d\u52a1\u6ca1\u6709\u54cd\u5e94\uff0c\u8bf7\u786e\u8ba4\u6a21\u5757\u5df2\u751f\u6548\u3001AUDIO_INFO=1"

    goto :goto_31

    :cond_2f
    const-string p0, "\nHelper not responding; check the module is active and AUDIO_INFO=1"

    :goto_31
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_36
    if-ne p2, v0, :cond_44

    if-eqz p4, :cond_3d

    .line 119
    const-string p0, "\n\u6ca1\u5207\u6210\u529f\uff08\u8be6\u89c1\u6a21\u5757\u9875\u9762\u91cc\u7684\u201c\u5934\u90e8\u6a21\u578b\u201d\uff09\uff0c\u4ecd\u662f\u4e4b\u524d\u7684\u8bbe\u7f6e"

    goto :goto_3f

    :cond_3d
    const-string p0, "\nSwitch failed; see the module page for details"

    :goto_3f
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_44
    if-eq p1, p0, :cond_52

    if-eqz p4, :cond_4b

    .line 120
    const-string p0, "\n\u8bbe\u7f6e\u8fd8\u6ca1\u751f\u6548\uff0c\u91cd\u542f\u624b\u673a\u6216\u518d\u9009\u4e00\u6b21"

    goto :goto_4d

    :cond_4b
    const-string p0, "\nNot applied yet; reboot or select again"

    :goto_4d
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_52
    if-eqz p3, :cond_60

    if-eqz p4, :cond_59

    .line 121
    const-string p0, "\n\u5df2\u5207\u6362\uff1a\u65ad\u5f00\u518d\u8fde\u4e0a\u8033\u673a\u540e\u751f\u6548"

    goto :goto_5b

    :cond_59
    const-string p0, "\nSwitched: reconnect your headphones to apply"

    :goto_5b
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_60
    if-eqz p4, :cond_65

    .line 122
    const-string p0, "\n\u53ea\u6362\u76f4\u8fbe\u58f0\u90e8\u5206\uff0c\u623f\u95f4\u611f\u4e0d\u53d8\uff1b\u6362\u5b8c\u9700\u65ad\u5f00\u518d\u8fde\u4e0a\u8033\u673a"

    goto :goto_67

    :cond_65
    const-string p0, "\nOnly the direct sound changes; reconnect headphones after switching"

    :goto_67
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$refresh$1([I)V
    .registers 5

    .line 62
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x1

    if-nez p0, :cond_10

    .line 64
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void

    .line 67
    :cond_10
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_26

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 68
    :cond_26
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    aget v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 69
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    aget p0, p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$refresh$2()V
    .registers 3

    .line 57
    :try_start_0
    const-string v0, "hrircfg"

    invoke-static {v0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object v0

    iget-object v0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioDump;->parseHrirCfg(Ljava/lang/String;)[I

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    goto :goto_e

    :catch_d
    const/4 v0, 0x0

    .line 61
    :goto_e
    sget-object v1, Lorg/lunaris/dolby/info/HrirRow;->MAIN:Landroid/os/Handler;

    new-instance v2, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda5;-><init>([I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$select$3(ZZ)V
    .registers 4

    .line 90
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x1

    if-eqz p0, :cond_a

    const/4 p1, 0x0

    goto :goto_f

    :cond_a
    if-eqz p1, :cond_e

    const/4 p1, 0x2

    goto :goto_f

    :cond_e
    move p1, v1

    .line 91
    :goto_f
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    if-eqz p0, :cond_21

    .line 92
    sget-object p0, Lorg/lunaris/dolby/info/HrirRow;->changedState:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 93
    :cond_21
    invoke-static {}, Lorg/lunaris/dolby/info/HrirRow;->refresh()V

    return-void
.end method

.method static synthetic lambda$select$4(I)V
    .registers 5

    const-string v0, "set_hrir "

    const/4 v1, 0x0

    .line 83
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/lunaris/dolby/info/InfoClient;->ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;

    move-result-object p0

    iget-object p0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    const/4 v0, 0x1

    if-eqz p0, :cond_20

    .line 84
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c} :catch_31

    if-nez v2, :cond_20

    move v2, v0

    goto :goto_21

    :cond_20
    move v2, v1

    :goto_21
    if-eqz p0, :cond_32

    .line 85
    :try_start_23
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v3, "ok"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2d} :catch_32

    if-eqz p0, :cond_32

    move v1, v0

    goto :goto_32

    :catch_31
    move v2, v1

    .line 89
    :catch_32
    :cond_32
    :goto_32
    sget-object p0, Lorg/lunaris/dolby/info/HrirRow;->MAIN:Landroid/os/Handler;

    new-instance v0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda0;-><init>(ZZ)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 39
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "hrir-cfg"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$static$5(IIIZZIIIILandroid/content/Context;)Lorg/lunaris/dolby/info/HrirRow$PickerView;
    .registers 11

    move-object v0, p9

    move p9, p8

    move p8, p7

    move p7, p6

    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, p1

    move p1, p0

    .line 231
    new-instance p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/info/HrirRow$PickerView;-><init>(Landroid/content/Context;)V

    .line 232
    invoke-virtual/range {p0 .. p9}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->update(IIIZZIIII)V

    return-object p0
.end method

.method static synthetic lambda$static$6(IIIZZIIIILorg/lunaris/dolby/info/HrirRow$PickerView;)Lkotlin/Unit;
    .registers 11

    move v0, p1

    move p1, p0

    move-object p0, p9

    move p9, p8

    move p8, p7

    move p7, p6

    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, v0

    .line 237
    invoke-virtual/range {p0 .. p9}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->update(IIIZZIIII)V

    .line 238
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static synthetic lambda$static$7(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 19

    move-object/from16 v3, p1

    .line 207
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x0

    if-nez v0, :cond_12

    invoke-static {v2, v4, v1, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    .line 208
    :cond_12
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_1c

    invoke-static {v2, v4, v1, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    .line 209
    :cond_1c
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x0

    if-nez v0, :cond_2b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0, v4, v1, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    .line 210
    :cond_2b
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->changedState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_39

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v4, v1, v4}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/HrirRow;->changedState:Landroidx/compose/runtime/MutableState;

    .line 211
    :cond_39
    sget-boolean v0, Lorg/lunaris/dolby/info/HrirRow;->initialized:Z

    const/4 v5, 0x1

    if-nez v0, :cond_43

    .line 212
    sput-boolean v5, Lorg/lunaris/dolby/info/HrirRow;->initialized:Z

    .line 213
    invoke-static {}, Lorg/lunaris/dolby/info/HrirRow;->refresh()V

    .line 215
    :cond_43
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result v11

    .line 216
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_5b

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_5b
    move v7, v1

    .line 217
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_72

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v8, v0

    goto :goto_73

    :cond_72
    move v8, v7

    .line 218
    :goto_73
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_89

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->errState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    move v9, v0

    goto :goto_8a

    :cond_89
    move v9, v2

    .line 219
    :goto_8a
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lorg/lunaris/dolby/info/HrirRow;->changedState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v10

    .line 221
    invoke-static {v3, v2}, Landroidx/compose/foundation/DarkThemeKt;->isSystemInDarkTheme(Landroidx/compose/runtime/Composer;I)Z

    move-result v0

    .line 222
    sget-object v1, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    const/4 v2, 0x6

    invoke-virtual {v1, v3, v2}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    if-eqz v0, :cond_a7

    const v2, -0xcccac3

    goto :goto_aa

    :cond_a7
    const v2, -0x1c1a14

    .line 223
    :goto_aa
    const-string v6, "getSurfaceContainerHighest-0d7_KjU"

    invoke-static {v1, v6, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v12

    if-eqz v0, :cond_b6

    const v2, -0x553801

    goto :goto_b9

    :cond_b6
    const v2, -0xc4a457

    .line 224
    :goto_b9
    const-string v6, "getPrimary-0d7_KjU"

    invoke-static {v1, v6, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v13

    if-eqz v0, :cond_c5

    const v2, -0xf5cfa1

    goto :goto_c6

    :cond_c5
    const/4 v2, -0x1

    .line 225
    :goto_c6
    const-string v6, "getOnPrimary-0d7_KjU"

    invoke-static {v1, v6, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v14

    if-eqz v0, :cond_d2

    const v0, -0x3b3930

    goto :goto_d5

    :cond_d2
    const v0, -0xbbb8b1

    .line 226
    :goto_d5
    const-string v2, "getOnSurfaceVariant-0d7_KjU"

    invoke-static {v1, v2, v0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->readColor(Landroidx/compose/material3/ColorScheme;Ljava/lang/String;I)I

    move-result v15

    .line 228
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    const/4 v1, 0x0

    invoke-static {v0, v1, v5, v4}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 229
    new-instance v0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda7;

    move-object v6, v0

    invoke-direct/range {v6 .. v15}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda7;-><init>(IIIZZIIII)V

    new-instance v2, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda8;

    move-object v6, v2

    invoke-direct/range {v6 .. v15}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda8;-><init>(IIIZZIIII)V

    const/16 v4, 0x30

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    .line 241
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method static synthetic lambda$static$8(Ljava/lang/Object;Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 10

    .line 248
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result p0

    if-eqz p0, :cond_9

    const-string p0, "\u7a7a\u95f4\u97f3\u9891\u5934\u90e8\u6a21\u578b"

    goto :goto_b

    :cond_9
    const-string p0, "Spatial audio head model"

    :goto_b
    move-object v0, p0

    sget-object p0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 249
    invoke-virtual {p0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object p0

    invoke-static {p0}, Landroidx/compose/material/icons/filled/SpatialTrackingKt;->getSpatialTracking(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v1

    sget-object v3, Lorg/lunaris/dolby/info/HrirRow;->CONTENT:Lkotlin/jvm/functions/Function3;

    const/16 v5, 0xc00

    const/4 v6, 0x4

    const/4 v2, 0x0

    move-object v4, p1

    .line 247
    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingsCard(Ljava/lang/String;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 251
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public static refresh()V
    .registers 2

    .line 54
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda6;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static select(I)V
    .registers 3

    if-ltz p0, :cond_42

    const/4 v0, 0x3

    if-gt p0, v0, :cond_42

    .line 75
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_a

    goto :goto_42

    .line 76
    :cond_a
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_2f

    .line 77
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p0, :cond_2f

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2f

    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->nowState:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p0, :cond_2f

    goto :goto_42

    .line 78
    :cond_2f
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->wantState:Landroidx/compose/runtime/MutableState;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 79
    sget-object v0, Lorg/lunaris/dolby/info/HrirRow;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_42
    :goto_42
    return-void
.end method
