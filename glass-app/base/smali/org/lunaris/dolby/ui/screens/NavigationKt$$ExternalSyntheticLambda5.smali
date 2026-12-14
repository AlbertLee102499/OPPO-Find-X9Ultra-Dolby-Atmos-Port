.class public final synthetic Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

.field public final synthetic f$2:Landroidx/navigation/NavController;

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;I)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$2:Landroidx/navigation/NavController;

    iput p4, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$3:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$0:Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$1:Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$2:Landroidx/navigation/NavController;

    iget v3, p0, Lorg/lunaris/dolby/ui/screens/NavigationKt$$ExternalSyntheticLambda5;->f$3:I

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lorg/lunaris/dolby/ui/screens/NavigationKt;->MainPagerScreen$lambda$3(Lorg/lunaris/dolby/ui/viewmodel/DolbyViewModel;Lorg/lunaris/dolby/ui/viewmodel/EqualizerViewModel;Landroidx/navigation/NavController;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
