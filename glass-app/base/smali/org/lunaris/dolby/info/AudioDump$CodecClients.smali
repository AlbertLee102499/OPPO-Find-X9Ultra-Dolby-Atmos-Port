.class public final Lorg/lunaris/dolby/info/AudioDump$CodecClients;
.super Ljava/lang/Object;
.source "AudioDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/AudioDump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "CodecClients"
.end annotation


# instance fields
.field public foreignVendorAc4:I

.field public final names:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public signature:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 276
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 277
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;

    .line 278
    const-string v0, ""

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->signature:Ljava/lang/String;

    return-void
.end method
