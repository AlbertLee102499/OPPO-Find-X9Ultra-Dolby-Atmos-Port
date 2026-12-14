.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;
.super Ljava/lang/Object;
.source "AutoEqModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\u0008\u0087\u0008\u0018\u0000 \u001d2\u00020\u0001:\u0001\u001dB+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0007H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ8\u0010\u0015\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0016J\u0014\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001a\u001a\u00020\u001bH\u00d6\u0081\u0004J\n\u0010\u001c\u001a\u00020\u0003H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u001e"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
        "",
        "id",
        "",
        "name",
        "graphicEq",
        "preamp",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)V",
        "getId",
        "()Ljava/lang/String;",
        "getName",
        "getGraphicEq",
        "getPreamp",
        "()Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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

.field public static final Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;


# instance fields
.field private final graphicEq:Ljava/lang/String;

.field private final id:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final preamp:Ljava/lang/Float;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqProfile$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)V
    .registers 6

    const-string v0, "id"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "graphicEq"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    .line 72
    iput-object p4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 68
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)V

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;ILjava/lang/Object;)Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Ljava/lang/Float;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;
    .registers 5

    const-string p0, "id"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "name"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "graphicEq"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Float;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    iget-object p1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    return v2

    :cond_38
    return v0
.end method

.method public final getGraphicEq()Ljava/lang/String;
    .registers 1

    .line 71
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    return-object p0
.end method

.method public final getId()Ljava/lang/String;
    .registers 1

    .line 69
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    return-object p0
.end method

.method public final getName()Ljava/lang/String;
    .registers 1

    .line 70
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    return-object p0
.end method

.method public final getPreamp()Ljava/lang/Float;
    .registers 1

    .line 72
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    if-nez p0, :cond_20

    const/4 p0, 0x0

    goto :goto_24

    :cond_20
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    :goto_24
    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->id:Ljava/lang/String;

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->name:Ljava/lang/String;

    iget-object v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->graphicEq:Ljava/lang/String;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqProfile;->preamp:Ljava/lang/Float;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "AutoEqProfile(id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", name="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicEq="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", preamp="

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
