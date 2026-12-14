.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;
.super Ljava/lang/Object;
.source "AutoEqModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u0000 \u00162\u00020\u0001:\u0001\u0016B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\r\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0003J#\u0010\u000f\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u00c6\u0001J\u0014\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0001H\u00d6\u0083\u0004J\n\u0010\u0013\u001a\u00020\u0003H\u00d6\u0081\u0004J\n\u0010\u0014\u001a\u00020\u0015H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c\u00a8\u0006\u0017"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;",
        "",
        "version",
        "",
        "profiles",
        "",
        "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
        "<init>",
        "(ILjava/util/List;)V",
        "getVersion",
        "()I",
        "getProfiles",
        "()Ljava/util/List;",
        "component1",
        "component2",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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

.field public static final Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;


# instance fields
.field private final profiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final version:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->Companion:Lorg/lunaris/dolby/data/autoeq/AutoEqIndex$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->$stable:I

    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;)V"
        }
    .end annotation

    const-string v0, "profiles"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    .line 97
    iput-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;ILjava/util/List;ILjava/lang/Object;)Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget p1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->copy(ILjava/util/List;)Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    return p0
.end method

.method public final component2()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    return-object p0
.end method

.method public final copy(ILjava/util/List;)Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;)",
            "Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;"
        }
    .end annotation

    const-string p0, "profiles"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;-><init>(ILjava/util/List;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;

    iget v1, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    iget v3, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    iget-object p1, p1, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1e

    return v2

    :cond_1e
    return v0
.end method

.method public final getProfiles()Ljava/util/List;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;"
        }
    .end annotation

    .line 97
    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    return-object p0
.end method

.method public final getVersion()I
    .registers 1

    .line 96
    iget p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    return p0
.end method

.method public hashCode()I
    .registers 2

    iget v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->version:I

    iget-object p0, p0, Lorg/lunaris/dolby/data/autoeq/AutoEqIndex;->profiles:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AutoEqIndex(version="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", profiles="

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
