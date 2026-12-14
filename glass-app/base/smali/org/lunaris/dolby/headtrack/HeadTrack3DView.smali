.class public final Lorg/lunaris/dolby/headtrack/HeadTrack3DView;
.super Landroid/view/View;
.source "HeadTrack3DView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;
    }
.end annotation


# static fields
.field public static final CAM_FRONT_CENTER:I = 0x0

.field public static final CAM_STAGE_BACK:I = 0x1

.field public static final CAM_TOP_RADAR:I = 0x2

.field private static final DEMO_RESUME_MS:J = 0x578L

.field private static final INNER_DOTS:I = 0xf0

.field private static final LUT_STEPS:I = 0x9

.field private static final OUTER_DOTS:I = 0xb4

.field private static final R_INNER:F = 1.64f

.field private static final R_OUTER:F = 1.98f

.field private static final TOTAL_DOTS:I = 0x1a4


# instance fields
.field private active:Z

.field private audioPlaying:Z

.field private autoDemo:Z

.field private final backTri:[I

.field private final backZ:[F

.field private final badgePaint:Landroid/graphics/Paint;

.field private final badgeRect:Landroid/graphics/RectF;

.field private bgGlow:Landroid/graphics/RadialGradient;

.field private cachedH:I

.field private cachedW:I

.field private final camMat:[F

.field private cameraPreset:I

.field private cfCoreWhite:Landroid/graphics/PorterDuffColorFilter;

.field private cfRest:Landroid/graphics/PorterDuffColorFilter;

.field private colBg:I

.field private colOnPrimary:I

.field private colOnSurface:I

.field private colOnSurfaceVariant:I

.field private colOutline:I

.field private colPrimary:I

.field private colPrimaryContainer:I

.field private colSurfaceHighest:I

.field private colTertiary:I

.field private curCamPitch:F

.field private curCamYaw:F

.field private final curEulerDeg:[F

.field private currentMask:J

.field private darkTheme:Z

.field private demoNeedsResync:Z

.field private demoStartMs:J

.field private final dotAccent:[I

.field private final dotCZ:[F

.field private final dotEnergy:[F

.field private final dotOrder:[I

.field private final dotOuter:[Z

.field private final dotSX:[F

.field private final dotSY:[F

.field private final dotUX:[F

.field private final dotUY:[F

.field private final dotUZ:[F

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final drawColors:[I

.field private final drawVerts:[F

.field private final dsA:[F

.field private final dsB:[F

.field private final dsQ:[F

.field private final fillPaint:Landroid/graphics/Paint;

.field private final frontTri:[I

.field private final frontZ:[F

.field private final glowPaint:Landroid/graphics/Paint;

.field private headLockedView:Z

.field private final headMat:[F

.field private final headQ:[F

.field private final headToStageMat:[F

.field private final labelPaint:Landroid/graphics/Paint;

.field private lastPitchSign:F

.field private lastSpCount:I

.field private lastTapMs:J

.field private lastX:F

.field private lastY:F

.field private lastYawSign:F

.field private listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

.field private lockActive:Z

.field private lockPitch:F

.field private lockYaw:F

.field private final lutBed:[Landroid/graphics/PorterDuffColorFilter;

.field private final lutHeight:[Landroid/graphics/PorterDuffColorFilter;

.field private manualHoldUntilMs:J

.field private maxSpLevel:F

.field private final mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

.field private final meshPaint:Landroid/graphics/Paint;

.field private final pTmp:[F

.field private final renderQ:[F

.field private final ringPaint:Landroid/graphics/Paint;

.field private selectedSpeakerBit:J

.field private simMode:Z

.field private simPitch:F

.field private simRoll:F

.field private simYaw:F

.field private final spBadgeB:[F

.field private final spBadgeL:[F

.field private final spBadgeR:[F

.field private final spBadgeT:[F

.field private final spCamZ:[F

.field private final spHitB:[F

.field private final spHitL:[F

.field private final spHitR:[F

.field private final spHitT:[F

.field private final spLevel:[F

.field private final spOrder:[I

.field private final spScrX:[F

.field private final spScrY:[F

.field private final spTextSize:[F

.field private speakers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;",
            ">;"
        }
    .end annotation
.end field

.field private final spriteBokeh:Landroid/graphics/Bitmap;

.field private final spriteDot:Landroid/graphics/Bitmap;

.field private final spritePaint:Landroid/graphics/Paint;

.field private final stageMat:[F

.field private final ticker:Ljava/lang/Runnable;

.field private final tmpQ:[F

.field private final tmpRect:Landroid/graphics/RectF;

.field private userCamPitchOff:F

.field private userCamYawOff:F

.field private final vBackColor:[I

.field private final vCamX:[F

.field private final vCamY:[F

.field private final vCamZ:[F

.field private final vFrontColor:[I

.field private final vScrX:[F

.field private final vScrY:[F


# direct methods
.method static bridge synthetic -$$Nest$fgetactive(Lorg/lunaris/dolby/headtrack/HeadTrack3DView;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->active:Z

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 16

    .line 162
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-static {}, Lorg/lunaris/dolby/headtrack/HeadMesh;->create()Lorg/lunaris/dolby/headtrack/HeadMesh;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    .line 42
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->meshPaint:Landroid/graphics/Paint;

    .line 43
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    .line 44
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->fillPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    .line 46
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    .line 47
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    .line 48
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->glowPaint:Landroid/graphics/Paint;

    .line 49
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    .line 50
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    const/16 v6, 0x1a4

    .line 66
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUX:[F

    .line 67
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUY:[F

    .line 68
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUZ:[F

    .line 69
    new-array v7, v6, [Z

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOuter:[Z

    .line 70
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    .line 71
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    .line 72
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotCZ:[F

    .line 73
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotEnergy:[F

    .line 74
    new-array v7, v6, [I

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotAccent:[I

    .line 75
    new-array v6, v6, [I

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOrder:[I

    const/4 v6, 0x4

    .line 78
    new-array v7, v6, [F

    fill-array-data v7, :array_1de

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    .line 79
    new-array v7, v6, [F

    fill-array-data v7, :array_1ea

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->renderQ:[F

    const/16 v7, 0x9

    .line 80
    new-array v8, v7, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headMat:[F

    .line 81
    new-array v8, v7, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->stageMat:[F

    .line 82
    new-array v8, v7, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    .line 83
    new-array v8, v7, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    .line 84
    new-array v8, v6, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    const/4 v8, 0x0

    .line 86
    iput v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cameraPreset:I

    const/high16 v9, 0x43340000    # 180.0f

    .line 87
    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamYaw:F

    const/high16 v9, 0x41000000    # 8.0f

    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamPitch:F

    const/4 v9, 0x0

    .line 88
    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    .line 89
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headLockedView:Z

    .line 90
    iput-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    .line 91
    iput-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    .line 92
    iput-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->audioPlaying:Z

    .line 93
    iput-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->active:Z

    .line 94
    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    const-wide/16 v10, 0x0

    .line 95
    iput-wide v10, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoStartMs:J

    .line 98
    invoke-static {v10, v11}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->fromMask(J)Ljava/util/List;

    move-result-object v12

    iput-object v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    const/16 v12, 0x14

    .line 99
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    .line 100
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrY:[F

    .line 101
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    .line 102
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spLevel:[F

    .line 103
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitL:[F

    .line 104
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitT:[F

    .line 105
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitR:[F

    .line 106
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitB:[F

    .line 108
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeL:[F

    .line 109
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeT:[F

    .line 110
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeR:[F

    .line 111
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeB:[F

    .line 112
    new-array v13, v12, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spTextSize:[F

    .line 113
    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->maxSpLevel:F

    .line 114
    new-array v13, v3, [F

    iput-object v13, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curEulerDeg:[F

    .line 115
    new-array v12, v12, [I

    iput-object v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    .line 116
    iput v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastSpCount:I

    .line 117
    iput-wide v10, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    const v12, -0xe1e0dc

    .line 120
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    const v12, -0x553801

    .line 121
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    const v12, -0xf5cfa1

    .line 122
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnPrimary:I

    const v12, -0xd7b889

    .line 123
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimaryContainer:I

    const v12, -0x224320

    .line 124
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    const v12, -0xcac9c4

    .line 125
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colSurfaceHighest:I

    const v12, -0x1c1d1a

    .line 126
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurface:I

    const v12, -0x3b3930

    .line 127
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurfaceVariant:I

    const v12, -0xbbb8b1

    .line 128
    iput v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOutline:I

    .line 129
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    .line 134
    new-array v12, v7, [Landroid/graphics/PorterDuffColorFilter;

    iput-object v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutBed:[Landroid/graphics/PorterDuffColorFilter;

    .line 135
    new-array v12, v7, [Landroid/graphics/PorterDuffColorFilter;

    iput-object v12, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutHeight:[Landroid/graphics/PorterDuffColorFilter;

    .line 145
    iput-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    .line 146
    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    iput v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    .line 149
    iput-wide v10, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->manualHoldUntilMs:J

    .line 150
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    .line 151
    new-array v8, v3, [F

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    .line 153
    new-instance v8, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;

    invoke-direct {v8, p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$1;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrack3DView;)V

    iput-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ticker:Ljava/lang/Runnable;

    const-wide/16 v8, -0x1

    .line 385
    iput-wide v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->currentMask:J

    .line 1248
    new-array v6, v6, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsQ:[F

    .line 1249
    new-array v6, v7, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsA:[F

    .line 1250
    new-array v6, v7, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsB:[F

    const/high16 v6, -0x40800000    # -1.0f

    .line 1251
    iput v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastYawSign:F

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastPitchSign:F

    .line 163
    iget v6, p1, Lorg/lunaris/dolby/headtrack/HeadMesh;->vertexCount:I

    .line 164
    iget p1, p1, Lorg/lunaris/dolby/headtrack/HeadMesh;->triCount:I

    .line 165
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamX:[F

    .line 166
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamY:[F

    .line 167
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamZ:[F

    .line 168
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrX:[F

    .line 169
    new-array v7, v6, [F

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrY:[F

    .line 170
    new-array v7, v6, [I

    iput-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    .line 171
    new-array v6, v6, [I

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    .line 172
    new-array v6, p1, [I

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontTri:[I

    .line 173
    new-array v6, p1, [I

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backTri:[I

    .line 174
    new-array v6, p1, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontZ:[F

    .line 175
    new-array v6, p1, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backZ:[F

    mul-int/lit8 v6, p1, 0x6

    .line 176
    new-array v6, v6, [F

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawVerts:[F

    mul-int/2addr p1, v3

    .line 177
    new-array p1, p1, [I

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawColors:[I

    const/16 p1, 0x40

    .line 179
    invoke-static {p1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bakeGlowSprite(IZ)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteBokeh:Landroid/graphics/Bitmap;

    const/16 p1, 0x20

    .line 180
    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bakeDotSprite(I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteDot:Landroid/graphics/Bitmap;

    .line 181
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->buildDualFibonacciSphere()V

    .line 182
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->rebuildColorFilters()V

    .line 184
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 185
    sget-object p0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 186
    sget-object p0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, p0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 187
    sget-object p0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, p0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 188
    sget-object p0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v4, p0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 189
    sget-object p0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, p0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 190
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setFakeBoldText(Z)V

    return-void

    :array_1de
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data

    :array_1ea
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private static bakeDotSprite(I)Landroid/graphics/Bitmap;
    .registers 12

    .line 226
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    mul-int v0, p0, p0

    .line 227
    new-array v2, v0, [I

    int-to-float v0, p0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v0, v3

    const/high16 v4, 0x3fc00000    # 1.5f

    div-float/2addr v4, v0

    const/4 v5, 0x0

    move v6, v5

    :goto_13
    if-ge v6, p0, :cond_49

    move v7, v5

    :goto_16
    if-ge v7, p0, :cond_46

    int-to-float v8, v7

    add-float/2addr v8, v3

    sub-float/2addr v8, v0

    div-float/2addr v8, v0

    int-to-float v9, v6

    add-float/2addr v9, v3

    sub-float/2addr v9, v0

    div-float/2addr v9, v0

    mul-float/2addr v8, v8

    mul-float/2addr v9, v9

    add-float/2addr v8, v9

    float-to-double v8, v8

    .line 233
    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    double-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v8, v9, v8

    div-float/2addr v8, v4

    const/4 v10, 0x0

    .line 234
    invoke-static {v8, v10, v9}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v8

    mul-int v9, v6, p0

    add-int/2addr v9, v7

    const/high16 v10, 0x437f0000    # 255.0f

    mul-float/2addr v8, v10

    add-float/2addr v8, v3

    float-to-int v8, v8

    shl-int/lit8 v8, v8, 0x18

    const v10, 0xffffff

    or-int/2addr v8, v10

    .line 235
    aput v8, v2, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_16

    :cond_46
    add-int/lit8 v6, v6, 0x1

    goto :goto_13

    :cond_49
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move v7, p0

    move v8, p0

    move v4, p0

    .line 238
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v1
.end method

.method private static bakeGlowSprite(IZ)Landroid/graphics/Bitmap;
    .registers 19

    move/from16 v3, p0

    .line 194
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    mul-int v1, v3, v3

    .line 195
    new-array v1, v1, [I

    add-int/lit8 v2, v3, -0x1

    int-to-float v2, v2

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    const/4 v5, 0x0

    move v6, v5

    :goto_14
    if-ge v6, v3, :cond_a9

    int-to-float v7, v6

    sub-float/2addr v7, v2

    div-float/2addr v7, v2

    move v8, v5

    :goto_1a
    if-ge v8, v3, :cond_a3

    int-to-float v9, v8

    sub-float/2addr v9, v2

    div-float/2addr v9, v2

    mul-float/2addr v9, v9

    mul-float v10, v7, v7

    add-float/2addr v9, v10

    const/high16 v10, 0x3f800000    # 1.0f

    cmpl-float v11, v9, v10

    if-ltz v11, :cond_31

    mul-int v9, v6, v3

    add-int/2addr v9, v8

    .line 203
    aput v5, v1, v9

    move v9, v4

    move v11, v5

    goto :goto_9d

    :cond_31
    float-to-double v11, v9

    .line 206
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    double-to-float v11, v11

    if-eqz p1, :cond_51

    sub-float/2addr v10, v11

    neg-float v9, v9

    const v11, 0x40733333    # 3.8f

    mul-float/2addr v9, v11

    float-to-double v11, v9

    .line 210
    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    double-to-float v9, v11

    mul-float/2addr v9, v10

    mul-float/2addr v9, v10

    const v10, 0x3f70a3d7    # 0.94f

    mul-float/2addr v9, v10

    move/from16 v16, v9

    move v9, v4

    move/from16 v4, v16

    goto :goto_82

    :cond_51
    neg-float v9, v9

    const/high16 v12, 0x41680000    # 14.5f

    mul-float/2addr v12, v9

    float-to-double v12, v12

    .line 212
    invoke-static {v12, v13}, Ljava/lang/Math;->exp(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x408ccccd    # 4.4f

    mul-float/2addr v9, v13

    float-to-double v13, v9

    .line 213
    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v9, v13

    const v13, 0x3ed70a3d    # 0.42f

    mul-float/2addr v9, v13

    sub-float v11, v10, v11

    const/4 v13, 0x0

    .line 214
    invoke-static {v11, v13, v10}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v11

    add-float/2addr v12, v9

    float-to-double v14, v11

    move v9, v4

    const-wide v4, 0x3fe199999999999aL    # 0.55

    .line 215
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v12, v4

    invoke-static {v12, v13, v10}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v4

    :goto_82
    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v4, v5

    add-float/2addr v4, v9

    float-to-int v4, v4

    const/16 v5, 0xff

    .line 217
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/4 v11, 0x0

    invoke-static {v11, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int v5, v6, v3

    add-int/2addr v5, v8

    shl-int/lit8 v4, v4, 0x18

    const v10, 0xffffff

    or-int/2addr v4, v10

    .line 218
    aput v4, v1, v5

    :goto_9d
    add-int/lit8 v8, v8, 0x1

    move v4, v9

    move v5, v11

    goto/16 :goto_1a

    :cond_a3
    move v9, v4

    move v11, v5

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_14

    :cond_a9
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move/from16 v6, p0

    move/from16 v7, p0

    .line 221
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v0
.end method

.method private static blendColor(IIF)I
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1316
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

    .line 1317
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

    .line 1318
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

    .line 1319
    invoke-static {v1, v3, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static buildCameraMatrix(FF[F)V
    .registers 8

    neg-float p0, p0

    float-to-double v0, p0

    .line 1187
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    float-to-double p0, p1

    .line 1188
    invoke-static {p0, p1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p0

    .line 1189
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    .line 1190
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v1, v3

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/4 p1, 0x0

    .line 1191
    aput v2, p2, p1

    const/4 p1, 0x1

    const/4 v3, 0x0

    aput v3, p2, p1

    const/4 p1, 0x2

    aput v0, p2, p1

    const/4 p1, 0x3

    mul-float v3, p0, v0

    .line 1192
    aput v3, p2, p1

    const/4 p1, 0x4

    aput v1, p2, p1

    neg-float p1, p0

    mul-float/2addr p1, v2

    const/4 v3, 0x5

    aput p1, p2, v3

    neg-float p1, v1

    mul-float/2addr p1, v0

    const/4 v0, 0x6

    .line 1193
    aput p1, p2, v0

    const/4 p1, 0x7

    aput p0, p2, p1

    const/16 p0, 0x8

    mul-float/2addr v1, v2

    aput v1, p2, p0

    return-void
.end method

.method private buildDualFibonacciSphere()V
    .registers 21

    move-object/from16 v0, p0

    const-wide/high16 v1, 0x4014000000000000L    # 5.0

    .line 243
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    sub-double/2addr v3, v1

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v1

    const/4 v1, 0x0

    move v2, v1

    :goto_13
    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    const/16 v11, 0xf0

    const-wide/high16 v12, 0x3ff0000000000000L    # 1.0

    if-ge v2, v11, :cond_53

    int-to-double v14, v2

    add-double/2addr v7, v14

    mul-double/2addr v7, v9

    const-wide/high16 v9, 0x406e000000000000L    # 240.0

    div-double/2addr v7, v9

    sub-double v7, v12, v7

    mul-double v9, v7, v7

    sub-double/2addr v12, v9

    .line 246
    invoke-static {v5, v6, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    mul-double/2addr v14, v3

    .line 248
    iget-object v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUX:[F

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v10, v5

    double-to-float v10, v10

    aput v10, v9, v2

    .line 249
    iget-object v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUY:[F

    double-to-float v7, v7

    aput v7, v9, v2

    .line 250
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUZ:[F

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v8, v5

    double-to-float v5, v8

    aput v5, v7, v2

    .line 251
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOuter:[Z

    aput-boolean v1, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_53
    :goto_53
    const/16 v2, 0xb4

    if-ge v1, v2, :cond_a3

    add-int/lit16 v2, v1, 0xf0

    int-to-double v14, v1

    add-double v16, v14, v7

    mul-double v16, v16, v9

    const-wide v18, 0x4066800000000000L    # 180.0

    div-double v16, v16, v18

    sub-double v7, v12, v16

    mul-double v16, v7, v7

    sub-double v9, v12, v16

    .line 256
    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->max(DD)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v14, v3

    const-wide v16, 0x3ff2e147ae147ae1L    # 1.18

    add-double v14, v14, v16

    .line 258
    iget-object v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUX:[F

    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v5, v16, v9

    double-to-float v5, v5

    aput v5, v11, v2

    .line 259
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUY:[F

    double-to-float v6, v7

    aput v6, v5, v2

    .line 260
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUZ:[F

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v6, v9

    double-to-float v6, v6

    aput v6, v5, v2

    .line 261
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOuter:[Z

    const/4 v6, 0x1

    aput-boolean v6, v5, v2

    add-int/lit8 v1, v1, 0x1

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    goto :goto_53

    :cond_a3
    return-void
.end method

.method private static computeDirectionalSoundLevel(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;FFFFFZF)F
    .registers 26

    move-object/from16 v0, p0

    move/from16 v1, p4

    move/from16 v2, p3

    neg-float v2, v2

    const/high16 v3, -0x40800000    # -1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    .line 744
    invoke-static {v2, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    const/4 v3, 0x0

    .line 745
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    float-to-double v5, v5

    const-wide v7, 0x400ccccccccccccdL    # 3.6

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    double-to-float v5, v5

    .line 746
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v6

    float-to-double v6, v6

    const-wide v8, 0x4000cccccccccccdL    # 2.1

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3f5c28f6    # 0.86f

    if-eqz p6, :cond_4d

    const v9, 0x40333333    # 2.8f

    mul-float v9, v9, p7

    .line 749
    iget v10, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->azimuthDeg:F

    float-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    double-to-float v10, v10

    add-float/2addr v9, v10

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    double-to-float v9, v9

    const v10, 0x3e0f5c29    # 0.14f

    mul-float/2addr v9, v10

    add-float/2addr v9, v7

    goto :goto_50

    :cond_4d
    const v9, 0x3f47ae14    # 0.78f

    .line 752
    :goto_50
    iget-wide v10, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v12, 0x8

    cmp-long v10, v10, v12

    const/high16 v11, 0x3e800000    # 0.25f

    if-nez v10, :cond_86

    if-eqz p6, :cond_71

    const v0, 0x40466666    # 3.1f

    mul-float v0, v0, p7

    float-to-double v0, v0

    .line 753
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v4

    add-double/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v11, v0

    :cond_71
    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v6, v0

    const v0, 0x3e75c28f    # 0.24f

    add-float/2addr v6, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v11, v0

    add-float/2addr v11, v0

    mul-float/2addr v6, v11

    const v0, 0x3f6147ae    # 0.88f

    .line 754
    invoke-static {v6, v3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    return v0

    .line 757
    :cond_86
    iget-wide v12, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v14, 0x4

    cmp-long v10, v12, v14

    const v12, 0x3f70a3d7    # 0.94f

    const v13, 0x3dcccccd    # 0.1f

    if-eqz v10, :cond_14a

    iget-wide v14, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v16, 0x1

    cmp-long v10, v14, v16

    if-eqz v10, :cond_14a

    iget-wide v14, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    const-wide/16 v16, 0x2

    cmp-long v10, v14, v16

    if-nez v10, :cond_a6

    goto/16 :goto_14a

    .line 769
    :cond_a6
    iget v5, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    const v10, -0x42b33333    # -0.05f

    cmpg-float v5, v5, v10

    const/high16 v10, 0x42100000    # 36.0f

    const/high16 v14, 0x41600000    # 14.0f

    if-gez v5, :cond_be

    cmpl-float v5, v1, v3

    if-lez v5, :cond_be

    sub-float/2addr v1, v14

    div-float/2addr v1, v10

    .line 770
    invoke-static {v1, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    goto :goto_d4

    .line 771
    :cond_be
    iget v5, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    const v15, 0x3d4ccccd    # 0.05f

    cmpl-float v5, v5, v15

    if-lez v5, :cond_d3

    cmpg-float v5, v1, v3

    if-gez v5, :cond_d3

    neg-float v1, v1

    sub-float/2addr v1, v14

    div-float/2addr v1, v10

    .line 772
    invoke-static {v1, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    goto :goto_d4

    :cond_d3
    move v1, v3

    .line 775
    :goto_d4
    iget v5, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    cmpg-float v5, v5, v3

    if-gez v5, :cond_de

    move/from16 v5, p1

    neg-float v5, v5

    goto :goto_e0

    :cond_de
    move/from16 v5, p1

    :goto_e0
    invoke-static {v5, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v5

    float-to-double v14, v5

    move/from16 p2, v7

    const p3, 0x3f47ae14    # 0.78f

    const-wide/high16 v7, 0x3ff8000000000000L    # 1.5

    .line 776
    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    double-to-float v5, v7

    mul-float/2addr v5, v1

    .line 778
    iget v7, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    const/4 v8, 0x1

    if-ne v7, v8, :cond_132

    const/high16 v7, 0x41000000    # 8.0f

    sub-float v7, p5, v7

    const/high16 v8, 0x41e00000    # 28.0f

    div-float/2addr v7, v8

    .line 779
    invoke-static {v7, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v7

    .line 780
    iget v0, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    cmpl-float v0, v0, v13

    const v8, 0x3eb33333    # 0.35f

    if-lez v0, :cond_11a

    mul-float v5, v5, p3

    const v0, 0x3f266666    # 0.65f

    mul-float/2addr v8, v7

    add-float/2addr v8, v0

    mul-float/2addr v5, v8

    const v0, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v0

    mul-float/2addr v7, v1

    add-float/2addr v5, v7

    goto :goto_124

    :cond_11a
    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr v7, v0

    .line 783
    invoke-static {v8, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float v5, v7, v0

    :goto_124
    const v0, 0x3f6b851f    # 0.92f

    mul-float/2addr v6, v0

    .line 784
    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v9

    .line 785
    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    return v0

    .line 789
    :cond_132
    iget v0, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    cmpl-float v0, v0, v11

    if-lez v0, :cond_13b

    mul-float v5, v5, p2

    goto :goto_13f

    :cond_13b
    const v0, 0x3f428f5c    # 0.76f

    mul-float/2addr v5, v0

    :goto_13f
    mul-float/2addr v6, v12

    .line 791
    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v9

    .line 792
    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    return v0

    :cond_14a
    :goto_14a
    if-eqz p6, :cond_152

    .line 761
    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v0, v13

    goto :goto_153

    :cond_152
    move v0, v3

    :goto_153
    mul-float/2addr v5, v12

    add-float/2addr v0, v5

    mul-float/2addr v0, v9

    .line 762
    invoke-static {v0, v3, v4}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v0

    return v0
.end method

.method private static demoPhaseMs(F)J
    .registers 5

    const/high16 v0, 0x42a40000    # 82.0f

    div-float/2addr p0, v0

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1294
    invoke-static {p0, v0, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p0

    float-to-double v0, p0

    .line 1295
    invoke-static {v0, v1}, Ljava/lang/Math;->asin(D)D

    move-result-wide v0

    const-wide v2, 0x3fe70a3d70a3d70aL    # 0.72

    div-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0
.end method

.method private dotCrowdsBadge(FFFFF)Z
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    .line 896
    :goto_2
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastSpCount:I

    if-ge v1, v2, :cond_44

    .line 897
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeR:[F

    aget v2, v2, v1

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeL:[F

    aget v3, v3, v1

    cmpg-float v4, v2, v3

    if-gtz v4, :cond_13

    goto :goto_41

    .line 898
    :cond_13
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    aget v4, v4, v1

    const v5, 0x3eb33333    # 0.35f

    sub-float v5, p3, v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_21

    goto :goto_41

    :cond_21
    add-float v4, p4, p5

    sub-float/2addr v3, v4

    cmpl-float v3, p1, v3

    if-lez v3, :cond_41

    add-float/2addr v2, v4

    cmpg-float v2, p1, v2

    if-gez v2, :cond_41

    .line 900
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeT:[F

    aget v2, v2, v1

    sub-float/2addr v2, v4

    cmpl-float v2, p2, v2

    if-lez v2, :cond_41

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeB:[F

    aget v2, v2, v1

    add-float/2addr v2, v4

    cmpg-float v2, p2, v2

    if-gez v2, :cond_41

    const/4 p0, 0x1

    return p0

    :cond_41
    :goto_41
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_44
    return v0
.end method

.method private dragSign(Z)F
    .registers 20

    move-object/from16 v0, p0

    .line 1259
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iget v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsA:[F

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->objectMatrix(FFF[F)V

    .line 1260
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    const/4 v2, 0x6

    aget v3, v1, v2

    const/4 v4, 0x7

    aget v5, v1, v4

    const/16 v6, 0x8

    aget v1, v1, v6

    .line 1261
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsA:[F

    const/4 v8, 0x0

    aget v9, v7, v8

    mul-float/2addr v9, v3

    const/4 v10, 0x3

    aget v11, v7, v10

    mul-float/2addr v11, v5

    add-float/2addr v9, v11

    aget v11, v7, v2

    mul-float/2addr v11, v1

    add-float/2addr v9, v11

    const/4 v11, 0x1

    .line 1262
    aget v12, v7, v11

    mul-float/2addr v12, v3

    const/4 v13, 0x4

    aget v14, v7, v13

    mul-float/2addr v14, v5

    add-float/2addr v12, v14

    aget v14, v7, v4

    mul-float/2addr v14, v1

    add-float/2addr v12, v14

    const/4 v14, 0x2

    .line 1263
    aget v15, v7, v14

    mul-float/2addr v15, v3

    const/4 v3, 0x5

    aget v16, v7, v3

    mul-float v16, v16, v5

    add-float v15, v15, v16

    aget v5, v7, v6

    mul-float/2addr v5, v1

    add-float/2addr v15, v5

    .line 1265
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v7, 0x0

    if-eqz p1, :cond_4e

    move/from16 v16, v5

    goto :goto_50

    :cond_4e
    move/from16 v16, v7

    :goto_50
    add-float v1, v1, v16

    move/from16 v16, v2

    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    if-eqz p1, :cond_59

    move v5, v7

    :cond_59
    add-float/2addr v2, v5

    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    move/from16 v17, v3

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsB:[F

    invoke-direct {v0, v1, v2, v5, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->objectMatrix(FFF[F)V

    .line 1266
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsB:[F

    aget v2, v1, v8

    mul-float/2addr v2, v9

    aget v3, v1, v11

    mul-float/2addr v3, v12

    add-float/2addr v2, v3

    aget v3, v1, v14

    mul-float/2addr v3, v15

    add-float/2addr v2, v3

    .line 1267
    aget v3, v1, v10

    mul-float/2addr v3, v9

    aget v5, v1, v13

    mul-float/2addr v5, v12

    add-float/2addr v3, v5

    aget v5, v1, v17

    mul-float/2addr v5, v15

    add-float/2addr v3, v5

    .line 1268
    aget v5, v1, v16

    mul-float/2addr v5, v9

    aget v4, v1, v4

    mul-float/2addr v4, v12

    add-float/2addr v5, v4

    aget v1, v1, v6

    mul-float/2addr v1, v15

    add-float/2addr v5, v1

    if-eqz p1, :cond_96

    .line 1270
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    aget v4, v1, v8

    mul-float/2addr v4, v2

    aget v2, v1, v11

    mul-float/2addr v2, v3

    add-float/2addr v4, v2

    aget v1, v1, v14

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    goto :goto_a4

    .line 1271
    :cond_96
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    aget v4, v1, v10

    mul-float/2addr v4, v2

    aget v2, v1, v13

    mul-float/2addr v2, v3

    add-float/2addr v4, v2

    aget v1, v1, v17

    mul-float/2addr v1, v5

    add-float/2addr v4, v1

    neg-float v4, v4

    .line 1272
    :goto_a4
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3b83126f    # 0.004f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_b7

    if-eqz p1, :cond_b4

    iget v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastYawSign:F

    return v0

    :cond_b4
    iget v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastPitchSign:F

    return v0

    :cond_b7
    cmpl-float v1, v4, v7

    if-lez v1, :cond_be

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_c0

    :cond_be
    const/high16 v1, -0x40800000    # -1.0f

    :goto_c0
    if-eqz p1, :cond_c5

    .line 1274
    iput v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastYawSign:F

    return v1

    :cond_c5
    iput v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastPitchSign:F

    return v1
.end method

.method private drawFibonacciDotLayer(Landroid/graphics/Canvas;FZFFF)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    mul-float v7, p6, p6

    const/4 v1, 0x0

    move v8, v1

    :goto_8
    const/16 v1, 0x1a4

    if-ge v8, v1, :cond_1ca

    .line 805
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOrder:[I

    aget v9, v1, v8

    .line 806
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotCZ:[F

    aget v3, v1, v9

    const/4 v10, 0x0

    if-eqz p3, :cond_1d

    cmpl-float v1, v3, v10

    if-ltz v1, :cond_23

    goto/16 :goto_1c6

    :cond_1d
    cmpg-float v1, v3, v10

    if-gez v1, :cond_23

    goto/16 :goto_1c6

    .line 809
    :cond_23
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOuter:[Z

    aget-boolean v11, v1, v9

    .line 810
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotEnergy:[F

    aget v1, v1, v9

    .line 811
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotAccent:[I

    aget v12, v2, v9

    if-nez v12, :cond_33

    move v13, v10

    goto :goto_34

    :cond_33
    move v13, v1

    :goto_34
    const v1, 0x4015c290    # 2.3400002f

    add-float/2addr v1, v3

    const v2, 0x4095c290    # 4.6800003f

    div-float/2addr v1, v2

    const/high16 v14, 0x3f800000    # 1.0f

    .line 814
    invoke-static {v1, v10, v14}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    mul-float v2, v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v4, v1

    const/high16 v15, 0x40400000    # 3.0f

    sub-float v4, v15, v4

    mul-float/2addr v2, v4

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v4

    const v4, 0x3f3851ec    # 0.72f

    add-float/2addr v1, v4

    const v16, 0x40266666    # 2.6f

    if-nez v11, :cond_7c

    const v4, 0x3faccccd    # 1.35f

    mul-float v4, v4, p2

    mul-float/2addr v4, v1

    const v1, 0x4099999a    # 4.8f

    mul-float/2addr v1, v13

    mul-float v1, v1, p2

    add-float/2addr v4, v1

    .line 821
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v1, :cond_6e

    const v5, 0x3dcccccd    # 0.1f

    goto :goto_71

    :cond_6e
    const v5, 0x3df5c28f    # 0.12f

    :goto_71
    if-eqz v1, :cond_77

    const v1, 0x3f051eb8    # 0.52f

    goto :goto_79

    :cond_77
    const/high16 v1, 0x3f000000    # 0.5f

    :goto_79
    mul-float/2addr v1, v2

    add-float/2addr v5, v1

    goto :goto_97

    :cond_7c
    mul-float v4, p2, v16

    mul-float/2addr v4, v1

    const v1, 0x408ccccd    # 4.4f

    mul-float/2addr v1, v13

    mul-float v1, v1, p2

    add-float/2addr v4, v1

    .line 824
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v1, :cond_8e

    const v1, 0x3d4ccccd    # 0.05f

    goto :goto_91

    :cond_8e
    const v1, 0x3d75c28f    # 0.06f

    :goto_91
    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v2, v5

    add-float v5, v1, v2

    :goto_97
    move/from16 v17, v5

    .line 826
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    aget v1, v1, v9

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    aget v2, v2, v9

    const/high16 v5, 0x40800000    # 4.0f

    mul-float v5, v5, p2

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotCrowdsBadge(FFFFF)Z

    move-result v1

    if-eqz v1, :cond_ad

    goto/16 :goto_1c6

    :cond_ad
    if-eqz p3, :cond_c7

    .line 828
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    aget v1, v1, v9

    sub-float v1, v1, p4

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    aget v2, v2, v9

    sub-float v2, v2, p5

    mul-float/2addr v1, v1

    mul-float/2addr v2, v2

    add-float/2addr v1, v2

    cmpg-float v1, v1, v7

    if-gez v1, :cond_c7

    const v1, 0x3ecccccd    # 0.4f

    mul-float v17, v17, v1

    :cond_c7
    const v1, 0x3eb33333    # 0.35f

    .line 832
    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->maxSpLevel:F

    mul-float/2addr v2, v1

    mul-float/2addr v15, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v1, v14, v1

    mul-float/2addr v2, v1

    sub-float v1, v14, v2

    mul-float v17, v17, v1

    if-eqz v11, :cond_df

    const v1, 0x3f19999a    # 0.6f

    goto :goto_e2

    :cond_df
    const v1, 0x3f4ccccd    # 0.8f

    :goto_e2
    mul-float/2addr v1, v13

    add-float v1, v17, v1

    const v2, 0x3cf5c28f    # 0.03f

    const v3, 0x3f7ae148    # 0.98f

    .line 833
    invoke-static {v1, v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    const/4 v3, 0x0

    const/high16 v5, 0x437f0000    # 255.0f

    if-nez v11, :cond_14a

    const v15, 0x3e6147ae    # 0.22f

    cmpl-float v17, v13, v15

    if-lez v17, :cond_14a

    mul-float v16, v16, v4

    sub-float v15, v13, v15

    const v17, 0x3f47ae14    # 0.78f

    div-float v15, v15, v17

    mul-float/2addr v15, v1

    const p6, 0x3f0ccccd    # 0.55f

    .line 838
    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_110

    const v2, 0x3f333333    # 0.7f

    goto :goto_112

    :cond_110
    move/from16 v2, p6

    :goto_112
    mul-float/2addr v15, v2

    .line 839
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    invoke-direct {v0, v12, v14}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->energyFilter(IF)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v14

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 840
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    const/high16 v14, 0x3f400000    # 0.75f

    invoke-static {v15, v10, v14}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v14

    mul-float/2addr v14, v5

    float-to-int v14, v14

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 841
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v14, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    aget v14, v14, v9

    sub-float v15, v14, v16

    move/from16 v17, v5

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    aget v5, v5, v9

    sub-float v10, v5, v16

    add-float v14, v14, v16

    add-float v5, v5, v16

    invoke-virtual {v2, v15, v10, v14, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 842
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteBokeh:Landroid/graphics/Bitmap;

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v2, v3, v5, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_14f

    :cond_14a
    move/from16 v17, v5

    const p6, 0x3f0ccccd    # 0.55f

    .line 845
    :goto_14f
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    invoke-direct {v0, v12, v13}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->energyFilter(IF)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 846
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    mul-float v1, v1, v17

    float-to-int v1, v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 847
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    aget v2, v2, v9

    sub-float v5, v2, v4

    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    aget v10, v10, v9

    sub-float v12, v10, v4

    add-float/2addr v2, v4

    add-float/2addr v10, v4

    invoke-virtual {v1, v5, v12, v2, v10}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v11, :cond_178

    .line 848
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteBokeh:Landroid/graphics/Bitmap;

    goto :goto_17a

    :cond_178
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteDot:Landroid/graphics/Bitmap;

    :goto_17a
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v1, v3, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    if-nez v11, :cond_1c6

    if-nez p3, :cond_1c6

    cmpl-float v1, v13, p6

    if-lez v1, :cond_1c6

    const v1, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v1

    .line 853
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cfCoreWhite:Landroid/graphics/PorterDuffColorFilter;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 854
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    sub-float v13, v13, p6

    const v2, 0x400ccccd    # 2.2f

    mul-float/2addr v13, v2

    const v2, 0x3f59999a    # 0.85f

    const/4 v5, 0x0

    invoke-static {v13, v5, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    mul-float v2, v2, v17

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 855
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    aget v2, v2, v9

    sub-float v5, v2, v4

    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    aget v9, v10, v9

    sub-float v10, v9, v4

    add-float/2addr v2, v4

    add-float/2addr v9, v4

    invoke-virtual {v1, v5, v10, v2, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 856
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteDot:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1c6
    :goto_1c6
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_8

    :cond_1ca
    return-void
.end method

.method private drawFrostedOvalHeadWithTws(Landroid/graphics/Canvas;FFFF)V
    .registers 48

    move-object/from16 v0, p0

    .line 1038
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget v1, v1, Lorg/lunaris/dolby/headtrack/HeadMesh;->vertexCount:I

    .line 1039
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget-object v2, v2, Lorg/lunaris/dolby/headtrack/HeadMesh;->pos:[F

    .line 1040
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget-object v3, v3, Lorg/lunaris/dolby/headtrack/HeadMesh;->norm:[F

    .line 1041
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget-object v4, v4, Lorg/lunaris/dolby/headtrack/HeadMesh;->mat:[B

    .line 1043
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    const/4 v6, 0x0

    aget v7, v5, v6

    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headMat:[F

    aget v9, v8, v6

    mul-float v10, v7, v9

    const/4 v11, 0x1

    aget v12, v5, v11

    const/4 v13, 0x3

    aget v14, v8, v13

    mul-float v15, v12, v14

    add-float/2addr v10, v15

    const/4 v15, 0x2

    aget v16, v5, v15

    const/16 v17, 0x6

    aget v18, v8, v17

    mul-float v19, v16, v18

    add-float v10, v10, v19

    .line 1044
    aget v19, v8, v11

    mul-float v20, v7, v19

    move/from16 v21, v6

    const/4 v6, 0x4

    aget v22, v8, v6

    mul-float v23, v12, v22

    add-float v20, v20, v23

    const/16 v23, 0x7

    aget v24, v8, v23

    mul-float v25, v16, v24

    add-float v20, v20, v25

    .line 1045
    aget v25, v8, v15

    mul-float v7, v7, v25

    const/16 v26, 0x5

    aget v27, v8, v26

    mul-float v12, v12, v27

    add-float/2addr v7, v12

    const/16 v12, 0x8

    aget v8, v8, v12

    mul-float v16, v16, v8

    add-float v7, v7, v16

    .line 1046
    aget v16, v5, v13

    mul-float v28, v16, v9

    aget v29, v5, v6

    mul-float v30, v29, v14

    add-float v28, v28, v30

    aget v26, v5, v26

    mul-float v30, v26, v18

    add-float v28, v28, v30

    mul-float v30, v16, v19

    mul-float v31, v29, v22

    add-float v30, v30, v31

    mul-float v31, v26, v24

    add-float v30, v30, v31

    mul-float v16, v16, v25

    mul-float v29, v29, v27

    add-float v16, v16, v29

    mul-float v26, v26, v8

    add-float v16, v16, v26

    .line 1049
    aget v17, v5, v17

    mul-float v9, v9, v17

    aget v23, v5, v23

    mul-float v14, v14, v23

    add-float/2addr v9, v14

    aget v5, v5, v12

    mul-float v18, v18, v5

    add-float v9, v9, v18

    mul-float v19, v19, v17

    mul-float v22, v22, v23

    add-float v19, v19, v22

    mul-float v24, v24, v5

    add-float v19, v19, v24

    mul-float v17, v17, v25

    mul-float v23, v23, v27

    add-float v17, v17, v23

    mul-float/2addr v5, v8

    add-float v17, v17, v5

    .line 1057
    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    ushr-int/lit8 v8, v5, 0x10

    and-int/lit16 v8, v8, 0xff

    int-to-float v8, v8

    const/high16 v12, 0x437f0000    # 255.0f

    div-float/2addr v8, v12

    ushr-int/lit8 v14, v5, 0x8

    and-int/lit16 v14, v14, 0xff

    int-to-float v14, v14

    div-float/2addr v14, v12

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    div-float/2addr v5, v12

    move/from16 v12, v21

    :goto_b5
    const/4 v11, 0x0

    if-ge v12, v1, :cond_347

    mul-int/lit8 v22, v12, 0x3

    .line 1064
    aget-byte v6, v4, v12

    .line 1065
    aget v24, v2, v22

    const v13, 0x3f7ae148    # 0.98f

    mul-float v24, v24, v13

    add-int/lit8 v26, v22, 0x1

    aget v27, v2, v26

    mul-float v27, v27, v13

    add-int/lit8 v29, v22, 0x2

    aget v31, v2, v29

    mul-float v31, v31, v13

    mul-float v32, v10, v24

    mul-float v33, v20, v27

    add-float v32, v32, v33

    mul-float v33, v7, v31

    add-float v32, v32, v33

    mul-float v33, v28, v24

    mul-float v34, v30, v27

    add-float v33, v33, v34

    mul-float v34, v16, v31

    add-float v33, v33, v34

    mul-float v24, v24, v9

    mul-float v27, v27, v19

    add-float v24, v24, v27

    mul-float v31, v31, v17

    add-float v24, v24, v31

    .line 1069
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamX:[F

    aput v32, v13, v12

    .line 1070
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamY:[F

    aput v33, v13, v12

    .line 1071
    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamZ:[F

    aput v24, v13, v12

    sub-float v13, p2, v24

    div-float v13, p3, v13

    .line 1073
    iget-object v15, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrX:[F

    mul-float v32, v32, v13

    add-float v32, p4, v32

    aput v32, v15, v12

    .line 1074
    iget-object v15, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrY:[F

    mul-float v33, v33, v13

    sub-float v13, p5, v33

    aput v13, v15, v12

    .line 1076
    aget v13, v3, v22

    mul-float v15, v10, v13

    aget v22, v3, v26

    mul-float v26, v20, v22

    add-float v15, v15, v26

    aget v26, v3, v29

    mul-float v29, v7, v26

    add-float v15, v15, v29

    mul-float v29, v28, v13

    mul-float v31, v30, v22

    add-float v29, v29, v31

    mul-float v31, v16, v26

    add-float v29, v29, v31

    mul-float/2addr v13, v9

    mul-float v22, v22, v19

    add-float v13, v13, v22

    mul-float v26, v26, v17

    add-float v13, v13, v26

    const v22, 0x3ed70a3d    # 0.42f

    mul-float v26, v15, v22

    const v31, 0x3f23d70a    # 0.64f

    mul-float v32, v29, v31

    add-float v26, v26, v32

    mul-float v31, v31, v13

    move/from16 v32, v1

    add-float v1, v26, v31

    .line 1080
    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v26, -0x40d1eb85    # -0.68f

    mul-float v26, v26, v15

    const v31, -0x41c7ae14    # -0.18f

    mul-float v31, v31, v29

    add-float v26, v26, v31

    const v31, 0x3f35c28f    # 0.71f

    mul-float v31, v31, v13

    move/from16 v33, v1

    add-float v1, v26, v31

    .line 1081
    invoke-static {v11, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/high16 v26, 0x3f000000    # 0.5f

    mul-float v31, v29, v26

    add-float v31, v31, v26

    .line 1083
    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v34

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float v34, v11, v34

    mul-float v34, v34, v34

    const v36, 0x3e6b851f    # 0.23f

    mul-float v15, v15, v36

    const v36, 0x3eb33333    # 0.35f

    mul-float v29, v29, v36

    add-float v15, v15, v29

    const v29, 0x3f68f5c3    # 0.91f

    mul-float v29, v29, v13

    add-float v15, v15, v29

    const/4 v11, 0x0

    .line 1085
    invoke-static {v11, v15}, Ljava/lang/Math;->max(FF)F

    move-result v15

    const/4 v11, 0x2

    if-ne v6, v11, :cond_1e7

    move/from16 v36, v1

    move-object v11, v2

    float-to-double v1, v15

    move-object/from16 v37, v3

    move-object/from16 v38, v4

    const-wide/high16 v3, 0x4045000000000000L    # 42.0

    .line 1088
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v1, v2

    .line 1089
    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_1a5

    const v2, 0x3f5c28f6    # 0.86f

    goto :goto_1a8

    :cond_1a5
    const v2, 0x3f6b851f    # 0.92f

    :goto_1a8
    const v3, 0x3ef5c28f    # 0.48f

    mul-float v3, v3, v33

    const v4, 0x3ecccccd    # 0.4f

    add-float/2addr v3, v4

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v4, v4, v36

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    const v1, 0x3e23d70a    # 0.16f

    mul-float v34, v34, v1

    add-float v2, v2, v34

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    .line 1090
    invoke-static {v2, v3, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    .line 1091
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    const v4, 0x3f7851ec    # 0.97f

    mul-float/2addr v4, v2

    const v6, 0x3f7c28f6    # 0.985f

    mul-float/2addr v6, v2

    const v13, 0x3f828f5c    # 1.02f

    mul-float/2addr v2, v13

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f7d70a4    # 0.99f

    invoke-static {v2, v4, v6, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->packArgb(FFFF)I

    move-result v1

    aput v1, v3, v12

    .line 1092
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    aput v21, v1, v12

    goto :goto_226

    :cond_1e7
    move/from16 v36, v1

    move-object v11, v2

    move-object/from16 v37, v3

    move-object/from16 v38, v4

    const v2, 0x3ec28f5c    # 0.38f

    const v3, 0x3f051eb8    # 0.52f

    const v4, 0x3ea3d70a    # 0.32f

    const/4 v1, 0x3

    const v39, 0x3e3851ec    # 0.18f

    if-ne v6, v1, :cond_229

    mul-float v3, v3, v33

    add-float/2addr v3, v2

    mul-float v2, v36, v39

    add-float/2addr v3, v2

    mul-float/2addr v3, v4

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    .line 1094
    invoke-static {v3, v4, v2}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    .line 1095
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    const v4, 0x3f733333    # 0.95f

    mul-float/2addr v4, v2

    const v6, 0x3f7851ec    # 0.97f

    mul-float/2addr v6, v2

    const v13, 0x3f851eb8    # 1.04f

    mul-float/2addr v2, v13

    const v13, 0x3f7ae148    # 0.98f

    invoke-static {v13, v4, v6, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->packArgb(FFFF)I

    move-result v2

    aput v2, v3, v12

    .line 1096
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    aput v21, v2, v12

    :goto_226
    move v15, v5

    goto/16 :goto_338

    :cond_229
    const/4 v1, 0x4

    if-ne v6, v1, :cond_26b

    float-to-double v1, v15

    move/from16 v40, v3

    const-wide/high16 v3, 0x403e000000000000L    # 30.0

    .line 1098
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v1, v2

    mul-float v2, v33, v40

    add-float v2, v2, v22

    const v3, 0x3e23d70a    # 0.16f

    mul-float v3, v3, v36

    add-float/2addr v2, v3

    .line 1100
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    mul-float v4, v8, v2

    add-float/2addr v4, v1

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    .line 1101
    invoke-static {v4, v13, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v4

    mul-float v15, v14, v2

    add-float/2addr v15, v1

    .line 1102
    invoke-static {v15, v13, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v15

    mul-float/2addr v2, v5

    add-float/2addr v2, v1

    .line 1103
    invoke-static {v2, v13, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    const v2, 0x3f7d70a4    # 0.99f

    .line 1100
    invoke-static {v2, v4, v15, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->packArgb(FFFF)I

    move-result v1

    aput v1, v3, v12

    .line 1104
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    aput v21, v1, v12

    goto :goto_226

    :cond_26b
    move/from16 v40, v3

    float-to-double v2, v15

    move v15, v5

    const-wide/high16 v4, 0x402e000000000000L    # 15.0

    .line 1106
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    double-to-float v2, v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v3, :cond_27e

    const v4, 0x3e6147ae    # 0.22f

    goto :goto_281

    :cond_27e
    const v4, 0x3e428f5c    # 0.19f

    :goto_281
    mul-float/2addr v2, v4

    if-eqz v3, :cond_288

    const v4, 0x3f1eb852    # 0.62f

    goto :goto_28b

    :cond_288
    const v4, 0x3f2147ae    # 0.63f

    :goto_28b
    const/4 v5, 0x1

    if-ne v6, v5, :cond_292

    const v6, 0x3f6e147b    # 0.93f

    goto :goto_294

    :cond_292
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_294
    if-eqz v3, :cond_29a

    const v18, 0x3e8f5c29    # 0.28f

    goto :goto_29d

    :cond_29a
    const v18, 0x3ea3d70a    # 0.32f

    :goto_29d
    const v41, 0x3e99999a    # 0.3f

    mul-float v31, v31, v41

    const v41, 0x3f333333    # 0.7f

    add-float v31, v31, v41

    mul-float v18, v18, v31

    mul-float v31, v33, v40

    add-float v18, v18, v31

    const v31, 0x3e75c28f    # 0.24f

    mul-float v31, v31, v36

    add-float v18, v18, v31

    mul-float v18, v18, v6

    if-eqz v3, :cond_2bc

    const v1, 0x3ec28f5c    # 0.38f

    goto :goto_2bf

    :cond_2bc
    const v1, 0x3e99999a    # 0.3f

    :goto_2bf
    mul-float v4, v4, v18

    add-float/2addr v4, v2

    mul-float v1, v1, v34

    add-float/2addr v4, v1

    const v1, 0x3f75c28f    # 0.96f

    const/4 v3, 0x0

    .line 1111
    invoke-static {v4, v3, v1}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    const v3, 0x3eb851ec    # 0.36f

    mul-float v34, v34, v3

    const v3, 0x3f147ae1    # 0.58f

    add-float v3, v34, v3

    const v4, 0x3f0f5c29    # 0.56f

    const v6, 0x3f70a3d7    # 0.94f

    .line 1112
    invoke-static {v3, v4, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v3

    .line 1113
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    mul-float v6, v2, v1

    move/from16 v18, v1

    const v27, 0x3f7ae148    # 0.98f

    mul-float v1, v2, v27

    const v31, 0x3f828f5c    # 1.02f

    mul-float v2, v2, v31

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v3, v6, v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->packArgb(FFFF)I

    move-result v1

    aput v1, v4, v12

    neg-float v1, v13

    const/4 v3, 0x0

    .line 1115
    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float v1, v5, v1

    mul-float v2, v1, v39

    mul-float/2addr v2, v1

    const v1, 0x3e0f5c29    # 0.14f

    add-float/2addr v2, v1

    const v1, 0x3df5c28f    # 0.12f

    const v3, 0x3ea3d70a    # 0.32f

    .line 1116
    invoke-static {v2, v1, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v1

    .line 1117
    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_31b

    goto :goto_31e

    :cond_31b
    const v26, 0x3f3851ec    # 0.72f

    .line 1118
    :goto_31e
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    mul-float v3, v26, v18

    const v27, 0x3f7ae148    # 0.98f

    mul-float v13, v26, v27

    const v4, 0x3f83d70a    # 1.03f

    mul-float v4, v4, v26

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v1, v3, v13, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->packArgb(FFFF)I

    move-result v1

    aput v1, v2, v12

    :goto_338
    add-int/lit8 v12, v12, 0x1

    move-object v2, v11

    move v5, v15

    move/from16 v1, v32

    move-object/from16 v3, v37

    move-object/from16 v4, v38

    const/4 v6, 0x4

    const/4 v13, 0x3

    const/4 v15, 0x2

    goto/16 :goto_b5

    :cond_347
    move-object/from16 v38, v4

    .line 1122
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget v1, v1, Lorg/lunaris/dolby/headtrack/HeadMesh;->triCount:I

    .line 1123
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->mesh:Lorg/lunaris/dolby/headtrack/HeadMesh;

    iget-object v2, v2, Lorg/lunaris/dolby/headtrack/HeadMesh;->tri:[I

    move/from16 v3, v21

    move v4, v3

    move v6, v4

    :goto_355
    if-ge v3, v1, :cond_3ae

    mul-int/lit8 v5, v3, 0x3

    .line 1127
    aget v7, v2, v5

    add-int/lit8 v8, v5, 0x1

    aget v8, v2, v8

    const/16 v24, 0x2

    add-int/lit8 v5, v5, 0x2

    aget v5, v2, v5

    .line 1128
    iget-object v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrX:[F

    aget v10, v9, v8

    aget v11, v9, v7

    sub-float/2addr v10, v11

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrY:[F

    aget v13, v12, v5

    aget v14, v12, v7

    sub-float/2addr v13, v14

    mul-float/2addr v10, v13

    aget v12, v12, v8

    sub-float/2addr v12, v14

    aget v9, v9, v5

    sub-float/2addr v9, v11

    mul-float/2addr v12, v9

    sub-float/2addr v10, v12

    .line 1130
    iget-object v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vCamZ:[F

    aget v11, v9, v7

    aget v8, v9, v8

    add-float/2addr v11, v8

    aget v5, v9, v5

    add-float/2addr v11, v5

    const/16 v35, 0x0

    cmpg-float v5, v10, v35

    if-gez v5, :cond_398

    .line 1132
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontTri:[I

    aput v3, v5, v6

    .line 1133
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontZ:[F

    aput v11, v5, v6

    add-int/lit8 v6, v6, 0x1

    :cond_396
    const/4 v7, 0x2

    goto :goto_3ab

    :cond_398
    cmpl-float v5, v10, v35

    if-lez v5, :cond_396

    .line 1135
    aget-byte v5, v38, v7

    const/4 v7, 0x2

    if-ge v5, v7, :cond_3ab

    .line 1136
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backTri:[I

    aput v3, v5, v4

    .line 1137
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backZ:[F

    aput v11, v5, v4

    add-int/lit8 v4, v4, 0x1

    :cond_3ab
    :goto_3ab
    add-int/lit8 v3, v3, 0x1

    goto :goto_355

    :cond_3ae
    if-lez v4, :cond_3c5

    .line 1143
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backTri:[I

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backZ:[F

    add-int/lit8 v5, v4, -0x1

    move/from16 v7, v21

    invoke-static {v1, v3, v7, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->quickSort([I[FII)V

    .line 1144
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->backTri:[I

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vBackColor:[I

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->submitTris(Landroid/graphics/Canvas;[I[II[I)V

    goto :goto_3c7

    :cond_3c5
    move/from16 v7, v21

    :goto_3c7
    if-lez v6, :cond_3dc

    .line 1147
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontTri:[I

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontZ:[F

    add-int/lit8 v4, v6, -0x1

    invoke-static {v1, v3, v7, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->quickSort([I[FII)V

    .line 1148
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->frontTri:[I

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vFrontColor:[I

    move-object/from16 v1, p1

    move v4, v6

    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->submitTris(Landroid/graphics/Canvas;[I[II[I)V

    :cond_3dc
    return-void
.end method

.method private drawSpeakerFocusNodes(Landroid/graphics/Canvas;IFFFFZ)V
    .registers 43

    move-object/from16 v0, p0

    .line 917
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v1, :cond_9

    const/16 v2, -0x4696

    goto :goto_c

    :cond_9
    const v2, -0x2688dc

    :goto_c
    move v7, v2

    const v8, 0x3ecccccd    # 0.4f

    const v9, 0x3ee66666    # 0.45f

    if-eqz v1, :cond_1f

    .line 919
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    const v2, -0x254701

    invoke-static {v1, v2, v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    goto :goto_28

    .line 920
    :cond_1f
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    const v2, -0x85b73c

    invoke-static {v1, v2, v9}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    :goto_28
    move v10, v1

    .line 921
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    const v2, 0x3eb33333    # 0.35f

    if-eqz v1, :cond_3a

    .line 922
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    const v3, -0x733401

    invoke-static {v1, v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    goto :goto_43

    .line 923
    :cond_3a
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    const v3, -0xd7a738

    invoke-static {v1, v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    :goto_43
    move v11, v1

    move/from16 v13, p2

    const/4 v14, 0x0

    :goto_47
    if-ge v14, v13, :cond_3ee

    .line 926
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    aget v15, v1, v14

    .line 927
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v1, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 928
    iget-boolean v2, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    if-nez v2, :cond_67

    :goto_59
    move-object/from16 v1, p1

    move/from16 v33, v7

    move/from16 v16, v8

    move/from16 v17, v9

    move/from16 v27, v10

    move/from16 v29, v11

    goto/16 :goto_3e0

    .line 929
    :cond_67
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    aget v2, v2, v15

    const/4 v3, 0x0

    if-eqz p7, :cond_73

    cmpl-float v4, v2, v3

    if-ltz v4, :cond_78

    goto :goto_59

    :cond_73
    cmpg-float v4, v2, v3

    if-gez v4, :cond_78

    goto :goto_59

    .line 932
    :cond_78
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spLevel:[F

    aget v4, v4, v15

    .line 933
    iget-wide v5, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    move/from16 v16, v8

    move/from16 v17, v9

    iget-wide v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long v5, v5, v8

    const/4 v8, 0x1

    if-nez v5, :cond_8b

    move v9, v8

    goto :goto_8c

    :cond_8b
    const/4 v9, 0x0

    :goto_8c
    if-nez v9, :cond_99

    const v5, 0x3e6147ae    # 0.22f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_96

    goto :goto_99

    :cond_96
    const/16 v18, 0x0

    goto :goto_9b

    :cond_99
    :goto_99
    move/from16 v18, v8

    :goto_9b
    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz p7, :cond_a7

    if-nez v18, :cond_a7

    const v6, 0x3f0ccccd    # 0.55f

    move/from16 v19, v6

    goto :goto_a9

    :cond_a7
    move/from16 v19, v5

    :goto_a9
    if-eqz v9, :cond_ae

    move/from16 v20, v5

    goto :goto_b0

    :cond_ae
    move/from16 v20, v4

    :goto_b0
    const v4, 0x3fd1eb85    # 1.64f

    add-float/2addr v2, v4

    const v4, 0x4051eb85    # 3.28f

    div-float/2addr v2, v4

    .line 937
    invoke-static {v2, v3, v5}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v21

    const v2, 0x3ea3d70a    # 0.32f

    mul-float v2, v2, v21

    const v4, 0x3f428f5c    # 0.76f

    add-float v22, v2, v4

    .line 939
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    aget v2, v2, v15

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrY:[F

    aget v23, v4, v15

    .line 941
    iget v4, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    const/4 v6, 0x2

    if-ne v4, v6, :cond_d6

    move/from16 v24, v8

    goto :goto_d8

    :cond_d6
    const/16 v24, 0x0

    .line 942
    :goto_d8
    iget v4, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    if-ne v4, v8, :cond_df

    move/from16 v25, v8

    goto :goto_e1

    :cond_df
    const/16 v25, 0x0

    :goto_e1
    if-eqz v24, :cond_e5

    move v4, v7

    goto :goto_ea

    :cond_e5
    if-eqz v25, :cond_e9

    move v4, v10

    goto :goto_ea

    :cond_e9
    move v4, v11

    .line 946
    :goto_ea
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    move/from16 v27, v5

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spTextSize:[F

    aget v5, v5, v15

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 947
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    .line 948
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeL:[F

    aget v6, v6, v15

    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeT:[F

    aget v8, v8, v15

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeR:[F

    aget v12, v12, v15

    move-object/from16 v29, v1

    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeB:[F

    aget v1, v1, v15

    invoke-virtual {v5, v6, v8, v12, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 949
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const v8, 0x3e99999a    # 0.3f

    const/high16 v12, 0x3f000000    # 0.5f

    if-eqz v25, :cond_128

    mul-float v6, v5, v8

    goto :goto_12a

    :cond_128
    mul-float v6, v5, v12

    :goto_12a
    const/high16 v30, 0x41200000    # 10.0f

    mul-float v30, v30, p3

    move/from16 v31, v12

    .line 954
    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitL:[F

    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float v8, v8, v30

    aput v8, v12, v15

    .line 955
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitT:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->top:F

    sub-float v12, v12, v30

    aput v12, v8, v15

    .line 956
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitR:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->right:F

    add-float v12, v12, v30

    aput v12, v8, v15

    .line 957
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitB:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    add-float v12, v12, v30

    aput v12, v8, v15

    if-eqz v9, :cond_1cd

    sub-float v8, v2, p5

    sub-float v12, v23, p6

    move/from16 v30, v2

    move-object/from16 v32, v3

    float-to-double v2, v8

    move/from16 v34, v6

    move/from16 v33, v7

    float-to-double v6, v12

    .line 962
    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    .line 963
    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v1, v1, v31

    add-float v5, v1, v27

    cmpl-float v3, v2, v5

    if-lez v3, :cond_1b7

    sub-float v1, v2, v1

    div-float/2addr v1, v2

    .line 966
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    const v3, 0x3fcccccd    # 1.6f

    mul-float v3, v3, p3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 967
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    const/16 v3, 0x96

    invoke-static {v4, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v8, v1

    add-float v8, p5, v8

    mul-float/2addr v12, v1

    add-float v5, p6, v12

    .line 968
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v2, p5

    move/from16 v3, p6

    move v7, v4

    move v4, v8

    move/from16 v26, v9

    move-object/from16 v8, v29

    move/from16 v12, v30

    move-object/from16 v9, v32

    const/16 v28, 0x2

    move/from16 v29, v11

    move/from16 v11, v27

    move/from16 v27, v10

    move/from16 v10, v34

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_1e1

    :cond_1b7
    move-object/from16 v1, p1

    move v7, v4

    move/from16 v26, v9

    move-object/from16 v8, v29

    move/from16 v12, v30

    move-object/from16 v9, v32

    const/16 v28, 0x2

    move/from16 v29, v11

    move/from16 v11, v27

    move/from16 v27, v10

    move/from16 v10, v34

    goto :goto_1e1

    :cond_1cd
    move-object/from16 v1, p1

    move v12, v2

    move/from16 v33, v7

    move/from16 v26, v9

    move-object/from16 v8, v29

    const/16 v28, 0x2

    move-object v9, v3

    move v7, v4

    move/from16 v29, v11

    move/from16 v11, v27

    move/from16 v27, v10

    move v10, v6

    :goto_1e1
    const v2, 0x3e23d70a    # 0.16f

    cmpl-float v2, v20, v2

    if-gtz v2, :cond_1f0

    if-eqz v26, :cond_1eb

    goto :goto_1f0

    :cond_1eb
    const v25, 0x3f666666    # 0.9f

    goto/16 :goto_29f

    :cond_1f0
    :goto_1f0
    if-eqz v26, :cond_1f5

    const/high16 v2, 0x41c00000    # 24.0f

    goto :goto_1fc

    :cond_1f5
    const/high16 v2, 0x41300000    # 11.0f

    mul-float v2, v2, v20

    const/high16 v4, 0x41400000    # 12.0f

    add-float/2addr v2, v4

    :goto_1fc
    mul-float v2, v2, p3

    mul-float v2, v2, v22

    .line 975
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    if-eqz v25, :cond_207

    move/from16 v5, v28

    goto :goto_208

    :cond_207
    const/4 v5, 0x1

    :goto_208
    invoke-direct {v0, v5, v11}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->energyFilter(IF)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 976
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    const v5, 0x3ec28f5c    # 0.38f

    mul-float v5, v5, v21

    const v6, 0x3eae147b    # 0.34f

    add-float/2addr v5, v6

    mul-float v5, v5, v20

    const v6, 0x3f3851ec    # 0.72f

    const/4 v3, 0x0

    const v25, 0x3f666666    # 0.9f

    invoke-static {v5, v3, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v3

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v3, v5

    float-to-int v3, v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 977
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    sub-float v4, v12, v2

    sub-float v6, v23, v2

    move/from16 v28, v5

    add-float v5, v12, v2

    add-float v2, v23, v2

    invoke-virtual {v3, v4, v6, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 978
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spriteBokeh:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spritePaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-float v3, p4, v25

    int-to-float v2, v15

    const v4, 0x3e6b851f    # 0.23f

    mul-float/2addr v2, v4

    add-float/2addr v3, v2

    rem-float/2addr v3, v11

    if-eqz v26, :cond_255

    const/high16 v2, 0x41100000    # 9.0f

    goto :goto_257

    :cond_255
    const/high16 v2, 0x40d00000    # 6.5f

    :goto_257
    mul-float/2addr v2, v3

    mul-float v2, v2, p3

    mul-float v2, v2, v22

    sub-float v5, v11, v3

    mul-float/2addr v5, v5

    mul-float v5, v5, v20

    mul-float v3, v21, v17

    add-float v3, v3, v17

    mul-float/2addr v5, v3

    .line 983
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    mul-float v20, v20, v31

    add-float v20, v20, v11

    mul-float v4, v20, p3

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 984
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    mul-float v5, v5, v28

    float-to-int v4, v5

    invoke-static {v7, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 985
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v2

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v2

    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v2

    iget-object v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v11, v2

    invoke-virtual {v3, v4, v5, v6, v11}, Landroid/graphics/RectF;->set(FFFF)V

    .line 986
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    add-float v6, v10, v2

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v6, v6, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 991
    :goto_29f
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    if-eqz p7, :cond_2b0

    if-nez v18, :cond_2b0

    const/high16 v3, 0x43610000    # 225.0f

    mul-float v3, v3, v19

    float-to-int v3, v3

    goto :goto_2b2

    :cond_2b0
    const/16 v3, 0xff

    :goto_2b2
    const/4 v4, -0x1

    if-eqz v26, :cond_2c4

    .line 994
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    const v6, 0x3f733333    # 0.95f

    invoke-static {v5, v7, v6}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2f0

    :cond_2c4
    if-eqz v18, :cond_2e5

    .line 996
    iget-boolean v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v5, :cond_2d4

    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    const v6, 0x3e851eb8    # 0.26f

    invoke-static {v5, v7, v6}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v5

    goto :goto_2db

    :cond_2d4
    const v5, 0x3e051eb8    # 0.13f

    invoke-static {v4, v7, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v5

    .line 997
    :goto_2db
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    invoke-static {v5, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2f0

    .line 999
    :cond_2e5
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    invoke-static {v6, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1001
    :goto_2f0
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1004
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1005
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    if-eqz v26, :cond_306

    const v5, 0x3fb33333    # 1.4f

    goto :goto_30e

    :cond_306
    if-eqz v18, :cond_30c

    const v5, 0x3fa66666    # 1.3f

    goto :goto_30e

    :cond_30c
    move/from16 v5, v25

    :goto_30e
    mul-float v5, v5, p3

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1006
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    if-eqz v26, :cond_319

    move v5, v4

    goto :goto_31a

    :cond_319
    move v5, v7

    :goto_31a
    if-eqz v26, :cond_31f

    const/16 v6, 0xdc

    goto :goto_326

    :cond_31f
    if-eqz v18, :cond_324

    const/16 v6, 0xc8

    goto :goto_326

    :cond_324
    const/16 v6, 0x78

    :goto_326
    int-to-float v6, v6

    const v11, 0x3f19999a    # 0.6f

    mul-float v15, v21, v16

    add-float/2addr v15, v11

    mul-float/2addr v6, v15

    mul-float v6, v6, v19

    float-to-int v6, v6

    invoke-static {v5, v6}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1008
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v10, v10, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v24, :cond_389

    const v3, 0x4019999a    # 2.4f

    mul-float v3, v3, p3

    mul-float v3, v3, v22

    .line 1011
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float/2addr v6, v3

    iget-object v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    sub-float/2addr v11, v3

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v3

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgeRect:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v4, v3

    invoke-virtual {v5, v6, v11, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1012
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v4, v4, p3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1013
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    if-eqz v18, :cond_372

    const/16 v4, 0x8c

    goto :goto_374

    :cond_372
    const/16 v4, 0x50

    :goto_374
    int-to-float v4, v4

    mul-float/2addr v4, v15

    mul-float v4, v4, v19

    float-to-int v4, v4

    invoke-static {v7, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1014
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpRect:Landroid/graphics/RectF;

    add-float v6, v10, v3

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->badgePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v6, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_389
    if-eqz v26, :cond_398

    if-eqz v24, :cond_38f

    :cond_38d
    const/4 v4, -0x1

    goto :goto_395

    .line 1021
    :cond_38f
    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_38d

    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnPrimary:I

    :goto_395
    const/16 v2, 0xff

    goto :goto_3c7

    :cond_398
    if-eqz v18, :cond_3b3

    .line 1024
    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurface:I

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v3, :cond_3a3

    move/from16 v3, v17

    goto :goto_3a6

    :cond_3a3
    const v3, 0x3f266666    # 0.65f

    :goto_3a6
    invoke-static {v2, v7, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v4

    const/high16 v2, 0x420c0000    # 35.0f

    mul-float v21, v21, v2

    const/high16 v2, 0x435c0000    # 220.0f

    add-float v2, v21, v2

    goto :goto_3c6

    .line 1027
    :cond_3b3
    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurfaceVariant:I

    const v3, 0x3e99999a    # 0.3f

    invoke-static {v2, v7, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v4

    const/high16 v2, 0x428c0000    # 70.0f

    mul-float v21, v21, v2

    const/high16 v2, 0x43200000    # 160.0f

    add-float v21, v21, v2

    mul-float v2, v21, v19

    :goto_3c6
    float-to-int v2, v2

    .line 1030
    :goto_3c7
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    invoke-static {v4, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1031
    iget v2, v9, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v3, v9, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v3

    mul-float v2, v2, v31

    sub-float v2, v23, v2

    .line 1032
    iget-object v3, v8, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->code:Ljava/lang/String;

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v12, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_3e0
    add-int/lit8 v14, v14, 0x1

    move/from16 v8, v16

    move/from16 v9, v17

    move/from16 v10, v27

    move/from16 v11, v29

    move/from16 v7, v33

    goto/16 :goto_47

    :cond_3ee
    return-void
.end method

.method private energyFilter(IF)Landroid/graphics/PorterDuffColorFilter;
    .registers 4

    if-eqz p1, :cond_29

    const v0, 0x3d75c28f    # 0.06f

    cmpg-float v0, p2, v0

    if-gez v0, :cond_a

    goto :goto_29

    :cond_a
    const/high16 v0, 0x41000000    # 8.0f

    mul-float/2addr p2, v0

    .line 285
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/16 v0, 0x8

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v0, 0x1

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_24

    .line 286
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutHeight:[Landroid/graphics/PorterDuffColorFilter;

    aget-object p0, p0, p2

    return-object p0

    :cond_24
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutBed:[Landroid/graphics/PorterDuffColorFilter;

    aget-object p0, p0, p2

    return-object p0

    .line 284
    :cond_29
    :goto_29
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cfRest:Landroid/graphics/PorterDuffColorFilter;

    return-object p0
.end method

.method private hitTestSpeaker(FF)V
    .registers 14

    .line 489
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 490
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastSpCount:I

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    array-length v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    move v3, v1

    :goto_20
    const/4 v4, 0x0

    if-ltz v3, :cond_58

    .line 495
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    aget v5, v5, v3

    .line 496
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 497
    iget-boolean v7, v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    if-nez v7, :cond_34

    goto :goto_55

    .line 498
    :cond_34
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitL:[F

    aget v7, v7, v5

    cmpl-float v7, p1, v7

    if-ltz v7, :cond_55

    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitR:[F

    aget v7, v7, v5

    cmpg-float v7, p1, v7

    if-gtz v7, :cond_55

    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitT:[F

    aget v7, v7, v5

    cmpl-float v7, p2, v7

    if-ltz v7, :cond_55

    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitB:[F

    aget v5, v7, v5

    cmpg-float v5, p2, v5

    if-gtz v5, :cond_55

    goto :goto_59

    :cond_55
    :goto_55
    add-int/lit8 v3, v3, -0x1

    goto :goto_20

    :cond_58
    move-object v6, v4

    :goto_59
    if-nez v6, :cond_9b

    const/high16 v3, 0x42180000    # 38.0f

    mul-float/2addr v0, v3

    :goto_5e
    if-ltz v1, :cond_9b

    .line 508
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    aget v3, v3, v1

    .line 509
    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 510
    iget-boolean v7, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    if-nez v7, :cond_71

    goto :goto_98

    .line 511
    :cond_71
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitL:[F

    aget v7, v7, v3

    iget-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitR:[F

    aget v8, v8, v3

    add-float/2addr v7, v8

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float/2addr v7, v8

    .line 512
    iget-object v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitT:[F

    aget v9, v9, v3

    iget-object v10, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spHitB:[F

    aget v3, v10, v3

    add-float/2addr v9, v3

    mul-float/2addr v9, v8

    sub-float v3, p1, v7

    float-to-double v7, v3

    sub-float v3, p2, v9

    float-to-double v9, v3

    .line 513
    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v3, v7

    cmpg-float v7, v3, v0

    if-gez v7, :cond_98

    move v0, v3

    move-object v6, v5

    :cond_98
    :goto_98
    add-int/lit8 v1, v1, -0x1

    goto :goto_5e

    :cond_9b
    const/4 p1, 0x0

    const-wide/16 v0, 0x0

    if-eqz v6, :cond_de

    const/4 p2, 0x4

    .line 522
    invoke-virtual {p0, p2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->performHapticFeedback(I)Z

    .line 523
    iget-wide v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    iget-wide v9, v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    cmp-long p2, v7, v9

    if-nez p2, :cond_ae

    move-wide v7, v0

    goto :goto_b0

    :cond_ae
    iget-wide v7, v6, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    :goto_b0
    iput-wide v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long p2, v7, v0

    if-eqz p2, :cond_bd

    .line 524
    invoke-static {v6}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->lockable(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)Z

    move-result p2

    if-eqz p2, :cond_bd

    goto :goto_be

    :cond_bd
    move v2, p1

    :goto_be
    iput-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    if-eqz v2, :cond_ce

    .line 526
    invoke-static {v6}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->faceYawDeg(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    .line 527
    invoke-static {v6}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->facePitchDeg(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    .line 529
    :cond_ce
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz p1, :cond_ef

    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long p0, v2, v0

    if-nez p0, :cond_d9

    goto :goto_da

    :cond_d9
    move-object v4, v6

    :goto_da
    invoke-interface {p1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSpeakerSelected(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V

    return-void

    .line 530
    :cond_de
    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long p2, v2, v0

    if-eqz p2, :cond_ef

    .line 531
    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    .line 532
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    .line 533
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz p0, :cond_ef

    invoke-interface {p0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSpeakerSelected(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V

    :cond_ef
    return-void
.end method

.method private layoutBadges(IF)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    if-ge v1, p1, :cond_d1

    .line 864
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 865
    iget-boolean v3, v2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    const/4 v4, 0x0

    if-nez v3, :cond_23

    .line 866
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeL:[F

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeT:[F

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeR:[F

    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeB:[F

    aput v4, v6, v1

    aput v4, v5, v1

    aput v4, v3, v1

    aput v4, v2, v1

    goto/16 :goto_cd

    .line 869
    :cond_23
    iget-wide v5, v2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    iget-wide v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long v3, v5, v7

    const/4 v5, 0x1

    if-nez v3, :cond_2e

    move v3, v5

    goto :goto_2f

    :cond_2e
    move v3, v0

    .line 870
    :goto_2f
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spLevel:[F

    aget v6, v6, v1

    if-nez v3, :cond_3e

    const v7, 0x3e6147ae    # 0.22f

    cmpl-float v7, v6, v7

    if-lez v7, :cond_3d

    goto :goto_3e

    :cond_3d
    move v5, v0

    :cond_3e
    :goto_3e
    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v3, :cond_43

    move v6, v7

    .line 873
    :cond_43
    iget-object v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    aget v8, v8, v1

    const v9, 0x3fd1eb85    # 1.64f

    add-float/2addr v8, v9

    const v9, 0x4051eb85    # 3.28f

    div-float/2addr v8, v9

    invoke-static {v8, v4, v7}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v4

    if-eqz v3, :cond_59

    const v3, 0x4129999a    # 10.6f

    goto :goto_64

    :cond_59
    if-eqz v5, :cond_61

    const v3, 0x41166666    # 9.4f

    mul-float/2addr v6, v7

    add-float/2addr v3, v6

    goto :goto_64

    :cond_61
    const v3, 0x4104cccd    # 8.3f

    :goto_64
    mul-float/2addr v3, p2

    const v6, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, v6

    const v6, 0x3f5c28f6    # 0.86f

    add-float/2addr v4, v6

    mul-float/2addr v3, v4

    .line 875
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 876
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    iget-object v2, v2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->code:Ljava/lang/String;

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    if-eqz v5, :cond_80

    const/high16 v4, 0x40b00000    # 5.5f

    goto :goto_83

    :cond_80
    const v4, 0x40866666    # 4.2f

    :goto_83
    mul-float/2addr v4, p2

    if-eqz v5, :cond_8a

    const v5, 0x40266666    # 2.6f

    goto :goto_8d

    :cond_8a
    const v5, 0x3ff33333    # 1.9f

    :goto_8d
    mul-float/2addr v5, p2

    .line 879
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->labelPaint:Landroid/graphics/Paint;

    invoke-virtual {v6}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v6

    .line 880
    iget v7, v6, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v6, v6, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v7, v6

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v5, v6

    add-float/2addr v7, v5

    const v5, 0x3f933333    # 1.15f

    mul-float/2addr v5, v7

    mul-float/2addr v4, v6

    add-float/2addr v2, v4

    .line 881
    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 882
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    aget v4, v4, v1

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrY:[F

    aget v5, v5, v1

    .line 883
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spTextSize:[F

    aput v3, v6, v1

    .line 884
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeL:[F

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v2, v6

    sub-float v8, v4, v2

    aput v8, v3, v1

    .line 885
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeT:[F

    mul-float/2addr v7, v6

    sub-float v6, v5, v7

    aput v6, v3, v1

    .line 886
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeR:[F

    add-float/2addr v4, v2

    aput v4, v3, v1

    .line 887
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spBadgeB:[F

    add-float/2addr v5, v7

    aput v5, v2, v1

    :goto_cd
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_d1
    return-void
.end method

.method private static lerpAngle(FFF)F
    .registers 3

    sub-float/2addr p1, p0

    .line 1305
    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    .line 1306
    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result p0

    return p0
.end method

.method private objectMatrix(FFF[F)V
    .registers 6

    .line 1280
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsQ:[F

    invoke-static {p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 1281
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headLockedView:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsQ:[F

    invoke-static {p1, p1}, Lorg/lunaris/dolby/headtrack/QuatMath;->conjugate([F[F)V

    .line 1282
    :cond_e
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dsQ:[F

    invoke-static {p0, p4}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    return-void
.end method

.method private static packArgb(FFFF)I
    .registers 6

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr p0, v1

    float-to-int p0, p0

    shl-int/lit8 p0, p0, 0x18

    mul-float/2addr p1, v0

    add-float/2addr p1, v1

    float-to-int p1, p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    mul-float/2addr p2, v0

    add-float/2addr p2, v1

    float-to-int p1, p2

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    mul-float/2addr p3, v0

    add-float/2addr p3, v1

    float-to-int p1, p3

    or-int/2addr p0, p1

    return p0
.end method

.method private project(FFFFFFF[F)V
    .registers 15

    .line 1177
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    const/4 v0, 0x0

    aget v1, p0, v0

    mul-float/2addr v1, p1

    const/4 v2, 0x1

    aget v3, p0, v2

    mul-float/2addr v3, p2

    add-float/2addr v1, v3

    const/4 v3, 0x2

    aget v4, p0, v3

    mul-float/2addr v4, p3

    add-float/2addr v1, v4

    const/4 v4, 0x3

    .line 1178
    aget v4, p0, v4

    mul-float/2addr v4, p1

    const/4 v5, 0x4

    aget v5, p0, v5

    mul-float/2addr v5, p2

    add-float/2addr v4, v5

    const/4 v5, 0x5

    aget v5, p0, v5

    mul-float/2addr v5, p3

    add-float/2addr v4, v5

    const/4 v5, 0x6

    .line 1179
    aget v5, p0, v5

    mul-float/2addr v5, p1

    const/4 p1, 0x7

    aget p1, p0, p1

    mul-float/2addr p1, p2

    add-float/2addr v5, p1

    const/16 p1, 0x8

    aget p0, p0, p1

    mul-float/2addr p0, p3

    add-float/2addr v5, p0

    sub-float/2addr p4, v5

    div-float/2addr p5, p4

    mul-float/2addr v1, p5

    add-float/2addr p6, v1

    .line 1181
    aput p6, p8, v0

    mul-float/2addr v4, p5

    sub-float/2addr p7, v4

    .line 1182
    aput p7, p8, v2

    .line 1183
    aput v5, p8, v3

    return-void
.end method

.method private static quickSort([I[FII)V
    .registers 11

    sub-int v0, p3, p2

    const/16 v1, 0xc

    if-ge v0, v1, :cond_2c

    add-int/lit8 v0, p2, 0x1

    :goto_8
    if-gt v0, p3, :cond_67

    .line 1212
    aget v1, p0, v0

    .line 1213
    aget v2, p1, v0

    add-int/lit8 v3, v0, -0x1

    :goto_10
    if-lt v3, p2, :cond_23

    .line 1215
    aget v4, p1, v3

    cmpl-float v5, v4, v2

    if-lez v5, :cond_23

    add-int/lit8 v5, v3, 0x1

    .line 1216
    aget v6, p0, v3

    aput v6, p0, v5

    .line 1217
    aput v4, p1, v5

    add-int/lit8 v3, v3, -0x1

    goto :goto_10

    :cond_23
    add-int/lit8 v3, v3, 0x1

    .line 1220
    aput v1, p0, v3

    .line 1221
    aput v2, p1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_2c
    add-int v0, p2, p3

    ushr-int/lit8 v0, v0, 0x1

    .line 1226
    aget v0, p1, v0

    move v1, p2

    move v2, p3

    :cond_34
    :goto_34
    if-gt v1, v2, :cond_5d

    .line 1229
    :goto_36
    aget v3, p1, v1

    cmpg-float v3, v3, v0

    if-gez v3, :cond_3f

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    .line 1230
    :cond_3f
    :goto_3f
    aget v3, p1, v2

    cmpl-float v4, v3, v0

    if-lez v4, :cond_48

    add-int/lit8 v2, v2, -0x1

    goto :goto_3f

    :cond_48
    if-gt v1, v2, :cond_34

    .line 1232
    aget v4, p0, v1

    aget v5, p0, v2

    aput v5, p0, v1

    aput v4, p0, v2

    .line 1233
    aget v4, p1, v1

    aput v3, p1, v1

    aput v4, p1, v2

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_34

    :cond_5d
    if-ge p2, v2, :cond_62

    .line 1237
    invoke-static {p0, p1, p2, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->quickSort([I[FII)V

    :cond_62
    if-ge v1, p3, :cond_67

    .line 1238
    invoke-static {p0, p1, v1, p3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->quickSort([I[FII)V

    :cond_67
    return-void
.end method

.method private rebuildColorFilters()V
    .registers 10

    .line 266
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurfaceVariant:I

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_c

    const v2, 0x3e3851ec    # 0.18f

    goto :goto_f

    :cond_c
    const v2, 0x3df5c28f    # 0.12f

    :goto_f
    invoke-static {v0, v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v0

    .line 267
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    const v2, 0x3ecccccd    # 0.4f

    if-eqz v1, :cond_24

    .line 268
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    const v3, -0x773301

    invoke-static {v1, v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    goto :goto_2d

    .line 269
    :cond_24
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    const v3, -0xd7a738

    invoke-static {v1, v3, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v1

    .line 270
    :goto_2d
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    const v3, 0x3ee66666    # 0.45f

    if-eqz v2, :cond_3e

    .line 271
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    const v4, -0x264701

    invoke-static {v2, v4, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v2

    goto :goto_47

    .line 272
    :cond_3e
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    const v4, -0x85b73c

    invoke-static {v2, v4, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v2

    .line 273
    :goto_47
    new-instance v3, Landroid/graphics/PorterDuffColorFilter;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v0, v4}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cfRest:Landroid/graphics/PorterDuffColorFilter;

    const/4 v3, 0x0

    :goto_51
    const/16 v4, 0x9

    if-ge v3, v4, :cond_80

    int-to-float v4, v3

    const/high16 v5, 0x41000000    # 8.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float v4, v5, v4

    mul-float/2addr v4, v4

    sub-float/2addr v5, v4

    .line 277
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutBed:[Landroid/graphics/PorterDuffColorFilter;

    new-instance v6, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v0, v1, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v7

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v7, v8}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    aput-object v6, v4, v3

    .line 278
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lutHeight:[Landroid/graphics/PorterDuffColorFilter;

    new-instance v6, Landroid/graphics/PorterDuffColorFilter;

    invoke-static {v0, v2, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->blendColor(IIF)I

    move-result v5

    sget-object v7, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v5, v7}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    aput-object v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_51

    .line 280
    :cond_80
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v1, :cond_8a

    const v1, -0x80401

    goto :goto_8b

    :cond_8a
    const/4 v1, -0x1

    :goto_8b
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1, v2}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cfCoreWhite:Landroid/graphics/PorterDuffColorFilter;

    return-void
.end method

.method private setSimPoseIfChanged(FFF)V
    .registers 5

    .line 1286
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_13

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    cmpl-float v0, p2, v0

    if-nez v0, :cond_13

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    cmpl-float v0, p3, v0

    if-nez v0, :cond_13

    goto :goto_25

    .line 1287
    :cond_13
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    .line 1288
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    invoke-static {p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 1289
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz p0, :cond_25

    invoke-interface {p0, p1, p2, p3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSimEulerChanged(FFF)V

    :cond_25
    :goto_25
    return-void
.end method

.method private static sortIndicesByZ([I[FI)V
    .registers 9

    const/4 v0, 0x1

    :goto_1
    if-ge v0, p2, :cond_21

    .line 1198
    aget v1, p0, v0

    .line 1199
    aget v2, p1, v1

    add-int/lit8 v3, v0, -0x1

    :goto_9
    if-ltz v3, :cond_1a

    .line 1201
    aget v4, p0, v3

    aget v5, p1, v4

    cmpl-float v5, v5, v2

    if-lez v5, :cond_1a

    add-int/lit8 v5, v3, 0x1

    .line 1202
    aput v4, p0, v5

    add-int/lit8 v3, v3, -0x1

    goto :goto_9

    :cond_1a
    add-int/lit8 v3, v3, 0x1

    .line 1205
    aput v1, p0, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    return-void
.end method

.method private submitTris(Landroid/graphics/Canvas;[I[II[I)V
    .registers 22

    move-object/from16 v0, p0

    move/from16 v1, p4

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v1, :cond_56

    .line 1154
    aget v3, p3, v2

    mul-int/lit8 v3, v3, 0x3

    .line 1155
    aget v4, p2, v3

    add-int/lit8 v5, v3, 0x1

    aget v5, p2, v5

    add-int/lit8 v3, v3, 0x2

    aget v3, p2, v3

    mul-int/lit8 v6, v2, 0x6

    .line 1157
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawVerts:[F

    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrX:[F

    aget v9, v8, v4

    aput v9, v7, v6

    add-int/lit8 v9, v6, 0x1

    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->vScrY:[F

    aget v11, v10, v4

    aput v11, v7, v9

    add-int/lit8 v9, v6, 0x2

    .line 1158
    aget v11, v8, v5

    aput v11, v7, v9

    add-int/lit8 v9, v6, 0x3

    aget v11, v10, v5

    aput v11, v7, v9

    add-int/lit8 v9, v6, 0x4

    .line 1159
    aget v8, v8, v3

    aput v8, v7, v9

    add-int/lit8 v6, v6, 0x5

    aget v8, v10, v3

    aput v8, v7, v6

    mul-int/lit8 v6, v2, 0x3

    .line 1161
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawColors:[I

    aget v4, p5, v4

    aput v4, v7, v6

    add-int/lit8 v4, v6, 0x1

    .line 1162
    aget v5, p5, v5

    aput v5, v7, v4

    add-int/lit8 v6, v6, 0x2

    .line 1163
    aget v3, p5, v3

    aput v3, v7, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 1165
    :cond_56
    sget-object v4, Landroid/graphics/Canvas$VertexMode;->TRIANGLES:Landroid/graphics/Canvas$VertexMode;

    mul-int/lit8 v5, v1, 0x6

    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawVerts:[F

    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawColors:[I

    const/4 v14, 0x0

    iget-object v15, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->meshPaint:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v15}, Landroid/graphics/Canvas;->drawVertices(Landroid/graphics/Canvas$VertexMode;I[FI[FI[II[SIILandroid/graphics/Paint;)V

    return-void
.end method

.method private unlockByUser()V
    .registers 5

    .line 358
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_d

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    if-nez v0, :cond_d

    goto :goto_18

    .line 359
    :cond_d
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->clearLock()V

    .line 360
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz p0, :cond_18

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSpeakerSelected(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V

    :cond_18
    :goto_18
    return-void
.end method

.method private static withAlpha(II)I
    .registers 3

    const/16 v0, 0xff

    .line 1310
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static wrap180(F)F
    .registers 4

    const/high16 v0, 0x43340000    # 180.0f

    add-float/2addr p0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p0, v1

    const/4 v2, 0x0

    cmpg-float v2, p0, v2

    if-gez v2, :cond_c

    add-float/2addr p0, v1

    :cond_c
    sub-float/2addr p0, v0

    return p0
.end method


# virtual methods
.method public clearLock()V
    .registers 3

    const/4 v0, 0x0

    .line 352
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    const-wide/16 v0, 0x0

    .line 353
    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    .line 354
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    return-void
.end method

.method public getLockEuler([F)V
    .registers 4

    const/4 v0, 0x0

    .line 339
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    aput v1, p1, v0

    const/4 v0, 0x1

    .line 340
    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    aput p0, p1, v0

    return-void
.end method

.method public getSimEuler([F)V
    .registers 4

    const/4 v0, 0x0

    .line 345
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    aput v1, p1, v0

    const/4 v0, 0x1

    .line 346
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    aput v1, p1, v0

    const/4 v0, 0x2

    .line 347
    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    aput p0, p1, v0

    return-void
.end method

.method public isLocked()Z
    .registers 1

    .line 334
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    return p0
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 419
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 420
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setActive(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 45

    move-object/from16 v0, p0

    .line 539
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getHeight()I

    move-result v2

    if-lez v1, :cond_5d7

    if-gtz v2, :cond_10

    goto/16 :goto_5d7

    .line 541
    :cond_10
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v9, v3, Landroid/util/DisplayMetrics;->density:F

    int-to-float v6, v1

    const/high16 v10, 0x3f000000    # 0.5f

    mul-float v4, v6, v10

    int-to-float v7, v2

    const v3, 0x3f028f5c    # 0.51f

    mul-float v5, v7, v3

    .line 544
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-float v3, v3

    .line 545
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    long-to-float v8, v11

    const v11, 0x3a83126f    # 0.001f

    mul-float v19, v8, v11

    .line 548
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 549
    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockActive:Z

    const v20, 0x3f3851ec    # 0.72f

    const v21, 0x3f19999a    # 0.6f

    const v14, 0x3df5c28f    # 0.12f

    move/from16 v22, v10

    const/4 v10, 0x1

    move/from16 v16, v4

    const/4 v4, 0x0

    if-eqz v8, :cond_99

    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    if-nez v8, :cond_53

    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz v8, :cond_99

    .line 551
    :cond_53
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iget v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    invoke-static {v8, v11, v14}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lerpAngle(FFF)F

    move-result v8

    .line 552
    iget v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iget v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    sub-float/2addr v12, v11

    mul-float/2addr v12, v14

    add-float/2addr v11, v12

    .line 553
    iget v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    const v13, 0x3f6147ae    # 0.88f

    mul-float/2addr v12, v13

    .line 554
    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    sub-float/2addr v13, v8

    invoke-static {v13}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result v13

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    const v17, 0x3d4ccccd    # 0.05f

    cmpg-float v13, v13, v17

    if-gez v13, :cond_92

    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    sub-float/2addr v13, v11

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    cmpg-float v13, v13, v17

    if-gez v13, :cond_92

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v13

    cmpg-float v13, v13, v17

    if-gez v13, :cond_92

    .line 555
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockYaw:F

    iget v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lockPitch:F

    const/4 v12, 0x0

    .line 557
    :cond_92
    invoke-direct {v0, v8, v11, v12}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setSimPoseIfChanged(FFF)V

    .line 558
    iput-boolean v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    goto/16 :goto_10e

    .line 559
    :cond_99
    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz v8, :cond_10a

    move/from16 v17, v11

    move-wide/from16 v23, v12

    iget-wide v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->manualHoldUntilMs:J

    cmp-long v11, v23, v11

    if-ltz v11, :cond_10a

    .line 560
    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    if-eqz v8, :cond_b7

    .line 562
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    invoke-static {v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoPhaseMs(F)J

    move-result-wide v11

    sub-long v12, v23, v11

    iput-wide v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoStartMs:J

    .line 563
    iput-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    .line 565
    :cond_b7
    iget-wide v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoStartMs:J

    sub-long v12, v23, v11

    long-to-float v8, v12

    mul-float v8, v8, v17

    mul-float v11, v8, v20

    float-to-double v12, v11

    .line 566
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    const/high16 v13, 0x42a40000    # 82.0f

    mul-float/2addr v12, v13

    const v13, 0x3fb851ec    # 1.44f

    mul-float/2addr v13, v8

    float-to-double v14, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    const/high16 v14, 0x41400000    # 12.0f

    mul-float/2addr v13, v14

    add-float/2addr v12, v13

    const v13, 0x3f0a3d71    # 0.54f

    mul-float/2addr v8, v13

    add-float v8, v8, v21

    float-to-double v13, v8

    .line 567
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v8, v13

    const/high16 v13, 0x41700000    # 15.0f

    mul-float/2addr v8, v13

    const v13, 0x3eb33333    # 0.35f

    add-float/2addr v11, v13

    float-to-double v13, v11

    .line 568
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v11, v13

    const/high16 v13, -0x3f200000    # -7.0f

    mul-float/2addr v11, v13

    .line 570
    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    const v14, 0x3e4ccccd    # 0.2f

    invoke-static {v13, v12, v14}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lerpAngle(FFF)F

    move-result v12

    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    sub-float/2addr v8, v13

    mul-float/2addr v8, v14

    add-float/2addr v13, v8

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    sub-float/2addr v11, v8

    mul-float/2addr v11, v14

    add-float/2addr v8, v11

    invoke-direct {v0, v12, v13, v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setSimPoseIfChanged(FFF)V

    goto :goto_10e

    :cond_10a
    if-eqz v8, :cond_10e

    .line 574
    iput-boolean v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    .line 579
    :cond_10e
    :goto_10e
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cameraPreset:I

    const/4 v11, 0x2

    if-ne v8, v10, :cond_118

    const/high16 v8, 0x41e00000    # 28.0f

    :goto_115
    move v12, v8

    const/4 v8, 0x0

    goto :goto_121

    :cond_118
    if-ne v8, v11, :cond_11d

    const/high16 v8, 0x429c0000    # 78.0f

    goto :goto_115

    :cond_11d
    const/high16 v8, 0x43340000    # 180.0f

    const/high16 v12, 0x41000000    # 8.0f

    .line 586
    :goto_121
    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamYaw:F

    iget v14, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    add-float/2addr v8, v14

    invoke-static {v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result v8

    const v14, 0x3e23d70a    # 0.16f

    invoke-static {v13, v8, v14}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lerpAngle(FFF)F

    move-result v8

    iput v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamYaw:F

    .line 587
    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamPitch:F

    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    add-float/2addr v12, v13

    const/high16 v13, -0x3e700000    # -18.0f

    const/high16 v15, 0x42a80000    # 84.0f

    invoke-static {v12, v13, v15}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v12

    iget v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamPitch:F

    sub-float/2addr v12, v13

    mul-float/2addr v12, v14

    add-float/2addr v8, v12

    iput v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamPitch:F

    .line 588
    iget v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamYaw:F

    iget-object v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->camMat:[F

    invoke-static {v12, v8, v13}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->buildCameraMatrix(FF[F)V

    .line 591
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->renderQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    iget-boolean v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    const v14, 0x3e75c28f    # 0.24f

    if-eqz v13, :cond_161

    iget-boolean v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-nez v13, :cond_161

    const v13, 0x3eae147b    # 0.34f

    goto :goto_162

    :cond_161
    move v13, v14

    :goto_162
    invoke-static {v8, v12, v13, v8}, Lorg/lunaris/dolby/headtrack/QuatMath;->slerp([F[FF[F)V

    .line 592
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->renderQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curEulerDeg:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->toEulerDeg([F[F)V

    .line 594
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->renderQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->conjugate([F[F)V

    .line 595
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    .line 596
    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headLockedView:Z

    if-eqz v8, :cond_194

    .line 597
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    invoke-static {v8}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 598
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headMat:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    .line 599
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->stageMat:[F

    const/16 v13, 0x9

    invoke-static {v8, v4, v12, v4, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_1a7

    .line 601
    :cond_194
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->renderQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headMat:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    .line 602
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    invoke-static {v8}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 603
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->tmpQ:[F

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->stageMat:[F

    invoke-static {v8, v12}, Lorg/lunaris/dolby/headtrack/QuatMath;->toMatrix3([F[F)V

    :goto_1a7
    const v8, 0x3f8a3d71    # 1.08f

    mul-float v23, v3, v8

    .line 610
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bgGlow:Landroid/graphics/RadialGradient;

    const/16 v24, 0x14

    if-eqz v8, :cond_1c6

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cachedW:I

    if-ne v8, v1, :cond_1c6

    iget v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cachedH:I

    if-eq v8, v2, :cond_1bb

    goto :goto_1c6

    :cond_1bb
    move/from16 v26, v5

    move v1, v11

    move v5, v14

    move/from16 v11, v16

    const/4 v2, 0x0

    const v25, 0x3df5c28f    # 0.12f

    goto :goto_206

    .line 611
    :cond_1c6
    :goto_1c6
    iput v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cachedW:I

    iput v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cachedH:I

    .line 612
    iget-boolean v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v1, :cond_1d2

    const v2, -0x5b4f38

    goto :goto_1d5

    :cond_1d2
    const v2, -0x736a58

    :goto_1d5
    if-eqz v1, :cond_1da

    const/16 v1, 0x20

    goto :goto_1dc

    :cond_1da
    move/from16 v1, v24

    :goto_1dc
    invoke-static {v2, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v15

    .line 613
    iget v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    invoke-static {v1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v1

    move v2, v11

    .line 614
    new-instance v11, Landroid/graphics/RadialGradient;

    const v8, 0x3ee147ae    # 0.44f

    mul-float/2addr v8, v3

    const v12, 0x3df5c28f    # 0.12f

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v13, v5

    move/from16 v25, v12

    move v5, v14

    move/from16 v12, v16

    move/from16 v16, v1

    move v1, v2

    move v14, v8

    const/4 v2, 0x0

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object v8, v11

    move v11, v12

    move/from16 v26, v13

    iput-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bgGlow:Landroid/graphics/RadialGradient;

    .line 616
    :goto_206
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->glowPaint:Landroid/graphics/Paint;

    iget-object v12, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bgGlow:Landroid/graphics/RadialGradient;

    invoke-virtual {v8, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move v8, v5

    const/4 v5, 0x0

    move v12, v8

    .line 617
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->glowPaint:Landroid/graphics/Paint;

    move v13, v4

    const/4 v4, 0x0

    move/from16 v28, v3

    move/from16 v27, v13

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 621
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    array-length v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 622
    iput v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastSpCount:I

    .line 623
    iput v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->maxSpLevel:F

    .line 624
    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->audioPlaying:Z

    if-nez v4, :cond_23a

    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz v4, :cond_237

    goto :goto_23a

    :cond_237
    move/from16 v18, v27

    goto :goto_23c

    :cond_23a
    :goto_23a
    move/from16 v18, v10

    :goto_23c
    move/from16 v4, v27

    :goto_23e
    const/16 v29, 0x8

    const/16 v30, 0x7

    const/16 v31, 0x6

    const/16 v32, 0x5

    const/16 v33, 0x4

    const/16 v34, 0x3

    if-ge v4, v3, :cond_37c

    .line 626
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 628
    iget-boolean v6, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    if-eqz v6, :cond_2e6

    .line 629
    iget-wide v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    const-wide/16 v13, 0x0

    cmp-long v6, v6, v13

    if-eqz v6, :cond_284

    .line 630
    iget-wide v6, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    iget-wide v13, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long v6, v6, v13

    if-nez v6, :cond_27d

    const v6, 0x404ccccd    # 3.2f

    mul-float v6, v6, v19

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3d75c28f    # 0.06f

    mul-float/2addr v6, v7

    const v7, 0x3f70a3d7    # 0.94f

    add-float/2addr v6, v7

    move v15, v6

    goto :goto_27e

    :cond_27d
    move v15, v2

    :goto_27e
    move/from16 v42, v12

    move-object v12, v5

    move/from16 v5, v42

    goto :goto_2ec

    .line 633
    :cond_284
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v6, v6, v27

    iget v7, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    mul-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v10

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v1

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    mul-float/2addr v7, v8

    add-float v13, v6, v7

    .line 634
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v6, v6, v34

    iget v7, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    mul-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v33

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v32

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    mul-float/2addr v7, v8

    add-float v14, v6, v7

    .line 635
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v6, v6, v31

    iget v7, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    mul-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v30

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headToStageMat:[F

    aget v7, v7, v29

    iget v8, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    mul-float/2addr v7, v8

    add-float v15, v6, v7

    .line 636
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curEulerDeg:[F

    aget v16, v6, v27

    aget v17, v6, v10

    move/from16 v42, v12

    move-object v12, v5

    move/from16 v5, v42

    invoke-static/range {v12 .. v19}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->computeDirectionalSoundLevel(Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;FFFFFZF)F

    move-result v6

    mul-float v7, v6, v6

    const/high16 v8, 0x40000000    # 2.0f

    mul-float/2addr v6, v8

    const/high16 v8, 0x40400000    # 3.0f

    sub-float/2addr v8, v6

    mul-float v15, v7, v8

    goto :goto_2ec

    :cond_2e6
    move/from16 v42, v12

    move-object v12, v5

    move/from16 v5, v42

    move v15, v2

    .line 641
    :goto_2ec
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spLevel:[F

    aput v15, v6, v4

    .line 642
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->maxSpLevel:F

    cmpl-float v6, v15, v6

    if-lez v6, :cond_2f8

    iput v15, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->maxSpLevel:F

    :cond_2f8
    const v6, 0x3e8f5c29    # 0.28f

    mul-float/2addr v6, v15

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v15, v7

    const v7, 0x3ee66666    # 0.45f

    add-float/2addr v15, v7

    mul-float/2addr v6, v15

    .line 646
    iget v7, v12, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    if-ne v7, v1, :cond_30d

    const v7, 0x3fc985f0    # 1.5744f

    goto :goto_310

    :cond_30d
    const v7, 0x3fd1eb85    # 1.64f

    :goto_310
    add-float/2addr v7, v6

    .line 647
    iget v6, v12, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    mul-float/2addr v6, v7

    iget v8, v12, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    mul-float/2addr v8, v7

    iget v12, v12, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    mul-float/2addr v12, v7

    .line 648
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->stageMat:[F

    aget v13, v7, v27

    mul-float/2addr v13, v6

    aget v14, v7, v10

    mul-float/2addr v14, v8

    add-float/2addr v13, v14

    aget v14, v7, v1

    mul-float/2addr v14, v12

    add-float/2addr v13, v14

    .line 649
    aget v14, v7, v34

    mul-float/2addr v14, v6

    aget v15, v7, v33

    mul-float/2addr v15, v8

    add-float/2addr v14, v15

    aget v15, v7, v32

    mul-float/2addr v15, v12

    add-float/2addr v14, v15

    .line 650
    aget v15, v7, v31

    mul-float/2addr v15, v6

    aget v6, v7, v30

    mul-float/2addr v6, v8

    add-float/2addr v15, v6

    aget v6, v7, v29

    mul-float/2addr v6, v12

    add-float/2addr v15, v6

    move v6, v4

    const v4, 0x40ae6666    # 5.45f

    .line 651
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    move v12, v6

    move v6, v11

    move/from16 v7, v26

    move v11, v3

    move v3, v15

    move v15, v2

    move v2, v14

    move v14, v1

    move v1, v13

    move v13, v5

    move/from16 v5, v23

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->project(FFFFFFF[F)V

    move v3, v5

    move v4, v6

    move v5, v7

    .line 652
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrX:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    aget v6, v2, v27

    aput v6, v1, v12

    .line 653
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spScrY:[F

    aget v6, v2, v10

    aput v6, v1, v12

    .line 654
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    aget v2, v2, v14

    aput v2, v1, v12

    .line 655
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    aput v12, v1, v12

    add-int/lit8 v1, v12, 0x1

    move/from16 v23, v3

    move/from16 v26, v5

    move v3, v11

    move v12, v13

    move v2, v15

    move v11, v4

    move v4, v1

    move v1, v14

    goto/16 :goto_23e

    :cond_37c
    move v14, v1

    move v15, v2

    move v4, v11

    move v13, v12

    move/from16 v5, v26

    move v11, v3

    move/from16 v3, v23

    .line 657
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spOrder:[I

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spCamZ:[F

    invoke-static {v1, v2, v11}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->sortIndicesByZ([I[FI)V

    .line 658
    invoke-direct {v0, v11, v9}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->layoutBadges(IF)V

    move/from16 v12, v27

    :goto_391
    const/16 v1, 0x1a4

    if-ge v12, v1, :cond_52f

    .line 662
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUX:[F

    aget v1, v1, v12

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUY:[F

    aget v2, v2, v12

    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotUZ:[F

    aget v6, v6, v12

    .line 663
    iget-object v7, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOuter:[Z

    aget-boolean v7, v7, v12

    if-eqz v7, :cond_3f9

    const v8, 0x4019999a    # 2.4f

    mul-float/2addr v8, v2

    const v16, 0x3ff33333    # 1.9f

    mul-float v16, v16, v6

    add-float v8, v8, v16

    mul-float v16, v19, v22

    add-float v8, v8, v16

    move/from16 v17, v14

    float-to-double v14, v8

    .line 670
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v8, v14

    const v14, 0x3c23d70a    # 0.01f

    mul-float v15, v8, v14

    const v8, 0x400ccccd    # 2.2f

    mul-float/2addr v8, v6

    const/high16 v23, 0x40000000    # 2.0f

    mul-float v23, v23, v1

    add-float v8, v8, v23

    const v23, 0x3f59999a    # 0.85f

    mul-float v23, v23, v16

    sub-float v8, v8, v23

    move/from16 v23, v14

    move/from16 v26, v15

    float-to-double v14, v8

    .line 671
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    double-to-float v8, v14

    mul-float v15, v8, v23

    const v8, 0x40066666    # 2.1f

    mul-float/2addr v8, v1

    const/high16 v14, 0x40200000    # 2.5f

    mul-float/2addr v14, v2

    sub-float/2addr v8, v14

    mul-float v16, v16, v20

    add-float v8, v8, v16

    float-to-double v13, v8

    .line 672
    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v8, v13

    mul-float v8, v8, v23

    move v13, v8

    move v8, v15

    move/from16 v15, v26

    goto :goto_3fe

    :cond_3f9
    move/from16 v17, v14

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    :goto_3fe
    move/from16 v14, v27

    move/from16 v23, v14

    const/16 v26, 0x0

    :goto_404
    if-ge v14, v11, :cond_493

    .line 679
    iget-object v10, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->spLevel:[F

    aget v10, v10, v14

    const v36, 0x3d23d70a    # 0.04f

    cmpg-float v36, v10, v36

    if-gtz v36, :cond_41b

    move/from16 v36, v1

    move/from16 v37, v2

    :goto_415
    move/from16 v39, v3

    move/from16 v38, v4

    goto/16 :goto_486

    :cond_41b
    move/from16 v36, v1

    .line 681
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    move/from16 v37, v2

    .line 682
    iget v2, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->ux:F

    mul-float v2, v2, v36

    move/from16 v38, v2

    iget v2, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uy:F

    mul-float v2, v2, v37

    add-float v2, v38, v2

    move/from16 v38, v2

    iget v2, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->uz:F

    mul-float/2addr v2, v6

    add-float v2, v38, v2

    const v38, 0x3ee66666    # 0.45f

    cmpg-float v38, v2, v38

    if-gez v38, :cond_442

    goto :goto_415

    :cond_442
    const/high16 v38, 0x3f800000    # 1.0f

    sub-float v2, v38, v2

    move/from16 v39, v3

    move/from16 v38, v4

    .line 685
    iget-wide v3, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    move-wide/from16 v40, v3

    iget-wide v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long v3, v40, v3

    if-nez v3, :cond_456

    const/4 v4, 0x1

    goto :goto_458

    :cond_456
    move/from16 v4, v27

    :goto_458
    if-eqz v7, :cond_464

    if-eqz v4, :cond_460

    const v3, 0x3e333333    # 0.175f

    goto :goto_46c

    :cond_460
    const v3, 0x3e19999a    # 0.15f

    goto :goto_46c

    :cond_464
    if-eqz v4, :cond_46a

    const v3, 0x3e0f5c29    # 0.14f

    goto :goto_46c

    :cond_46a
    move/from16 v3, v25

    :goto_46c
    neg-float v2, v2

    div-float/2addr v2, v3

    float-to-double v2, v2

    .line 687
    invoke-static {v2, v3}, Ljava/lang/Math;->exp(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v2, v10

    cmpl-float v3, v2, v26

    if-lez v3, :cond_486

    .line 690
    iget v1, v1, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->tier:I

    const/4 v3, 0x1

    if-ne v1, v3, :cond_481

    move/from16 v1, v17

    goto :goto_482

    :cond_481
    const/4 v1, 0x1

    :goto_482
    move/from16 v23, v1

    move/from16 v26, v2

    :cond_486
    :goto_486
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, v36

    move/from16 v2, v37

    move/from16 v4, v38

    move/from16 v3, v39

    const/4 v10, 0x1

    goto/16 :goto_404

    :cond_493
    move/from16 v36, v1

    move/from16 v37, v2

    move/from16 v39, v3

    move/from16 v38, v4

    if-eqz v7, :cond_4a1

    const v1, 0x3ecccccd    # 0.4f

    goto :goto_4a4

    :cond_4a1
    const v1, 0x3eb851ec    # 0.36f

    :goto_4a4
    mul-float v1, v1, v26

    const v2, 0x3ecccccd    # 0.4f

    mul-float v3, v26, v21

    add-float/2addr v3, v2

    mul-float/2addr v1, v3

    if-eqz v7, :cond_4b3

    const v2, 0x3ffd70a4    # 1.98f

    goto :goto_4b6

    :cond_4b3
    const v2, 0x3fd1eb85    # 1.64f

    :goto_4b6
    add-float/2addr v2, v1

    mul-float v1, v36, v2

    add-float/2addr v1, v15

    mul-float v3, v37, v2

    add-float/2addr v3, v8

    mul-float/2addr v6, v2

    add-float/2addr v6, v13

    .line 700
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->stageMat:[F

    aget v4, v2, v27

    mul-float/2addr v4, v1

    const/16 v35, 0x1

    aget v7, v2, v35

    mul-float/2addr v7, v3

    add-float/2addr v4, v7

    aget v7, v2, v17

    mul-float/2addr v7, v6

    add-float/2addr v4, v7

    .line 701
    aget v7, v2, v34

    mul-float/2addr v7, v1

    aget v8, v2, v33

    mul-float/2addr v8, v3

    add-float/2addr v7, v8

    aget v8, v2, v32

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    .line 702
    aget v8, v2, v31

    mul-float/2addr v8, v1

    aget v1, v2, v30

    mul-float/2addr v1, v3

    add-float/2addr v8, v1

    aget v1, v2, v29

    mul-float/2addr v1, v6

    add-float v3, v8, v1

    move v1, v4

    const v4, 0x40ae6666    # 5.45f

    .line 703
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    move v2, v7

    move/from16 v6, v38

    move v7, v5

    move/from16 v5, v39

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->project(FFFFFFF[F)V

    move v4, v6

    move v5, v7

    .line 704
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSX:[F

    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    aget v3, v2, v27

    aput v3, v1, v12

    .line 705
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotSY:[F

    const/16 v35, 0x1

    aget v3, v2, v35

    aput v3, v1, v12

    .line 706
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotCZ:[F

    aget v2, v2, v17

    aput v2, v1, v12

    .line 707
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotEnergy:[F

    aput v26, v1, v12

    .line 708
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotAccent:[I

    const v2, 0x3d75c28f    # 0.06f

    cmpl-float v2, v26, v2

    if-lez v2, :cond_51a

    goto :goto_51c

    :cond_51a
    move/from16 v23, v27

    :goto_51c
    aput v23, v1, v12

    .line 709
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOrder:[I

    aput v12, v1, v12

    add-int/lit8 v12, v12, 0x1

    move/from16 v14, v17

    move/from16 v3, v39

    const/4 v10, 0x1

    const v13, 0x3e75c28f    # 0.24f

    const/4 v15, 0x0

    goto/16 :goto_391

    :cond_52f
    move/from16 v39, v3

    .line 711
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotOrder:[I

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dotCZ:[F

    invoke-static {v2, v3, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->sortIndicesByZ([I[FI)V

    const v1, 0x40ae6666    # 5.45f

    div-float v23, v39, v1

    mul-float v6, v23, v21

    const/4 v3, 0x1

    move-object/from16 v1, p1

    move v2, v9

    .line 715
    invoke-direct/range {v0 .. v6}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawFibonacciDotLayer(Landroid/graphics/Canvas;FZFFF)V

    move/from16 v23, v6

    const/4 v7, 0x1

    move-object/from16 v0, p0

    move v3, v2

    move v6, v5

    move v2, v11

    move v5, v4

    move/from16 v4, v19

    .line 716
    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawSpeakerFocusNodes(Landroid/graphics/Canvas;IFFFFZ)V

    move v9, v3

    move v4, v5

    move v5, v6

    const v1, 0x40ae6666    # 5.45f

    .line 719
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    move v6, v4

    move v4, v1

    const/4 v1, 0x0

    const v2, -0x406b851f    # -1.16f

    const v3, 0x3ca3d70a    # 0.02f

    move v7, v5

    move/from16 v5, v39

    invoke-direct/range {v0 .. v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->project(FFFFFFF[F)V

    move v3, v5

    move v4, v6

    move v5, v7

    .line 720
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->fillPaint:Landroid/graphics/Paint;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v2, :cond_576

    const/16 v24, 0x30

    :cond_576
    move/from16 v2, v24

    const/high16 v6, -0x1000000

    invoke-static {v6, v2}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v1, v1, v28

    const/high16 v2, 0x41600000    # 14.0f

    .line 722
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->curCamPitch:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    float-to-double v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    const v6, 0x3f51eb85    # 0.82f

    const v12, 0x3e75c28f    # 0.24f

    invoke-static {v2, v12, v6}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result v2

    mul-float/2addr v2, v1

    .line 723
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->pTmp:[F

    aget v7, v6, v27

    sub-float v14, v7, v1

    const/16 v35, 0x1

    aget v6, v6, v35

    sub-float v15, v6, v2

    add-float v16, v7, v1

    add-float v17, v6, v2

    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->fillPaint:Landroid/graphics/Paint;

    move-object/from16 v13, p1

    move-object/from16 v18, v1

    invoke-virtual/range {v13 .. v18}, Landroid/graphics/Canvas;->drawOval(FFFFLandroid/graphics/Paint;)V

    const v2, 0x40ae6666    # 5.45f

    move-object/from16 v1, p1

    .line 726
    invoke-direct/range {v0 .. v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawFrostedOvalHeadWithTws(Landroid/graphics/Canvas;FFFF)V

    const/4 v3, 0x0

    move-object/from16 v0, p0

    move v2, v9

    move/from16 v6, v23

    .line 729
    invoke-direct/range {v0 .. v6}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawFibonacciDotLayer(Landroid/graphics/Canvas;FZFFF)V

    const/4 v7, 0x0

    move v3, v2

    move v6, v5

    move v2, v11

    move v5, v4

    move/from16 v4, v19

    .line 730
    invoke-direct/range {v0 .. v7}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->drawSpeakerFocusNodes(Landroid/graphics/Canvas;IFFFFZ)V

    :cond_5d7
    :goto_5d7
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13

    .line 425
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 426
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_124

    const-wide/16 v5, 0x578

    if-eq v2, v4, :cond_d0

    const/4 v7, 0x2

    if-eq v2, v7, :cond_1f

    const/4 v7, 0x3

    if-eq v2, v7, :cond_d0

    .line 485
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    .line 434
    :cond_1f
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastX:F

    sub-float p1, v0, p1

    .line 435
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastY:F

    sub-float v2, v1, v2

    .line 436
    iget v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->downX:F

    sub-float v7, v0, v7

    float-to-double v7, v7

    iget v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->downY:F

    sub-float v9, v1, v9

    float-to-double v9, v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v7, v7

    .line 437
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x41000000    # 8.0f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    if-lez v7, :cond_49

    .line 438
    iput-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragging:Z

    .line 440
    :cond_49
    iget-boolean v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragging:Z

    if-eqz v7, :cond_cb

    .line 441
    iget-boolean v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    if-eqz v7, :cond_aa

    .line 442
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->unlockByUser()V

    .line 443
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    add-long/2addr v7, v5

    iput-wide v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->manualHoldUntilMs:J

    .line 446
    iget v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    invoke-direct {p0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragSign(Z)F

    move-result v6

    mul-float/2addr v6, p1

    const p1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v6, p1

    add-float/2addr v5, v6

    invoke-static {v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    .line 447
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragSign(Z)F

    move-result v3

    mul-float/2addr v3, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v2

    add-float/2addr p1, v3

    const/high16 v2, -0x3dcc0000    # -45.0f

    const/high16 v3, 0x42340000    # 45.0f

    invoke-static {p1, v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    .line 448
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    const v2, -0x42b33333    # -0.05f

    mul-float/2addr p1, v2

    const/high16 v2, -0x3e900000    # -15.0f

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {p1, v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    .line 449
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    invoke-static {v2, v3, p1, v5}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 450
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz p1, :cond_c8

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iget v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    invoke-interface {p1, v2, v3, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSimEulerChanged(FFF)V

    goto :goto_c8

    .line 453
    :cond_aa
    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr p1, v5

    sub-float/2addr v3, p1

    invoke-static {v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->wrap180(F)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    .line 454
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v3

    add-float/2addr p1, v2

    const/high16 v2, -0x3df40000    # -35.0f

    const/high16 v3, 0x425c0000    # 55.0f

    invoke-static {p1, v2, v3}, Lorg/lunaris/dolby/headtrack/QuatMath;->clamp(FFF)F

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    .line 456
    :cond_c8
    :goto_c8
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    .line 458
    :cond_cb
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastX:F

    .line 459
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastY:F

    return v4

    .line 464
    :cond_d0
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_dd

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    invoke-interface {v2, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 465
    :cond_dd
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragging:Z

    if-nez v2, :cond_123

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v4, :cond_123

    .line 466
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 467
    iget-wide v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastTapMs:J

    sub-long v7, v2, v7

    const-wide/16 v9, 0x118

    cmp-long p1, v7, v9

    if-gez p1, :cond_11b

    const/4 p1, 0x0

    .line 468
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    .line 469
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    .line 470
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    if-eqz v0, :cond_11e

    .line 471
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->unlockByUser()V

    .line 472
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, v5

    iput-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->manualHoldUntilMs:J

    .line 473
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    .line 474
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    invoke-static {v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->identity([F)V

    .line 475
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    if-eqz v0, :cond_11e

    invoke-interface {v0, p1, p1, p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;->onSimEulerChanged(FFF)V

    goto :goto_11e

    .line 478
    :cond_11b
    invoke-direct {p0, v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->hitTestSpeaker(FF)V

    .line 480
    :cond_11e
    :goto_11e
    iput-wide v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastTapMs:J

    .line 481
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    :cond_123
    return v4

    .line 428
    :cond_124
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastX:F

    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->downX:F

    .line 429
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastY:F

    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->downY:F

    .line 430
    iput-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->dragging:Z

    .line 431
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_13b

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    invoke-interface {p0, v4}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_13b
    return v4
.end method

.method public setActive(Z)V
    .registers 3

    .line 408
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->active:Z

    if-ne v0, p1, :cond_5

    goto :goto_1a

    .line 409
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->active:Z

    .line 410
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->removeCallbacks(Ljava/lang/Runnable;)Z

    if-eqz p1, :cond_1a

    .line 412
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    .line 413
    :cond_15
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->postOnAnimation(Ljava/lang/Runnable;)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public setAudioPlaying(Z)V
    .registers 2

    .line 381
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->audioPlaying:Z

    .line 382
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    return-void
.end method

.method public setChannelMask(J)V
    .registers 7

    .line 393
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->currentMask:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_7

    return-void

    .line 394
    :cond_7
    iput-wide p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->currentMask:J

    .line 395
    invoke-static {p1, p2}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->fromMask(J)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->speakers:Ljava/util/List;

    const/4 p2, 0x0

    .line 396
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->lastSpCount:I

    .line 397
    iget-wide v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-eqz p2, :cond_3a

    .line 399
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 400
    iget-wide v0, p2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->bit:J

    iget-wide v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->selectedSpeakerBit:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_1e

    iget-boolean p2, p2, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->active:Z

    if-eqz p2, :cond_1e

    goto :goto_3a

    .line 402
    :cond_37
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->unlockByUser()V

    .line 404
    :cond_3a
    :goto_3a
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    return-void
.end method

.method public setHeadQuaternion(FFFF)V
    .registers 6

    .line 316
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    if-nez v0, :cond_1a

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz v0, :cond_9

    goto :goto_1a

    .line 317
    :cond_9
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    const/4 v0, 0x0

    aput p1, p0, v0

    const/4 p1, 0x1

    aput p2, p0, p1

    const/4 p1, 0x2

    aput p3, p0, p1

    const/4 p1, 0x3

    aput p4, p0, p1

    .line 318
    invoke-static {p0}, Lorg/lunaris/dolby/headtrack/QuatMath;->normalize([F)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method public setListener(Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;)V
    .registers 2

    .line 290
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->listener:Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;

    return-void
.end method

.method public setModes(ZZIZ)V
    .registers 8

    const/4 v0, 0x1

    if-eqz p2, :cond_9

    .line 364
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-nez v1, :cond_9

    move v1, v0

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    .line 365
    :goto_a
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    .line 366
    iput-boolean p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    .line 367
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cameraPreset:I

    if-eq v2, p3, :cond_19

    .line 368
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->cameraPreset:I

    const/4 p3, 0x0

    .line 369
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamYawOff:F

    .line 370
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->userCamPitchOff:F

    .line 372
    :cond_19
    iput-boolean p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headLockedView:Z

    if-eqz v1, :cond_1f

    .line 373
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    :cond_1f
    if-eqz p1, :cond_2e

    if-nez p2, :cond_2e

    .line 375
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    iget p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    iget p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    iget-object p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    invoke-static {p1, p2, p3, p4}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 377
    :cond_2e
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    return-void
.end method

.method public setPalette(IIIIIIIIIZ)V
    .registers 12

    .line 296
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    if-ne v0, p2, :cond_17

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    if-ne v0, p5, :cond_17

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    if-ne v0, p1, :cond_17

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-ne v0, p10, :cond_17

    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurfaceVariant:I

    if-eq v0, p8, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    .line 298
    :goto_18
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colBg:I

    .line 299
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimary:I

    .line 300
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnPrimary:I

    .line 301
    iput p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colPrimaryContainer:I

    .line 302
    iput p5, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colTertiary:I

    .line 303
    iput p6, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colSurfaceHighest:I

    .line 304
    iput p7, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurface:I

    .line 305
    iput p8, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOnSurfaceVariant:I

    .line 306
    iput p9, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->colOutline:I

    .line 307
    iput-boolean p10, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->darkTheme:Z

    if-eqz v0, :cond_34

    const/4 p1, 0x0

    .line 309
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->bgGlow:Landroid/graphics/RadialGradient;

    .line 310
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->rebuildColorFilters()V

    .line 312
    :cond_34
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    return-void
.end method

.method public setSimEuler(FFF)V
    .registers 6

    .line 322
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simYaw:F

    .line 323
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simPitch:F

    .line 324
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simRoll:F

    .line 325
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->autoDemo:Z

    if-eqz v0, :cond_d

    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->demoNeedsResync:Z

    .line 326
    :cond_d
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->simMode:Z

    if-eqz v1, :cond_1b

    if-nez v0, :cond_1b

    .line 327
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->headQ:[F

    invoke-static {p1, p2, p3, v0}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 328
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->invalidate()V

    :cond_1b
    return-void
.end method
