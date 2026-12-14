.class public final Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;
.super Ljava/lang/Object;
.source "ChannelLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/ChannelLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Speaker"
.end annotation


# instance fields
.field public final active:Z

.field public final azimuthDeg:F

.field public final bit:J

.field public final code:Ljava/lang/String;

.field public final elevationDeg:F

.field public final enName:Ljava/lang/String;

.field public final tier:I

.field public final ux:F

.field public final uy:F

.field public final uz:F

.field public final zhName:Ljava/lang/String;


# direct methods
.method constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V
    .registers 10

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    .line 52
    iput-object p3, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->code:Ljava/lang/String;

    .line 53
    iput-object p4, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->zhName:Ljava/lang/String;

    .line 54
    iput-object p5, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->enName:Ljava/lang/String;

    .line 55
    iput p6, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->azimuthDeg:F

    .line 56
    iput p7, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->elevationDeg:F

    .line 57
    iput p8, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    .line 58
    iput-boolean p9, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    float-to-double p1, p6

    .line 59
    invoke-static {p1, p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p1

    float-to-double p3, p7

    .line 60
    invoke-static {p3, p4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p3

    .line 61
    invoke-static {p3, p4}, Ljava/lang/Math;->cos(D)D

    move-result-wide p5

    .line 62
    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p7

    mul-double/2addr p7, p5

    double-to-float p7, p7

    iput p7, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    .line 63
    invoke-static {p3, p4}, Ljava/lang/Math;->sin(D)D

    move-result-wide p3

    double-to-float p3, p3

    iput p3, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    .line 64
    invoke-static {p1, p2}, Ljava/lang/Math;->cos(D)D

    move-result-wide p1

    neg-double p1, p1

    mul-double/2addr p1, p5

    double-to-float p1, p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    return-void
.end method


# virtual methods
.method withActive(Z)Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;
    .registers 12

    .line 68
    new-instance v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    iget-wide v1, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->code:Ljava/lang/String;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->zhName:Ljava/lang/String;

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->enName:Ljava/lang/String;

    iget v6, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->azimuthDeg:F

    iget v7, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->elevationDeg:F

    iget v8, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    move v9, p1

    invoke-direct/range {v0 .. v9}, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIZ)V

    return-object v0
.end method
