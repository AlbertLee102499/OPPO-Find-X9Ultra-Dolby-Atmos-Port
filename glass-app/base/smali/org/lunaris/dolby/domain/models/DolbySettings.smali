.class public final Lorg/lunaris/dolby/domain/models/DolbySettings;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0016\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001BC\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\nH\u00c6\u0003JE\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00052\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0014\u0010\u001d\u001a\u00020\u00032\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001f\u001a\u00020\u0005H\u00d6\u0081\u0004J\n\u0010 \u001a\u00020!H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000eR\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0010R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\""
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/DolbySettings;",
        "",
        "enabled",
        "",
        "currentProfile",
        "",
        "bassEnhancerEnabled",
        "volumeLevelerEnabled",
        "volumeLevelerAmount",
        "bandMode",
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        "<init>",
        "(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)V",
        "getEnabled",
        "()Z",
        "getCurrentProfile",
        "()I",
        "getBassEnhancerEnabled",
        "getVolumeLevelerEnabled",
        "getVolumeLevelerAmount",
        "getBandMode",
        "()Lorg/lunaris/dolby/domain/models/BandMode;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "other",
        "hashCode",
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
.field public static final $stable:I


# instance fields
.field private final bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

.field private final bassEnhancerEnabled:Z

.field private final currentProfile:I

.field private final enabled:Z

.field private final volumeLevelerAmount:I

.field private final volumeLevelerEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 10

    const/16 v7, 0x3f

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/domain/models/DolbySettings;-><init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 8

    const-string v0, "bandMode"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-boolean p1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    .line 27
    iput p2, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    .line 28
    iput-boolean p3, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    .line 29
    iput-boolean p4, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    .line 30
    iput p5, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    .line 31
    iput-object p6, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-void
.end method

.method public synthetic constructor <init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 11

    and-int/lit8 p8, p7, 0x1

    const/4 v0, 0x1

    if-eqz p8, :cond_6

    move p1, v0

    :cond_6
    and-int/lit8 p8, p7, 0x2

    const/4 v1, 0x0

    if-eqz p8, :cond_c

    move p2, v1

    :cond_c
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_11

    move p3, v1

    :cond_11
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_16

    move p4, v1

    :cond_16
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_1b

    move p5, v0

    :cond_1b
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_21

    .line 31
    sget-object p6, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    .line 25
    :cond_21
    invoke-direct/range {p0 .. p6}, Lorg/lunaris/dolby/domain/models/DolbySettings;-><init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)V

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/domain/models/DolbySettings;ZIZZILorg/lunaris/dolby/domain/models/BandMode;ILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/DolbySettings;
    .registers 9

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-boolean p1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget p2, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    :cond_c
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_12

    iget-boolean p3, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    :cond_12
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_18

    iget-boolean p4, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    :cond_18
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_1e

    iget p5, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    :cond_1e
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_24

    iget-object p6, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    :cond_24
    move p7, p5

    move-object p8, p6

    move p5, p3

    move p6, p4

    move p3, p1

    move p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lorg/lunaris/dolby/domain/models/DolbySettings;->copy(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)Lorg/lunaris/dolby/domain/models/DolbySettings;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    return p0
.end method

.method public final component2()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    return p0
.end method

.method public final component3()Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    return p0
.end method

.method public final component4()Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    return p0
.end method

.method public final component5()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    return p0
.end method

.method public final component6()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public final copy(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)Lorg/lunaris/dolby/domain/models/DolbySettings;
    .registers 14

    const-string p0, "bandMode"

    invoke-static {p6, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lorg/lunaris/dolby/domain/models/DolbySettings;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lorg/lunaris/dolby/domain/models/DolbySettings;-><init>(ZIZZILorg/lunaris/dolby/domain/models/BandMode;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/domain/models/DolbySettings;

    iget-boolean v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    iget-boolean v3, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    iget v3, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget-boolean v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    iget-boolean v3, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    if-eq v1, v3, :cond_21

    return v2

    :cond_21
    iget-boolean v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    iget-boolean v3, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    if-eq v1, v3, :cond_28

    return v2

    :cond_28
    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    iget v3, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    if-eq v1, v3, :cond_2f

    return v2

    :cond_2f
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    iget-object p1, p1, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    if-eq p0, p1, :cond_36

    return v2

    :cond_36
    return v0
.end method

.method public final getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    .line 31
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public final getBassEnhancerEnabled()Z
    .registers 1

    .line 28
    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    return p0
.end method

.method public final getCurrentProfile()I
    .registers 1

    .line 27
    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    return p0
.end method

.method public final getEnabled()Z
    .registers 1

    .line 26
    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    return p0
.end method

.method public final getVolumeLevelerAmount()I
    .registers 1

    .line 30
    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    return p0
.end method

.method public final getVolumeLevelerEnabled()Z
    .registers 1

    .line 29
    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    return p0
.end method

.method public hashCode()I
    .registers 3

    iget-boolean v0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    invoke-static {v1}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-boolean v0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->enabled:Z

    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->currentProfile:I

    iget-boolean v2, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bassEnhancerEnabled:Z

    iget-boolean v3, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerEnabled:Z

    iget v4, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->volumeLevelerAmount:I

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbySettings;->bandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "DolbySettings(enabled="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", currentProfile="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bassEnhancerEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", volumeLevelerEnabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", volumeLevelerAmount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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
