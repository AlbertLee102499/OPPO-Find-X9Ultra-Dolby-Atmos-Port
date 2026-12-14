.class public final Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;
.super Lorg/lunaris/dolby/domain/models/AppProfileUiState;
.source "AppProfileModels.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/domain/models/AppProfileUiState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Loading"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;",
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
        "<init>",
        "()V",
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

.field public static final INSTANCE:Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;

    invoke-direct {v0}, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;->INSTANCE:Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 11
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/domain/models/AppProfileUiState;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method
