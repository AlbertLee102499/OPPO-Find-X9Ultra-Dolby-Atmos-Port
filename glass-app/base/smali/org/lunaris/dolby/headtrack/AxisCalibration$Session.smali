.class public final Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;
.super Ljava/lang/Object;
.source "AxisCalibration.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/AxisCalibration;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Session"
.end annotation


# static fields
.field private static final HOLD_SIDE_MS:J = 0xc8L

.field private static final JUMP_GUARD_RAD:F

.field private static final RETURN_AWAY_RAD:F

.field private static final RETURN_NEAR_HOLD_MS:J = 0x17cL

.field private static final RETURN_NEAR_RAD:F

.field private static final RETURN_STILL_HOLD_MS:J = 0x3e8L

.field private static final SETTLE_MS:J = 0x104L

.field public static final STAGE_DONE:I = 0x9

.field public static final STAGE_ERROR:I = 0xa

.field public static final STAGE_IDLE:I = 0x0

.field public static final STAGE_PITCH_NEG:I = 0x5

.field public static final STAGE_PITCH_POS:I = 0x4

.field public static final STAGE_RETURN_1:I = 0x3

.field public static final STAGE_RETURN_2:I = 0x6

.field public static final STAGE_ROLL_NEG:I = 0x8

.field public static final STAGE_ROLL_POS:I = 0x7

.field public static final STAGE_YAW_NEG:I = 0x2

.field public static final STAGE_YAW_POS:I = 0x1

.field private static final STILL_EPS_RAD:F


# instance fields
.field private hasBase:Z

.field private hasPrev:Z

.field private hasStillRef:Z

.field private final pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

.field private final qBase:[F

.field private final qDelta:[F

.field private final qPrev:[F

.field private final qStepEnd:[F

.field private final qStillRef:[F

.field private reachedSinceMs:J

.field private result:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

.field private final rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

.field private final rotVec:[F

.field private stage:I

.field private stageStartMs:J

.field private stillSinceMs:J

.field private final yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide/high16 v0, 0x4026000000000000L    # 11.0

    .line 359
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->RETURN_NEAR_RAD:F

    const-wide/high16 v0, 0x4022000000000000L    # 9.0

    .line 360
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->RETURN_AWAY_RAD:F

    const-wide/high16 v0, 0x4008000000000000L    # 3.0

    .line 361
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->STILL_EPS_RAD:F

    const-wide/high16 v0, 0x403c000000000000L    # 28.0

    .line 362
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    double-to-float v0, v0

    sput v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->JUMP_GUARD_RAD:F

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 364
    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v0, 0x4

    .line 369
    new-array v1, v0, [F

    fill-array-data v1, :array_42

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qBase:[F

    .line 370
    new-array v1, v0, [F

    fill-array-data v1, :array_4e

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStepEnd:[F

    .line 371
    new-array v1, v0, [F

    fill-array-data v1, :array_5a

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    .line 372
    new-array v1, v0, [F

    fill-array-data v1, :array_66

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStillRef:[F

    .line 373
    new-array v0, v0, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qDelta:[F

    const/4 v0, 0x3

    .line 374
    new-array v0, v0, [F

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rotVec:[F

    .line 378
    new-instance v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    .line 379
    new-instance v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    .line 380
    new-instance v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    return-void

    :array_42
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_4e
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_5a
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_66
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private enterStage(IJZ)V
    .registers 7

    .line 492
    iput p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    .line 493
    iput-wide p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stageStartMs:J

    const/4 p1, 0x0

    if-eqz p4, :cond_9

    .line 494
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasBase:Z

    .line 495
    :cond_9
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasPrev:Z

    .line 496
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasStillRef:Z

    const-wide/16 v0, 0x0

    .line 497
    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->reachedSinceMs:J

    .line 498
    iput-wide p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stillSinceMs:J

    return-void
.end method

.method private finishSolve()V
    .registers 4

    .line 598
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-static {v0, v1, v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration;->solve(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;)Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->result:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    .line 599
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v0

    if-eqz v0, :cond_15

    const/16 v0, 0x9

    goto :goto_17

    :cond_15
    const/16 v0, 0xa

    :goto_17
    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    return-void
.end method

.method private handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z
    .registers 16

    .line 552
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rotVec:[F

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    const/4 v5, 0x2

    aget v0, v0, v5

    invoke-virtual {p1, v2, v4, v0, p2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->addRotVec(FFFZ)V

    if-eqz p2, :cond_15

    .line 553
    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    goto :goto_19

    :cond_15
    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    :goto_19
    cmpl-float p3, v0, p3

    if-ltz p3, :cond_54

    .line 555
    iget-wide v4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->reachedSinceMs:J

    const-wide/16 v6, 0x0

    cmp-long p3, v4, v6

    if-nez p3, :cond_27

    iput-wide p4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->reachedSinceMs:J

    .line 556
    :cond_27
    iget-wide v4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->reachedSinceMs:J

    sub-long v4, p4, v4

    const-wide/16 v6, 0xc8

    cmp-long p3, v4, v6

    if-ltz p3, :cond_54

    if-nez p2, :cond_3e

    .line 558
    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->lockFirstDirection()Z

    move-result p1

    if-nez p1, :cond_3a

    return v1

    .line 559
    :cond_3a
    invoke-direct {p0, p6, p4, p5, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    :cond_3e
    const/16 p1, 0x9

    if-ne p6, p1, :cond_46

    .line 563
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->finishSolve()V

    return v3

    :cond_46
    if-eqz p7, :cond_50

    .line 566
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStepEnd:[F

    const/4 p3, 0x4

    invoke-static {p1, v1, p2, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 567
    :cond_50
    invoke-direct {p0, p6, p4, p5, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    :cond_54
    return v1
.end method

.method private handleReturn([FJI)Z
    .registers 11

    .line 575
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasStillRef:Z

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_11

    .line 576
    iget-object p4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStillRef:[F

    invoke-static {p1, v3, p4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 577
    iput-wide p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stillSinceMs:J

    .line 578
    iput-boolean v2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasStillRef:Z

    return v3

    .line 581
    :cond_11
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStillRef:[F

    invoke-static {v0, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v0

    sget v4, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->STILL_EPS_RAD:F

    cmpl-float v0, v0, v4

    if-lez v0, :cond_25

    .line 582
    iget-object p4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStillRef:[F

    invoke-static {p1, v3, p4, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 583
    iput-wide p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stillSinceMs:J

    return v3

    .line 586
    :cond_25
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stillSinceMs:J

    sub-long v0, p2, v0

    .line 587
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qBase:[F

    invoke-static {v4, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v4

    sget v5, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->RETURN_NEAR_RAD:F

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_37

    move v4, v2

    goto :goto_38

    :cond_37
    move v4, v3

    .line 588
    :goto_38
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStepEnd:[F

    invoke-static {v5, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result p1

    sget v5, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->RETURN_AWAY_RAD:F

    cmpl-float p1, p1, v5

    if-ltz p1, :cond_46

    move p1, v2

    goto :goto_47

    :cond_46
    move p1, v3

    :goto_47
    if-eqz v4, :cond_4f

    const-wide/16 v4, 0x17c

    cmp-long v4, v0, v4

    if-gez v4, :cond_57

    :cond_4f
    if-eqz p1, :cond_5b

    const-wide/16 v4, 0x3e8

    cmp-long p1, v0, v4

    if-ltz p1, :cond_5b

    .line 591
    :cond_57
    invoke-direct {p0, p4, p2, p3, v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v2

    :cond_5b
    return v3
.end method


# virtual methods
.method public advanceManually(J)Z
    .registers 8

    .line 455
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->canAdvanceManually()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 456
    :cond_8
    iget v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v2, 0x4

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_60

    return v1

    .line 484
    :pswitch_10
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->finishSolve()V

    return v3

    .line 480
    :pswitch_14
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->lockFirstDirection()Z

    move-result v0

    if-nez v0, :cond_1d

    return v1

    :cond_1d
    const/16 v0, 0x8

    .line 481
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    :pswitch_23
    const/4 v0, 0x7

    .line 477
    invoke-direct {p0, v0, p1, p2, v3}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    .line 473
    :pswitch_28
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStepEnd:[F

    invoke-static {v0, v1, v4, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x6

    .line 474
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    .line 469
    :pswitch_34
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->lockFirstDirection()Z

    move-result v0

    if-nez v0, :cond_3d

    return v1

    :cond_3d
    const/4 v0, 0x5

    .line 470
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    .line 466
    :pswitch_42
    invoke-direct {p0, v2, p1, p2, v3}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    .line 462
    :pswitch_46
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qStepEnd:[F

    invoke-static {v0, v1, v4, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x3

    .line 463
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    .line 458
    :pswitch_52
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->lockFirstDirection()Z

    move-result v0

    if-nez v0, :cond_5b

    return v1

    :cond_5b
    const/4 v0, 0x2

    .line 459
    invoke-direct {p0, v0, p1, p2, v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return v3

    :pswitch_data_60
    .packed-switch 0x1
        :pswitch_52
        :pswitch_46
        :pswitch_42
        :pswitch_34
        :pswitch_28
        :pswitch_23
        :pswitch_14
        :pswitch_10
    .end packed-switch
.end method

.method public canAdvanceManually()Z
    .registers 8

    .line 426
    iget v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/high16 v1, 0x41200000    # 10.0f

    const/high16 v2, 0x41400000    # 12.0f

    const/high16 v3, 0x41600000    # 14.0f

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_88

    return v5

    .line 432
    :pswitch_f
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_22

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result p0

    if-lt p0, v4, :cond_22

    return v6

    :cond_22
    return v5

    .line 431
    :pswitch_23
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_36

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result p0

    if-lt p0, v4, :cond_36

    return v6

    :cond_36
    return v5

    .line 430
    :pswitch_37
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_4a

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result p0

    if-lt p0, v4, :cond_4a

    return v6

    :cond_4a
    return v5

    .line 429
    :pswitch_4b
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_5e

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result p0

    if-lt p0, v4, :cond_5e

    return v6

    :cond_5e
    return v5

    :pswitch_5f
    return v6

    .line 428
    :pswitch_60
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_73

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegCount()I

    move-result p0

    if-lt p0, v4, :cond_73

    return v6

    :cond_73
    return v5

    .line 427
    :pswitch_74
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result v0

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_87

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosCount()I

    move-result p0

    if-lt p0, v4, :cond_87

    return v6

    :cond_87
    return v5

    :pswitch_data_88
    .packed-switch 0x1
        :pswitch_74
        :pswitch_60
        :pswitch_5f
        :pswitch_4b
        :pswitch_37
        :pswitch_5f
        :pswitch_23
        :pswitch_f
    .end packed-switch
.end method

.method public cancel()V
    .registers 2

    const/4 v0, 0x0

    .line 448
    iput v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    .line 449
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasBase:Z

    .line 450
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasPrev:Z

    .line 451
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasStillRef:Z

    return-void
.end method

.method public getResult()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;
    .registers 1

    .line 384
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->result:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    return-object p0
.end method

.method public getStage()I
    .registers 1

    .line 383
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    return p0
.end method

.method public getStepPeakDeg()F
    .registers 3

    .line 392
    iget v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3a

    const/4 v1, 0x2

    if-eq v0, v1, :cond_33

    const/4 v1, 0x4

    if-eq v0, v1, :cond_2c

    const/4 v1, 0x5

    if-eq v0, v1, :cond_25

    const/4 v1, 0x7

    if-eq v0, v1, :cond_1e

    const/16 v1, 0x8

    if-eq v0, v1, :cond_17

    const/4 p0, 0x0

    return p0

    .line 398
    :cond_17
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result p0

    return p0

    .line 397
    :cond_1e
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result p0

    return p0

    .line 396
    :cond_25
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result p0

    return p0

    .line 395
    :cond_2c
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result p0

    return p0

    .line 394
    :cond_33
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getNegPeakDeg()F

    move-result p0

    return p0

    .line 393
    :cond_3a
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->getPosPeakDeg()F

    move-result p0

    return p0
.end method

.method public getStepProgress()F
    .registers 5

    .line 418
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStepTargetDeg()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    const/high16 v3, 0x3f800000    # 1.0f

    if-lez v2, :cond_15

    .line 419
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStepPeakDeg()F

    move-result p0

    div-float/2addr p0, v0

    invoke-static {p0, v1, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    return p0

    .line 420
    :cond_15
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/4 v0, 0x6

    if-eq p0, v0, :cond_23

    const/16 v0, 0x9

    if-ne p0, v0, :cond_22

    goto :goto_23

    :cond_22
    return v1

    :cond_23
    :goto_23
    return v3
.end method

.method public getStepTargetDeg()F
    .registers 2

    .line 405
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x5

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x7

    if-eq p0, v0, :cond_17

    const/16 v0, 0x8

    if-eq p0, v0, :cond_17

    const/4 p0, 0x0

    return p0

    :cond_17
    const/high16 p0, 0x41800000    # 16.0f

    return p0

    :cond_1a
    const/high16 p0, 0x41a00000    # 20.0f

    return p0

    :cond_1d
    const/high16 p0, 0x41d00000    # 26.0f

    return p0
.end method

.method public isRunning()Z
    .registers 3

    .line 387
    iget p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v0, 0x1

    if-lt p0, v0, :cond_a

    const/16 v1, 0x8

    if-gt p0, v1, :cond_a

    return v0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public onSample([FJ)Z
    .registers 14

    .line 506
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->isRunning()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 507
    :cond_8
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasPrev:Z

    const/4 v2, 0x4

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    invoke-static {v0, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->angleBetween([F[F)F

    move-result v0

    sget v3, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->JUMP_GUARD_RAD:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1f

    .line 508
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    invoke-static {p1, v1, p0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return v1

    .line 511
    :cond_1f
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qPrev:[F

    invoke-static {p1, v1, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v0, 0x1

    .line 512
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasPrev:Z

    .line 514
    iget v3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    const/4 v4, 0x7

    const/4 v5, 0x3

    if-eq v3, v5, :cond_c2

    const/4 v6, 0x6

    if-ne v3, v6, :cond_32

    goto/16 :goto_c2

    :cond_32
    if-ne v3, v0, :cond_3f

    .line 520
    iget-wide v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stageStartMs:J

    sub-long v5, p2, v5

    const-wide/16 v7, 0x104

    cmp-long v3, v5, v7

    if-gez v3, :cond_3f

    return v1

    .line 523
    :cond_3f
    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasBase:Z

    if-nez v3, :cond_4b

    .line 524
    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qBase:[F

    invoke-static {p1, v1, p2, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 525
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->hasBase:Z

    return v1

    .line 529
    :cond_4b
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qBase:[F

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qDelta:[F

    invoke-static {v3, p1, v5}, Lorg/lunaris/dolby/headtrack/QuatMath;->relative([F[F[F)V

    .line 530
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->qDelta:[F

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rotVec:[F

    invoke-static {p1, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->toAxisAngleVec([F[F)V

    .line 532
    iget p1, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->stage:I

    if-eq p1, v0, :cond_b4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_a6

    if-eq p1, v2, :cond_98

    const/4 v0, 0x5

    if-eq p1, v0, :cond_8a

    if-eq p1, v4, :cond_7b

    const/16 v0, 0x8

    if-eq p1, v0, :cond_6c

    return v1

    .line 544
    :cond_6c
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/16 v8, 0x9

    const/4 v9, 0x1

    const/4 v4, 0x1

    const/high16 v5, 0x41800000    # 16.0f

    move-object v2, p0

    move-wide v6, p2

    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_7b
    move-object v0, p0

    move-wide v4, p2

    .line 542
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x41800000    # 16.0f

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_8a
    move-object v0, p0

    move-wide v4, p2

    .line 540
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/4 v6, 0x6

    const/4 v7, 0x1

    const/4 v2, 0x1

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_98
    move-object v0, p0

    move-wide v4, p2

    .line 538
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_a6
    move-object v0, p0

    move-wide v4, p2

    .line 536
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/4 v6, 0x3

    const/4 v7, 0x1

    const/4 v2, 0x1

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_b4
    move-object v0, p0

    move-wide v4, p2

    .line 534
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/high16 v3, 0x41d00000    # 26.0f

    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleHalfStep(Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;ZFJIZ)Z

    move-result p0

    return p0

    :cond_c2
    :goto_c2
    move-object v0, p0

    move-wide v6, p2

    if-ne v3, v5, :cond_c7

    goto :goto_c8

    :cond_c7
    move v2, v4

    .line 515
    :goto_c8
    invoke-direct {v0, p1, v6, v7, v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->handleReturn([FJI)Z

    move-result p0

    return p0
.end method

.method public start(J)V
    .registers 4

    .line 440
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->yawAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->reset()V

    .line 441
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->pitchAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->reset()V

    .line 442
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->rollAcc:Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$AxisAccumulator;->reset()V

    const/4 v0, 0x0

    .line 443
    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->result:Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    const/4 v0, 0x1

    .line 444
    invoke-direct {p0, v0, p1, p2, v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->enterStage(IJZ)V

    return-void
.end method
