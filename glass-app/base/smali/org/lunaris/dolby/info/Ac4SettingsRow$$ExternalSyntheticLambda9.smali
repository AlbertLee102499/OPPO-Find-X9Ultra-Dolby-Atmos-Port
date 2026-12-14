.class public final synthetic Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda9;->f$0:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget-boolean p0, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$$ExternalSyntheticLambda9;->f$0:Z

    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->lambda$sendCmd$3(Z)V

    return-void
.end method
