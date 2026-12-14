.class public final Lorg/lunaris/dolby/domain/models/BandGain;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0019\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0010\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u0011\u001a\u00020\u0012H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0013"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/BandGain;",
        "",
        "frequency",
        "",
        "gain",
        "<init>",
        "(II)V",
        "getFrequency",
        "()I",
        "getGain",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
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
.field private final frequency:I

.field private final gain:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput p1, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    .line 58
    iput p2, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    return-void
.end method

.method public synthetic constructor <init>(IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 5

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    .line 56
    :cond_5
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/domain/models/BandGain;IIILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/BandGain;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget p1, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget p2, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    :cond_c
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/domain/models/BandGain;->copy(II)Lorg/lunaris/dolby/domain/models/BandGain;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    return p0
.end method

.method public final component2()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    return p0
.end method

.method public final copy(II)Lorg/lunaris/dolby/domain/models/BandGain;
    .registers 3

    new-instance p0, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/BandGain;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/domain/models/BandGain;

    iget v1, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    iget v3, p1, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    iget p1, p1, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    if-eq p0, p1, :cond_1a

    return v2

    :cond_1a
    return v0
.end method

.method public final getFrequency()I
    .registers 1

    .line 57
    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    return p0
.end method

.method public final getGain()I
    .registers 1

    .line 58
    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->frequency:I

    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandGain;->gain:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "BandGain(frequency="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
