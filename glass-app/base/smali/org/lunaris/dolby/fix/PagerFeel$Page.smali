.class final Lorg/lunaris/dolby/fix/PagerFeel$Page;
.super Ljava/lang/Object;
.source "PagerFeel.java"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/fix/PagerFeel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Page"
.end annotation


# instance fields
.field final content:Lkotlin/jvm/functions/Function4;

.field normal:Landroidx/compose/ui/platform/ViewConfiguration;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function4;)V
    .registers 2

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Lorg/lunaris/dolby/fix/PagerFeel$Page;->content:Lkotlin/jvm/functions/Function4;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 103
    move-object v0, p3

    check-cast v0, Landroidx/compose/runtime/Composer;

    .line 104
    iget-object v1, p0, Lorg/lunaris/dolby/fix/PagerFeel$Page;->normal:Landroidx/compose/ui/platform/ViewConfiguration;

    if-nez v1, :cond_e

    .line 105
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Page;->content:Lkotlin/jvm/functions/Function4;

    invoke-interface {p0, p1, p2, p3, p4}, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 106
    :cond_e
    invoke-static {}, Lorg/lunaris/dolby/fix/PagerFeel;->-$$Nest$smlocal()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroidx/compose/runtime/ProvidableCompositionLocal;->provides(Ljava/lang/Object;)Landroidx/compose/runtime/ProvidedValue;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/Composer;->startProvider(Landroidx/compose/runtime/ProvidedValue;)V

    .line 107
    iget-object p0, p0, Lorg/lunaris/dolby/fix/PagerFeel$Page;->content:Lkotlin/jvm/functions/Function4;

    invoke-interface {p0, p1, p2, p3, p4}, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endProvider()V

    .line 109
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
