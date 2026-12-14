.class public final Lorg/lunaris/dolby/headtrack/SpatialStatus;
.super Ljava/lang/Object;
.source "SpatialStatus.java"


# static fields
.field private static final ACTUAL:Ljava/util/regex/Pattern;

.field private static final DESIRED:Ljava/util/regex/Pattern;

.field private static final HANDLE:Ljava/util/regex/Pattern;

.field private static final LEVEL:Ljava/util/regex/Pattern;

.field private static final RECENTER_THR:Ljava/util/regex/Pattern;

.field private static final RECENTER_WIN:Ljava/util/regex/Pattern;

.field private static final TRACKS:Ljava/util/regex/Pattern;


# instance fields
.field public activeTracks:I

.field public actualMode:Ljava/lang/String;

.field public autoRecenterThresholdRad:F

.field public autoRecenterWindowMs:J

.field public desiredMode:Ljava/lang/String;

.field public headSensorHandle:I

.field public headTrackingActive:Z

.field public headTrackingEnabled:Z

.field public headTrackingSupported:Z

.field public lastRecenterEvent:Ljava/lang/String;

.field public spatialEnabled:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 20
    const-string v0, "mLevel:\\s*([A-Z0-9_]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->LEVEL:Ljava/util/regex/Pattern;

    .line 21
    const-string v0, "Desired:\\s*([A-Z0-9_]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->DESIRED:Ljava/util/regex/Pattern;

    .line 22
    const-string v0, "Actual:?\\s*([A-Z0-9_]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->ACTUAL:Ljava/util/regex/Pattern;

    .line 23
    const-string v0, "Num Active Tracks:\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->TRACKS:Ljava/util/regex/Pattern;

    .line 24
    const-string v0, "HeadSensorHandle:\\s*0x([0-9a-fA-F]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->HANDLE:Ljava/util/regex/Pattern;

    .line 25
    const-string v0, "autoRecenterWindowDuration:\\s*([0-9.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->RECENTER_WIN:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "autoRecenterRotationalThreshold:\\s*([0-9.]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->RECENTER_THR:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 13
    iput v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headSensorHandle:I

    .line 14
    const-string v0, "DISABLED"

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->desiredMode:Ljava/lang/String;

    .line 15
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->actualMode:Ljava/lang/String;

    const-wide/16 v0, 0x1770

    .line 16
    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterWindowMs:J

    const v0, 0x3e3ba882    # 0.18326f

    .line 17
    iput v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterThresholdRad:F

    .line 18
    const-string v0, ""

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    return-void
.end method

.method private static isTrackingMode(Ljava/lang/String;)Z
    .registers 2

    if-eqz p0, :cond_34

    .line 86
    const-string v0, "DISABLED"

    .line 87
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "STATIC"

    .line 88
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "OTHER"

    .line 89
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    const-string v0, "RELATIVE"

    .line 90
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "WORLD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_32

    const-string v0, "SCREEN"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_34

    :cond_32
    const/4 p0, 0x1

    return p0

    :cond_34
    const/4 p0, 0x0

    return p0
.end method

.method public static parse(Ljava/lang/String;)Lorg/lunaris/dolby/headtrack/SpatialStatus;
    .registers 10

    .line 29
    new-instance v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/SpatialStatus;-><init>()V

    if-eqz p0, :cond_10e

    .line 30
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_10e

    .line 31
    :cond_f
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_10e

    aget-object v3, p0, v2

    .line 32
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 33
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_27

    goto/16 :goto_10a

    .line 34
    :cond_27
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->LEVEL:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 35
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_41

    .line 36
    const-string v5, "NONE"

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    xor-int/2addr v4, v6

    iput-boolean v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->spatialEnabled:Z

    .line 38
    :cond_41
    const-string v4, "mSupportsHeadTracking:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_51

    .line 39
    const-string v4, "true"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    iput-boolean v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingSupported:Z

    .line 41
    :cond_51
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->DESIRED:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 42
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_69

    .line 43
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->desiredMode:Ljava/lang/String;

    .line 44
    invoke-static {v4}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->isTrackingMode(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingEnabled:Z

    .line 46
    :cond_69
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->ACTUAL:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 47
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_81

    .line 48
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->actualMode:Ljava/lang/String;

    .line 49
    invoke-static {v4}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->isTrackingMode(Ljava/lang/String;)Z

    move-result v4

    iput-boolean v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingActive:Z

    .line 51
    :cond_81
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->TRACKS:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 52
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_97

    .line 53
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->activeTracks:I

    .line 55
    :cond_97
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->HANDLE:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 56
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_b0

    .line 58
    :try_start_a3
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    long-to-int v4, v4

    iput v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headSensorHandle:I
    :try_end_b0
    .catch Ljava/lang/NumberFormatException; {:try_start_a3 .. :try_end_b0} :catch_b0

    .line 62
    :catch_b0
    :cond_b0
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->RECENTER_WIN:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 63
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_d3

    .line 65
    :try_start_bc
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    double-to-long v4, v4

    const-wide/16 v7, 0x3e8

    cmp-long v7, v4, v7

    if-ltz v7, :cond_d3

    const-wide/16 v7, 0x7530

    cmp-long v7, v4, v7

    if-gtz v7, :cond_d3

    .line 66
    iput-wide v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterWindowMs:J
    :try_end_d3
    .catch Ljava/lang/NumberFormatException; {:try_start_bc .. :try_end_d3} :catch_d3

    .line 70
    :catch_d3
    :cond_d3
    sget-object v4, Lorg/lunaris/dolby/headtrack/SpatialStatus;->RECENTER_THR:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    .line 71
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_f6

    .line 73
    :try_start_df
    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const v5, 0x3ca3d70a    # 0.02f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_f6

    const/high16 v5, 0x3fc00000    # 1.5f

    cmpg-float v5, v4, v5

    if-gez v5, :cond_f6

    .line 74
    iput v4, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->autoRecenterThresholdRad:F
    :try_end_f6
    .catch Ljava/lang/NumberFormatException; {:try_start_df .. :try_end_f6} :catch_f6

    .line 78
    :catch_f6
    :cond_f6
    const-string v4, "LastRecenterHead:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_10a

    const/16 v4, 0x11

    .line 79
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->lastRecenterEvent:Ljava/lang/String;

    :cond_10a
    :goto_10a
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_17

    :cond_10e
    :goto_10e
    return-object v0
.end method


# virtual methods
.method public shouldShowDock()Z
    .registers 2

    .line 95
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->spatialEnabled:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingEnabled:Z

    if-nez v0, :cond_c

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingActive:Z

    if-eqz p0, :cond_e

    :cond_c
    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method
