.class final Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;
.super Landroid/view/View;
.source "HeadTrackPageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CircleIconButton"
.end annotation


# static fields
.field static final ICON_CAMERA:I = 0x1

.field static final ICON_RECENTER:I


# instance fields
.field private iconColor:I

.field private final kind:I

.field private final p:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 1440
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1436
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    const/4 v1, -0x1

    .line 1437
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->iconColor:I

    .line 1441
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->kind:I

    .line 1442
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setClickable(Z)V

    .line 1443
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setFocusable(Z)V

    .line 1444
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1445
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 1446
    sget-object p0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, p0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 1461
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v2, v4

    mul-float v7, v3, v4

    .line 1463
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3e75c28f    # 0.24f

    mul-float v8, v2, v3

    .line 1464
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->iconColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1465
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v3, v8

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1467
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->kind:I

    const v9, 0x3e6147ae    # 0.22f

    if-nez v2, :cond_89

    .line 1468
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v8

    .line 1469
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v2, 0x3f933333    # 1.15f

    mul-float v10, v8, v2

    sub-float v3, v7, v10

    const v2, 0x3f051eb8    # 0.52f

    mul-float v11, v8, v2

    move v2, v5

    sub-float v5, v7, v11

    .line 1470
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    move v4, v2

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v7, v11

    add-float v5, v7, v10

    .line 1471
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v12, v2

    sub-float v2, v12, v10

    sub-float v4, v12, v11

    .line 1472
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    move v5, v7

    move v3, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, v12, v11

    add-float v4, v12, v10

    .line 1473
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 1474
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float/2addr v8, v9

    .line 1475
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v12, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_89
    move v12, v5

    .line 1478
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v2, 0x3f866666    # 1.05f

    mul-float v10, v8, v2

    sub-float v2, v12, v10

    const v3, 0x3ef5c28f    # 0.48f

    mul-float v11, v8, v3

    sub-float v3, v7, v11

    add-float v4, v12, v10

    add-float v5, v7, v11

    .line 1479
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    sub-float v2, v12, v11

    sub-float v3, v7, v10

    add-float v4, v12, v11

    add-float v5, v7, v10

    .line 1480
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    .line 1481
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    mul-float/2addr v8, v9

    .line 1482
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v12, v7, v8, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method setColors(III)V
    .registers 5

    .line 1450
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->iconColor:I

    .line 1451
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v0, 0x1

    .line 1452
    invoke-virtual {p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1453
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1454
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const/16 v0, 0x60

    .line 1455
    invoke-static {p3, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->-$$Nest$smwithAlpha(II)I

    move-result p3

    invoke-static {p3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p3

    invoke-direct {p1, p3, p2, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1454
    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1456
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->invalidate()V

    return-void
.end method
