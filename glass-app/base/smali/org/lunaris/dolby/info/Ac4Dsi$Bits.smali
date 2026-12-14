.class final Lorg/lunaris/dolby/info/Ac4Dsi$Bits;
.super Ljava/lang/Object;
.source "Ac4Dsi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/Ac4Dsi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bits"
.end annotation


# instance fields
.field final d:[B

.field final end:I

.field pos:I


# direct methods
.method constructor <init>([B)V
    .registers 4

    .line 384
    array-length v0, p1

    mul-int/lit8 v0, v0, 0x8

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;-><init>([BII)V

    return-void
.end method

.method constructor <init>([BII)V
    .registers 4

    .line 386
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->d:[B

    iput p2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    iput p3, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->end:I

    return-void
.end method


# virtual methods
.method align()V
    .registers 3

    .line 402
    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    add-int/lit8 v0, v0, 0x7

    and-int/lit8 v0, v0, -0x8

    .line 403
    iget v1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->end:I

    if-gt v0, v1, :cond_d

    .line 404
    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    return-void

    .line 403
    :cond_d
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method r(I)I
    .registers 7

    .line 389
    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    add-int/2addr v0, p1

    iget v1, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->end:I

    if-gt v0, v1, :cond_25

    const/4 v0, 0x0

    move v1, v0

    :goto_9
    if-ge v0, p1, :cond_24

    shl-int/lit8 v1, v1, 0x1

    .line 392
    iget-object v2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->d:[B

    iget v3, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    shr-int/lit8 v4, v3, 0x3

    aget-byte v2, v2, v4

    and-int/lit8 v4, v3, 0x7

    rsub-int/lit8 v4, v4, 0x7

    shr-int/2addr v2, v4

    and-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v3, v3, 0x1

    .line 391
    iput v3, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    goto :goto_9

    :cond_24
    return v1

    .line 389
    :cond_25
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method

.method skip(I)V
    .registers 5

    if-ltz p1, :cond_e

    .line 397
    iget v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    add-int v1, v0, p1

    iget v2, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->end:I

    if-gt v1, v2, :cond_e

    add-int/2addr v0, p1

    .line 398
    iput v0, p0, Lorg/lunaris/dolby/info/Ac4Dsi$Bits;->pos:I

    return-void

    .line 397
    :cond_e
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0
.end method
