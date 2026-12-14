.class public final synthetic Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Lorg/lunaris/dolby/data/AppInfo;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$4:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;[Ljava/lang/String;Lorg/lunaris/dolby/data/AppInfo;Landroidx/compose/runtime/MutableState;[Ljava/lang/String;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$2:Lorg/lunaris/dolby/data/AppInfo;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$3:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$4:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$2:Lorg/lunaris/dolby/data/AppInfo;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$3:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt$$ExternalSyntheticLambda22;->f$4:[Ljava/lang/String;

    move-object v5, p1

    check-cast v5, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v6, p2

    check-cast v6, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-static/range {v0 .. v7}, Lorg/lunaris/dolby/ui/screens/AppProfileScreenKt;->$r8$lambda$XN6ctoSqibCggB9-_w_YFiSJ6Fo(Lkotlin/jvm/functions/Function1;[Ljava/lang/String;Lorg/lunaris/dolby/data/AppInfo;Landroidx/compose/runtime/MutableState;[Ljava/lang/String;Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
