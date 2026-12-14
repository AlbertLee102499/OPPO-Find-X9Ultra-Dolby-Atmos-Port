.class final Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;
.super Ljava/lang/Object;
.source "ModernEqualizerScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->SlidersViewContent(Lorg/lunaris/dolby/domain/models/EqualizerUiState$Success;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;ZLandroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $canEdit:Z

.field final synthetic $index:I

.field final synthetic $viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(ZLorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;I)V
    .registers 4

    iput-boolean p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$canEdit:Z

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 589
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->invoke(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(I)V
    .registers 3

    .line 590
    iget-boolean v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$canEdit:Z

    if-eqz v0, :cond_b

    .line 591
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$SlidersViewContent$1$2$1$2$1$1$1$1;->$index:I

    invoke-virtual {v0, p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->setBandGain(II)V

    :cond_b
    return-void
.end method
