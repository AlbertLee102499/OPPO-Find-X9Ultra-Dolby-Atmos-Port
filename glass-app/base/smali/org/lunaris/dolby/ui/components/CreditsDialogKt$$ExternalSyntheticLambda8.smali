.class public final synthetic Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$0:Ljava/util/List;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$0:Ljava/util/List;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$1:Landroid/content/Context;

    iget-object p0, p0, Lorg/lunaris/dolby/ui/components/CreditsDialogKt$$ExternalSyntheticLambda8;->f$2:Ljava/lang/String;

    check-cast p1, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static {v0, v1, p0, p1}, Lorg/lunaris/dolby/ui/components/CreditsDialogKt;->$r8$lambda$6ck6aOcJUo_eB6FbiZ6-lfGWirs(Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
