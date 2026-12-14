.class public final synthetic Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$1:Lorg/lunaris/dolby/data/PresetExportManager;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/State;

.field public final synthetic f$4:Landroid/content/Context;

.field public final synthetic f$5:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$1:Lorg/lunaris/dolby/data/PresetExportManager;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$3:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$4:Landroid/content/Context;

    iput-object p6, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$5:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$0:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$1:Lorg/lunaris/dolby/data/PresetExportManager;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$3:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$4:Landroid/content/Context;

    iget-object v5, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$$ExternalSyntheticLambda22;->f$5:Landroidx/compose/runtime/MutableState;

    move-object v6, p1

    check-cast v6, Landroid/net/Uri;

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->$r8$lambda$h3gM_DOLTFI1KDZf3JYfrGIcVbQ(Lkotlinx/coroutines/CoroutineScope;Lorg/lunaris/dolby/data/PresetExportManager;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroid/net/Uri;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
