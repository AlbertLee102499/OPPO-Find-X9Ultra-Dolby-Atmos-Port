.class public final synthetic Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda9;->f$0:Lkotlin/jvm/functions/Function1;

    iput p2, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda9;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda9;->f$0:Lkotlin/jvm/functions/Function1;

    iget p0, p0, Lorg/lunaris/dolby/ui/components/ModernComponentsKt$$ExternalSyntheticLambda9;->f$1:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, p0, p1, p2}, Lorg/lunaris/dolby/ui/components/ModernComponentsKt;->$r8$lambda$efvdTyHsSXy3pjjdNOseIOk70Ho(Lkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
