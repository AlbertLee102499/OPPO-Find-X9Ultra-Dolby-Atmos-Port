.class public final Lorg/lunaris/dolby/headtrack/HeadTrackPageView;
.super Landroid/widget/ScrollView;
.source "HeadTrackPageView.java"

# interfaces
.implements Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;,
        Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;,
        Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;,
        Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;,
        Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;
    }
.end annotation


# instance fields
.field private autoDemo:Z

.field private btnCalibrate:Landroid/widget/TextView;

.field private btnCamera:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

.field private btnRecenter:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

.field private cOnPrimary:I

.field private cOnPrimaryContainer:I

.field private cOnSecondaryContainer:I

.field private cOnSurface:I

.field private cOnSurfaceVariant:I

.field private cOnTertiaryContainer:I

.field private cOutlineVariant:I

.field private cPrimary:I

.field private cPrimaryContainer:I

.field private cSecondaryContainer:I

.field private cSurfaceContainer:I

.field private cSurfaceHigh:I

.field private cSurfaceHighest:I

.field private cTertiary:I

.field private cTertiaryContainer:I

.field private calBtnPrimary:Landroid/widget/TextView;

.field private calBtnSecondary:Landroid/widget/TextView;

.field private calClose:Landroid/widget/TextView;

.field private calCountdownSec:I

.field private final calCountdownTask:Ljava/lang/Runnable;

.field private calDesc:Landroid/widget/TextView;

.field private calMetric:Landroid/widget/TextView;

.field private calPanel:Landroid/widget/LinearLayout;

.field private calPanelOpen:Z

.field private final calPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

.field private calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

.field private calProgRow:Landroid/widget/LinearLayout;

.field private final calRawQ:[F

.field private final calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

.field private calTitle:Landroid/widget/TextView;

.field private final camBtns:[Landroid/widget/TextView;

.field private camPreset:I

.field private camSegmentBg:Landroid/widget/LinearLayout;

.field private chCardTitle:Landroid/widget/TextView;

.field private chSummary:Landroid/widget/TextView;

.field private channelCard:Landroid/widget/LinearLayout;

.field private chipBed:Landroid/widget/TextView;

.field private chipLfe:Landroid/widget/TextView;

.field private chipTop:Landroid/widget/TextView;

.field private final ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

.field private ctrlCard:Landroid/widget/LinearLayout;

.field private ctrlCardTitle:Landroid/widget/TextView;

.field private darkTheme:Z

.field private final dp:F

.field private driveHeadsetAudio:Z

.field private fixedStageMode:Z

.field private formatBadge:Landroid/widget/TextView;

.field private heroCard:Landroid/widget/LinearLayout;

.field private pageSelected:Z

.field private pitchLbl:Landroid/widget/TextView;

.field private pitchVal:Landroid/widget/TextView;

.field private rollLbl:Landroid/widget/TextView;

.field private rollVal:Landroid/widget/TextView;

.field private final root:Landroid/widget/LinearLayout;

.field private selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

.field private simMode:Z

.field private stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

.field private stageHint:Landroid/widget/TextView;

.field private statusPill:Landroid/widget/TextView;

.field private subtitleView:Landroid/widget/TextView;

.field private swDemo:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

.field private swDemoSub:Landroid/widget/TextView;

.field private swDemoTitle:Landroid/widget/TextView;

.field private swDriveAudio:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

.field private swDriveSub:Landroid/widget/TextView;

.field private swDriveTitle:Landroid/widget/TextView;

.field private swLock:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

.field private swLockSub:Landroid/widget/TextView;

.field private swLockTitle:Landroid/widget/TextView;

.field private swSim:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

.field private swSimSub:Landroid/widget/TextView;

.field private swSimTitle:Landroid/widget/TextView;

.field private telemetryBox:Landroid/widget/LinearLayout;

.field private titleView:Landroid/widget/TextView;

.field private final tmpEuler:[F

.field private final tmpSimQ:[F

.field private topInsetPx:I

.field private updatingSwitches:Z

.field private userToggledSim:Z

.field private yawGauge:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

.field private yawLbl:Landroid/widget/TextView;

.field private yawVal:Landroid/widget/TextView;

.field private final zh:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)I
    .registers 1

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcalPanelOpen(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetctrl(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Lorg/lunaris/dolby/headtrack/HeadTrackController;
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdriveHeadsetAudio(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z
    .registers 1

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettmpSimQ(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)[F
    .registers 1

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcalCountdownSec(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;I)V
    .registers 2

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputselectedSpeaker(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;)V
    .registers 2

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyHeadsetDrive(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyHeadsetDrive()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbeginCalibrationCaptureNow(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->beginCalibrationCaptureNow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misSimulating(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)Z
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isSimulating()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateAngles(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;FFF)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateAngles(FFF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCalibrationPanelUi(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStageHint(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V
    .registers 1

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateStageHint()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwithAlpha(II)I
    .registers 2

    invoke-static {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 125
    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 28
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "zh"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    .line 52
    new-instance v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-direct {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;-><init>()V

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    const/4 v1, 0x4

    .line 53
    new-array v2, v1, [F

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calRawQ:[F

    .line 54
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    .line 55
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    .line 56
    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;

    invoke-direct {v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$1;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownTask:Ljava/lang/Runnable;

    .line 69
    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda6;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    const/4 v2, 0x3

    .line 88
    new-array v3, v2, [Landroid/widget/TextView;

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camBtns:[Landroid/widget/TextView;

    .line 92
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->userToggledSim:Z

    .line 95
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 96
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    const/4 v3, 0x1

    .line 97
    iput-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    .line 98
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->fixedStageMode:Z

    .line 99
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camPreset:I

    .line 100
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updatingSwitches:Z

    .line 101
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pageSelected:Z

    const/4 v4, 0x0

    .line 102
    iput-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 103
    new-array v1, v1, [F

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    .line 104
    new-array v1, v2, [F

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpEuler:[F

    const v1, -0xe5e4e0

    .line 107
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    const v1, -0xdad9d4

    .line 108
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    const v1, -0xcccac3

    .line 109
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    const v1, -0x553801

    .line 110
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    const v1, -0xf5cfa1

    .line 111
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    const v1, -0xd7b889

    .line 112
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    const v1, -0x291c01

    .line 113
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    const v1, -0xc1b8a7

    .line 114
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSecondaryContainer:I

    const v1, -0x251d07

    .line 115
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSecondaryContainer:I

    const v1, -0x224320

    .line 116
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiary:I

    const v1, -0xa8c1a4

    .line 117
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiaryContainer:I

    const v1, -0x52703

    .line 118
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnTertiaryContainer:I

    const v1, -0x1c1d1a

    .line 119
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    const v1, -0x3b3930

    .line 120
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    const v1, -0xbbb8b1

    .line 121
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    .line 122
    iput-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->darkTheme:Z

    .line 126
    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->get(Landroid/content/Context;)Lorg/lunaris/dolby/headtrack/HeadTrackController;

    move-result-object v1

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    .line 127
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp:F

    .line 129
    invoke-virtual {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setFillViewport(Z)V

    .line 130
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setVerticalScrollBarEnabled(Z)V

    .line 131
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setClipToPadding(Z)V

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    .line 134
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->addView(Landroid/view/View;)V

    .line 139
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildHeader(Landroid/content/Context;)V

    .line 140
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildHeroCard(Landroid/content/Context;)V

    .line 141
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildChannelCard(Landroid/content/Context;)V

    .line 142
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildControlCard(Landroid/content/Context;)V

    .line 144
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->resolveStatusBarHeight()I

    move-result p1

    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    .line 145
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyPadding()V

    .line 146
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyPalette()V

    .line 147
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncUiState()V

    return-void
.end method

.method private applyHeadsetDrive()V
    .registers 9

    .line 1057
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    if-nez v0, :cond_a

    .line 1058
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->clearSimulatedPose()V

    return-void

    .line 1059
    :cond_a
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isSimulating()Z

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_38

    .line 1060
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpEuler:[F

    invoke-virtual {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getSimEuler([F)V

    .line 1061
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpEuler:[F

    aget v5, v0, v4

    aget v6, v0, v3

    aget v0, v0, v2

    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    invoke-static {v5, v6, v0, v7}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 1062
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    aget v4, p0, v4

    aget v3, p0, v3

    aget v2, p0, v2

    aget p0, p0, v1

    invoke-virtual {v0, v4, v3, v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pushSimulatedPose(FFFF)V

    return-void

    .line 1063
    :cond_38
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->isLocked()Z

    move-result v0

    if-eqz v0, :cond_63

    .line 1064
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpEuler:[F

    invoke-virtual {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->getLockEuler([F)V

    .line 1065
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpEuler:[F

    aget v5, v0, v4

    aget v0, v0, v3

    const/4 v6, 0x0

    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    invoke-static {v5, v0, v6, v7}, Lorg/lunaris/dolby/headtrack/QuatMath;->fromEulerDeg(FFF[F)V

    .line 1066
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->tmpSimQ:[F

    aget v4, p0, v4

    aget v3, p0, v3

    aget v2, p0, v2

    aget p0, p0, v1

    invoke-virtual {v0, v4, v3, v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->pushSimulatedPose(FFFF)V

    return-void

    .line 1068
    :cond_63
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->clearSimulatedPose()V

    return-void
.end method

.method private applyPadding()V
    .registers 4

    const/16 v0, 0x10

    .line 181
    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v0

    .line 182
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    add-int/2addr v1, v2

    const/16 v2, 0x8a

    .line 183
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    .line 184
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-void
.end method

.method private applyPalette()V
    .registers 13

    .line 1126
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setBackgroundColor(I)V

    .line 1127
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->titleView:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1128
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1129
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnRecenter:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    invoke-virtual {v0, v1, v2, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setColors(III)V

    .line 1130
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCamera:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    invoke-virtual {v0, v1, v2, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setColors(III)V

    .line 1132
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    const/16 v2, 0x18

    const/4 v3, 0x0

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1133
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    const/16 v4, 0x10

    invoke-direct {p0, v1, v4, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1134
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1135
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1136
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camSegmentBg:Landroid/widget/LinearLayout;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    const/16 v2, 0x12

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1138
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    const/16 v2, 0x32

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1139
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1140
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1142
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1143
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1144
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1145
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1146
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    invoke-virtual {v0, v1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->setColors(II)V

    .line 1147
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    invoke-direct {p0, v0, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1148
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    new-instance v4, Landroid/graphics/drawable/RippleDrawable;

    iget v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    const/16 v6, 0x48

    .line 1149
    invoke-static {v5, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v5

    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-direct {v4, v5, v0, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1148
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1150
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1151
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    const/4 v4, 0x1

    invoke-direct {p0, v0, v2, v1, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1152
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    const/16 v5, 0x38

    .line 1153
    invoke-static {v4, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-direct {v2, v4, v0, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1152
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1154
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1155
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 1156
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    .line 1158
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawLbl:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1159
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchLbl:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1160
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollLbl:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1161
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawVal:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1162
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchVal:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1163
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollVal:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1164
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawGauge:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    invoke-virtual {v0, v1, v2, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->setColors(III)V

    .line 1166
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chCardTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1167
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1168
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipBed:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    const/16 v2, 0xe

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1169
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipBed:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1170
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipLfe:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSecondaryContainer:I

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1171
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipLfe:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSecondaryContainer:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1172
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipTop:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiaryContainer:I

    invoke-direct {p0, v1, v2, v3, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1173
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipTop:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnTertiaryContainer:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1175
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCardTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1176
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimSub:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1177
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoSub:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1178
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveSub:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1179
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockTitle:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockSub:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1180
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSim:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->styleSwitch(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    .line 1181
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemo:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->styleSwitch(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    .line 1182
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveAudio:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->styleSwitch(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    .line 1183
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLock:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->styleSwitch(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    .line 1185
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    iget v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    iget v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiary:I

    iget v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    iget v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    iget v9, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    iget v10, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    iget-boolean v11, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->darkTheme:Z

    invoke-virtual/range {v1 .. v11}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setPalette(IIIIIIIIIZ)V

    .line 1188
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCamButtons()V

    .line 1189
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateStatusBadge()V

    return-void
.end method

.method private beginCalibrationCaptureNow()V
    .registers 4

    .line 720
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-nez v0, :cond_5

    return-void

    .line 721
    :cond_5
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isPlaybackReadyForCalibration()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_15

    .line 722
    iput v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    .line 723
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 724
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void

    .line 727
    :cond_15
    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->performHapticFeedback(I)Z

    .line 728
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->recenter()V

    .line 729
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setRawPoseListener(Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;)V

    .line 730
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->start(J)V

    .line 731
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 732
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void
.end method

.method private buildCalibrationPanel(Landroid/content/Context;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 349
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    .line 350
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 351
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    const/16 v4, 0xe

    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    const/16 v6, 0xc

    invoke-direct {v0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {v0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-virtual {v2, v5, v7, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 352
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 354
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 355
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 356
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 358
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    const/high16 v9, 0x41580000    # 13.5f

    .line 359
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 360
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    const-string v9, "sans-serif-medium"

    invoke-static {v9, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 361
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 363
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    .line 364
    iget-boolean v9, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v9, :cond_6f

    const-string v9, "\u6536\u8d77"

    goto :goto_71

    :cond_6f
    const-string v9, "Close"

    :goto_71
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 365
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 366
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v12

    const/4 v13, 0x3

    invoke-direct {v0, v13}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v14

    const/4 v15, 0x2

    invoke-direct {v0, v15}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {v0, v13}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v13

    invoke-virtual {v8, v12, v14, v4, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 367
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    new-instance v8, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda0;

    invoke-direct {v8, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda0;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 371
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calClose:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 375
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    const v4, 0x41433333    # 12.2f

    .line 376
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 377
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v15}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 378
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    const/4 v4, 0x6

    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-virtual {v2, v6, v4, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 379
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 382
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    .line 383
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 384
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 385
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    const/16 v4, 0xa

    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-virtual {v2, v6, v6, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 386
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 388
    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    invoke-direct {v2, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    .line 389
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {v2, v6, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 390
    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 391
    iget-object v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    invoke-virtual {v8, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    .line 394
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 395
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v2, v8, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 396
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 400
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 401
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800015

    .line 402
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 404
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    const/high16 v6, 0x41480000    # 12.5f

    .line 405
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 406
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 407
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    const/16 v8, 0xe

    invoke-direct {v0, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v9

    const/4 v11, 0x7

    invoke-direct {v0, v11}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v13

    invoke-direct {v0, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {v0, v11}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v14

    invoke-virtual {v3, v9, v13, v8, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 408
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    new-instance v8, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda1;

    invoke-direct {v8, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda1;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 412
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 414
    invoke-direct {v0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 415
    iget-object v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 417
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    .line 418
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 419
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 420
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-direct {v0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {v0, v11}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-direct {v0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-direct {v0, v11}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 421
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda2;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 425
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 431
    invoke-direct {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 432
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildChannelCard(Landroid/content/Context;)V
    .registers 9

    .line 458
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x12

    .line 459
    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 461
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chCardTitle:Landroid/widget/TextView;

    .line 462
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_2b

    const-string v1, "\u58f0\u573a\u4e0e\u58f0\u9053\u5e03\u5c40"

    goto :goto_2d

    :cond_2b
    const-string v1, "Soundstage & channels"

    :goto_2d
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 463
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chCardTitle:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 464
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chCardTitle:Landroid/widget/TextView;

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 465
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chCardTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 467
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    const/high16 v1, 0x41500000    # 13.0f

    .line 468
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 469
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 470
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 472
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 474
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeChip(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipBed:Landroid/widget/TextView;

    .line 475
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeChip(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipLfe:Landroid/widget/TextView;

    .line 476
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeChip(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipTop:Landroid/widget/TextView;

    .line 477
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0x8

    .line 478
    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-virtual {p1, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 479
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 480
    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 481
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 482
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipBed:Landroid/widget/TextView;

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 483
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipLfe:Landroid/widget/TextView;

    invoke-virtual {v0, p1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipTop:Landroid/widget/TextView;

    invoke-virtual {v0, p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 487
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->channelCard:Landroid/widget/LinearLayout;

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cardMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildControlCard(Landroid/content/Context;)V
    .registers 13

    .line 491
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x12

    .line 492
    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 494
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCardTitle:Landroid/widget/TextView;

    .line 495
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_2d

    const-string v1, "\u6a21\u62df\u4e0e\u89c6\u89d2\u63a7\u5236"

    goto :goto_2f

    :cond_2d
    const-string v1, "Simulation & view"

    :goto_2f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 496
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCardTitle:Landroid/widget/TextView;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 497
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCardTitle:Landroid/widget/TextView;

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 498
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCardTitle:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camSegmentBg:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 502
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camSegmentBg:Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-virtual {v0, v5, v6, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 504
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    const/4 v3, 0x2

    const/4 v5, 0x3

    if-eqz v0, :cond_82

    .line 505
    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "\u6b63\u9762\u4e2d\u7f6e"

    aput-object v6, v0, v1

    const-string v6, "\u540e\u4e0a\u542c\u97f3"

    aput-object v6, v0, v2

    const-string v2, "\u9876\u89c6\u96f7\u8fbe"

    aput-object v2, v0, v3

    goto :goto_90

    .line 506
    :cond_82
    new-array v0, v5, [Ljava/lang/String;

    const-string v6, "Front"

    aput-object v6, v0, v1

    const-string v6, "Stage"

    aput-object v6, v0, v2

    const-string v2, "Top Radar"

    aput-object v2, v0, v3

    :goto_90
    move v2, v1

    :goto_91
    const/4 v3, -0x2

    const/4 v6, 0x6

    if-ge v2, v5, :cond_d9

    .line 509
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 510
    aget-object v8, v0, v2

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41480000    # 12.5f

    .line 511
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v8, 0x11

    .line 512
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 513
    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    const/16 v9, 0x9

    invoke-direct {p0, v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-direct {p0, v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v9

    invoke-virtual {v7, v8, v10, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 514
    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;

    invoke-direct {v6, p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda9;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;I)V

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 518
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camBtns:[Landroid/widget/TextView;

    aput-object v7, v6, v2

    .line 519
    iget-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camSegmentBg:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v1, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_91

    .line 521
    :cond_d9
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 523
    invoke-direct {p0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 524
    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 525
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camSegmentBg:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimTitle:Landroid/widget/TextView;

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimSub:Landroid/widget/TextView;

    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {v6, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSim:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    .line 529
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimTitle:Landroid/widget/TextView;

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSimSub:Landroid/widget/TextView;

    .line 530
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_114

    const-string v3, "\u624b\u52a8\u62d6\u62fd\u6a21\u62df\u8f6c\u5934"

    goto :goto_116

    :cond_114
    const-string v3, "Manual drag simulation"

    :goto_116
    move-object v7, v3

    if-eqz v2, :cond_11c

    .line 531
    const-string v2, "\u5728 3D \u533a\u57df\u5355\u6307\u62d6\u52a8\u76f4\u63a5\u6a21\u62df\u504f\u822a\u4e0e\u4fef\u4ef0"

    goto :goto_11e

    :cond_11c
    const-string v2, "Drag inside the 3D stage to simulate head rotation"

    :goto_11e
    move-object v8, v2

    new-instance v9, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda10;

    invoke-direct {v9, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda10;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    move-object v2, p0

    move-object v3, p1

    .line 529
    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeSwitchRow(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)Landroid/widget/LinearLayout;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 538
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoTitle:Landroid/widget/TextView;

    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoSub:Landroid/widget/TextView;

    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {v6, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;-><init>(Landroid/content/Context;)V

    iput-object v6, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemo:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    .line 539
    iget-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v4, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoTitle:Landroid/widget/TextView;

    iget-object v5, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemoSub:Landroid/widget/TextView;

    .line 540
    iget-boolean p1, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p1, :cond_14f

    const-string v0, "\u81ea\u52a8\u73af\u89c6\u6446\u5934\u6f14\u793a"

    goto :goto_151

    :cond_14f
    const-string v0, "Auto head-turn demo"

    :goto_151
    move-object v7, v0

    if-eqz p1, :cond_157

    .line 541
    const-string p1, "\u5e73\u6ed1\u5927\u89d2\u5ea6\u73af\u89c6\u6446\u5934\uff0c\u76f4\u89c2\u4f53\u9a8c 3D \u58f0\u573a\u65cb\u8f6c"

    goto :goto_159

    :cond_157
    const-string p1, "Smoothly sweep head rotation across the 3D soundstage"

    :goto_159
    move-object v8, p1

    new-instance v9, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda11;

    invoke-direct {v9, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda11;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    .line 539
    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeSwitchRow(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 548
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveTitle:Landroid/widget/TextView;

    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveSub:Landroid/widget/TextView;

    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {v6, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;-><init>(Landroid/content/Context;)V

    iput-object v6, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveAudio:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    .line 549
    iget-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v4, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveTitle:Landroid/widget/TextView;

    iget-object v5, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveSub:Landroid/widget/TextView;

    .line 550
    iget-boolean p1, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p1, :cond_188

    const-string v0, "\u540c\u6b65\u9a71\u52a8\u8033\u673a\u542c\u611f\uff08Root\uff09"

    goto :goto_18a

    :cond_188
    const-string v0, "Drive headset audio (Root)"

    :goto_18a
    move-object v7, v0

    if-eqz p1, :cond_190

    .line 551
    const-string p1, "\u6a21\u62df\u3001\u81ea\u52a8\u6f14\u793a\u6216\u9501\u5b9a\u58f0\u9053\u65f6\u5b9e\u65f6\u65cb\u8f6c\u8033\u673a\u771f\u5b9e\u58f0\u573a\uff0c\u5173\u95ed/\u5207\u79bb\u9875\u9762\u81ea\u52a8\u590d\u539f"

    goto :goto_192

    :cond_190
    const-string p1, "Rotate the live Spatializer soundstage in your earbuds during sim/demo or channel lock"

    :goto_192
    move-object v8, p1

    new-instance v9, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda12;

    invoke-direct {v9, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda12;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    .line 549
    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeSwitchRow(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 557
    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockTitle:Landroid/widget/TextView;

    new-instance p0, Landroid/widget/TextView;

    invoke-direct {p0, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockSub:Landroid/widget/TextView;

    new-instance v6, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    invoke-direct {v6, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;-><init>(Landroid/content/Context;)V

    iput-object v6, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLock:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    .line 558
    iget-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    iget-object v4, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockTitle:Landroid/widget/TextView;

    iget-object v5, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLockSub:Landroid/widget/TextView;

    .line 559
    iget-boolean p1, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p1, :cond_1c1

    const-string v0, "\u56fa\u5b9a\u58f0\u573a\uff08\u5934\u52a8\u70b9\u9635\u4e0d\u52a8\uff09"

    goto :goto_1c3

    :cond_1c1
    const-string v0, "Fixed soundstage (head rotates)"

    :goto_1c3
    move-object v7, v0

    if-eqz p1, :cond_1c9

    .line 560
    const-string p1, "\u9ed8\u8ba4\u5934\u90e8\u56fa\u5b9a\u3001\u70b9\u9635\u968f\u5934\u8f6c\u52a8\uff1b\u5f00\u542f\u540e\u6539\u4e3a\u58f0\u573a\u56fa\u5b9a\u3001\u5934\u90e8\u6a21\u578b\u8f6c\u52a8"

    goto :goto_1cb

    :cond_1c9
    const-string p1, "By default head stays fixed while sphere rotates; enable to rotate head"

    :goto_1cb
    move-object v8, p1

    new-instance v9, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda13;

    invoke-direct {v9, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda13;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    .line 558
    invoke-direct/range {v2 .. v9}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeSwitchRow(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)Landroid/widget/LinearLayout;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    iget-object p0, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    iget-object p1, v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrlCard:Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cardMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildHeader(Landroid/content/Context;)V
    .registers 9

    .line 188
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 189
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 190
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x4

    .line 191
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 193
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 194
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 195
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 196
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 198
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->titleView:Landroid/widget/TextView;

    .line 199
    iget-boolean v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v5, :cond_46

    const-string v5, "\u5934\u90e8\u8ffd\u8e2a"

    goto :goto_48

    :cond_46
    const-string v5, "Head Tracking"

    :goto_48
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->titleView:Landroid/widget/TextView;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 201
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->titleView:Landroid/widget/TextView;

    const-string v5, "sans-serif-medium"

    invoke-static {v5, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 202
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->titleView:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 204
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    const/high16 v5, 0x41500000    # 13.0f

    .line 205
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 206
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    const/4 v5, 0x2

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v4, v1, v5, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 207
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 209
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    invoke-direct {v2, p1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;-><init>(Landroid/content/Context;I)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnRecenter:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    .line 212
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_8e

    const-string v1, "\u5f52\u4e2d\u6821\u51c6"

    goto :goto_90

    :cond_8e
    const-string v1, "Recenter"

    :goto_90
    invoke-virtual {v2, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnRecenter:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    new-instance v2, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda3;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 225
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v2, 0x2a

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-direct {v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x8

    .line 226
    invoke-direct {p0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 227
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnRecenter:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    invoke-virtual {v0, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    invoke-direct {v1, p1, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;-><init>(Landroid/content/Context;I)V

    iput-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCamera:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    .line 230
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p1, :cond_c8

    const-string p1, "\u5207\u6362\u89c2\u5bdf\u89c6\u89d2"

    goto :goto_ca

    :cond_c8
    const-string p1, "Switch camera view"

    :goto_ca
    invoke-virtual {v1, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 231
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCamera:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    new-instance v1, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda4;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {p1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 235
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCamera:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CircleIconButton;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 237
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildHeroCard(Landroid/content/Context;)V
    .registers 15

    .line 241
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    .line 242
    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    const/16 v3, 0xe

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 245
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 246
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 247
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 249
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    const/high16 v4, 0x41400000    # 12.0f

    .line 250
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 251
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 252
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    const/16 v5, 0xc

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    const/4 v7, 0x5

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v9

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v10

    invoke-virtual {v3, v6, v8, v9, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 253
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 256
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x1

    invoke-direct {v6, v2, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    .line 259
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 260
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 261
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    const/16 v6, 0xa

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v10

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v11

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v12

    invoke-virtual {v3, v8, v10, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 262
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 264
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 268
    new-instance v3, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-direct {v3, p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    .line 269
    new-instance v8, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;

    invoke-direct {v8, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$2;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v3, v8}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setListener(Lorg/lunaris/dolby/headtrack/HeadTrack3DView$Listener;)V

    .line 286
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    const/high16 v8, 0x41380000    # 11.5f

    .line 290
    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 291
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 292
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    const/16 v8, 0xb

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v11

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v12

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v8

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-virtual {v3, v11, v12, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 293
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setClickable(Z)V

    .line 294
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 295
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    new-instance v7, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda5;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 299
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800033

    const/4 v8, -0x2

    invoke-direct {v3, v8, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/4 v7, 0x4

    .line 302
    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    iput v7, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 303
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    invoke-virtual {v0, v7, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 305
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x134

    .line 306
    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-direct {v3, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x6

    .line 307
    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 308
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 311
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    .line 312
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 313
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    const/16 v3, 0x11

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 314
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    const/4 v7, 0x2

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v11

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v12

    invoke-virtual {v0, v4, v7, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 315
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->buildCalibrationPanel(Landroid/content/Context;)V

    .line 321
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    .line 322
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v7

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v9

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v6

    invoke-virtual {v0, v4, v7, v9, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 325
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 326
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40400000    # 3.0f

    .line 327
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 328
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawVal:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawLbl:Landroid/widget/TextView;

    .line 329
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchVal:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchLbl:Landroid/widget/TextView;

    .line 330
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollVal:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollLbl:Landroid/widget/TextView;

    .line 331
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawLbl:Landroid/widget/TextView;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawVal:Landroid/widget/TextView;

    iget-boolean v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_1b8

    const-string v6, "\u504f\u822a Yaw"

    goto :goto_1ba

    :cond_1b8
    const-string v6, "Yaw"

    :goto_1ba
    invoke-direct {p0, p1, v2, v4, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeAxisColumn(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 332
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchLbl:Landroid/widget/TextView;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchVal:Landroid/widget/TextView;

    iget-boolean v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_1cc

    const-string v6, "\u4fef\u4ef0 Pitch"

    goto :goto_1ce

    :cond_1cc
    const-string v6, "Pitch"

    :goto_1ce
    invoke-direct {p0, p1, v2, v4, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeAxisColumn(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollLbl:Landroid/widget/TextView;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollVal:Landroid/widget/TextView;

    iget-boolean v6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_1e0

    const-string v6, "\u6eda\u8f6c Roll"

    goto :goto_1e2

    :cond_1e0
    const-string v6, "Roll"

    :goto_1e2
    invoke-direct {p0, p1, v2, v4, v6}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->makeAxisColumn(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 334
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    new-instance v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

    invoke-direct {v0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawGauge:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

    .line 338
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 339
    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v0

    invoke-direct {p1, v10, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 340
    invoke-direct {p0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 341
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawGauge:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 343
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->telemetryBox:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 345
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->root:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->heroCard:Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    invoke-direct {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cardMargin(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private calibrationErrorText(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)Ljava/lang/String;
    .registers 3

    if-nez p1, :cond_c

    .line 977
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_9

    const-string p0, "\u672a\u6536\u5230\u8db3\u591f\u4f20\u611f\u5668\u6570\u636e\uff0c\u8bf7\u786e\u8ba4\u97f3\u9891\u6b63\u5728\u64ad\u653e\u540e\u91cd\u8bd5\u3002"

    return-object p0

    :cond_9
    const-string p0, "Not enough sensor data. Ensure audio is playing and retry."

    return-object p0

    .line 978
    :cond_c
    iget v0, p1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->error:I

    packed-switch v0, :pswitch_data_7c

    .line 1006
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_78

    const-string p0, "\u6821\u51c6\u89e3\u7b97\u5931\u8d25\uff0c\u8bf7\u4fdd\u6301\u5e73\u7a33\u91cd\u8bd5\u3002"

    return-object p0

    .line 998
    :pswitch_18
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_1f

    const-string p0, "\u68c0\u6d4b\u5230\u67d0\u4e00\u6b65\u65b9\u5411\u505a\u53cd\u4e86\uff08\u8bf7\u6309 \u5148\u5de6\u540e\u53f3\u3001\u5148\u4f4e\u540e\u62ac\u3001\u5148\u5de6\u6b6a\u540e\u53f3\u6b6a \u7684\u987a\u5e8f\uff09\uff0c\u8bf7\u91cd\u8bd5\u3002"

    return-object p0

    .line 999
    :cond_1f
    const-string p0, "One step was reversed (follow Left\u2192Right, Down\u2192Up, Left-tilt\u2192Right-tilt). Please retry."

    return-object p0

    .line 1001
    :pswitch_22
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1002
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_2b

    const-string p0, "\u4e09\u6b65\u52a8\u4f5c\u65cb\u8f6c\u8f74\u5939\u89d2\u504f\u5dee\u8f83\u5927\uff08\u6700\u504f %.0f\u00b0\uff0c\u5e94\u63a5\u8fd1 90\u00b0\uff09\uff0c\u8bf7\u5e73\u89c6\u524d\u65b9\u5206\u522b\u505a\u4e09\u4e2a\u72ec\u7acb\u52a8\u4f5c\u3002"

    goto :goto_2d

    .line 1003
    :cond_2b
    const-string p0, "Axes deviate too far from 90\u00b0 (worst %.0f\u00b0). Keep facing forward and retry."

    :goto_2d
    iget p1, p1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->orthoDeg:F

    .line 1004
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    .line 1001
    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 995
    :pswitch_3c
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_43

    const-string p0, "\u7b2c 3 \u6b65\u6b6a\u5934\u8fc7\u7a0b\u4e0d\u591f\u5e73\u7a33\uff0c\u8bf7\u4fdd\u6301\u9762\u671d\u524d\u65b9\u7eaf\u7cb9\u5de6\u53f3\u6b6a\u5934\u540e\u91cd\u8bd5\u3002"

    return-object p0

    .line 996
    :cond_43
    const-string p0, "Step 3 motion was not steady enough. Tilt purely side-to-side and retry."

    return-object p0

    .line 992
    :pswitch_46
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_4d

    const-string p0, "\u7b2c 2 \u6b65\u70b9\u5934\u8fc7\u7a0b\u4e0d\u591f\u5e73\u7a33\uff08\u5939\u6742\u4e86\u5de6\u53f3\u8f6c\u5934\uff09\uff0c\u8bf7\u4fdd\u6301\u7eaf\u5782\u76f4\u4f4e\u5934\u62ac\u5934\u540e\u91cd\u8bd5\u3002"

    return-object p0

    .line 993
    :cond_4d
    const-string p0, "Step 2 motion was not steady enough. Nod purely vertically and retry."

    return-object p0

    .line 989
    :pswitch_50
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_57

    const-string p0, "\u7b2c 1 \u6b65\u6447\u5934\u8fc7\u7a0b\u4e0d\u591f\u5e73\u7a33\uff08\u5939\u6742\u4e86\u70b9\u5934/\u6b6a\u5934\uff09\uff0c\u8bf7\u4fdd\u6301\u7eaf\u6c34\u5e73\u5de6\u53f3\u8f6c\u5934\u540e\u91cd\u8bd5\u3002"

    return-object p0

    .line 990
    :cond_57
    const-string p0, "Step 1 motion was not steady enough. Turn purely horizontally and retry."

    return-object p0

    .line 986
    :pswitch_5a
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_61

    const-string p0, "\u7b2c 3 \u6b65\u5de6\u53f3\u6b6a\u5934\u5e45\u5ea6\u4e0d\u8db3\uff0c\u8bf7\u5411\u5de6\u53f3\u5404\u503e\u659c\u81f3\u5c11 10\u00b0\u3002"

    return-object p0

    .line 987
    :cond_61
    const-string p0, "Step 3 roll range too small; tilt at least 10\u00b0 each side."

    return-object p0

    .line 983
    :pswitch_64
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_6b

    const-string p0, "\u7b2c 2 \u6b65\u4e0a\u4e0b\u70b9\u5934\u5e45\u5ea6\u4e0d\u8db3\uff0c\u8bf7\u4f4e\u5934\u3001\u62ac\u5934\u5404\u81f3\u5c11 12\u00b0\u3002"

    return-object p0

    .line 984
    :cond_6b
    const-string p0, "Step 2 pitch range too small; nod at least 12\u00b0 each side."

    return-object p0

    .line 980
    :pswitch_6e
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_75

    const-string p0, "\u7b2c 1 \u6b65\u5de6\u53f3\u6447\u5934\u5e45\u5ea6\u4e0d\u8db3\uff0c\u8bf7\u5411\u5de6\u3001\u5411\u53f3\u5404\u8f6c\u52a8\u81f3\u5c11 15\u00b0\u3002"

    return-object p0

    .line 981
    :cond_75
    const-string p0, "Step 1 yaw range too small; turn at least 15\u00b0 each side."

    return-object p0

    .line 1006
    :cond_78
    const-string p0, "Calibration failed. Please retry smoothly."

    return-object p0

    nop

    :pswitch_data_7c
    .packed-switch 0x1
        :pswitch_6e
        :pswitch_64
        :pswitch_5a
        :pswitch_50
        :pswitch_46
        :pswitch_3c
        :pswitch_22
        :pswitch_18
    .end packed-switch
.end method

.method private cancelCalibrationCountdown()V
    .registers 2

    const/4 v0, 0x0

    .line 688
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    .line 689
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownTask:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private cardMargin(I)Landroid/widget/LinearLayout$LayoutParams;
    .registers 4

    .line 617
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v1, -0x2

    invoke-direct {p0, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 619
    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object p0
.end method

.method private closeCalibrationPanel()V
    .registers 3

    const/4 v0, 0x0

    .line 679
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    .line 680
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cancelCalibrationCountdown()V

    .line 681
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->cancel()V

    .line 682
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setRawPoseListener(Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;)V

    .line 683
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1a

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 684
    :cond_1a
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void
.end method

.method private dp(I)I
    .registers 2

    int-to-float p1, p1

    .line 1341
    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private isCalibrationRunning()Z
    .registers 2

    .line 693
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    if-gtz v0, :cond_f

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private isPlaybackReadyForCalibration()Z
    .registers 2

    .line 654
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getSpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;

    move-result-object v0

    .line 655
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isAudioPlaying()Z

    move-result p0

    if-nez p0, :cond_17

    if-eqz v0, :cond_15

    iget-boolean p0, v0, Lorg/lunaris/dolby/headtrack/SpatialStatus;->headTrackingActive:Z

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    return p0

    :cond_17
    :goto_17
    const/4 p0, 0x1

    return p0
.end method

.method private isSimulating()Z
    .registers 2

    .line 1053
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v0, :cond_13

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-nez v0, :cond_13

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result p0

    if-nez p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$makeSwitchRow$13(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Landroid/view/View;)V
    .registers 2

    .line 596
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->toggle()V

    return-void
.end method

.method private makeAxisColumn(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .registers 10

    .line 436
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 437
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 438
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 439
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p4, 0x41380000    # 11.5f

    .line 442
    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 443
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 444
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p4, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    const-string p2, "0.0\u00b0"

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x418c0000    # 17.5f

    .line 448
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 449
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p3, p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 450
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x3

    .line 451
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p0

    invoke-virtual {p3, v3, p0, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 452
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private makeCard(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .registers 2

    .line 602
    new-instance p0, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 603
    invoke-virtual {p0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object p0
.end method

.method private makeChip(Landroid/content/Context;)Landroid/widget/TextView;
    .registers 6

    .line 608
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 609
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 610
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    .line 611
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0x8

    .line 612
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v1

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p0

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private makeSwitchRow(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)Landroid/widget/LinearLayout;
    .registers 12

    .line 573
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 574
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 575
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0xa

    .line 576
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 578
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 579
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 580
    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41680000    # 14.5f

    .line 581
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 582
    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 583
    invoke-virtual {v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 585
    invoke-virtual {p3, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 586
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x2

    .line 587
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p1

    const/16 p2, 0xc

    invoke-direct {p0, p2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p2

    invoke-virtual {p3, v1, p1, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 588
    invoke-virtual {v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 590
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 591
    new-instance p1, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0, p4, p7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda7;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)V

    invoke-virtual {p4, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setOnCheckedChangeListener(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;)V

    .line 596
    new-instance p1, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda8;

    invoke-direct {p1, p4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$$ExternalSyntheticLambda8;-><init>(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 597
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p2, 0x34

    invoke-direct {p0, p2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p2

    const/16 p3, 0x20

    invoke-direct {p0, p3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p0

    invoke-direct {p1, p2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private onCalPrimaryClick()V
    .registers 4

    .line 736
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    if-lez v0, :cond_5

    goto :goto_31

    .line 737
    :cond_5
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStage()I

    move-result v0

    if-eqz v0, :cond_32

    const/16 v1, 0xa

    if-ne v0, v1, :cond_12

    goto :goto_32

    :cond_12
    const/16 v1, 0x9

    if-ne v0, v1, :cond_1a

    .line 741
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    return-void

    .line 742
    :cond_1a
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->canAdvanceManually()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 743
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->advanceManually(J)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 744
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->onCalibrationStageChanged()V

    :cond_31
    :goto_31
    return-void

    .line 739
    :cond_32
    :goto_32
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->startCalibrationCapture()V

    return-void
.end method

.method private onCalSecondaryClick()V
    .registers 3

    .line 750
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isCalibrationRunning()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 751
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cancelCalibrationCountdown()V

    .line 752
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->cancel()V

    .line 753
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 754
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void

    .line 755
    :cond_15
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStage()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_23

    .line 756
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->startCalibrationCapture()V

    return-void

    .line 757
    :cond_23
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasCalibration()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 758
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->clearCalibration()V

    .line 759
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->recenter()V

    .line 760
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 761
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void

    .line 763
    :cond_3c
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    return-void
.end method

.method private onCalibrationStageChanged()V
    .registers 4

    .line 768
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStage()I

    move-result v0

    const/4 v1, 0x3

    const/16 v2, 0x9

    if-eq v0, v1, :cond_17

    const/4 v1, 0x6

    if-eq v0, v1, :cond_17

    if-eq v0, v2, :cond_17

    const/16 v1, 0xa

    if-ne v0, v1, :cond_15

    goto :goto_17

    :cond_15
    const/4 v1, 0x4

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v1, 0x0

    .line 773
    :goto_18
    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->performHapticFeedback(I)Z

    if-ne v0, v2, :cond_30

    .line 775
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getResult()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 776
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v1

    if-eqz v1, :cond_30

    .line 778
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setCalibration(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)V

    .line 781
    :cond_30
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 782
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void
.end method

.method private pausePrefix(Z)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_5

    .line 972
    const-string p0, ""

    return-object p0

    .line 973
    :cond_5
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_c

    const-string p0, "\u3010\u97f3\u9891\u5df2\u6682\u505c\uff0c\u8bf7\u6062\u590d\u64ad\u653e\u4ee5\u7ee7\u7eed\u91c7\u6837\u3011"

    return-object p0

    :cond_c
    const-string p0, "[Playback paused \u2014 resume audio to continue] "

    return-object p0
.end method

.method private resolveStatusBarHeight()I
    .registers 5

    .line 151
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 153
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    if-lez v0, :cond_13

    return v0

    .line 156
    :cond_13
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_2c

    .line 157
    invoke-virtual {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_2c
    const/16 v0, 0x24

    invoke-direct {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p0

    return p0
.end method

.method private roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;
    .registers 6

    .line 1333
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1334
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1335
    invoke-direct {p0, p2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p4, :cond_1b

    if-eqz p3, :cond_1b

    .line 1336
    invoke-direct {p0, p4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->dp(I)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_1b
    return-object v0
.end method

.method private setCameraPreset(I)V
    .registers 2

    .line 624
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camPreset:I

    .line 625
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCamButtons()V

    .line 626
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method private startCalibrationCapture()V
    .registers 4

    .line 697
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isPlaybackReadyForCalibration()Z

    move-result v0

    if-nez v0, :cond_f

    .line 698
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    .line 699
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    return-void

    .line 702
    :cond_f
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz v0, :cond_1f

    :cond_17
    const/4 v0, 0x0

    .line 703
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 704
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    .line 705
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    .line 707
    :cond_1f
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cancelCalibrationCountdown()V

    .line 708
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->cancel()V

    .line 709
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->clearSimulatedPose()V

    .line 710
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setRawPoseListener(Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;)V

    const/4 v0, 0x3

    .line 712
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    const/4 v0, 0x4

    .line 713
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->performHapticFeedback(I)Z

    .line 714
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 715
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    .line 716
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownTask:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3e8

    invoke-virtual {p0, v0, v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private styleSwitch(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;)V
    .registers 8

    .line 1193
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    iget v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setColors(IIIII)V

    return-void
.end method

.method private syncModesToStage()V
    .registers 7

    const/4 v0, 0x1

    .line 630
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updatingSwitches:Z

    .line 631
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swSim:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setChecked(Z)V

    .line 632
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDemo:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setChecked(Z)V

    .line 633
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swDriveAudio:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setChecked(Z)V

    .line 634
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->swLock:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->fixedStageMode:Z

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->setChecked(Z)V

    const/4 v1, 0x0

    .line 635
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updatingSwitches:Z

    .line 637
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v2, :cond_31

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result v2

    if-nez v2, :cond_2f

    goto :goto_31

    :cond_2f
    move v2, v1

    goto :goto_32

    :cond_31
    :goto_31
    move v2, v0

    .line 638
    :goto_32
    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v3, :cond_3a

    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz v3, :cond_41

    :cond_3a
    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v3, :cond_41

    .line 639
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    .line 641
    :cond_41
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v4, :cond_4b

    iget-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz v4, :cond_4c

    :cond_4b
    move v1, v0

    :cond_4c
    invoke-virtual {v3, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setLivePaused(Z)V

    .line 642
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camPreset:I

    iget-boolean v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->fixedStageMode:Z

    xor-int/2addr v0, v5

    invoke-virtual {v1, v2, v3, v4, v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setModes(ZZIZ)V

    .line 643
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyHeadsetDrive()V

    .line 644
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isAudioPlaying()Z

    move-result v1

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setAudioPlaying(Z)V

    .line 645
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateStatusBadge()V

    .line 646
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    .line 647
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v0, :cond_76

    .line 648
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 650
    :cond_76
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateStageHint()V

    return-void
.end method

.method private syncUiState()V
    .registers 13

    .line 1206
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->userToggledSim:Z

    const/4 v1, 0x0

    if-nez v0, :cond_13

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-eqz v0, :cond_13

    .line 1207
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 1209
    :cond_13
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getActiveChannelMask()J

    move-result-wide v2

    .line 1210
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v0, v2, v3}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setChannelMask(J)V

    .line 1211
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v4}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isAudioPlaying()Z

    move-result v4

    invoke-virtual {v0, v4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setAudioPlaying(Z)V

    .line 1213
    invoke-static {v2, v3}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->layoutLabel(J)Ljava/lang/String;

    move-result-object v0

    .line 1214
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v4}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getActiveCodec()Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    cmp-long v5, v2, v5

    .line 1215
    const-string v6, " \u00b7 "

    if-eqz v5, :cond_55

    if-eqz v4, :cond_55

    .line 1216
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6b

    :cond_55
    if-eqz v5, :cond_5d

    .line 1218
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6b

    .line 1220
    :cond_5d
    iget-object v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->formatBadge:Landroid/widget/TextView;

    iget-boolean v8, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v8, :cond_66

    const-string v8, "7.1.4 \u53c2\u8003"

    goto :goto_68

    :cond_66
    const-string v8, "7.1.4 Ref"

    :goto_68
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1223
    :goto_6b
    invoke-static {v2, v3}, Lorg/lunaris/dolby/headtrack/ChannelLayout;->tierCounts(J)[I

    move-result-object v2

    .line 1224
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipBed:Landroid/widget/TextView;

    iget-boolean v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v7, :cond_78

    const-string v7, "\u6c34\u5e73\u58f0\u9053 "

    goto :goto_7a

    :cond_78
    const-string v7, "Bed "

    :goto_7a
    aget v8, v2, v1

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1225
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipLfe:Landroid/widget/TextView;

    iget-boolean v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v7, :cond_97

    const-string v7, "\u4f4e\u9891 LFE "

    goto :goto_99

    :cond_97
    const-string v7, "LFE "

    :goto_99
    const/4 v8, 0x1

    aget v9, v2, v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1226
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chipTop:Landroid/widget/TextView;

    iget-boolean v7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v7, :cond_b7

    const-string v7, "\u5929\u7a7a\u58f0\u9053 "

    goto :goto_b9

    :cond_b7
    const-string v7, "Height "

    :goto_b9
    const/4 v9, 0x2

    aget v10, v2, v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1228
    aget v1, v2, v1

    aget v3, v2, v8

    add-int/2addr v1, v3

    aget v2, v2, v9

    add-int/2addr v1, v2

    if-eqz v5, :cond_135

    .line 1230
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isActiveSpatialThread()Z

    move-result v2

    if-eqz v2, :cond_ea

    .line 1231
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_e7

    const-string v2, " \u00b7 \u7a7a\u95f4\u97f3\u9891\u5b9e\u65f6\u6e32\u67d3"

    goto :goto_f3

    :cond_e7
    const-string v2, " \u00b7 Spatializer active"

    goto :goto_f3

    .line 1232
    :cond_ea
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_f1

    const-string v2, " \u00b7 \u5f53\u524d\u97f3\u9891\u6d41"

    goto :goto_f3

    :cond_f1
    const-string v2, " \u00b7 Active stream"

    .line 1233
    :goto_f3
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    iget-boolean v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v5, :cond_fc

    const-string v5, " \u58f0\u9053"

    goto :goto_fe

    :cond_fc
    const-string v5, " ch"

    :goto_fe
    if-eqz v4, :cond_10d

    .line 1234
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_10f

    :cond_10d
    const-string v4, ""

    :goto_10f
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1233
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_143

    .line 1236
    :cond_135
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->chSummary:Landroid/widget/TextView;

    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_13e

    .line 1237
    const-string v1, "\u5f53\u524d\u65e0\u97f3\u9891\u64ad\u653e\uff0c\u5df2\u52a0\u8f7d 7.1.4\uff0812 \u58f0\u9053\uff09\u5168\u666f\u58f0\u53c2\u8003\u7a79\u9876"

    goto :goto_140

    .line 1238
    :cond_13e
    const-string v1, "No active playback \u2014 displaying 7.1.4 reference Atmos dome"

    .line 1236
    :goto_140
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1241
    :goto_143
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getSensorName()Ljava/lang/String;

    move-result-object v0

    .line 1242
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getSpatialStatus()Lorg/lunaris/dolby/headtrack/SpatialStatus;

    move-result-object v1

    .line 1243
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isBridgeConnected()Z

    move-result v2

    const-string v3, "\u7a7a\u95f4\u97f3\u9891\u8033\u673a"

    const-string v4, "Spatial headset"

    if-eqz v2, :cond_187

    .line 1244
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_168

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_167

    move-object v0, v3

    goto :goto_168

    :cond_167
    move-object v0, v4

    .line 1245
    :cond_168
    :goto_168
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_171

    const-string v2, " \u00b7 60Hz \u539f\u751f\u58f0\u573a\u76f4\u8fde"

    goto :goto_173

    :cond_171
    const-string v2, " \u00b7 60Hz native Spatializer link"

    :goto_173
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1f2

    .line 1246
    :cond_187
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isSensorStreaming()Z

    move-result v2

    if-eqz v2, :cond_1b3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b3

    .line 1247
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_19e

    const-string v2, " \u00b7 \u5934\u90e8\u8ffd\u8e2a\u5b9e\u65f6\u8054\u52a8"

    goto :goto_1a0

    :cond_19e
    const-string v2, " \u00b7 Live head tracking"

    :goto_1a0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1f2

    .line 1248
    :cond_1b3
    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/SpatialStatus;->shouldShowDock()Z

    move-result v1

    if-eqz v1, :cond_1e4

    .line 1249
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1c8

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_1c7

    move-object v0, v3

    goto :goto_1c8

    :cond_1c7
    move-object v0, v4

    .line 1250
    :cond_1c8
    :goto_1c8
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_1cf

    const-string v2, " \u00b7 \u5934\u90e8\u8ffd\u8e2a\u5df2\u5c31\u7eea"

    goto :goto_1d1

    :cond_1cf
    const-string v2, " \u00b7 Head tracking ready"

    :goto_1d1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1249
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1f2

    .line 1252
    :cond_1e4
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->subtitleView:Landroid/widget/TextView;

    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_1ed

    const-string v1, "\u79bb\u7ebf 3D \u58f0\u573a\u6a21\u62df\u9884\u89c8"

    goto :goto_1ef

    :cond_1ed
    const-string v1, "Offline 3D spatial preview"

    :goto_1ef
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1255
    :goto_1f2
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method private toggleCalibrationPanel()V
    .registers 3

    .line 659
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isCalibrationRunning()Z

    move-result v0

    if-nez v0, :cond_e

    .line 660
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    return-void

    .line 663
    :cond_e
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    const/4 v1, 0x0

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz v0, :cond_1e

    .line 664
    :cond_17
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 665
    iput-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    .line 666
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    :cond_1e
    const/4 v0, 0x1

    .line 668
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    .line 669
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 670
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cancelCalibrationCountdown()V

    .line 671
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->cancel()V

    .line 672
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPoseListener:Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;

    invoke-virtual {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setRawPoseListener(Lorg/lunaris/dolby/headtrack/HeadTrackController$RawPoseListener;)V

    .line 673
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->refreshSpatialStatusAsync()V

    .line 674
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationPanelUi()V

    .line 675
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrateButton()V

    return-void
.end method

.method private updateAngles(FFF)V
    .registers 8

    .line 1309
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawVal:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%+.1f\u00b0"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1310
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pitchVal:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v1, v3, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1311
    iget-object p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->rollVal:Landroid/widget/TextView;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v0, v3, p3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1312
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->yawGauge:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$YawGaugeView;->setYaw(F)V

    return-void
.end method

.method private updateCalibrateButton()V
    .registers 7

    .line 1011
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    if-nez v0, :cond_5

    goto :goto_19

    .line 1012
    :cond_5
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result v0

    .line 1013
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    move v3, v2

    goto :goto_14

    :cond_12
    const/16 v3, 0x8

    :goto_14
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez v0, :cond_1a

    :goto_19
    return-void

    .line 1016
    :cond_1a
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getCalibration()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2a

    .line 1017
    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v3

    if-eqz v3, :cond_2a

    move v2, v1

    .line 1019
    :cond_2a
    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v3, :cond_59

    .line 1020
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isCalibrationRunning()Z

    move-result v2

    if-eqz v2, :cond_40

    .line 1021
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_3d

    const-string v2, "\u6821\u51c6\u4e2d\u2026"

    goto :goto_49

    :cond_3d
    const-string v2, "Calibrating\u2026"

    goto :goto_49

    .line 1022
    :cond_40
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_47

    const-string v2, "\u6536\u8d77\u6821\u51c6"

    goto :goto_49

    :cond_47
    const-string v2, "Hide Cal"

    .line 1020
    :goto_49
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1023
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    .line 1024
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    .line 1025
    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    const/16 v4, 0x8c

    invoke-static {v3, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v3

    goto :goto_9a

    :cond_59
    if-eqz v2, :cond_86

    .line 1027
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1028
    iget-boolean v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v4, :cond_66

    const-string v4, "\u2713 \u5df2\u6821\u51c6 %.0f\u00b0"

    goto :goto_68

    :cond_66
    const-string v4, "\u2713 Cal %.0f\u00b0"

    :goto_68
    iget v0, v0, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->correctionDeg:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 1027
    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1029
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSecondaryContainer:I

    .line 1030
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSecondaryContainer:I

    .line 1031
    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    const/16 v4, 0x78

    invoke-static {v3, v4}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v3

    goto :goto_9a

    .line 1033
    :cond_86
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_8f

    const-string v2, "\u8f74\u5411\u6821\u51c6"

    goto :goto_91

    :cond_8f
    const-string v2, "Axis Cal"

    :goto_91
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1034
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    .line 1035
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    .line 1036
    iget v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    :goto_9a
    const/16 v4, 0x32

    .line 1038
    invoke-direct {p0, v0, v4, v3, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    .line 1039
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    new-instance v3, Landroid/graphics/drawable/RippleDrawable;

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    const/16 v5, 0x48

    .line 1040
    invoke-static {v4, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v4

    invoke-static {v4}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    invoke-direct {v3, v4, v0, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1039
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1041
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->btnCalibrate:Landroid/widget/TextView;

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private updateCalibrationPanelUi()V
    .registers 21

    move-object/from16 v0, p0

    .line 797
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    if-nez v1, :cond_7

    return-void

    .line 798
    :cond_7
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStage()I

    move-result v1

    .line 799
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isCalibrationRunning()Z

    move-result v2

    .line 800
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isPlaybackReadyForCalibration()Z

    move-result v3

    .line 801
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanel:Landroid/widget/LinearLayout;

    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    if-eqz v2, :cond_24

    .line 802
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    const/16 v7, 0x8c

    invoke-static {v6, v7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->withAlpha(II)I

    move-result v6

    goto :goto_26

    :cond_24
    iget v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    :goto_26
    const/16 v7, 0x10

    .line 801
    invoke-direct {v0, v5, v7, v6, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 804
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 805
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 807
    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    const/4 v6, 0x4

    const v7, 0x3ee66666    # 0.45f

    const-string v8, "\u53d6\u6d88"

    const-string v9, "Cancel"

    const/4 v10, 0x0

    if-lez v2, :cond_f0

    .line 808
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 809
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    iget v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    sub-int/2addr v6, v2

    int-to-float v2, v6

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v2, v4

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->setProgress(F)V

    .line 810
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v4, :cond_65

    const-string v4, "%d \u79d2"

    goto :goto_67

    :cond_65
    const-string v4, "%ds"

    :goto_67
    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 811
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 812
    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v4, :cond_83

    const-string v4, "\u8bf7\u505a\u597d\u51c6\u5907 \u00b7 %d \u79d2\u540e\u5f00\u59cb"

    goto :goto_85

    :cond_83
    const-string v4, "Get ready \u00b7 starting in %ds"

    :goto_85
    iget v5, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 811
    invoke-static {v2, v4, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 813
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_a3

    .line 814
    const-string v3, "\u8bf7\u7aef\u5750\u5e76\u5e73\u89c6\u6b63\u524d\u65b9\uff0c\u4fdd\u6301\u5934\u90e8\u81ea\u7136\u9759\u6b62\uff0c\u9707\u52a8\u540e\u5f00\u59cb\u7b2c 1 \u6b65\uff08\u5148\u5411\u5de6\u8f6c\u5934\uff09\u3002"

    goto :goto_a5

    .line 815
    :cond_a3
    const-string v3, "Sit upright, look straight ahead, and hold still until the haptic cue."

    :goto_a5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 813
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 816
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_c2

    const-string v3, "\u5012\u8ba1\u65f6 %d\u2026"

    goto :goto_c4

    :cond_c2
    const-string v3, "In %d\u2026"

    :goto_c4
    iget v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calCountdownSec:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 817
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 818
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setAlpha(F)V

    .line 819
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_e6

    goto :goto_e7

    :cond_e6
    move-object v8, v9

    :goto_e7
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 820
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 824
    :cond_f0
    const-string v2, "\u7b49\u5f85\u64ad\u653e\u2026"

    const-string v11, "Waiting\u2026"

    const-string v12, "\u91cd\u65b0\u6821\u51c6"

    const/16 v13, 0x8

    if-nez v1, :cond_207

    .line 825
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 826
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->getCalibration()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v1

    .line 827
    const-string v4, "\u6062\u590d\u9ed8\u8ba4"

    const-string v5, "Reset"

    if-nez v3, :cond_18e

    .line 828
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_114

    const-string v6, "\u4f69\u6234\u8f74\u5411\u6821\u51c6 \u00b7 \u8bf7\u5148\u64ad\u653e\u97f3\u9891"

    goto :goto_116

    :cond_114
    const-string v6, "Axis Calibration \u00b7 Play audio first"

    :goto_116
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v1, :cond_13b

    .line 829
    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v3

    if-eqz v3, :cond_13b

    .line 830
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 831
    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_12a

    const-string v6, "\u5f53\u524d\u5df2\u751f\u6548\u6821\u51c6\uff08\u4fee\u6b63 %.1f\u00b0\uff09\u3002"

    goto :goto_12c

    :cond_12a
    const-string v6, "Active calibration (%.1f\u00b0). "

    :goto_12c
    iget v8, v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->correctionDeg:F

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 830
    invoke-static {v3, v6, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_13d

    .line 832
    :cond_13b
    const-string v3, ""

    .line 833
    :goto_13d
    iget-object v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    iget-boolean v8, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v8, :cond_146

    .line 834
    const-string v8, "\u9700\u5728\u97f3\u9891\u64ad\u653e\u4e2d\u624d\u80fd\u6821\u51c6\uff08\u672a\u64ad\u653e\u65f6\u7cfb\u7edf\u4f1a\u4f11\u7720\u8033\u673a\u5934\u90e8\u8ffd\u8e2a\u4f20\u611f\u5668\uff09\uff0c\u8bf7\u5148\u64ad\u653e\u4efb\u610f\u97f3\u9891\u540e\u518d\u5f00\u59cb\u3002"

    goto :goto_148

    .line 835
    :cond_146
    const-string v8, "Audio playback is required to calibrate (head-tracking sensor sleeps when paused). Start playback first."

    :goto_148
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 833
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 836
    iget-object v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_161

    goto :goto_162

    :cond_161
    move-object v2, v11

    :goto_162
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 837
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 838
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setAlpha(F)V

    if-eqz v1, :cond_188

    .line 839
    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v1

    if-eqz v1, :cond_188

    .line 840
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_17e

    goto :goto_17f

    :cond_17e
    move-object v4, v5

    :goto_17f
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 841
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 843
    :cond_188
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 846
    :cond_18e
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_197

    const-string v3, "\u4e09\u8f74\u53cc\u5411\u6821\u51c6"

    goto :goto_199

    :cond_197
    const-string v3, "3-Axis Calibration"

    :goto_199
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v1, :cond_1e5

    .line 847
    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->isOk()Z

    move-result v2

    if-eqz v2, :cond_1e5

    .line 848
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 849
    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_1af

    const-string v6, "\u5f53\u524d\u5df2\u4fee\u6b63\u4f69\u6234\u504f\u89d2 %.1f\u00b0\uff08\u62df\u5408\u8bef\u5dee %.1f\u00b0\uff09\u3002\u5efa\u8bae\u5e73\u89c6\u6b63\u524d\u65b9\u5e76\u542c\u9707\u52a8\u63d0\u793a\u5b8c\u6210\u4e09\u6b65\u53cc\u5411\u6821\u51c6\u3002"

    goto :goto_1b1

    .line 850
    :cond_1af
    const-string v6, "Active correction: %.1f\u00b0 (RMS %.1f\u00b0). Face forward and follow haptic cues for 3-axis calibration."

    :goto_1b1
    iget v7, v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->correctionDeg:F

    .line 851
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    iget v1, v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->residualDeg:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v7, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 848
    invoke-static {v3, v6, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 852
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_1cf

    goto :goto_1d1

    :cond_1cf
    const-string v12, "Recalibrate"

    :goto_1d1
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 853
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_1db

    goto :goto_1dc

    :cond_1db
    move-object v4, v5

    :goto_1dc
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 854
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 856
    :cond_1e5
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_1ee

    .line 857
    const-string v2, "\u5efa\u8bae\u4e3e\u9ad8\u624b\u673a\u5e73\u89c6\u524d\u65b9\uff08\u6216\u5e73\u89c6\u524d\u65b9\u542c\u9707\u52a8\u53cd\u9988\uff09\uff0c\u4f9d\u6b21\u5b8c\u6210\u300c\u5de6\u53f3\u6447\u5934 \u2192 \u4e0a\u4e0b\u70b9\u5934 \u2192 \u5de6\u53f3\u6b6a\u5934\u300d\u4e09\u6b65\u53cc\u5411\u6821\u51c6\u3002"

    goto :goto_1f0

    .line 858
    :cond_1ee
    const-string v2, "Look straight ahead (follow haptic ticks) and complete 3 bidirectional motions: shake, nod, and tilt."

    .line 856
    :goto_1f0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 859
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_1fc

    const-string v2, "\u5f00\u59cb\u6821\u51c6"

    goto :goto_1fe

    :cond_1fc
    const-string v2, "Start"

    :goto_1fe
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 860
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 863
    :cond_207
    const-string v14, "Next"

    if-ne v1, v4, :cond_25e

    .line 864
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 865
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_219

    const-string v2, "\u7b2c 1/3 \u6b65 \u00b7 \u6c34\u5e73\u6447\u5934\uff08\u5148\u5411\u5de6\uff09"

    goto :goto_21b

    :cond_219
    const-string v2, "Step 1/3 \u00b7 Turn LEFT"

    :goto_21b
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 866
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_22b

    .line 867
    const-string v3, "\u7aef\u5750\u5e73\u89c6\u524d\u65b9\uff0c\u7f13\u6162\u6c34\u5e73\u5411\u5de6\u8f6c\u5934\u7ea6 26\u00b0\uff08\u9707\u52a8\u540e\u5207\u5411\u53f3\u8f6c\uff09\u3002"

    goto :goto_22d

    .line 868
    :cond_22b
    const-string v3, "Look straight ahead, smoothly turn horizontally LEFT (~26\u00b0)."

    :goto_22d
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 866
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 869
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_247

    const-string v14, "\u5b8c\u6210\u5de6\u4fa7"

    :cond_247
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 870
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_251

    goto :goto_252

    :cond_251
    move-object v8, v9

    :goto_252
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 871
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 872
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_25e
    const/4 v4, 0x2

    .line 873
    const-string v15, "\u5b8c\u6210\u6b64\u6b65"

    if-ne v1, v4, :cond_2b5

    .line 874
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 875
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_271

    const-string v2, "\u7b2c 1/3 \u6b65 \u00b7 \u6c34\u5e73\u6447\u5934\uff08\u518d\u5411\u53f3\uff09"

    goto :goto_273

    :cond_271
    const-string v2, "Step 1/3 \u00b7 Turn RIGHT"

    :goto_273
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 876
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_283

    .line 877
    const-string v3, "\u5de6\u4fa7\u5df2\u8bb0\u5f55 \u2713 \u73b0\u5728\u7f13\u6162\u6c34\u5e73\u5411\u53f3\u8f6c\u5934\u7ea6 26\u00b0\u3002"

    goto :goto_285

    .line 878
    :cond_283
    const-string v3, "Left captured \u2713 Now smoothly turn horizontally RIGHT (~26\u00b0)."

    :goto_285
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 876
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 879
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_29e

    move-object v14, v15

    :cond_29e
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 880
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_2a8

    goto :goto_2a9

    :cond_2a8
    move-object v8, v9

    :goto_2a9
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 881
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 882
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_2b5
    const/4 v4, 0x3

    .line 883
    const-string v16, "\u6211\u5df2\u56de\u6b63"

    const-string v17, "Continue"

    const-string v18, "\u56de\u6b63\u4e2d\u2026"

    const-string v19, "Center\u2026"

    if-ne v1, v4, :cond_326

    .line 884
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 885
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    invoke-virtual {v1, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->setProgress(F)V

    .line 886
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_2d3

    move-object/from16 v2, v18

    goto :goto_2d5

    :cond_2d3
    move-object/from16 v2, v19

    :goto_2d5
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 887
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_2e1

    const-string v2, "\u8bf7\u56de\u6b63\u5934\u90e8 \u00b7 \u51c6\u5907\u7b2c 2 \u6b65"

    goto :goto_2e3

    :cond_2e1
    const-string v2, "Center head \u00b7 Step 2 next"

    :goto_2e3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 888
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_2f3

    .line 889
    const-string v3, "\u7b2c 1 \u6b65\u5b8c\u6210 \u2713 \u8bf7\u56de\u5230\u6b63\u89c6\u5e73\u89c6\u5e76\u7a33\u4f4f\u7247\u523b\uff0c\u9707\u52a8\u540e\u81ea\u52a8\u5f00\u59cb\u4e0a\u4e0b\u70b9\u5934\u3002"

    goto :goto_2f5

    .line 890
    :cond_2f3
    const-string v3, "Step 1 done \u2713 Return to neutral and hold briefly for Step 2."

    :goto_2f5
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 888
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 891
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_310

    move-object/from16 v2, v16

    goto :goto_312

    :cond_310
    move-object/from16 v2, v17

    :goto_312
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 892
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_31c

    goto :goto_31d

    :cond_31c
    move-object v8, v9

    :goto_31d
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 893
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_326
    if-ne v1, v6, :cond_37b

    .line 895
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 896
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_336

    const-string v2, "\u7b2c 2/3 \u6b65 \u00b7 \u5782\u76f4\u70b9\u5934\uff08\u5148\u4f4e\u5934\uff09"

    goto :goto_338

    :cond_336
    const-string v2, "Step 2/3 \u00b7 Nod DOWN"

    :goto_338
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 897
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_348

    .line 898
    const-string v3, "\u4fdd\u6301\u7aef\u6b63\uff0c\u7f13\u6162\u5782\u76f4\u5411\u4e0b\u4f4e\u5934\u7ea6 20\u00b0\uff08\u9707\u52a8\u540e\u5207\u5411\u62ac\u5934\uff09\u3002"

    goto :goto_34a

    .line 899
    :cond_348
    const-string v3, "Keep straight and smoothly nod vertically DOWN (~20\u00b0)."

    :goto_34a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 897
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 900
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_364

    const-string v14, "\u5b8c\u6210\u4f4e\u5934"

    :cond_364
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 901
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_36e

    goto :goto_36f

    :cond_36e
    move-object v8, v9

    :goto_36f
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 902
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 903
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_37b
    const/4 v4, 0x5

    if-ne v1, v4, :cond_3d0

    .line 905
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 906
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_38c

    const-string v2, "\u7b2c 2/3 \u6b65 \u00b7 \u5782\u76f4\u70b9\u5934\uff08\u518d\u62ac\u5934\uff09"

    goto :goto_38e

    :cond_38c
    const-string v2, "Step 2/3 \u00b7 Tilt UP"

    :goto_38e
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 907
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_39e

    .line 908
    const-string v3, "\u4f4e\u5934\u5df2\u8bb0\u5f55 \u2713 \u73b0\u5728\u7f13\u6162\u5782\u76f4\u5411\u4e0a\u62ac\u5934\u7ea6 20\u00b0\u3002"

    goto :goto_3a0

    .line 909
    :cond_39e
    const-string v3, "Down captured \u2713 Now smoothly tilt head vertically UP (~20\u00b0)."

    :goto_3a0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 907
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 910
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_3b9

    move-object v14, v15

    :cond_3b9
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 911
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_3c3

    goto :goto_3c4

    :cond_3c3
    move-object v8, v9

    :goto_3c4
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 912
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 913
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_3d0
    const/4 v4, 0x6

    if-ne v1, v4, :cond_439

    .line 915
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 916
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    invoke-virtual {v1, v5}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->setProgress(F)V

    .line 917
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_3e6

    move-object/from16 v2, v18

    goto :goto_3e8

    :cond_3e6
    move-object/from16 v2, v19

    :goto_3e8
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 918
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_3f4

    const-string v2, "\u8bf7\u56de\u6b63\u5934\u90e8 \u00b7 \u51c6\u5907\u7b2c 3 \u6b65"

    goto :goto_3f6

    :cond_3f4
    const-string v2, "Center head \u00b7 Step 3 next"

    :goto_3f6
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 919
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_406

    .line 920
    const-string v3, "\u7b2c 2 \u6b65\u5b8c\u6210 \u2713 \u8bf7\u56de\u5230\u6b63\u89c6\u5e73\u89c6\u5e76\u7a33\u4f4f\u7247\u523b\uff0c\u9707\u52a8\u540e\u81ea\u52a8\u5f00\u59cb\u5de6\u53f3\u6b6a\u5934\u3002"

    goto :goto_408

    .line 921
    :cond_406
    const-string v3, "Step 2 done \u2713 Return to neutral and hold briefly for Step 3."

    :goto_408
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 919
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 922
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_423

    move-object/from16 v2, v16

    goto :goto_425

    :cond_423
    move-object/from16 v2, v17

    :goto_425
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 923
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_42f

    goto :goto_430

    :cond_42f
    move-object v8, v9

    :goto_430
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 924
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    :cond_439
    const/4 v4, 0x7

    if-ne v1, v4, :cond_48f

    .line 926
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 927
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_44a

    const-string v2, "\u7b2c 3/3 \u6b65 \u00b7 \u5de6\u53f3\u6b6a\u5934\uff08\u5148\u5de6\u6b6a\uff09"

    goto :goto_44c

    :cond_44a
    const-string v2, "Step 3/3 \u00b7 Tilt LEFT"

    :goto_44c
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 928
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_45c

    .line 929
    const-string v3, "\u9762\u671d\u524d\u65b9\uff0c\u5c06\u5de6\u8033\u7f13\u6162\u5411\u5de6\u4fa7\u503e\u659c\u7ea6 16\u00b0\uff08\u9707\u52a8\u540e\u5207\u5411\u53f3\u6b6a\uff09\u3002"

    goto :goto_45e

    .line 930
    :cond_45c
    const-string v3, "Face forward and tilt your left ear toward your left shoulder (~16\u00b0)."

    :goto_45e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 928
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 931
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_478

    const-string v14, "\u5b8c\u6210\u5de6\u6b6a"

    :cond_478
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 932
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_482

    goto :goto_483

    :cond_482
    move-object v8, v9

    :goto_483
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 933
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 934
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_48f
    if-ne v1, v13, :cond_4e7

    .line 936
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 937
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_49f

    const-string v2, "\u7b2c 3/3 \u6b65 \u00b7 \u5de6\u53f3\u6b6a\u5934\uff08\u518d\u53f3\u6b6a\uff09"

    goto :goto_4a1

    :cond_49f
    const-string v2, "Step 3/3 \u00b7 Tilt RIGHT"

    :goto_4a1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 938
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pausePrefix(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_4b1

    .line 939
    const-string v3, "\u5de6\u6b6a\u5df2\u8bb0\u5f55 \u2713 \u73b0\u5728\u5c06\u53f3\u8033\u7f13\u6162\u5411\u53f3\u4fa7\u503e\u659c\u7ea6 16\u00b0 \u5b8c\u6210\u6821\u51c6\u3002"

    goto :goto_4b3

    .line 940
    :cond_4b1
    const-string v3, "Left tilt captured \u2713 Now tilt right ear toward right shoulder (~16\u00b0)."

    :goto_4b3
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 938
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 941
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_4ce

    const-string v2, "\u5b8c\u6210\u6821\u51c6"

    goto :goto_4d0

    :cond_4ce
    const-string v2, "Finish"

    :goto_4d0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 942
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_4da

    goto :goto_4db

    :cond_4da
    move-object v8, v9

    :goto_4db
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 944
    invoke-direct {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    return-void

    :cond_4e7
    const/16 v4, 0x9

    if-ne v1, v4, :cond_54c

    .line 946
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 947
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getResult()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v1

    .line 948
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v3, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_4ff

    const-string v3, "\u4e09\u8f74\u6821\u51c6\u5b8c\u6210 \u2713"

    goto :goto_501

    :cond_4ff
    const-string v3, "3-Axis Calibrated \u2713"

    :goto_501
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v1, :cond_52a

    .line 950
    iget-object v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 951
    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v4, :cond_511

    const-string v4, "\u5df2\u4fee\u6b63\u8033\u673a\u4f69\u6234\u8f74\u504f %.1f\u00b0\uff08\u4e09\u8f74\u62df\u5408\u8bef\u5dee %.1f\u00b0\uff09\uff0c\u5e76\u6309\u5f53\u524d\u8033\u673a\u4fdd\u5b58\u3002\u56de\u6b63\u5934\u90e8\u540e\u5373\u53ef\u5782\u76f4\u62ac\u5934\u4f4e\u5934\u9a8c\u8bc1\uff01"

    goto :goto_513

    .line 952
    :cond_511
    const-string v4, "Corrected %.1f\u00b0 wearing tilt (3-axis RMS %.1f\u00b0) and saved for this headset."

    :goto_513
    iget v5, v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->correctionDeg:F

    .line 953
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget v1, v1, Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;->residualDeg:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v5, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 950
    invoke-static {v3, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 955
    :cond_52a
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_533

    const-string v2, "\u5b8c\u6210"

    goto :goto_535

    :cond_533
    const-string v2, "Done"

    :goto_535
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 956
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_541

    const-string v2, "\u91cd\u6d4b"

    goto :goto_543

    :cond_541
    const-string v2, "Redo"

    :goto_543
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 957
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 959
    :cond_54c
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 960
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v1}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getResult()Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;

    move-result-object v1

    .line 961
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calTitle:Landroid/widget/TextView;

    iget-boolean v6, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v6, :cond_560

    const-string v6, "\u52a8\u4f5c\u672a\u901a\u8fc7\u6821\u9a8c"

    goto :goto_562

    :cond_560
    const-string v6, "Calibration failed"

    :goto_562
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 962
    iget-object v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calDesc:Landroid/widget/TextView;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calibrationErrorText(Lorg/lunaris/dolby/headtrack/AxisCalibration$Result;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 963
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    if-eqz v3, :cond_57b

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_578

    move-object v2, v12

    goto :goto_581

    :cond_578
    const-string v2, "Retry"

    goto :goto_581

    :cond_57b
    iget-boolean v4, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v4, :cond_580

    goto :goto_581

    :cond_580
    move-object v2, v11

    :goto_581
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 964
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 965
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    if-eqz v3, :cond_58e

    goto :goto_58f

    :cond_58e
    move v5, v7

    :goto_58f
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 966
    iget-object v1, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    iget-boolean v2, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_59b

    const-string v2, "\u5173\u95ed"

    goto :goto_59d

    :cond_59b
    const-string v2, "Close"

    :goto_59d
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 967
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnSecondary:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private updateCalibrationProgressUi()V
    .registers 5

    .line 786
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStepTargetDeg()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_c

    return-void

    .line 788
    :cond_c
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calProgBar:Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStepProgress()F

    move-result v2

    invoke-virtual {v1, v2}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$CalProgressBar;->setProgress(F)V

    .line 789
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calMetric:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    .line 790
    invoke-virtual {v3}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->getStepPeakDeg()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 789
    const-string v3, "%.0f\u00b0 / %.0f\u00b0"

    invoke-static {v2, v3, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 791
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->canAdvanceManually()Z

    move-result v0

    .line 792
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    if-eqz v0, :cond_43

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_46

    :cond_43
    const v2, 0x3ee66666    # 0.45f

    :goto_46
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 793
    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calBtnPrimary:Landroid/widget/TextView;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method private updateCamButtons()V
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    const/4 v2, 0x3

    if-ge v1, v2, :cond_3e

    .line 1198
    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camPreset:I

    if-ne v1, v2, :cond_b

    const/4 v2, 0x1

    goto :goto_c

    :cond_b
    move v2, v0

    .line 1199
    :goto_c
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camBtns:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_1b

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    const/16 v5, 0xe

    invoke-direct {p0, v4, v5, v0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1200
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camBtns:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_28

    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    goto :goto_2a

    :cond_28
    iget v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    :goto_2a
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1201
    iget-object v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camBtns:[Landroid/widget/TextView;

    aget-object v3, v3, v1

    if-eqz v2, :cond_36

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_38

    :cond_36
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_38
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3e
    return-void
.end method

.method private updateStageHint()V
    .registers 7

    .line 1284
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    if-eqz v0, :cond_48

    .line 1285
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v1, :cond_b

    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->zhName:Ljava/lang/String;

    goto :goto_d

    :cond_b
    iget-object v0, v0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->enName:Ljava/lang/String;

    .line 1286
    :goto_d
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1287
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1288
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1289
    iget-boolean v3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v3, :cond_26

    const-string v3, "\u5df2\u9501\u5b9a\uff1a%s \u00b7 %s (\u65b9\u4f4d %+.0f\u00b0 / \u4ef0\u89d2 %+.0f\u00b0) \u00b7 \u518d\u6b21\u70b9\u51fb\u89e3\u9664"

    goto :goto_28

    .line 1290
    :cond_26
    const-string v3, "Locked: %s \u00b7 %s (Az %+.0f\u00b0 / El %+.0f\u00b0) \u00b7 Tap again to unlock"

    :goto_28
    iget-object v4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    iget-object v4, v4, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->code:Ljava/lang/String;

    iget-object v5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    iget v5, v5, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->azimuthDeg:F

    .line 1292
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-object p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;->elevationDeg:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {v4, v0, v5, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 1288
    invoke-static {v2, v3, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1295
    :cond_48
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1296
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1297
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz v0, :cond_6d

    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-eqz v1, :cond_6d

    .line 1298
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_67

    const-string p0, "\u81ea\u52a8\u6f14\u793a\u4e2d \u00b7 \u62d6\u52a8\u53ef\u4e34\u65f6\u63a5\u7ba1\u8f6c\u5934 \u00b7 \u70b9\u51fb\u58f0\u9053\u80f6\u56ca\u9501\u5b9a\u65b9\u4f4d"

    goto :goto_69

    :cond_67
    const-string p0, "Auto demo \u00b7 Drag to take over \u00b7 Tap a channel"

    :goto_69
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_6d
    if-eqz v0, :cond_7e

    .line 1300
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_78

    const-string p0, "\u81ea\u52a8\u6f14\u793a\u4e2d \u00b7 \u62d6\u52a8\u8c03\u89c6\u89d2 \u00b7 \u70b9\u51fb\u58f0\u9053\u80f6\u56ca\u9501\u5b9a\u65b9\u4f4d"

    goto :goto_7a

    :cond_78
    const-string p0, "Auto demo \u00b7 Drag to orbit \u00b7 Tap a channel"

    :goto_7a
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1301
    :cond_7e
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v0, :cond_9a

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result v0

    if-nez v0, :cond_8b

    goto :goto_9a

    .line 1304
    :cond_8b
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_94

    const-string p0, "\u8f6c\u52a8\u5934\u90e8\u5373\u53ef\u5b9e\u65f6\u8054\u52a8 \u00b7 \u62d6\u52a8\u8c03\u89c6\u89d2 \u00b7 \u70b9\u51fb\u58f0\u9053\u80f6\u56ca\u9501\u5b9a\u65b9\u4f4d"

    goto :goto_96

    :cond_94
    const-string p0, "Turn head to track live \u00b7 Drag to orbit \u00b7 Tap a channel"

    :goto_96
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 1302
    :cond_9a
    :goto_9a
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stageHint:Landroid/widget/TextView;

    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz p0, :cond_a3

    const-string p0, "\u5355\u6307\u62d6\u52a8\u6a21\u62df\u5934\u90e8\u8f6c\u52a8 \u00b7 \u53cc\u51fb\u5f52\u4e2d \u00b7 \u70b9\u51fb\u58f0\u9053\u80f6\u56ca\u9501\u5b9a\u65b9\u4f4d"

    goto :goto_a5

    :cond_a3
    const-string p0, "Drag to rotate head \u00b7 Double-tap to recenter"

    :goto_a5
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateStatusBadge()V
    .registers 5

    .line 1259
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isBridgeConnected()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    move v0, v1

    .line 1260
    :goto_10
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    const/16 v3, 0x32

    if-eqz v2, :cond_43

    .line 1261
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    if-eqz v0, :cond_24

    .line 1262
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_21

    const-string v0, "\u25cf \u81ea\u52a8\u6f14\u793a \u00b7 \u58f0\u573a\u8054\u52a8"

    goto :goto_2d

    :cond_21
    const-string v0, "\u25cf Auto Demo \u00b7 Audio Live"

    goto :goto_2d

    .line 1263
    :cond_24
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_2b

    const-string v0, "\u25cf \u753b\u9762\u6f14\u793a\u4e2d"

    goto :goto_2d

    :cond_2b
    const-string v0, "\u25cf Visual Demo"

    .line 1261
    :goto_2d
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1264
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiaryContainer:I

    invoke-direct {p0, v2, v3, v1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1265
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnTertiaryContainer:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 1266
    :cond_43
    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez v2, :cond_a3

    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v2}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result v2

    if-nez v2, :cond_50

    goto :goto_a3

    .line 1272
    :cond_50
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isSensorStreaming()Z

    move-result v0

    if-nez v0, :cond_82

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->isBridgeConnected()Z

    move-result v0

    if-eqz v0, :cond_61

    goto :goto_82

    .line 1277
    :cond_61
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_6a

    const-string v2, "\u25cf \u7b49\u5f85\u4f20\u611f\u5668"

    goto :goto_6c

    :cond_6a
    const-string v2, "\u25cf Waiting Sensor"

    :goto_6c
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1278
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    invoke-direct {p0, v2, v3, v1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1279
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 1273
    :cond_82
    :goto_82
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget-boolean v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v2, :cond_8b

    const-string v2, "\u25cf \u5b9e\u65f6\u8ffd\u8e2a\u4e2d"

    goto :goto_8d

    :cond_8b
    const-string v2, "\u25cf Live Tracking"

    :goto_8d
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1274
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    invoke-direct {p0, v2, v3, v1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1275
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 1267
    :cond_a3
    :goto_a3
    iget-object v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    if-eqz v0, :cond_b1

    .line 1268
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_ae

    const-string v0, "\u25cf \u624b\u52a8\u6a21\u62df \u00b7 \u58f0\u573a\u8054\u52a8"

    goto :goto_ba

    :cond_ae
    const-string v0, "\u25cf Sim \u00b7 Audio Live"

    goto :goto_ba

    .line 1269
    :cond_b1
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->zh:Z

    if-eqz v0, :cond_b8

    const-string v0, "\u25cf \u753b\u9762\u6a21\u62df\u4e2d"

    goto :goto_ba

    :cond_b8
    const-string v0, "\u25cf Visual Sim"

    .line 1267
    :goto_ba
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1270
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget v2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSecondaryContainer:I

    invoke-direct {p0, v2, v3, v1, v1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->roundBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1271
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->statusPill:Landroid/widget/TextView;

    iget p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSecondaryContainer:I

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private static withAlpha(II)I
    .registers 3

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method


# virtual methods
.method synthetic lambda$buildCalibrationPanel$4$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 368
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 369
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    return-void
.end method

.method synthetic lambda$buildCalibrationPanel$5$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 409
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 410
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->onCalSecondaryClick()V

    return-void
.end method

.method synthetic lambda$buildCalibrationPanel$6$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 422
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 423
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->onCalPrimaryClick()V

    return-void
.end method

.method synthetic lambda$buildControlCard$10$org-lunaris-dolby-headtrack-HeadTrackPageView(Z)V
    .registers 2

    .line 553
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->driveHeadsetAudio:Z

    .line 554
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method synthetic lambda$buildControlCard$11$org-lunaris-dolby-headtrack-HeadTrackPageView(Z)V
    .registers 2

    .line 562
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->fixedStageMode:Z

    .line 563
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method synthetic lambda$buildControlCard$7$org-lunaris-dolby-headtrack-HeadTrackPageView(ILandroid/view/View;)V
    .registers 4

    .line 0
    const/4 v0, 0x4

    .line 515
    invoke-virtual {p2, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 516
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setCameraPreset(I)V

    return-void
.end method

.method synthetic lambda$buildControlCard$8$org-lunaris-dolby-headtrack-HeadTrackPageView(Z)V
    .registers 3

    .line 0
    const/4 v0, 0x1

    .line 533
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->userToggledSim:Z

    .line 534
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 535
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method synthetic lambda$buildControlCard$9$org-lunaris-dolby-headtrack-HeadTrackPageView(Z)V
    .registers 3

    .line 0
    const/4 v0, 0x1

    .line 543
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->userToggledSim:Z

    .line 544
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    .line 545
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncModesToStage()V

    return-void
.end method

.method synthetic lambda$buildHeader$1$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 214
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 215
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->clearSimulatedPose()V

    .line 216
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->recenter()V

    .line 217
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->clearLock()V

    const/4 p1, 0x0

    .line 218
    iput-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->selectedSpeaker:Lorg/lunaris/dolby/headtrack/ChannelLayout$Speaker;

    .line 219
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateStageHint()V

    .line 220
    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez p1, :cond_23

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->autoDemo:Z

    if-eqz p1, :cond_22

    goto :goto_23

    :cond_22
    return-void

    .line 221
    :cond_23
    :goto_23
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setSimEuler(FFF)V

    .line 222
    invoke-direct {p0, v0, v0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateAngles(FFF)V

    return-void
.end method

.method synthetic lambda$buildHeader$2$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 232
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 233
    iget p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->camPreset:I

    add-int/lit8 p1, p1, 0x1

    rem-int/lit8 p1, p1, 0x3

    invoke-direct {p0, p1}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setCameraPreset(I)V

    return-void
.end method

.method synthetic lambda$buildHeroCard$3$org-lunaris-dolby-headtrack-HeadTrackPageView(Landroid/view/View;)V
    .registers 3

    .line 0
    const/4 v0, 0x4

    .line 296
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 297
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->toggleCalibrationPanel()V

    return-void
.end method

.method synthetic lambda$makeSwitchRow$12$org-lunaris-dolby-headtrack-HeadTrackPageView(Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;Z)V
    .registers 4

    .line 592
    iget-boolean p0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updatingSwitches:Z

    if-eqz p0, :cond_5

    return-void

    :cond_5
    const/4 p0, 0x4

    .line 593
    invoke-virtual {p1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->performHapticFeedback(I)Z

    .line 594
    invoke-interface {p2, p3}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$BoolCb;->onChanged(Z)V

    return-void
.end method

.method synthetic lambda$new$0$org-lunaris-dolby-headtrack-HeadTrackPageView(FFFFJ)V
    .registers 9

    .line 70
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {v0}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->isRunning()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_2a

    .line 71
    :cond_d
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calRawQ:[F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    const/4 p1, 0x2

    aput p3, v0, p1

    const/4 p1, 0x3

    aput p4, v0, p1

    .line 72
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calSession:Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;

    invoke-virtual {p1, v0, p5, p6}, Lorg/lunaris/dolby/headtrack/AxisCalibration$Session;->onSample([FJ)Z

    move-result p1

    if-eqz p1, :cond_27

    .line 74
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->onCalibrationStageChanged()V

    return-void

    .line 76
    :cond_27
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateCalibrationProgressUi()V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 4

    .line 172
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->top:I

    if-lez v0, :cond_15

    .line 173
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    if-eq v0, v1, :cond_15

    .line 174
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    .line 175
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyPadding()V

    .line 177
    :cond_15
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method protected onAttachedToWindow()V
    .registers 3

    .line 162
    invoke-super {p0}, Landroid/widget/ScrollView;->onAttachedToWindow()V

    .line 163
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->resolveStatusBarHeight()I

    move-result v0

    .line 164
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    if-eq v0, v1, :cond_10

    .line 165
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->topInsetPx:I

    .line 166
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyPadding()V

    :cond_10
    return-void
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 1095
    invoke-super {p0}, Landroid/widget/ScrollView;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 1096
    invoke-virtual {p0, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->setPageSelected(Z)V

    return-void
.end method

.method public onDockVisibilityChanged(Z)V
    .registers 2

    .line 1317
    invoke-static {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackNav;->onVisibilityChanged(Z)V

    return-void
.end method

.method public onPoseChanged(FFFFFFF)V
    .registers 9

    .line 1327
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->isSimulating()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1328
    :cond_7
    iget-object v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setHeadQuaternion(FFFF)V

    .line 1329
    invoke-direct {p0, p5, p6, p7}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->updateAngles(FFF)V

    return-void
.end method

.method public onStatusChanged()V
    .registers 1

    .line 1322
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncUiState()V

    return-void
.end method

.method public setPageSelected(Z)V
    .registers 4

    .line 1074
    iget-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pageSelected:Z

    if-ne v0, p1, :cond_5

    goto :goto_39

    .line 1075
    :cond_5
    iput-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->pageSelected:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_15

    .line 1077
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setObserver(Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;)V

    .line 1078
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1, v0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->setScreenVisible(Z)V

    goto :goto_21

    .line 1080
    :cond_15
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->calPanelOpen:Z

    if-eqz v1, :cond_1c

    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->closeCalibrationPanel()V

    .line 1081
    :cond_1c
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {v1, p0}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->releaseObserver(Lorg/lunaris/dolby/headtrack/HeadTrackController$UiObserver;)V

    .line 1083
    :goto_21
    iget-object v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->stage3d:Lorg/lunaris/dolby/headtrack/HeadTrack3DView;

    invoke-virtual {v1, p1}, Lorg/lunaris/dolby/headtrack/HeadTrack3DView;->setActive(Z)V

    if-eqz p1, :cond_39

    .line 1086
    iget-object p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->ctrl:Lorg/lunaris/dolby/headtrack/HeadTrackController;

    invoke-virtual {p1}, Lorg/lunaris/dolby/headtrack/HeadTrackController;->hasHeadTrackerSensor()Z

    move-result p1

    if-nez p1, :cond_36

    iget-boolean p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    if-nez p1, :cond_36

    .line 1087
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->simMode:Z

    .line 1089
    :cond_36
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->syncUiState()V

    :cond_39
    :goto_39
    return-void
.end method

.method public setThemeColors(IIIIIIIIIIIIIIIZ)V
    .registers 19

    move/from16 v0, p16

    .line 1105
    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    if-ne v1, p1, :cond_f

    iget v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    if-ne v1, p4, :cond_f

    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->darkTheme:Z

    if-ne v1, v0, :cond_f

    return-void

    .line 1106
    :cond_f
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceContainer:I

    .line 1107
    iput p2, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHigh:I

    .line 1108
    iput p3, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSurfaceHighest:I

    .line 1109
    iput p4, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimary:I

    .line 1110
    iput p5, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimary:I

    .line 1111
    iput p6, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cPrimaryContainer:I

    .line 1112
    iput p7, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnPrimaryContainer:I

    .line 1113
    iput p8, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cSecondaryContainer:I

    .line 1114
    iput p9, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSecondaryContainer:I

    .line 1115
    iput p10, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiary:I

    .line 1116
    iput p11, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cTertiaryContainer:I

    .line 1117
    iput p12, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnTertiaryContainer:I

    .line 1118
    iput p13, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurface:I

    move/from16 p1, p14

    .line 1119
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOnSurfaceVariant:I

    move/from16 p1, p15

    .line 1120
    iput p1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->cOutlineVariant:I

    .line 1121
    iput-boolean v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->darkTheme:Z

    .line 1122
    invoke-direct {p0}, Lorg/lunaris/dolby/headtrack/HeadTrackPageView;->applyPalette()V

    return-void
.end method
