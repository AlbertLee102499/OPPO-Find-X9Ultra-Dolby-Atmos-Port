.class public final Lorg/lunaris/dolby/info/AudioText$Source;
.super Ljava/lang/Object;
.source "AudioText.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/AudioText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Source"
.end annotation


# instance fields
.field public average:Z

.field public bitrate:J

.field public bits:I

.field public channels:I

.field public header:Z

.field public kind:Ljava/lang/String;

.field public objects:I

.field public rate:I


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
