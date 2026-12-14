.class public final synthetic Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$0:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda8;->f$3:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    check-cast v4, Landroidx/compose/animation/AnimatedVisibilityScope;

    move-object v5, p2

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt;->$r8$lambda$aOBJnvmofAHr3b17DbaXxUxiEW8(Landroid/content/SharedPreferences;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/animation/AnimatedVisibilityScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
