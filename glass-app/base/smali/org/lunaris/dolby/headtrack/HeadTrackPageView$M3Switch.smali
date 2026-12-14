.class final Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;
.super Landroid/view/View;
.source "HeadTrackPageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "M3Switch"
.end annotation


# instance fields
.field private checked:Z

.field private colOffThumb:I

.field private colOffTrack:I

.field private colOnThumb:I

.field private colOnTrack:I

.field private colOutline:I

.field private frac:F

.field private listener:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1497
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1489
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 1490
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    const/4 p1, 0x0

    .line 1491
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    const p1, -0xb8a26e

    .line 1492
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnTrack:I

    const/4 p1, -0x1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnThumb:I

    const p1, -0x1d1b14

    .line 1493
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffTrack:I

    const p1, -0x8b8881

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffThumb:I

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOutline:I

    .line 1498
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setClickable(Z)V

    .line 1499
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setFocusable(Z)V

    .line 1500
    new-instance p1, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static blend(IIF)I
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1579
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 1580
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    add-float/2addr v3, v2

    float-to-int v3, v3

    .line 1581
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    add-float/2addr p0, v2

    float-to-int p0, p0

    .line 1578
    invoke-static {v1, v3, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method


# virtual methods
.method synthetic lambda$new$0$org-lunaris-dolby-headtrack-HeadTrackPageView$M3Switch(Landroid/view/View;)V
    .registers 2

    .line 1500
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->toggle()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    move-object/from16 v0, p0

    .line 1526
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpg-float v4, v1, v3

    if-lez v4, :cond_17f

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_17

    goto/16 :goto_17f

    .line 1528
    :cond_17
    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v4, :cond_1e

    move v3, v5

    .line 1529
    :cond_1e
    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    sub-float/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v6, 0x3c23d70a    # 0.01f

    cmpl-float v4, v4, v6

    if-lez v4, :cond_3a

    .line 1530
    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    sub-float/2addr v3, v4

    const v6, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v6

    add-float/2addr v4, v3

    iput v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    .line 1531
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->postInvalidateOnAnimation()V

    goto :goto_3c

    .line 1533
    :cond_3a
    iput v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    :goto_3c
    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v11, v2, v3

    const v4, 0x3d6147ae    # 0.055f

    mul-float/2addr v4, v2

    const/high16 v14, 0x40000000    # 2.0f

    .line 1536
    invoke-static {v14, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1539
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1540
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    iget v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffTrack:I

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnTrack:I

    iget v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    invoke-static {v7, v8, v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->blend(IIF)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v7, v4, v3

    sub-float v9, v1, v7

    sub-float v10, v2, v7

    .line 1541
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move v8, v7

    move v12, v11

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1542
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    const v8, 0x3f7d70a4    # 0.99f

    cmpg-float v6, v6, v8

    if-gez v6, :cond_a0

    .line 1543
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1544
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1545
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOutline:I

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    sub-float v8, v5, v8

    const/high16 v12, 0x433e0000    # 190.0f

    mul-float/2addr v8, v12

    float-to-int v8, v8

    invoke-static {v6, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$smwithAlpha(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 1546
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move v8, v7

    move v12, v11

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_a0
    const v4, 0x3e0f5c29    # 0.14f

    mul-float/2addr v4, v2

    const v6, 0x3e9eb852    # 0.31f

    mul-float/2addr v6, v2

    const v7, 0x3d8f5c29    # 0.07f

    mul-float/2addr v7, v2

    .line 1551
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    const v7, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v7

    add-float/2addr v4, v2

    mul-float v2, v4, v14

    sub-float/2addr v1, v2

    mul-float/2addr v8, v1

    add-float/2addr v4, v8

    .line 1554
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1555
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffThumb:I

    iget v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnThumb:I

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    invoke-static {v2, v7, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->blend(IIF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1556
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    invoke-virtual {v15, v4, v11, v6, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1559
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1560
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1561
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 1562
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    const v2, 0x3e428f5c    # 0.19f

    mul-float/2addr v2, v6

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, v1

    .line 1564
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    cmpl-float v2, v1, v3

    if-ltz v2, :cond_14a

    .line 1565
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    iget v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnTrack:I

    sub-float/2addr v1, v3

    mul-float/2addr v1, v14

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {v7, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$smwithAlpha(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr v1, v6

    sub-float v16, v4, v1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v6

    add-float v17, v11, v1

    const v1, 0x3e19999a    # 0.15f

    mul-float/2addr v1, v6

    sub-float v18, v4, v1

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr v1, v6

    add-float v19, v11, v1

    .line 1566
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move-object/from16 v20, v1

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v18

    move/from16 v17, v19

    mul-float/2addr v5, v6

    add-float v18, v4, v5

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v6, v1

    sub-float v19, v11, v6

    .line 1567
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    move-object/from16 v20, v0

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void

    .line 1569
    :cond_14a
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffTrack:I

    sub-float/2addr v3, v1

    mul-float/2addr v3, v14

    const/high16 v1, 0x436b0000    # 235.0f

    mul-float/2addr v3, v1

    float-to-int v1, v3

    invoke-static {v5, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$smwithAlpha(II)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v6, v1

    sub-float v16, v4, v6

    sub-float v17, v11, v6

    add-float v18, v4, v6

    add-float v19, v11, v6

    .line 1571
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move-object/from16 v15, p1

    move-object/from16 v20, v1

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1572
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->p:Landroid/graphics/Paint;

    move/from16 v15, v18

    move/from16 v18, v16

    move/from16 v16, v15

    move-object/from16 v15, p1

    move-object/from16 v20, v0

    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_17f
    :goto_17f
    return-void
.end method

.method setChecked(Z)V
    .registers 3

    .line 1506
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 1507
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    if-eqz p1, :cond_c

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    .line 1508
    :goto_d
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F

    .line 1509
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->invalidate()V

    return-void
.end method

.method setColors(IIIII)V
    .registers 6

    .line 1519
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnTrack:I

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOnThumb:I

    .line 1520
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffTrack:I

    iput p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOffThumb:I

    iput p5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->colOutline:I

    .line 1521
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->invalidate()V

    return-void
.end method

.method setOnCheckedChangeListener(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)V
    .registers 2

    .line 1503
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->listener:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;

    return-void
.end method

.method toggle()V
    .registers 3

    .line 1513
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z

    .line 1514
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->listener:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;

    if-eqz v1, :cond_d

    invoke-interface {v1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;->onChanged(Z)V

    .line 1515
    :cond_d
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->postInvalidateOnAnimation()V

    return-void
.end method
