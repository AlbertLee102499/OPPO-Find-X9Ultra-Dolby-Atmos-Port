.class public final Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
.super Ljava/lang/Object;
.source "AxisCalibration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/AxisCalibration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final correctionDeg:F

.field public final error:I

.field public final orthoDeg:F

.field public final pitchSpanDeg:F

.field public final qCal:[F

.field public final residualDeg:F

.field public final rollSpanDeg:F

.field public final yawSpanDeg:F


# direct methods
.method public constructor <init>(I[FFFFFFF)V
    .registers 9

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->error:I

    .line 62
    iput-object p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->qCal:[F

    .line 63
    iput p3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->correctionDeg:F

    .line 64
    iput p4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->orthoDeg:F

    .line 65
    iput p5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->residualDeg:F

    .line 66
    iput p6, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->yawSpanDeg:F

    .line 67
    iput p7, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->pitchSpanDeg:F

    .line 68
    iput p8, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->rollSpanDeg:F

    return-void
.end method

.method public static fail(IFFFF)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
    .registers 14

    .line 76
    new-instance v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    const/4 v1, 0x4

    new-array v2, v1, [F

    fill-array-data v2, :array_14

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v1, p0

    move v4, p1

    move v6, p2

    move v7, p3

    move v8, p4

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;-><init>(I[FFFFFFF)V

    return-object v0

    nop

    :array_14
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public isOk()Z
    .registers 1

    .line 72
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->error:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method
