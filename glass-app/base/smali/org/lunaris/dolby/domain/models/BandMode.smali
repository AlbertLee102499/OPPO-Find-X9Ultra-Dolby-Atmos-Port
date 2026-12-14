.class public final enum Lorg/lunaris/dolby/domain/models/BandMode;
.super Ljava/lang/Enum;
.source "Models.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/domain/models/BandMode$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u000c\u0008\u0086\u0081\u0002\u0018\u0000 \u00112\u0008\u0012\u0004\u0012\u00020\u00000\u0001:\u0001\u0011B!\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010\u00a8\u0006\u0012"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        "",
        "value",
        "",
        "displayName",
        "bandCount",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V",
        "getValue",
        "()Ljava/lang/String;",
        "getDisplayName",
        "getBandCount",
        "()I",
        "TEN_BAND",
        "FIFTEEN_BAND",
        "TWENTY_BAND",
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
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lorg/lunaris/dolby/domain/models/BandMode;

.field public static final Companion:Lorg/lunaris/dolby/domain/models/BandMode$Companion;

.field public static final enum FIFTEEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

.field public static final enum TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

.field public static final enum TWENTY_BAND:Lorg/lunaris/dolby/domain/models/BandMode;


# instance fields
.field private final bandCount:I

.field private final displayName:Ljava/lang/String;

.field private final value:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 3

    sget-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    sget-object v1, Lorg/lunaris/dolby/domain/models/BandMode;->FIFTEEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    sget-object v2, Lorg/lunaris/dolby/domain/models/BandMode;->TWENTY_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    filled-new-array {v0, v1, v2}, [Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 8

    .line 9
    new-instance v0, Lorg/lunaris/dolby/domain/models/BandMode;

    const-string v4, "10 Bands"

    const/16 v5, 0xa

    const-string v1, "TEN_BAND"

    const/4 v2, 0x0

    const-string v3, "10"

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/domain/models/BandMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    .line 10
    new-instance v1, Lorg/lunaris/dolby/domain/models/BandMode;

    const-string v5, "15 Bands"

    const/16 v6, 0xf

    const-string v2, "FIFTEEN_BAND"

    const/4 v3, 0x1

    const-string v4, "15"

    invoke-direct/range {v1 .. v6}, Lorg/lunaris/dolby/domain/models/BandMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    sput-object v1, Lorg/lunaris/dolby/domain/models/BandMode;->FIFTEEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    .line 11
    new-instance v2, Lorg/lunaris/dolby/domain/models/BandMode;

    const-string v6, "20 Bands"

    const/16 v7, 0x14

    const-string v3, "TWENTY_BAND"

    const/4 v4, 0x2

    const-string v5, "20"

    invoke-direct/range {v2 .. v7}, Lorg/lunaris/dolby/domain/models/BandMode;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V

    sput-object v2, Lorg/lunaris/dolby/domain/models/BandMode;->TWENTY_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-static {}, Lorg/lunaris/dolby/domain/models/BandMode;->$values()[Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->$VALUES:[Lorg/lunaris/dolby/domain/models/BandMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    new-instance v0, Lorg/lunaris/dolby/domain/models/BandMode$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/domain/models/BandMode$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->Companion:Lorg/lunaris/dolby/domain/models/BandMode$Companion;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lorg/lunaris/dolby/domain/models/BandMode;->value:Ljava/lang/String;

    iput-object p4, p0, Lorg/lunaris/dolby/domain/models/BandMode;->displayName:Ljava/lang/String;

    iput p5, p0, Lorg/lunaris/dolby/domain/models/BandMode;->bandCount:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 2

    const-class v0, Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public static values()[Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    sget-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->$VALUES:[Lorg/lunaris/dolby/domain/models/BandMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/lunaris/dolby/domain/models/BandMode;

    return-object v0
.end method


# virtual methods
.method public final getBandCount()I
    .registers 1

    .line 8
    iget p0, p0, Lorg/lunaris/dolby/domain/models/BandMode;->bandCount:I

    return p0
.end method

.method public final getDisplayName()Ljava/lang/String;
    .registers 1

    .line 8
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/BandMode;->displayName:Ljava/lang/String;

    return-object p0
.end method

.method public final getValue()Ljava/lang/String;
    .registers 1

    .line 8
    iget-object p0, p0, Lorg/lunaris/dolby/domain/models/BandMode;->value:Ljava/lang/String;

    return-object p0
.end method
