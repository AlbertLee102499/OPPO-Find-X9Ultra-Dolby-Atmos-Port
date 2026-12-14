.class public final synthetic Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/data/AppInfo;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/data/AppInfo;Lkotlin/jvm/functions/Function1;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$0:Lorg/lunaris/dolby/data/AppInfo;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$1:Lkotlin/jvm/functions/Function1;

    iput p3, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$0:Lorg/lunaris/dolby/data/AppInfo;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$1:Lkotlin/jvm/functions/Function1;

    iget p0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda24;->f$2:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, p0, p1, p2}, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt;->AppProfileItem$lambda$4(Lorg/lunaris/dolby/data/AppInfo;Lkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
