.class final Lorg/lunaris/dolby/fix/PagerFeel$Strict;
.super Ljava/lang/Object;
.source "PagerFeel.java"

# interfaces
.implements Landroidx/compose/ui/platform/ViewConfiguration;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/fix/PagerFeel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Strict"
.end annotation


# instance fields
.field private final base:Landroidx/compose/ui/platform/ViewConfiguration;


# direct methods
.method constructor <init>(Landroidx/compose/ui/platform/ViewConfiguration;)V
    .registers 2

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 118
    iput-object p1, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    return-void
.end method


# virtual methods
.method public getDoubleTapMinTimeMillis()J
    .registers 3

    .line 123
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getDoubleTapMinTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getDoubleTapTimeoutMillis()J
    .registers 3

    .line 122
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getDoubleTapTimeoutMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getHandwritingGestureLineMargin()F
    .registers 1

    .line 126
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getHandwritingGestureLineMargin()F

    move-result p0

    return p0
.end method

.method public getHandwritingSlop()F
    .registers 1

    .line 125
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getHandwritingSlop()F

    move-result p0

    return p0
.end method

.method public getLongPressTimeoutMillis()J
    .registers 3

    .line 121
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getLongPressTimeoutMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public getMaximumFlingVelocity()F
    .registers 1

    .line 127
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getMaximumFlingVelocity()F

    move-result p0

    return p0
.end method

.method public getMinimumFlingVelocity()F
    .registers 1

    .line 128
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getMinimumFlingVelocity()F

    move-result p0

    return p0
.end method

.method public getTouchSlop()F
    .registers 2

    .line 124
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Strict;->base:Landroidx/compose/ui/platform/ViewConfiguration;

    invoke-interface {p0}, Landroidx/compose/ui/platform/ViewConfiguration;->getTouchSlop()F

    move-result p0

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p0, v0

    return p0
.end method
