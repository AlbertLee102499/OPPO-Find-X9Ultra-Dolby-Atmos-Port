.class final Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;
.super Ljava/lang/Object;
.source "ModernEqualizerScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt;->AutoEqSelectionDialog(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function0<",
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
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

.field final synthetic $onDismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroid/content/Context;Lorg/lunaris/dolby/data/autoeq/IndexEntry;Lkotlin/jvm/functions/Function0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;",
            "Landroid/content/Context;",
            "Lorg/lunaris/dolby/data/autoeq/IndexEntry;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$context:Landroid/content/Context;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 1

    .line 1328
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .registers 4

    .line 1329
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$context:Landroid/content/Context;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$entry:Lorg/lunaris/dolby/data/autoeq/IndexEntry;

    invoke-virtual {v0, v1, v2}, Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;->applyAutoEqProfileNetwork(Landroid/content/Context;Lorg/lunaris/dolby/data/autoeq/IndexEntry;)V

    .line 1330
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernEqualizerScreenKt$AutoEqSelectionDialog$3$1$4$1$2$1$1;->$onDismiss:Lkotlin/jvm/functions/Function0;

    invoke-interface {p0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    return-void
.end method
