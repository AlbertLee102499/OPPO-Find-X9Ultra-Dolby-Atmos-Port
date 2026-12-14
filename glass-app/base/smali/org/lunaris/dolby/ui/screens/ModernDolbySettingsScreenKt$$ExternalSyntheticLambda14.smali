.class public final synthetic Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda14;->f$0:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda14;->f$1:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda14;->f$0:Landroidx/compose/runtime/MutableState;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt$$ExternalSyntheticLambda14;->f$1:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/foundation/layout/RowScope;

    check-cast p2, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {v0, p0, p1, p2, p3}, Lorg/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt;->$r8$lambda$y4-XKWwwHC1N_lt9uxaeOKryujs(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
