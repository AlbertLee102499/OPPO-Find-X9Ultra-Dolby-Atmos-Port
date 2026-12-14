.class public abstract Lorg/lunaris/dolby/domain/models/AppProfileUiState;
.super Ljava/lang/Object;
.source "AppProfileModels.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/domain/models/AppProfileUiState$Error;,
        Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;,
        Lorg/lunaris/dolby/domain/models/AppProfileUiState$Success;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u00087\u0018\u00002\u00020\u0001:\u0003\u0004\u0005\u0006B\t\u0008\u0004\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u0082\u0001\u0003\u0007\u0008\t\u00a8\u0006\n"
    }
    d2 = {
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState;",
        "",
        "<init>",
        "()V",
        "Loading",
        "Success",
        "Error",
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState$Error;",
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState$Loading;",
        "Lorg/lunaris/dolby/domain/models/AppProfileUiState$Success;",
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


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/domain/models/AppProfileUiState;-><init>()V

    return-void
.end method
