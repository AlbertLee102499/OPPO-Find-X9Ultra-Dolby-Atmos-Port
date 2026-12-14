.class final Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;
.super Landroid/view/View;
.source "HeadTrackPageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "YawGaugeView"
.end annotation


# instance fields
.field private accentCol:I

.field private final p:Landroid/graphics/Paint;

.field private tickCol:I

.field private trackCol:I

.field private yawDeg:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1391
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1387
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 1388
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->yawDeg:F

    const p1, -0xcccac3

    .line 1389
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->trackCol:I

    const p1, -0x553801

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->accentCol:I

    const p1, -0xaaa7a0

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->tickCol:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 20

    move-object/from16 v0, p0

    .line 1405
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_a4

    cmpg-float v3, v2, v3

    if-gtz v3, :cond_17

    goto/16 :goto_a4

    :cond_17
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v5, v2, v3

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v4, v2

    const/high16 v6, 0x40800000    # 4.0f

    .line 1409
    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 1411
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1412
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->trackCol:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v4, v9, v3

    sub-float v6, v5, v4

    sub-float v7, v1, v5

    add-float v8, v5, v4

    .line 1413
    iget-object v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    move v10, v9

    move-object/from16 v4, p1

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    mul-float/2addr v1, v3

    .line 1417
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->tickCol:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v13, v1, v3

    const v4, 0x3f933333    # 1.15f

    mul-float/2addr v4, v9

    sub-float v14, v5, v4

    add-float v15, v1, v3

    add-float v16, v5, v4

    .line 1418
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    move-object/from16 v12, p1

    move-object/from16 v17, v4

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1421
    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->yawDeg:F

    neg-float v4, v4

    const/high16 v7, 0x42b40000    # 90.0f

    div-float/2addr v4, v7

    const/high16 v7, -0x40800000    # -1.0f

    invoke-static {v4, v7, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v3

    sub-float v4, v1, v5

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    .line 1423
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    iget v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->accentCol:I

    const/16 v10, 0x96

    invoke-static {v7, v10}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$smwithAlpha(II)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/graphics/Paint;->setColor(I)V

    move v11, v8

    .line 1424
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v10

    iget-object v14, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    move v13, v9

    move-object/from16 v7, p1

    move v12, v9

    move v9, v6

    invoke-virtual/range {v7 .. v14}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1426
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->accentCol:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v1

    .line 1427
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->p:Landroid/graphics/Paint;

    move-object/from16 v4, p1

    invoke-virtual {v4, v3, v5, v2, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_a4
    :goto_a4
    return-void
.end method

.method setColors(III)V
    .registers 4

    .line 1394
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->trackCol:I

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->accentCol:I

    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->tickCol:I

    .line 1395
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->invalidate()V

    return-void
.end method

.method setYaw(F)V
    .registers 2

    .line 1399
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->yawDeg:F

    .line 1400
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->invalidate()V

    return-void
.end method
