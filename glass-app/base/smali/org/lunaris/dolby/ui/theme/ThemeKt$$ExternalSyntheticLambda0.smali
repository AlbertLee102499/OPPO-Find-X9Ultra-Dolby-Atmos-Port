.class public final synthetic Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Landroid/view/View;

.field public final synthetic f$1:Landroidx/compose/material3/ColorScheme;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Landroid/view/View;Landroidx/compose/material3/ColorScheme;Z)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    iput-object p2, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/material3/ColorScheme;

    iput-boolean p3, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$2:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$0:Landroid/view/View;

    iget-object v1, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$1:Landroidx/compose/material3/ColorScheme;

    iget-boolean p0, p0, Lorg/lunaris/dolby/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$2:Z

    invoke-static {v0, v1, p0}, Lorg/lunaris/dolby/ui/theme/ThemeKt;->$r8$lambda$MOZ6-BhgI2mL89C8gzUz3AtcyiA(Landroid/view/View;Landroidx/compose/material3/ColorScheme;Z)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method
