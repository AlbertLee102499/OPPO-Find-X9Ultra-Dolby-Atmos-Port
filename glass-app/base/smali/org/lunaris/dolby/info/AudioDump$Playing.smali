.class public final Lorg/lunaris/dolby/info/AudioDump$Playing;
.super Ljava/lang/Object;
.source "AudioDump.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/AudioDump;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Playing"
.end annotation


# instance fields
.field public dap:Z

.field public devices:J

.field public format:I

.field public halFormat:I

.field public halMask:J

.field public hardRate:I

.field public id:I

.field public left:D

.field public mask:J

.field public muted:Z

.field public oplus:Z

.field public pid:I

.field public port:I

.field public rate:I

.field public right:D

.field public session:I

.field public system:D

.field public systemMuted:Z

.field public threadRate:I

.field public threadType:I

.field public uid:I

.field public usage:I

.field public volumes:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
