.class public final Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;
.super Landroidx/lifecycle/AndroidViewModel;
.source "EqualizerViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$Companion;,
        Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$WhenMappings;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEqualizerViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel\n+ 2 Transform.kt\nkotlinx/coroutines/flow/FlowKt__TransformKt\n+ 3 Emitters.kt\nkotlinx/coroutines/flow/FlowKt__EmittersKt\n+ 4 SafeCollector.common.kt\nkotlinx/coroutines/flow/internal/SafeCollector_commonKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 6 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 7 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,481:1\n49#2:482\n51#2:486\n46#3:483\n51#3:485\n105#4:484\n546#5,6:487\n296#5,2:493\n1586#5:499\n1661#5,3:500\n788#5:503\n800#5:504\n1924#5,2:505\n801#5,2:507\n1926#5:509\n803#5:510\n1596#5:511\n1629#5,3:512\n1632#5:516\n1586#5:518\n1661#5,3:519\n1586#5:522\n1661#5,2:523\n363#5,7:525\n1663#5:532\n1807#5,3:533\n1807#5,3:536\n11795#6:495\n11908#6,3:496\n11911#6:517\n1#7:515\n*S KotlinDebug\n*F\n+ 1 EqualizerViewModel.kt\norg/lunaris/dolby/ui/viewmodel/EqualizerViewModel\n*L\n53#1:482\n53#1:486\n53#1:483\n53#1:485\n53#1:484\n217#1:487,6\n218#1:493,2\n235#1:499\n235#1:500,3\n243#1:503\n243#1:504\n243#1:505,2\n243#1:507,2\n243#1:509\n243#1:510\n271#1:511\n271#1:512,3\n271#1:516\n324#1:518\n324#1:519,3\n327#1:522\n327#1:523,2\n328#1:525,7\n327#1:532\n395#1:533,3\n432#1:536,3\n234#1:495\n234#1:496,3\n234#1:517\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0008\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010$\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000e\u0008\u0007\u0018\u0000 S2\u00020\u0001:\u0001SB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010+\u001a\u00020,H\u0002J\u0006\u0010-\u001a\u00020,J\u000e\u0010.\u001a\u00020,2\u0006\u0010/\u001a\u000200J\u000e\u00101\u001a\u00020,2\u0006\u00102\u001a\u00020\u001dJ\u0016\u00103\u001a\u00020,2\u0006\u0010/\u001a\u0002002\u0006\u00104\u001a\u00020\'J\u0016\u00105\u001a\u00020,2\u0006\u00106\u001a\u00020\u001d2\u0006\u00107\u001a\u00020\u001dJ\u001c\u00108\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u0013092\u0006\u0010:\u001a\u00020\u001dH\u0002J$\u0010;\u001a\u00020\u00132\u0006\u0010<\u001a\u00020\u00132\u0012\u0010=\u001a\u000e\u0012\u0004\u0012\u00020\u0013\u0012\u0004\u0012\u00020\u001309H\u0002J\u0016\u0010>\u001a\u0008\u0012\u0004\u0012\u00020?0&2\u0006\u0010@\u001a\u00020\u0015H\u0002J\u000e\u0010A\u001a\u00020,2\u0006\u0010B\u001a\u00020\u0015J\u000e\u0010C\u001a\u00020,2\u0006\u0010D\u001a\u00020?J\u001e\u0010E\u001a\u0008\u0012\u0004\u0012\u00020F0&2\u0006\u0010D\u001a\u00020?2\u0006\u0010G\u001a\u00020\u0015H\u0002J\u0006\u0010H\u001a\u00020\u0019J\u0008\u0010I\u001a\u0004\u0018\u00010\u0015J\u0016\u0010J\u001a\u00020,2\u0006\u0010K\u001a\u00020\u00132\u0006\u0010L\u001a\u00020\u0013J\u0010\u0010M\u001a\u0004\u0018\u00010\u001d2\u0006\u0010N\u001a\u00020\u001dJ\u000e\u0010O\u001a\u00020,2\u0006\u0010D\u001a\u00020?J\u0010\u0010P\u001a\u0004\u0018\u00010\u001d2\u0006\u0010D\u001a\u00020?J\u0006\u0010Q\u001a\u00020,J\u0008\u0010R\u001a\u00020,H\u0014R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u001c\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001f\u0010\u0011R\u0014\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u001d0\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\"\u0010\u0011R\u0014\u0010#\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\u00190\u000f\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008$\u0010\u0011R#\u0010%\u001a\u000e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\'0&0\u000f\u00a2\u0006\u000e\n\u0000\u0012\u0004\u0008(\u0010)\u001a\u0004\u0008*\u0010\u0011\u00a8\u0006T"
    }
    d2 = {
        "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
        "Landroidx/lifecycle/AndroidViewModel;",
        "application",
        "Landroid/app/Application;",
        "<init>",
        "(Landroid/app/Application;)V",
        "repository",
        "Lorg/lunaris/dolby/data/DolbyRepository;",
        "context",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "_uiState",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
        "uiState",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getUiState",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "currentProfile",
        "",
        "currentBandMode",
        "Lorg/lunaris/dolby/domain/models/BandMode;",
        "profileChangeJob",
        "Lkotlinx/coroutines/Job;",
        "isCleared",
        "",
        "autoEqRepository",
        "Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;",
        "_searchQuery",
        "",
        "searchQuery",
        "getSearchQuery",
        "_currentAppliedAutoEqId",
        "currentAppliedAutoEqId",
        "getCurrentAppliedAutoEqId",
        "_isSearchLoading",
        "isSearchLoading",
        "filteredAutoEqList",
        "",
        "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
        "getFilteredAutoEqList$annotations",
        "()V",
        "getFilteredAutoEqList",
        "observeProfileChanges",
        "",
        "loadEqualizer",
        "initAutoEq",
        "ctx",
        "Landroid/content/Context;",
        "updateSearchQuery",
        "query",
        "applyAutoEqProfileNetwork",
        "entry",
        "applyAutoEqProfile",
        "headphoneName",
        "autoEqString",
        "parseAutoEqString",
        "",
        "eqString",
        "interpolateGainForFrequency",
        "targetHz",
        "autoEqData",
        "getBuiltInPresets",
        "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
        "bandMode",
        "setBandMode",
        "mode",
        "setPreset",
        "preset",
        "convertPresetToBandMode",
        "Lorg/lunaris/dolby/domain/models/BandGain;",
        "targetMode",
        "canEditCurrentPreset",
        "getCurrentPresetBandMode",
        "setBandGain",
        "index",
        "gain",
        "savePreset",
        "name",
        "deletePreset",
        "saveImportedPreset",
        "resetGains",
        "onCleared",
        "Companion",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final Companion:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$Companion;

.field private static final TAG:Ljava/lang/String; = "EqualizerViewModel"


# instance fields
.field private final _currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final _isSearchLoading:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _searchQuery:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final _uiState:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
            ">;"
        }
    .end annotation
.end field

.field private autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

.field private final context:Landroid/app/Application;

.field private final currentAppliedAutoEqId:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;

.field private currentProfile:I

.field private final filteredAutoEqList:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;>;"
        }
    .end annotation
.end field

.field private isCleared:Z

.field private final isSearchLoading:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final prefs:Landroid/content/SharedPreferences;

.field private profileChangeJob:Lkotlinx/coroutines/Job;

.field private final repository:Lorg/lunaris/dolby/data/DolbyRepository;

.field private final searchQuery:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final uiState:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->Companion:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$Companion;

    const/16 v0, 0x8

    sput v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Application;)V
    .registers 6

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0, p1}, Landroidx/lifecycle/AndroidViewModel;-><init>(Landroid/app/Application;)V

    .line 26
    new-instance v0, Lorg/lunaris/dolby/data/DolbyRepository;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lorg/lunaris/dolby/data/DolbyRepository;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    .line 27
    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    .line 29
    const-string v0, "autoeq_prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Application;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "getSharedPreferences(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->prefs:Landroid/content/SharedPreferences;

    .line 31
    sget-object v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Loading;->INSTANCE:Lorg/lunaris/dolby/domain/models/EqualizerUiState$Loading;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 32
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    .line 35
    sget-object v0, Lorg/lunaris/dolby/domain/models/BandMode;->TEN_BAND:Lorg/lunaris/dolby/domain/models/BandMode;

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    .line 41
    const-string v0, ""

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_searchQuery:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 42
    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    iput-object v3, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->searchQuery:Lkotlinx/coroutines/flow/StateFlow;

    .line 44
    const-string v3, "last_applied_id"

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4b

    goto :goto_4c

    :cond_4b
    move-object v0, p1

    :goto_4c
    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 45
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentAppliedAutoEqId:Lkotlinx/coroutines/flow/StateFlow;

    .line 47
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_isSearchLoading:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 48
    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isSearchLoading:Lkotlinx/coroutines/flow/StateFlow;

    .line 51
    check-cast v2, Lkotlinx/coroutines/flow/Flow;

    const-wide/16 v0, 0xfa

    .line 52
    invoke-static {v2, v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->debounce(Lkotlinx/coroutines/flow/Flow;J)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    .line 484
    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1;

    invoke-direct {v0, p1, p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$special$$inlined$map$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)V

    check-cast v0, Lkotlinx/coroutines/flow/Flow;

    .line 56
    move-object p1, p0

    check-cast p1, Landroidx/lifecycle/ViewModel;

    invoke-static {p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    sget-object v1, Lkotlinx/coroutines/flow/SharingStarted;->Companion:Lkotlinx/coroutines/flow/SharingStarted$Companion;

    invoke-virtual {v1}, Lkotlinx/coroutines/flow/SharingStarted$Companion;->getLazily()Lkotlinx/coroutines/flow/SharingStarted;

    move-result-object v1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    invoke-static {v0, p1, v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->stateIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/flow/SharingStarted;Ljava/lang/Object;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->filteredAutoEqList:Lkotlinx/coroutines/flow/StateFlow;

    .line 59
    sget-object p1, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    const-string v0, "EqualizerViewModel"

    const-string v1, "ViewModel initialized"

    invoke-virtual {p1, v0, v1}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->loadEqualizer()V

    .line 61
    invoke-direct {p0}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->observeProfileChanges()V

    return-void
.end method

.method public static final synthetic access$convertPresetToBandMode(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->convertPresetToBandMode(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getAutoEqRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    return-object p0
.end method

.method public static final synthetic access$getBuiltInPresets(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->getBuiltInPresets(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/app/Application;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    return-object p0
.end method

.method public static final synthetic access$getCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-object p0
.end method

.method public static final synthetic access$getCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)I
    .registers 1

    .line 24
    iget p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I

    return p0
.end method

.method public static final synthetic access$getPrefs$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Landroid/content/SharedPreferences;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static final synthetic access$getRepository$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lorg/lunaris/dolby/data/DolbyRepository;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    return-object p0
.end method

.method public static final synthetic access$get_currentAppliedAutoEqId$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_currentAppliedAutoEqId:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_isSearchLoading$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_isSearchLoading:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_searchQuery$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_searchQuery:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_uiState$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 24
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$interpolateGainForFrequency(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;ILjava/util/Map;)I
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->interpolateGainForFrequency(ILjava/util/Map;)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$isCleared$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;)Z
    .registers 1

    .line 24
    iget-boolean p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isCleared:Z

    return p0
.end method

.method public static final synthetic access$parseAutoEqString(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;)Ljava/util/Map;
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->parseAutoEqString(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setCurrentBandMode$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 2

    .line 24
    iput-object p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    return-void
.end method

.method public static final synthetic access$setCurrentProfile$p(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;I)V
    .registers 2

    .line 24
    iput p1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentProfile:I

    return-void
.end method

.method private final convertPresetToBandMode(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/BandGain;",
            ">;"
        }
    .end annotation

    .line 309
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p0

    sget-object v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v2, :cond_29

    if-eq p0, v1, :cond_22

    if-ne p0, v0, :cond_1c

    .line 312
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p0}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_20()Ljava/util/List;

    move-result-object p0

    goto :goto_2f

    .line 309
    :cond_1c
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 311
    :cond_22
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p0}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_15()Ljava/util/List;

    move-result-object p0

    goto :goto_2f

    .line 310
    :cond_29
    sget-object p0, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p0}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_10()Ljava/util/List;

    move-result-object p0

    .line 315
    :goto_2f
    sget-object v3, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {p2}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result p2

    aget p2, v3, p2

    if-eq p2, v2, :cond_51

    if-eq p2, v1, :cond_4a

    if-ne p2, v0, :cond_44

    .line 318
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_20()Ljava/util/List;

    move-result-object p2

    goto :goto_57

    .line 315
    :cond_44
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {p0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw p0

    .line 317
    :cond_4a
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_15()Ljava/util/List;

    move-result-object p2

    goto :goto_57

    .line 316
    :cond_51
    sget-object p2, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {p2}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_10()Ljava/util/List;

    move-result-object p2

    .line 321
    :goto_57
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-eq v0, v1, :cond_c1

    .line 322
    sget-object v0, Lorg/lunaris/dolby/DolbyConstants;->INSTANCE:Lorg/lunaris/dolby/DolbyConstants;

    .line 323
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Preset band count mismatch: expected "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ", got "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 322
    const-string p1, "EqualizerViewModel"

    invoke-virtual {v0, p1, p0}, Lorg/lunaris/dolby/DolbyConstants;->dlog(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    check-cast p2, Ljava/lang/Iterable;

    .line 518
    new-instance p0, Ljava/util/ArrayList;

    invoke-static {p2, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast p0, Ljava/util/Collection;

    .line 519
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_be

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 520
    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    .line 324
    new-instance v0, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v0, p2, v3}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 520
    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_a5

    .line 521
    :cond_be
    check-cast p0, Ljava/util/List;

    return-object p0

    .line 327
    :cond_c1
    check-cast p2, Ljava/lang/Iterable;

    .line 522
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p2, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 523
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_d2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_177

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 524
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 526
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v3

    :goto_e7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, -0x1

    if-eqz v5, :cond_fe

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 527
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-lt v5, v1, :cond_fb

    goto :goto_ff

    :cond_fb
    add-int/lit8 v4, v4, 0x1

    goto :goto_e7

    :cond_fe
    move v4, v6

    :goto_ff
    if-eq v4, v6, :cond_15b

    if-eqz v4, :cond_14a

    add-int/lit8 v2, v4, -0x1

    .line 337
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .line 338
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    .line 339
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v7

    invoke-static {v7, v2}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v2, :cond_12a

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    goto :goto_12b

    :cond_12a
    move v2, v3

    .line 340
    :goto_12b
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v4, :cond_13c

    invoke-virtual {v4}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v4

    goto :goto_13d

    :cond_13c
    move v4, v3

    :goto_13d
    sub-int v7, v1, v5

    int-to-float v7, v7

    sub-int/2addr v6, v5

    int-to-float v5, v6

    div-float/2addr v7, v5

    int-to-float v5, v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    float-to-int v2, v5

    goto :goto_16d

    .line 334
    :cond_14a
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v2, :cond_16c

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    goto :goto_16d

    .line 331
    :cond_15b
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandGains()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/domain/models/BandGain;

    if-eqz v2, :cond_16c

    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/BandGain;->getGain()I

    move-result v2

    goto :goto_16d

    :cond_16c
    move v2, v3

    .line 346
    :goto_16d
    new-instance v4, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v4, v1, v2}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 524
    invoke-interface {v0, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto/16 :goto_d2

    .line 532
    :cond_177
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method private final getBuiltInPresets(Lorg/lunaris/dolby/domain/models/BandMode;)Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/BandMode;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 231
    iget-object v1, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lorg/lunaris/dolby/R$array;->dolby_preset_entries:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    const-string v2, "getStringArray(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    iget-object v0, v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v3, Lorg/lunaris/dolby/R$array;->dolby_preset_values:I

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 495
    new-instance v2, Ljava/util/ArrayList;

    array-length v3, v1

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 497
    array-length v3, v1

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_2e
    if-ge v5, v3, :cond_228

    aget-object v8, v1, v5

    add-int/lit8 v15, v6, 0x1

    .line 235
    aget-object v6, v0, v6

    const-string v7, "get(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    const/4 v6, 0x1

    new-array v10, v6, [Ljava/lang/String;

    const-string v7, ","

    aput-object v7, v10, v4

    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .line 499
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v9, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .line 500
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_60
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_78

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 501
    check-cast v11, Ljava/lang/String;

    .line 235
    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 501
    invoke-interface {v9, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_60

    .line 502
    :cond_78
    check-cast v9, Ljava/util/List;

    .line 237
    sget-object v7, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v11

    aget v7, v7, v11

    const/4 v11, 0x3

    const/4 v12, 0x2

    if-eq v7, v6, :cond_9e

    if-eq v7, v12, :cond_97

    if-ne v7, v11, :cond_91

    .line 240
    sget-object v7, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v7}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_20()Ljava/util/List;

    move-result-object v7

    goto :goto_a4

    .line 237
    :cond_91
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 239
    :cond_97
    sget-object v7, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v7}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_15()Ljava/util/List;

    move-result-object v7

    goto :goto_a4

    .line 238
    :cond_9e
    sget-object v7, Lorg/lunaris/dolby/data/DolbyRepository;->Companion:Lorg/lunaris/dolby/data/DolbyRepository$Companion;

    invoke-virtual {v7}, Lorg/lunaris/dolby/data/DolbyRepository$Companion;->getBAND_FREQUENCIES_10()Ljava/util/List;

    move-result-object v7

    .line 243
    :goto_a4
    move-object v13, v9

    check-cast v13, Ljava/lang/Iterable;

    .line 503
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    check-cast v14, Ljava/util/Collection;

    .line 506
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move/from16 v16, v4

    :goto_b4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_d8

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v17, v16, 0x1

    if-gez v16, :cond_c5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .line 507
    :cond_c5
    move-object/from16 v18, v10

    check-cast v18, Ljava/lang/Number;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Number;->intValue()I

    .line 243
    rem-int/lit8 v16, v16, 0x2

    if-nez v16, :cond_d3

    .line 507
    invoke-interface {v14, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_d3
    move/from16 v16, v17

    const/16 v10, 0xa

    goto :goto_b4

    .line 510
    :cond_d8
    check-cast v14, Ljava/util/List;

    .line 245
    sget-object v10, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual/range {p1 .. p1}, Lorg/lunaris/dolby/domain/models/BandMode;->ordinal()I

    move-result v13

    aget v10, v10, v13

    if-eq v10, v6, :cond_1c1

    if-eq v10, v12, :cond_f0

    if-ne v10, v11, :cond_ea

    goto/16 :goto_1c2

    :cond_ea
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 248
    :cond_f0
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/List;

    .line 249
    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 250
    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 251
    invoke-interface {v14, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 253
    invoke-interface {v14, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    invoke-interface {v14, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x4

    .line 255
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 256
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v10, 0x5

    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    add-int/2addr v6, v11

    div-int/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 257
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 258
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v10, 0x6

    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    add-int/2addr v6, v11

    div-int/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 260
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v10, 0x7

    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    add-int/2addr v6, v11

    div-int/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 262
    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/16 v10, 0x8

    invoke-interface {v14, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    add-int/2addr v6, v10

    div-int/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v6, 0x9

    .line 263
    invoke-interface {v14, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c2

    :cond_1c1
    move-object v9, v14

    .line 270
    :goto_1c2
    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 271
    check-cast v7, Ljava/lang/Iterable;

    .line 511
    new-instance v6, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v7, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v6, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v6, Ljava/util/Collection;

    .line 513
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v10, v4

    :goto_1d9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_211

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v12, v10, 0x1

    if-gez v10, :cond_1ea

    .line 514
    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1ea
    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    if-ltz v10, :cond_1fd

    .line 272
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v13

    if-ge v10, v13, :cond_1fd

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    goto :goto_201

    :cond_1fd
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    :goto_201
    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    new-instance v13, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-direct {v13, v11, v10}, Lorg/lunaris/dolby/domain/models/BandGain;-><init>(II)V

    .line 514
    invoke-interface {v6, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v10, v12

    goto :goto_1d9

    .line 516
    :cond_211
    move-object v9, v6

    check-cast v9, Ljava/util/List;

    .line 269
    new-instance v7, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    move-object/from16 v12, p1

    invoke-direct/range {v7 .. v14}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;-><init>(Ljava/lang/String;Ljava/util/List;ZZLorg/lunaris/dolby/domain/models/BandMode;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 498
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move v6, v15

    goto/16 :goto_2e

    .line 517
    :cond_228
    check-cast v2, Ljava/util/List;

    return-object v2
.end method

.method public static synthetic getFilteredAutoEqList$annotations()V
    .registers 0

    return-void
.end method

.method private final interpolateGainForFrequency(ILjava/util/Map;)I
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .line 212
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1c

    .line 213
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    .line 216
    :cond_1c
    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    .line 487
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p0, v0}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    .line 488
    :cond_2e
    invoke-interface {v0}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_43

    .line 489
    invoke-interface {v0}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v1

    .line 490
    move-object v3, v1

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ge v3, p1, :cond_2e

    goto :goto_44

    :cond_43
    move-object v1, v2

    .line 217
    :goto_44
    check-cast v1, Ljava/lang/Integer;

    .line 218
    check-cast p0, Ljava/lang/Iterable;

    .line 493
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-le v3, p1, :cond_4c

    move-object v2, v0

    .line 218
    :cond_60
    check-cast v2, Ljava/lang/Integer;

    const/4 p0, 0x0

    if-nez v1, :cond_72

    .line 220
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_71

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :cond_71
    return p0

    :cond_72
    if-nez v2, :cond_81

    .line 221
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_80

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    :cond_80
    return p0

    .line 223
    :cond_81
    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    .line 224
    invoke-interface {p2, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    .line 226
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sub-int/2addr p1, v0

    int-to-float p1, p1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    int-to-float v0, p0

    sub-int/2addr p2, p0

    int-to-float p0, p2

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    float-to-int p0, v0

    return p0
.end method

.method private final observeProfileChanges()V
    .registers 9

    .line 65
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->profileChangeJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 66
    :cond_9
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;

    invoke-direct {v0, p0, v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$observeProfileChanges$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->profileChangeJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final parseAutoEqString(Ljava/lang/String;)Ljava/util/Map;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 194
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast p0, Ljava/util/Map;

    .line 195
    const-string v0, "GraphicEQ:"

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 196
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/String;

    const-string v2, ";"

    const/4 v6, 0x0

    aput-object v2, v1, v6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 198
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_30
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_82

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 199
    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v2, Lkotlin/text/Regex;

    const-string v3, "\\s+"

    invoke-direct {v2, v3}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1, v6}, Lkotlin/text/Regex;->split(Ljava/lang/CharSequence;I)Ljava/util/List;

    move-result-object v1

    .line 200
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_30

    .line 201
    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    .line 202
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lkotlin/text/StringsKt;->toFloatOrNull(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v1

    if-eqz v2, :cond_30

    if-eqz v1, :cond_30

    .line 204
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    :cond_82
    return-object p0
.end method


# virtual methods
.method public final applyAutoEqProfile(Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    const-string v0, "headphoneName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoEqString"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 155
    instance-of v0, v5, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    if-nez v0, :cond_18

    return-void

    .line 157
    :cond_18
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance v1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;

    const/4 v6, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfile$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;Ljava/lang/String;Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlin/coroutines/Continuation;)V

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final applyAutoEqProfileNetwork(Landroid/content/Context;Lorg/lunaris/dolby/data/autoeq/IndexEntry;)V
    .registers 10

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "entry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p2, p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$applyAutoEqProfileNetwork$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/data/autoeq/IndexEntry;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final canEditCurrentPreset()Z
    .registers 4

    .line 351
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 352
    instance-of v1, v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    .line 353
    check-cast v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object v0

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object v0

    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentBandMode:Lorg/lunaris/dolby/domain/models/BandMode;

    if-ne v0, p0, :cond_1d

    const/4 p0, 0x1

    return p0

    :cond_1d
    return v2
.end method

.method public final deletePreset(Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V
    .registers 9

    const-string v0, "preset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 416
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->isUserDefined()Z

    move-result v0

    if-nez v0, :cond_c

    return-void

    .line 418
    :cond_c
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$deletePreset$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$deletePreset$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getCurrentAppliedAutoEqId()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->currentAppliedAutoEqId:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getCurrentPresetBandMode()Lorg/lunaris/dolby/domain/models/BandMode;
    .registers 2

    .line 359
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 360
    instance-of v0, p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    if-eqz v0, :cond_17

    .line 361
    check-cast p0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getCurrentPreset()Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p0

    return-object p0

    :cond_17
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getFilteredAutoEqList()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            ">;>;"
        }
    .end annotation

    .line 51
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->filteredAutoEqList:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getSearchQuery()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 42
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->searchQuery:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getUiState()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lorg/lunaris/dolby/domain/models/EqualizerUiState;",
            ">;"
        }
    .end annotation

    .line 32
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->uiState:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final initAutoEq(Landroid/content/Context;)V
    .registers 8

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    if-nez v0, :cond_19

    .line 122
    new-instance v0, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v1, "getApplicationContext(...)"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1}, Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->autoEqRepository:Lorg/lunaris/dolby/data/autoeq/AutoEqRepository;

    .line 124
    :cond_19
    move-object p1, p0

    check-cast p1, Landroidx/lifecycle/ViewModel;

    invoke-static {p1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    new-instance p1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$initAutoEq$1;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$initAutoEq$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v3, p1

    check-cast v3, Lkotlin/jvm/functions/Function2;

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final isSearchLoading()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 48
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isSearchLoading:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final loadEqualizer()V
    .registers 8

    .line 77
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isCleared:Z

    if-eqz v0, :cond_5

    return-void

    .line 79
    :cond_5
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$loadEqualizer$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method protected onCleared()V
    .registers 4

    const/4 v0, 0x1

    .line 469
    iput-boolean v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->isCleared:Z

    .line 470
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/CoroutineScope;->getCoroutineContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/JobKt;->cancelChildren$default(Lkotlin/coroutines/CoroutineContext;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 471
    iget-object v1, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->profileChangeJob:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_19

    invoke-static {v1, v2, v0, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 472
    :cond_19
    iput-object v2, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->profileChangeJob:Lkotlinx/coroutines/Job;

    .line 473
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->repository:Lorg/lunaris/dolby/data/DolbyRepository;

    invoke-virtual {v0}, Lorg/lunaris/dolby/data/DolbyRepository;->close()V

    .line 474
    invoke-super {p0}, Landroidx/lifecycle/AndroidViewModel;->onCleared()V

    return-void
.end method

.method public final resetGains()V
    .registers 8

    .line 457
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$resetGains$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final saveImportedPreset(Lorg/lunaris/dolby/domain/models/EqualizerPreset;)Ljava/lang/String;
    .registers 10

    const-string v0, "preset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 429
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 430
    instance-of v1, v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    if-nez v1, :cond_14

    const-string p0, "Invalid state"

    return-object p0

    .line 432
    :cond_14
    check-cast v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v0}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getPresets()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 536
    instance-of v1, v0, Ljava/util/Collection;

    if-eqz v1, :cond_2a

    move-object v1, v0

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_5c

    .line 537
    :cond_2a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 432
    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v1, v2, v3}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 433
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    sget p1, Lorg/lunaris/dolby/R$string;->dolby_geq_preset_name_exists:I

    invoke-virtual {p0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 436
    :cond_5c
    :goto_5c
    invoke-virtual {p1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x32

    if-le v0, v1, :cond_71

    .line 437
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    sget p1, Lorg/lunaris/dolby/R$string;->dolby_geq_preset_name_too_long:I

    invoke-virtual {p0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 440
    :cond_71
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$saveImportedPreset$2;

    const/4 v7, 0x0

    invoke-direct {v0, p0, p1, v7}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$saveImportedPreset$2;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v7
.end method

.method public final savePreset(Ljava/lang/String;)Ljava/lang/String;
    .registers 11

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 392
    iget-object v0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_uiState:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState;

    .line 393
    instance-of v1, v0, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    if-nez v1, :cond_14

    const-string p0, "Invalid state"

    return-object p0

    .line 395
    :cond_14
    move-object v1, v0

    check-cast v1, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;->getPresets()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .line 533
    instance-of v2, v1, Ljava/util/Collection;

    if-eqz v2, :cond_2b

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2b

    goto :goto_5a

    .line 534
    :cond_2b
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    .line 395
    invoke-virtual {v2}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v2

    move-object v3, p1

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2f

    .line 396
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    sget p1, Lorg/lunaris/dolby/R$string;->dolby_geq_preset_name_exists:I

    invoke-virtual {p0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 399
    :cond_5a
    :goto_5a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x32

    if-le v1, v2, :cond_6b

    .line 400
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->context:Landroid/app/Application;

    sget p1, Lorg/lunaris/dolby/R$string;->dolby_geq_preset_name_too_long:I

    invoke-virtual {p0, p1}, Landroid/app/Application;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 403
    :cond_6b
    move-object v1, p0

    check-cast v1, Landroidx/lifecycle/ViewModel;

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    new-instance v1, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$savePreset$2;

    const/4 v8, 0x0

    invoke-direct {v1, p0, p1, v0, v8}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$savePreset$2;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Ljava/lang/String;Lorg/lunaris/dolby/domain/models/EqualizerUiState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v8
.end method

.method public final setBandGain(II)V
    .registers 10

    .line 367
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, p2, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandGain$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;IILkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setBandMode(Lorg/lunaris/dolby/domain/models/BandMode;)V
    .registers 9

    const-string v0, "mode"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 280
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandMode$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setBandMode$1;-><init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lorg/lunaris/dolby/domain/models/BandMode;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setPreset(Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V
    .registers 9

    const-string v0, "preset"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 292
    move-object v0, p0

    check-cast v0, Landroidx/lifecycle/ViewModel;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setPreset$1;

    const/4 v2, 0x0

    invoke-direct {v0, p1, p0, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel$setPreset$1;-><init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final updateSearchQuery(Ljava/lang/String;)V
    .registers 3

    const-string v0, "query"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    iget-object p0, p0, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->_searchQuery:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method
