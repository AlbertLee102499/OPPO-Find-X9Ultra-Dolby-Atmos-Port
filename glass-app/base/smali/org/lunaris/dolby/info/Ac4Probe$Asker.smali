.class public interface abstract Lorg/lunaris/dolby/info/Ac4Probe$Asker;
.super Ljava/lang/Object;
.source "Ac4Probe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/Ac4Probe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "Asker"
.end annotation


# virtual methods
.method public abstract ask()Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
