.class public final Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;
.super Lorg/lunaris/dolby/domain/models/DolbyUiState;
.source "Models.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/domain/models/DolbyUiState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Success"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0010\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\tH\u00c6\u0003J1\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\tH\u00c6\u0001J\u0014\u0010\u0018\u001a\u00020\t2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u001aH\u00d6\u0083\u0004J\n\u0010\u001b\u001a\u00020\u001cH\u00d6\u0081\u0004J\n\u0010\u001d\u001a\u00020\u0007H\u00d6\u0081\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\u0012\u00a8\u0006\u001e"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;",
        "Lorg/lunaris/dolby/domain/models/DolbyUiState;",
        "settings",
        "Lorg/lunaris/dolby/domain/models/DolbySettings;",
        "profileSettings",
        "Lorg/lunaris/dolby/domain/models/ProfileSettings;",
        "currentPresetName",
        "",
        "isOnSpeaker",
        "",
        "<init>",
        "(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)V",
        "getSettings",
        "()Lorg/lunaris/dolby/domain/models/DolbySettings;",
        "getProfileSettings",
        "()Lorg/lunaris/dolby/domain/models/ProfileSettings;",
        "getCurrentPresetName",
        "()Ljava/lang/String;",
        "()Z",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "other",
        "",
        "hashCode",
        "",
        "toString",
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
.field private final currentPresetName:Ljava/lang/String;

.field private final isOnSpeaker:Z

.field private final profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

.field private final settings:Lorg/lunaris/dolby/domain/models/DolbySettings;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)V
    .registers 6

    const-string v0, "settings"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "profileSettings"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "currentPresetName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 63
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/domain/models/DolbyUiState;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 64
    iput-object p1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    .line 65
    iput-object p2, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    .line 66
    iput-object p3, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    .line 67
    iput-boolean p4, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    return-void
.end method

.method public static synthetic copy$default(Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;ZILjava/lang/Object;)Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget-object p1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget-object p2, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget-object p3, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-boolean p4, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->copy(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lorg/lunaris/dolby/domain/models/DolbySettings;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    return-object p0
.end method

.method public final component2()Lorg/lunaris/dolby/domain/models/ProfileSettings;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    return p0
.end method

.method public final copy(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;
    .registers 5

    const-string p0, "settings"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "profileSettings"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "currentPresetName"

    invoke-static {p3, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    invoke-direct {p0, p1, p2, p3, p4}, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;-><init>(Lorg/lunaris/dolby/domain/models/DolbySettings;Lorg/lunaris/dolby/domain/models/ProfileSettings;Ljava/lang/String;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    return v2

    :cond_22
    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    iget-object v3, p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    return v2

    :cond_2d
    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    iget-boolean p1, p1, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    if-eq p0, p1, :cond_34

    return v2

    :cond_34
    return v0
.end method

.method public final getCurrentPresetName()Ljava/lang/String;
    .registers 1

    .line 66
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    return-object p0
.end method

.method public final getProfileSettings()Lorg/lunaris/dolby/domain/models/ProfileSettings;
    .registers 1

    .line 65
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    return-object p0
.end method

.method public final getSettings()Lorg/lunaris/dolby/domain/models/DolbySettings;
    .registers 1

    .line 64
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    return-object p0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/DolbySettings;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/ProfileSettings;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    invoke-static {p0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public final isOnSpeaker()Z
    .registers 1

    .line 67
    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->settings:Lorg/lunaris/dolby/domain/models/DolbySettings;

    iget-object v1, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->profileSettings:Lorg/lunaris/dolby/domain/models/ProfileSettings;

    iget-object v2, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->currentPresetName:Ljava/lang/String;

    iget-boolean p0, p0, Lorg/lunaris/dolby/domain/models/DolbyUiState$Success;->isOnSpeaker:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Success(settings="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", profileSettings="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentPresetName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isOnSpeaker="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
