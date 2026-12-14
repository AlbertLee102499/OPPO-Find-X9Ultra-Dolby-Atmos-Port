.class public final Lorg/lunaris/dolby/utils/ToastHelper;
.super Ljava/lang/Object;
.source "ToastHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J \u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0008\u0002\u0010\u000c\u001a\u00020\rJ\u0016\u0010\u000e\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bR\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lorg/lunaris/dolby/utils/ToastHelper;",
        "",
        "<init>",
        "()V",
        "currentToast",
        "Landroid/widget/Toast;",
        "showToast",
        "",
        "context",
        "Landroid/content/Context;",
        "message",
        "",
        "duration",
        "",
        "showLongToast",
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

.field public static final INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

.field private static currentToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lorg/lunaris/dolby/utils/ToastHelper;

    invoke-direct {v0}, Lorg/lunaris/dolby/utils/ToastHelper;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/utils/ToastHelper;->INSTANCE:Lorg/lunaris/dolby/utils/ToastHelper;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/utils/ToastHelper;->$stable:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic showToast$default(Lorg/lunaris/dolby/utils/ToastHelper;Landroid/content/Context;Ljava/lang/String;IILjava/lang/Object;)V
    .registers 6

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_5

    const/4 p3, 0x0

    .line 14
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public final showLongToast(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "message"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 22
    invoke-virtual {p0, p1, p2, v0}, Lorg/lunaris/dolby/utils/ToastHelper;->showToast(Landroid/content/Context;Ljava/lang/String;I)V

    return-void
.end method

.method public final showToast(Landroid/content/Context;Ljava/lang/String;I)V
    .registers 4

    const-string p0, "context"

    invoke-static {p1, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "message"

    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    sget-object p0, Lorg/lunaris/dolby/utils/ToastHelper;->currentToast:Landroid/widget/Toast;

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Landroid/widget/Toast;->cancel()V

    .line 17
    :cond_11
    check-cast p2, Ljava/lang/CharSequence;

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    sput-object p0, Lorg/lunaris/dolby/utils/ToastHelper;->currentToast:Landroid/widget/Toast;

    if-eqz p0, :cond_1e

    .line 18
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_1e
    return-void
.end method
