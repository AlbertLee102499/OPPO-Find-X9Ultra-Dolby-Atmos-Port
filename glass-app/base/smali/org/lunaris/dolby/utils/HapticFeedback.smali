.class public final Lorg/lunaris/dolby/utils/HapticFeedback;
.super Ljava/lang/Object;
.source "HapticFeedbackHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0016\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0086@\u00a2\u0006\u0002\u0010\nJ\u000e\u0010\u000b\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cJ\u000e\u0010\r\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cJ\u000e\u0010\u000e\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cJ\u000e\u0010\u000f\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cJ\u000e\u0010\u0010\u001a\u00020\u0007H\u0086@\u00a2\u0006\u0002\u0010\u000cR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lorg/lunaris/dolby/utils/HapticFeedback;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "performHaptic",
        "",
        "intensity",
        "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
        "(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "click",
        "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "doubleClick",
        "heavyClick",
        "tick",
        "textureTick",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/utils/HapticFeedback;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final click(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 91
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_d

    return-object p0

    :cond_d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final doubleClick(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 92
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->DOUBLE_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_d

    return-object p0

    :cond_d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final heavyClick(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 93
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->HEAVY_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_d

    return-object p0

    :cond_d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 88
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->INSTANCE:Lorg/lunaris/dolby/utils/HapticFeedbackHelper;

    iget-object p0, p0, Lorg/lunaris/dolby/utils/HapticFeedback;->context:Landroid/content/Context;

    invoke-virtual {v0, p0, p1, p2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper;->triggerVibration(Landroid/content/Context;Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_f

    return-object p0

    :cond_f
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final textureTick(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 95
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TEXTURE_TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_d

    return-object p0

    :cond_d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final tick(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 94
    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {p0, v0, p1}, Lorg/lunaris/dolby/utils/HapticFeedback;->performHaptic(Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_d

    return-object p0

    :cond_d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
