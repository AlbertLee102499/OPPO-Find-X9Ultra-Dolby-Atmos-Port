.class public final synthetic Lorg/lunaris/dolby/fix/SceneFix$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/fix/SceneFix$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/fix/SceneFix$$ExternalSyntheticLambda0;->f$0:Landroid/content/Context;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/fix/SceneFix;->lambda$apply$0(Landroid/content/Context;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
