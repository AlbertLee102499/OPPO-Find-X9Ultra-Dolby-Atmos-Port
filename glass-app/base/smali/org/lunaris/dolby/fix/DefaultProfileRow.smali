.class public final Lorg/lunaris/dolby/fix/DefaultProfileRow;
.super Ljava/lang/Object;
.source "DefaultProfileRow.java"


# static fields
.field private static final CHANGE:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private static last:Landroid/content/Context;

.field private static state:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 27
    new-instance v0, Lorg/lunaris/dolby/fix/DefaultProfileRow$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/lunaris/dolby/fix/DefaultProfileRow$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->CHANGE:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static content(Landroidx/compose/runtime/Composer;)V
    .registers 15

    .line 38
    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalContext()Landroidx/compose/runtime/ProvidableCompositionLocal;

    move-result-object v0

    invoke-interface {p0, v0}, Landroidx/compose/runtime/Composer;->consume(Landroidx/compose/runtime/CompositionLocal;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sput-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->last:Landroid/content/Context;

    .line 39
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 40
    sget-object v1, Lorg/lunaris/dolby/fix/DefaultProfileRow;->last:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 41
    const-string v2, "dolby_profile_entries"

    const-string v3, "array"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 42
    const-string v2, "dolby_profile_values"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v6, :cond_6b

    if-nez v7, :cond_29

    goto :goto_6b

    .line 44
    :cond_29
    sget-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->state:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_3f

    sget-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->last:Landroid/content/Context;

    invoke-static {v0}, Lorg/lunaris/dolby/fix/AppProfileSource;->defaultProfile(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->state:Landroidx/compose/runtime/MutableState;

    .line 45
    :cond_3f
    invoke-static {}, Lorg/lunaris/dolby/info/AudioInfo;->zh()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 47
    const-string v0, "\u9ed8\u8ba4\u97f3\u6548"

    goto :goto_4a

    :cond_48
    const-string v0, "Default profile"

    :goto_4a
    move-object v4, v0

    sget-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->state:Landroidx/compose/runtime/MutableState;

    .line 48
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v5

    sget-object v8, Lorg/lunaris/dolby/fix/DefaultProfileRow;->CHANGE:Lkotlin/jvm/functions/Function1;

    sget-object v0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    .line 49
    invoke-virtual {v0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/material/icons/filled/RestoreKt;->getRestore(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v10

    const/4 v12, 0x0

    const/16 v13, 0x20

    const/4 v9, 0x0

    move-object v11, p0

    .line 46
    invoke-static/range {v4 .. v13}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->ModernSettingSelector(Ljava/lang/String;IIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/runtime/Composer;II)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 3

    .line 28
    sget-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->last:Landroid/content/Context;

    if-eqz v0, :cond_14

    if-eqz p0, :cond_14

    .line 30
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v0, v1}, Lorg/lunaris/dolby/fix/AppProfileSource;->setDefault(Landroid/content/Context;I)V

    .line 31
    sget-object v0, Lorg/lunaris/dolby/fix/DefaultProfileRow;->state:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_14

    invoke-interface {v0, p0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 33
    :cond_14
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method
