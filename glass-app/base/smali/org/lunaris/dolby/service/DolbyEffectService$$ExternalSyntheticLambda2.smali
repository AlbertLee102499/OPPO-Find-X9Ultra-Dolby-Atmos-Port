.class public final synthetic Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/service/DolbyEffectService;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda2;->f$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda2;->f$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    invoke-static {p0}, Lorg/lunaris/dolby/service/DolbyEffectService;->saveCurrentDeviceSnapshot$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;)V

    return-void
.end method
