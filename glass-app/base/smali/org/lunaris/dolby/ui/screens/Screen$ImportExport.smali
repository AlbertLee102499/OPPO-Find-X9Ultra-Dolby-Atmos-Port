.class public final Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;
.super Lorg/lunaris/dolby/ui/screens/Screen;
.source "Navigation.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/ui/screens/Screen;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ImportExport"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003\u00a8\u0006\u0004"
    }
    d2 = {
        "Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;",
        "Lorg/lunaris/dolby/ui/screens/Screen;",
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

.field public static final INSTANCE:Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;

    invoke-direct {v0}, Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;->INSTANCE:Lorg/lunaris/dolby/ui/screens/Screen$ImportExport;

    return-void
.end method

.method private constructor <init>()V
    .registers 3

    .line 43
    const-string v0, "import_export"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/ui/screens/Screen;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method
