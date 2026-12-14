.class public final enum Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;
.super Ljava/lang/Enum;
.source "HapticFeedbackHelper.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/utils/HapticFeedbackHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HapticIntensity"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
        "",
        "value",
        "",
        "<init>",
        "(Ljava/lang/String;II)V",
        "getValue",
        "()I",
        "TEXTURE_TICK",
        "TICK",
        "CLICK",
        "DOUBLE_CLICK",
        "HEAVY_CLICK",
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

.field private static final synthetic $VALUES:[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field public static final enum CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field public static final enum DOUBLE_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field public static final enum HEAVY_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field public static final enum TEXTURE_TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

.field public static final enum TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;


# instance fields
.field private final value:I


# direct methods
.method private static final synthetic $values()[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;
    .registers 5

    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TEXTURE_TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    sget-object v1, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    sget-object v2, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    sget-object v3, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->DOUBLE_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    sget-object v4, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->HEAVY_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 25
    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const-string v1, "TEXTURE_TICK"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TEXTURE_TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    .line 26
    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const-string v1, "TICK"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->TICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    .line 27
    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const-string v1, "CLICK"

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    .line 28
    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const-string v1, "DOUBLE_CLICK"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v3, v2}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->DOUBLE_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    .line 29
    new-instance v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    const-string v1, "HEAVY_CLICK"

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->HEAVY_CLICK:Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-static {}, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->$values()[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->$VALUES:[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->value:I

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;",
            ">;"
        }
    .end annotation

    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;
    .registers 2

    const-class v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    return-object p0
.end method

.method public static values()[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;
    .registers 1

    sget-object v0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->$VALUES:[Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;

    return-object v0
.end method


# virtual methods
.method public final getValue()I
    .registers 1

    .line 24
    iget p0, p0, Lorg/lunaris/dolby/utils/HapticFeedbackHelper$HapticIntensity;->value:I

    return p0
.end method
