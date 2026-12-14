.class public final Lorg/lunaris/dolby/info/AudioDump$Extractors;
.super Ljava/lang/Object;
.source "AudioDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/AudioDump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Extractors"
.end annotation


# instance fields
.field public final active:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioText$Source;",
            ">;>;"
        }
    .end annotation
.end field

.field public system:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 288
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 289
    iput v0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    .line 290
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    return-void
.end method
