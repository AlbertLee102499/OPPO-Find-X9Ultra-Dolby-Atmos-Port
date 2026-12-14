.class public final enum Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;
.super Ljava/lang/Enum;
.source "ModernEqualizerScreen.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0005\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005\u00a8\u0006\u0006"
    }
    d2 = {
        "Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "CURVE",
        "SLIDERS",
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

.field private static final synthetic $VALUES:[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

.field public static final enum CURVE:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

.field public static final enum SLIDERS:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;


# direct methods
.method private static final synthetic $values()[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;
    .registers 2

    sget-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->CURVE:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    sget-object v1, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->SLIDERS:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    filled-new-array {v0, v1}, [Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 54
    new-instance v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    const-string v1, "CURVE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->CURVE:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    .line 55
    new-instance v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    const-string v1, "SLIDERS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->SLIDERS:Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-static {}, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->$values()[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->$VALUES:[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;
    .registers 2

    const-class v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    return-object p0
.end method

.method public static values()[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;
    .registers 1

    sget-object v0, Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;->$VALUES:[Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/lunaris/dolby/ui/screens/EqualizerViewMode;

    return-object v0
.end method
