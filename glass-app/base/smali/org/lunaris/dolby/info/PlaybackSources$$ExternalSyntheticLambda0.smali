.class public final synthetic Lorg/lunaris/dolby/info/PlaybackSources$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/lunaris/dolby/info/Ac4Dsi$In;


# instance fields
.field public final synthetic f$0:Ljava/io/FileDescriptor;


# direct methods
.method public synthetic constructor <init>(Ljava/io/FileDescriptor;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/info/PlaybackSources$$ExternalSyntheticLambda0;->f$0:Ljava/io/FileDescriptor;

    return-void
.end method


# virtual methods
.method public final read(J[BII)I
    .registers 6

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/info/PlaybackSources$$ExternalSyntheticLambda0;->f$0:Ljava/io/FileDescriptor;

    invoke-static/range {p0 .. p5}, Lorg/lunaris/dolby/info/PlaybackSources;->lambda$read$0(Ljava/io/FileDescriptor;J[BII)I

    move-result p0

    return p0
.end method
