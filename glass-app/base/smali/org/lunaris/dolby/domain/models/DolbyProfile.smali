.class public final Lorg/lunaris/dolby/domain/models/DolbyProfile;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\t\u0010\n\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000b\u001a\u00020\u0003H\u00c6\u0003J\u001d\u0010\u000c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003H\u00c6\u0001J\u0014\u0010\r\u001a\u00020\u000e2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0010\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u0011\u001a\u00020\u0012H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\u0008\u00a8\u0006\u0013"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/DolbyProfile;",
        "",
        "id",
        "",
        "nameResId",
        "<init>",
        "(II)V",
        "getId",
        "()I",
        "getNameResId",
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
.field private final id:I

.field private final nameResId:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(II)V
    .registers 3

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput p1, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    .line 22
    iput p2, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/domain/models/DolbyProfile;IIILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/DolbyProfile;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget p1, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget p2, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    :cond_c
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/domain/models/DolbyProfile;->copy(II)Lorg/lunaris/dolby/domain/models/DolbyProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    return p0
.end method

.method public final component2()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    return p0
.end method

.method public final copy(II)Lorg/lunaris/dolby/domain/models/DolbyProfile;
    .registers 3

    new-instance p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;

    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/domain/models/DolbyProfile;-><init>(II)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/DolbyProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/domain/models/DolbyProfile;

    iget v1, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    iget v3, p1, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    iget p1, p1, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    if-eq p0, p1, :cond_1a

    return v2

    :cond_1a
    return v0
.end method

.method public final getId()I
    .registers 1

    .line 21
    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    return p0
.end method

.method public final getNameResId()I
    .registers 1

    .line 22
    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->id:I

    iget p0, p0, Lorg/lunaris/dolby/domain/models/DolbyProfile;->nameResId:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DolbyProfile(id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", nameResId="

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
