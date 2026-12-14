.class public final synthetic Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;Landroidx/compose/runtime/MutableState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda15;->f$0:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda15;->f$1:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda15;->f$0:Landroid/content/SharedPreferences;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt$$ExternalSyntheticLambda15;->f$1:Landroidx/compose/runtime/MutableState;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p0, p1}, Lorg/lunaris/dolby/ui/components/AppProfileSettingsComponentKt;->$r8$lambda$670S3XuhpmbW0E4VqtCEpz13sUU(Landroid/content/SharedPreferences;Landroidx/compose/runtime/MutableState;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
