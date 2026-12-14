.class final Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;
.super Ljava/lang/Object;
.source "Ac4Dsi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/Ac4Dsi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Presentation"
.end annotation


# instance fields
.field ajoc:Z

.field chMode:I

.field enabled:Z

.field group:I

.field objects:I

.field preVirtualized:Z

.field substreams:I

.field version:I


# direct methods
.method private constructor <init>()V
    .registers 2

    .line 182
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 183
    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->group:I

    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    const/4 v0, 0x1

    .line 184
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->enabled:Z

    return-void
.end method

.method synthetic constructor <init>(Lorg/lunaris/dolby/info/Ac4Dsi-IA;)V
    .registers 2

    invoke-direct {p0}, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;-><init>()V

    return-void
.end method


# virtual methods
.method imsShape()Z
    .registers 3

    .line 188
    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->version:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_13

    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->group:I

    if-ltz v0, :cond_13

    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->chMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    iget-boolean p0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Presentation;->preVirtualized:Z

    if-eqz p0, :cond_13

    return v1

    :cond_13
    const/4 p0, 0x0

    return p0
.end method
