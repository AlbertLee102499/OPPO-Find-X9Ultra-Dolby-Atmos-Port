.class public final synthetic Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Landroidx/navigation/NavController;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

.field public final synthetic f$2:Landroidx/compose/runtime/State;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroidx/navigation/NavController;Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$0:Landroidx/navigation/NavController;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$2:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$0:Landroidx/navigation/NavController;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$2:Landroidx/compose/runtime/State;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda4;->f$3:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt;->AppProfileScreen$lambda$7(Landroidx/navigation/NavController;Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
