.class public final synthetic Lorg/lunaris/dolby/data/DeviceStateManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lorg/lunaris/dolby/domain/models/BandGain;

    invoke-static {p1}, Lorg/lunaris/dolby/data/DeviceStateManager;->saveSnapshot$lambda$0(Lorg/lunaris/dolby/domain/models/BandGain;)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method
