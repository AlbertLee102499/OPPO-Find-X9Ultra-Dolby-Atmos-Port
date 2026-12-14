.class public final Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;
.super Ljava/lang/Object;
.source "AutoEqDownloader.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0007\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0008\u001a\u00020\u00052\u0006\u0010\t\u001a\u00020\u0005R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000c"
    }
    d2 = {
        "Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;",
        "",
        "<init>",
        "()V",
        "BASE_URL",
        "",
        "METADATA",
        "INDEX",
        "profile",
        "id",
        "TAG",
        "USER_AGENT",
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
.field public static final $stable:I = 0x0

.field public static final BASE_URL:Ljava/lang/String; = "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main"

.field public static final INDEX:Ljava/lang/String; = "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main/index.json.gz"

.field public static final INSTANCE:Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;

.field public static final METADATA:Ljava/lang/String; = "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main/metadata.json"

.field public static final TAG:Ljava/lang/String; = "AutoEqNetwork"

.field public static final USER_AGENT:Ljava/lang/String; = "Lunaris-Dolby-AutoEQ/1.0"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;

    invoke-direct {v0}, Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;->INSTANCE:Lorg/lunaris/dolby/data/autoeq/AutoEqConfig;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final profile(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string p0, "id"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "https://raw.githubusercontent.com/Pong-Development/DolbyProfiles/main/profiles/"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ".json.gz"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
