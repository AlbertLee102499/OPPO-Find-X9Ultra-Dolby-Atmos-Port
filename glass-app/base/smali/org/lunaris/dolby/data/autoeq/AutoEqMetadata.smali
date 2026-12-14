.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;
.super Ljava/lang/Object;
.source "AutoEqModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0011\n\u0002\u0010\u000b\n\u0002\u0008\u0005\u0008\u0087\u0008\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0006H\u00c6\u0003J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011J8\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0014\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u001c\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u001d\u001a\u00020\u0006H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000cR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001f"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;",
        "",
        "version",
        "",
        "profileCount",
        "indexHash",
        "",
        "timestamp",
        "",
        "<init>",
        "(IILjava/lang/String;Ljava/lang/Long;)V",
        "getVersion",
        "()I",
        "getProfileCount",
        "getIndexHash",
        "()Ljava/lang/String;",
        "getTimestamp",
        "()Ljava/lang/Long;",
        "Ljava/lang/Long;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(IILjava/lang/String;Ljava/lang/Long;)Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;",
        "equals",
        "",
        "other",
        "hashCode",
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

.field public static final Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;


# instance fields
.field private final indexHash:Ljava/lang/String;

.field private final profileCount:I

.field private final timestamp:Ljava/lang/Long;

.field private final version:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata$Companion;

    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/Long;)V
    .registers 6

    const-string v0, "indexHash"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    .line 13
    iput p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    .line 14
    iput-object p3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    .line 15
    iput-object p4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    return-void
.end method

.method public synthetic constructor <init>(IILjava/lang/String;Ljava/lang/Long;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 7

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_5

    const/4 p4, 0x0

    .line 11
    :cond_5
    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;-><init>(IILjava/lang/String;Ljava/lang/Long;)V

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;IILjava/lang/String;Ljava/lang/Long;ILjava/lang/Object;)Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->copy(IILjava/lang/String;Ljava/lang/Long;)Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    return p0
.end method

.method public final component2()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    return p0
.end method

.method public final component3()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Ljava/lang/Long;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    return-object p0
.end method

.method public final copy(IILjava/lang/String;Ljava/lang/Long;)Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;
    .registers 5

    const-string p0, "indexHash"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;-><init>(IILjava/lang/String;Ljava/lang/Long;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    iget v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    iget v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    return v2

    :cond_25
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    iget-object p1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_30

    return v2

    :cond_30
    return v0
.end method

.method public final getIndexHash()Ljava/lang/String;
    .registers 1

    .line 14
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    return-object p0
.end method

.method public final getProfileCount()I
    .registers 1

    .line 13
    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    return p0
.end method

.method public final getTimestamp()Ljava/lang/Long;
    .registers 1

    .line 15
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    return-object p0
.end method

.method public final getVersion()I
    .registers 1

    .line 12
    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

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

    iget v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->version:I

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->profileCount:I

    iget-object v2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->indexHash:Ljava/lang/String;

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqMetadata;->timestamp:Ljava/lang/Long;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "AutoEqMetadata(version="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", profileCount="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", indexHash="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", timestamp="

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
