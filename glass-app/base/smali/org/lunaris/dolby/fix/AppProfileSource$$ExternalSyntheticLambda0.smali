.class public final synthetic Lorg/lunaris/dolby/fix/AppProfileSource$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Landroid/content/SharedPreferences;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/fix/AppProfileSource$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/fix/AppProfileSource$$ExternalSyntheticLambda0;->f$0:Landroid/content/SharedPreferences;

    check-cast p1, Ljava/lang/String;

    invoke-static {p0, p1}, Lorg/lunaris/dolby/fix/AppProfileSource;->lambda$pick$0(Landroid/content/SharedPreferences;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
