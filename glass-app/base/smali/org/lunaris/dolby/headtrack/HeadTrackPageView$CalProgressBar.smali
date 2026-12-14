.class final Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;
.super Landroid/view/View;
.source "HeadTrackPageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CalProgressBar"
.end annotation


# instance fields
.field private fillCol:I

.field private final p:Landroid/graphics/Paint;

.field private progress:F

.field private trackCol:I


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1354
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1350
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 1351
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->progress:F

    const p1, -0xcccac3

    .line 1352
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->trackCol:I

    const p1, -0x553801

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->fillCol:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 15

    .line 1371
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->getHeight()I

    move-result v0

    int-to-float v5, v0

    const/4 v0, 0x0

    cmpg-float v1, v4, v0

    if-lez v1, :cond_53

    cmpg-float v0, v5, v0

    if-gtz v0, :cond_14

    goto :goto_53

    :cond_14
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v6, v5, v0

    .line 1374
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1375
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->trackCol:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    .line 1376
    iget-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move v7, v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 1377
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->progress:F

    const v0, 0x3ba3d70a    # 0.005f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_53

    mul-float/2addr p1, v4

    .line 1378
    invoke-static {v5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 1379
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->fillCol:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1380
    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iget-object v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->p:Landroid/graphics/Paint;

    move v10, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v11, v10

    move v9, v5

    move-object v5, v1

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_53
    :goto_53
    return-void
.end method

.method setColors(II)V
    .registers 3

    .line 1357
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->trackCol:I

    .line 1358
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->fillCol:I

    .line 1359
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->invalidate()V

    return-void
.end method

.method setProgress(F)V
    .registers 4

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1363
    invoke-static {p1, v0, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p1

    .line 1364
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->progress:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3b03126f    # 0.002f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_17

    return-void

    .line 1365
    :cond_17
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->progress:F

    .line 1366
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->invalidate()V

    return-void
.end method
