.class public final Lorg/lunaris/dolby/info/InfoClient;
.super Ljava/lang/Object;
.source "InfoClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/InfoClient$Answer;
    }
.end annotation


# static fields
.field private static final MAX:I = 0x200000

.field private static final NAME:Ljava/lang/String; = "dolby_pjz110_audioinfo"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ask(Ljava/lang/String;)Lorg/lunaris/dolby/info/InfoClient$Answer;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Lorg/lunaris/dolby/info/InfoClient$Answer;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/InfoClient$Answer;-><init>()V

    .line 27
    new-instance v1, Landroid/net/LocalSocket;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/net/LocalSocket;-><init>(I)V

    .line 28
    :try_start_b
    new-instance v2, Landroid/net/LocalSocketAddress;

    const-string v3, "dolby_pjz110_audioinfo"

    sget-object v4, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v2, v3, v4}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v1, v2}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    const/16 v2, 0x1770

    .line 29
    invoke-virtual {v1, v2}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 30
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 31
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    const/high16 v2, 0x20000

    invoke-direct {p0, v2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const v2, 0x8000

    .line 32
    new-array v2, v2, [B

    .line 33
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 34
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 36
    :cond_4f
    invoke-virtual {v3, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, 0x0

    if-lez v5, :cond_75

    .line 37
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getAncillaryFileDescriptors()[Ljava/io/FileDescriptor;

    move-result-object v7

    if-eqz v7, :cond_6a

    .line 38
    array-length v8, v7

    move v9, v6

    :goto_5e
    if-ge v9, v8, :cond_6a

    aget-object v10, v7, v9

    if-eqz v10, :cond_67

    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_67
    add-int/lit8 v9, v9, 0x1

    goto :goto_5e

    .line 39
    :cond_6a
    invoke-virtual {p0, v2, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 40
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v5

    const/high16 v7, 0x200000

    if-le v5, v7, :cond_4f

    :cond_75
    move v2, v6

    .line 42
    :goto_76
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_93

    if-nez v2, :cond_87

    .line 43
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/FileDescriptor;

    iput-object v3, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->file:Ljava/io/FileDescriptor;

    goto :goto_90

    .line 44
    :cond_87
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/FileDescriptor;

    invoke-static {v3}, Lorg/lunaris/dolby/info/InfoClient;->close(Ljava/io/FileDescriptor;)V

    :goto_90
    add-int/lit8 v2, v2, 0x1

    goto :goto_76

    .line 46
    :cond_93
    const-string v2, "UTF-8"

    invoke-virtual {p0, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/info/InfoClient$Answer;->text:Ljava/lang/String;
    :try_end_9b
    .catchall {:try_start_b .. :try_end_9b} :catchall_9f

    .line 47
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V

    return-object v0

    :catchall_9f
    move-exception p0

    .line 27
    :try_start_a0
    invoke-virtual {v1}, Landroid/net/LocalSocket;->close()V
    :try_end_a3
    .catchall {:try_start_a0 .. :try_end_a3} :catchall_a4

    goto :goto_a8

    :catchall_a4
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a8
    throw p0
.end method

.method public static close(Ljava/io/FileDescriptor;)V
    .registers 1

    if-nez p0, :cond_3

    goto :goto_6

    .line 67
    :cond_3
    :try_start_3
    invoke-static {p0}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_6} :catch_6

    :catch_6
    :goto_6
    return-void
.end method

.method public static openStream(Ljava/lang/String;)Landroid/net/LocalSocket;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    new-instance v0, Landroid/net/LocalSocket;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/net/LocalSocket;-><init>(I)V

    .line 55
    :try_start_6
    new-instance v1, Landroid/net/LocalSocketAddress;

    const-string v2, "dolby_pjz110_audioinfo"

    sget-object v3, Landroid/net/LocalSocketAddress$Namespace;->ABSTRACT:Landroid/net/LocalSocketAddress$Namespace;

    invoke-direct {v1, v2, v3}, Landroid/net/LocalSocketAddress;-><init>(Ljava/lang/String;Landroid/net/LocalSocketAddress$Namespace;)V

    invoke-virtual {v0, v1}, Landroid/net/LocalSocket;->connect(Landroid/net/LocalSocketAddress;)V

    .line 56
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\n"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 57
    invoke-virtual {v0}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_37} :catch_38

    return-object v0

    :catch_38
    move-exception p0

    .line 60
    :try_start_39
    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3c

    .line 61
    :catch_3c
    throw p0
.end method
