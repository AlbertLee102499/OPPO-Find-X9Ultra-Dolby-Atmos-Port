.class public final synthetic Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda2;->f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda2;->f$1:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    check-cast p1, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static {v0, p0, p1}, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt;->$r8$lambda$9jiaw4vmIAUTH-8Na4tnmyCIMu4(Ljava/util/List;Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
