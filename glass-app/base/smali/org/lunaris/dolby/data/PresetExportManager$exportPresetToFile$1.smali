.class final Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "PresetExportManager.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToFile-0E7RQCE(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "org.lunaris.dolby.data.PresetExportManager"
    f = "PresetExportManager.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0x57
    }
    m = "exportPresetToFile-0E7RQCE"
    n = {
        "preset",
        "uri"
    }
    nl = {
        0x63
    }
    s = {
        "L$0",
        "L$1"
    }
    v = 0x2
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lorg/lunaris/dolby/data/PresetExportManager;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/data/PresetExportManager;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/data/PresetExportManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->result:Ljava/lang/Object;

    iget p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->label:I

    iget-object p1, p0, Lorg/lunaris/dolby/data/PresetExportManager$exportPresetToFile$1;->this$0:Lorg/lunaris/dolby/data/PresetExportManager;

    const/4 v0, 0x0

    check-cast p0, Lkotlin/coroutines/Continuation;

    invoke-virtual {p1, v0, v0, p0}, Lorg/lunaris/dolby/data/PresetExportManager;->exportPresetToFile-0E7RQCE(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_19

    return-object p0

    :cond_19
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    move-result-object p0

    return-object p0
.end method
