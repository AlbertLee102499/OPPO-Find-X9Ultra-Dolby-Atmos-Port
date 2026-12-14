.class final Lorg/lunaris/dolby/info/Ac4Dsi$Scan;
.super Ljava/lang/Object;
.source "Ac4Dsi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/Ac4Dsi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Scan"
.end annotation


# instance fields
.field budget:I

.field final config:Ljava/lang/String;

.field final entry:Ljava/lang/String;

.field hi:I

.field invalid:Z

.field lo:I

.field targets:I


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x2000

    .line 82
    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->budget:I

    const/4 v0, -0x1

    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->lo:I

    .line 86
    iput-object p1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->entry:Ljava/lang/String;

    .line 87
    iput-object p2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Scan;->config:Ljava/lang/String;

    return-void
.end method
