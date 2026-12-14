.class public final Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;
.super Lorg/lunaris/dolby/domain/models/EqualizerUiState;
.source "Models.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/domain/models/EqualizerUiState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Success"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B3\u0012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0004\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\u000f\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0004H\u00c6\u0003J\u000f\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\tH\u00c6\u0003J=\u0010\u0017\u001a\u00020\u00002\u000e\u0008\u0002\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00042\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0014\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u00d6\u0083\u0004J\n\u0010\u001c\u001a\u00020\u001dH\u00d6\u0081\u0004J\n\u0010\u001e\u001a\u00020\u001fH\u00d6\u0081\u0004R\u0017\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006 "
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;",
        "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
        "presets",
        "",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        "currentPreset",
        "bandGains",
        "Lorg/lunaris/dolby/domain/models/BandGain;",
        "bandMode",
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        "<init>",
        "(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V",
        "getPresets",
        "()Ljava/util/List;",
        "getCurrentPreset",
        "()Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        "getBandGains",
        "getBandMode",
        "()Lorg/lunaris/dolby/domain/models/BandMode;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "",
        "hashCode",
        "",
        "toString",
        "",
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
.field private final bandGains:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation
.end field

.field private final bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

.field private final currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field private final presets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")V"
        }
    .end annotation

    const-string v0, "presets"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentPreset"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bandGains"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bandMode"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 74
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/domain/models/EqualizerUiState;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 75
    iput-object p1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    .line 76
    iput-object p2, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 77
    iput-object p3, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    .line 78
    iput-object p4, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;ILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->copy(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    return-object p0
.end method

.method public final component2()Lorg/lunaris/dolby/domain/models/EqualizerPreset;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    return-object p0
.end method

.method public final component3()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    return-object p0
.end method

.method public final component4()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public final copy(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;"
        }
    .end annotation

    const-string p0, "presets"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "currentPreset"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "bandGains"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "bandMode"

    invoke-static {p4, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;-><init>(Ljava/util/List;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Ljava/util/List;Lorg/lunaris/dolby/domain/models/BandMode;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    iget-object p1, p1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    if-eq p0, p1, :cond_34

    return v2

    :cond_34
    return v0
.end method

.method public final getBandGains()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    .line 77
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    return-object p0
.end method

.method public final getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    .line 78
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public final getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;
    .registers 1

    .line 76
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    return-object p0
.end method

.method public final getPresets()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->presets:Ljava/util/List;

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->currentPreset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iget-object v2, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandGains:Ljava/util/List;

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Success(presets="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", currentPreset="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bandGains="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bandMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
