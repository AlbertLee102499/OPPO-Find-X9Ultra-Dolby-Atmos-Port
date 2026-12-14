.class final Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;
.super Ljava/lang/Object;
.source "AppProfileScreen.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt;->AppProfileScreen(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Landroidx/navigation/NavController;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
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
.field final synthetic $app:Lorg/lunaris/dolby/data/AppInfo;

.field final synthetic $viewModel:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;Lorg/lunaris/dolby/data/AppInfo;)V
    .registers 3

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;->$app:Lorg/lunaris/dolby/data/AppInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 210
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;->invoke(I)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method public final invoke(I)V
    .registers 3

    .line 211
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;->$viewModel:Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$AppProfileScreen$2$2$3$1$2$1$1;->$app:Lorg/lunaris/dolby/data/AppInfo;

    invoke-virtual {p0}, Lorg/lunaris/dolby/data/AppInfo;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0, p1}, Lorg/lunaris/dolby/ui/viewmodel/AppProfileViewModel;->setAppProfile(Ljava/lang/String;I)V

    return-void
.end method
