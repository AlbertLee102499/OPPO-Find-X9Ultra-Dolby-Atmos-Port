.class final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;
.super Ljava/lang/Object;
.source "PresetImportExportScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field final synthetic $presetToDelete$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 1

    .line 364
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .registers 3

    .line 365
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$presetToDelete$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$16(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V
    invoke-static {v0, v1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$16(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V

    .line 366
    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$4$1;->$showDeleteDialog$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$13(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p0, v0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$13(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
