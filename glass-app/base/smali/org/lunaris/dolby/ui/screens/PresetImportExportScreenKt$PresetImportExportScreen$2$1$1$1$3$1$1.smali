.class final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;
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
.field final synthetic $exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

.field final synthetic $selectedPreset$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/domain/models/EqualizerPreset;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lorg/lunaris/dolby/domain/models/EqualizerPreset;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$selectedPreset$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 1

    .line 323
    invoke-virtual {p0}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->invoke()V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke()V
    .registers 9

    .line 324
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$selectedPreset$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    # invokes: Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen$lambda$4(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V
    invoke-static {v0, v1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->access$PresetImportExportScreen$lambda$4(Landroidx/compose/runtime/MutableState;Lorg/lunaris/dolby/domain/models/EqualizerPreset;)V

    .line 325
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$exportLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {v1}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const-string v3, " "

    const-string v4, "_"

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$2$1$1$1$3$1$1;->$preset:Lorg/lunaris/dolby/domain/models/EqualizerPreset;

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/EqualizerPreset;->getBandMode()Lorg/lunaris/dolby/domain/models/BandMode;

    move-result-object p0

    invoke-virtual {p0}, Lorg/lunaris/dolby/domain/models/BandMode;->getValue()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "band.ldp"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method
