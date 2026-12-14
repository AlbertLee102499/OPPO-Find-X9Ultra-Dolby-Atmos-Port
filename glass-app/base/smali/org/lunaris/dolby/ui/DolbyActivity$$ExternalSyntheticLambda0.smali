.class public final synthetic Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/ui/DolbyActivity;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/ui/DolbyActivity;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/ui/DolbyActivity$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/ui/DolbyActivity;

    invoke-static {p0}, Lorg/lunaris/dolby/ui/DolbyActivity;->audioManager_delegate$lambda$0(Lorg/lunaris/dolby/ui/DolbyActivity;)Landroid/media/AudioManager;

    move-result-object p0

    return-object p0
.end method
