.class public final synthetic Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/service/DolbyEffectService;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/service/DolbyEffectService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda3;->f$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    return-void
.end method


# virtual methods
.method public final onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .registers 3

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/service/DolbyEffectService$$ExternalSyntheticLambda3;->f$0:Lorg/lunaris/dolby/service/DolbyEffectService;

    invoke-static {p0, p1, p2}, Lorg/lunaris/dolby/service/DolbyEffectService;->profilePreferenceListener$lambda$0(Lorg/lunaris/dolby/service/DolbyEffectService;Landroid/content/SharedPreferences;Ljava/lang/String;)V

    return-void
.end method
