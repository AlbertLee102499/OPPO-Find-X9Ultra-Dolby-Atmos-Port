.class public final Lorg/lunaris/dolby/info/InfoClient$Answer;
.super Ljava/lang/Object;
.source "InfoClient.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/InfoClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Answer"
.end annotation


# instance fields
.field public file:Ljava/io/FileDescriptor;

.field public text:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    const-string v0, ""

    iput-object v0, p0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;

    return-void
.end method
