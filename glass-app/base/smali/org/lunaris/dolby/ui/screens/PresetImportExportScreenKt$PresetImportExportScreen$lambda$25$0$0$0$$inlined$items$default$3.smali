.class public final Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;
.super Ljava/lang/Object;
.source "LazyDsl.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt;->PresetImportExportScreen(Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLazyDsl.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LazyDsl.kt\nandroidx/compose/foundation/lazy/LazyDslKt$items$3\n*L\n1#1,523:1\n*E\n"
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
.field final synthetic $contentType:Lkotlin/jvm/functions/Function1;

.field final synthetic $items:Ljava/util/List;


# direct methods
.method public constructor <init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;)V
    .registers 3

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;->$contentType:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;->$items:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(I)Ljava/lang/Object;
    .registers 3

    .line 177
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;->$contentType:Lkotlin/jvm/functions/Function1;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;->$items:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 174
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/PresetImportExportScreenKt$PresetImportExportScreen$lambda$25$0$0$0$$inlined$items$default$3;->invoke(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
