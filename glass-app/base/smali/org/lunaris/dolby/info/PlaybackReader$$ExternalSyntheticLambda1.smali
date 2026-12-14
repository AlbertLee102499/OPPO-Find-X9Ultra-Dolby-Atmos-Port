.class public final synthetic Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/lunaris/dolby/info/Ac4Probe$Asker;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/info/PlaybackReader;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/info/PlaybackReader;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/info/PlaybackReader;

    return-void
.end method


# virtual methods
.method public final ask()Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackReader$$ExternalSyntheticLambda1;->f$0:Lorg/lunaris/dolby/info/PlaybackReader;

    invoke-virtual {p0}, Lorg/lunaris/dolby/info/PlaybackReader;->lambda$sample$0$org-lunaris-dolby-info-PlaybackReader()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
