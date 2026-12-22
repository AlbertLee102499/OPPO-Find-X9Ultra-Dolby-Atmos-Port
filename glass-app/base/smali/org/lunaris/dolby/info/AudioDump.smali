.class public final Lorg/lunaris/dolby/info/AudioDump;
.super Ljava/lang/Object;
.source "AudioDump.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/lunaris/dolby/info/AudioDump$Playing;,
        Lorg/lunaris/dolby/info/AudioDump$CodecClients;,
        Lorg/lunaris/dolby/info/AudioDump$Extractors;
    }
.end annotation


# static fields
.field private static final BT:Ljava/util/regex/Pattern;

.field private static final DB:Ljava/lang/String; = "\\s+(-?(?:inf|[0-9][0-9.e+-]*))"

.field private static final EX_INT:Ljava/util/regex/Pattern;

.field private static final EX_MIME:Ljava/util/regex/Pattern;

.field private static final EX_OWNER:Ljava/util/regex/Pattern;

.field private static final EX_PID:Ljava/util/regex/Pattern;

.field private static final HEX:Ljava/util/regex/Pattern;

.field private static final RM_ID:Ljava/util/regex/Pattern;

.field private static final RM_NAME:Ljava/util/regex/Pattern;

.field private static final RM_PID:Ljava/util/regex/Pattern;

.field private static final THREAD:Ljava/util/regex/Pattern;

.field private static final TRACK:Ljava/util/regex/Pattern;

.field private static final VOLUMES:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    const-string v0, "^\\S[^\\n]*thread 0x[0-9a-f]+, name ([^,]+), tid \\d+, type (\\d+) \\((\\w+)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->THREAD:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "0x([0-9a-fA-F]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->HEX:Ljava/util/regex/Pattern;

    .line 38
    const-string v0, "^\\s+(?:\\S{1,2}\\s+)?(\\d+)\\s+(yes|no)\\s+(\\d+)/\\s*(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\S+)\\s+0x([0-9a-fA-F]+)\\s+([0-9A-Fa-f]{8})\\s+([0-9A-Fa-f]{8})\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->TRACK:Ljava/util/regex/Pattern;

    .line 41
    const-string v0, "^\\s+(-?(?:inf|[0-9][0-9.e+-]*))\\s+(-?(?:inf|[0-9][0-9.e+-]*))\\s+(-?(?:inf|[0-9][0-9.e+-]*))\\s+(-?(?:inf|[0-9][0-9.e+-]*))\\s+(true|false)\\s"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->VOLUMES:Ljava/util/regex/Pattern;

    .line 178
    const-string v0, "^\\s*Pid:\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_PID:Ljava/util/regex/Pattern;

    .line 179
    const-string v0, "^\\s*Name:\\s*(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_NAME:Ljava/util/regex/Pattern;

    .line 282
    const-string v0, "^\\s*Id:\\s*(-?\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_ID:Ljava/util/regex/Pattern;

    .line 320
    const-string v0, ", pid (\\d+): (active|deleted)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_PID:Ljava/util/regex/Pattern;

    .line 321
    const-string v0, "(\\w+)Extractor for mime"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_OWNER:Ljava/util/regex/Pattern;

    .line 322
    const-string v0, "(#chn|srte|brte|bits): \\(int32_t\\) (\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_INT:Ljava/util/regex/Pattern;

    .line 323
    const-string v0, "mime: \\(char\\*\\) ([\\w/.+-]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_MIME:Ljava/util/regex/Pattern;

    .line 380
    const-string v0, "codecName:\\s*([^,}]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->BT:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ac4DecoderKind(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 222
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 223
    array-length v1, p0

    const/4 v2, 0x7

    if-ne v1, v2, :cond_57

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const-string v2, "ac4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    const/4 v1, 0x1

    aget-object v2, p0, v1

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_29

    goto :goto_57

    :cond_29
    const/4 v2, 0x4

    .line 225
    :try_start_2a
    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x5

    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x6

    aget-object p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz v2, :cond_57

    if-ltz v3, :cond_57

    if-ltz p0, :cond_57

    add-int v4, v2, v3

    add-int/2addr v4, p0

    if-eq v4, v1, :cond_4a

    goto :goto_57

    :cond_4a
    if-ne v2, v1, :cond_4f

    .line 227
    const-string p0, "AC4 IMS"

    return-object p0

    :cond_4f
    if-ne v3, v1, :cond_54

    const-string p0, "AC4 A-JOC"

    return-object p0

    :cond_54
    const-string p0, "AC4"
    :try_end_56
    .catch Ljava/lang/NumberFormatException; {:try_start_2a .. :try_end_56} :catch_57

    return-object p0

    :catch_57
    :cond_57
    :goto_57
    return-object v0
.end method

.method public static ac4Idle(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 204
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 205
    array-length v1, p0

    const/4 v2, 0x3

    if-lt v1, v2, :cond_33

    aget-object v1, p0, v0

    const-string v2, "ac4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    const/4 v1, 0x1

    aget-object v2, p0, v1

    const-string v3, "0"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    const/4 v2, 0x2

    aget-object p0, p0, v2

    const-string v2, "1"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    return v1

    :cond_33
    return v0
.end method

.method public static ac4SoleNoObjects(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 211
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 212
    array-length v1, p0

    const/4 v2, 0x4

    if-eq v1, v2, :cond_16

    array-length v1, p0

    const/4 v2, 0x7

    if-ne v1, v2, :cond_35

    :cond_16
    aget-object v1, p0, v0

    const-string v2, "ac4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    const/4 v1, 0x1

    aget-object v2, p0, v1

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_35

    const/4 v2, 0x3

    aget-object p0, p0, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_35

    return v1

    :cond_35
    return v0
.end method

.method public static bluetooth(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 384
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    const/4 v3, 0x0

    if-ge v2, v0, :cond_bc

    aget-object v4, p0, v2

    .line 385
    const-string v5, "mCodecConfig:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_17

    goto :goto_45

    .line 387
    :cond_17
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x7d

    .line 388
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_27

    .line 389
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 390
    :cond_27
    sget-object v5, Lorg/lunaris/dolby/info/AudioDump;->BT:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 391
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_34

    goto :goto_45

    :cond_34
    const/4 v6, 0x1

    .line 392
    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 393
    const-string v7, "INVALID CODEC"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 394
    :cond_48
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 395
    const-string v0, "mSampleRate:0x[0-9a-f]+\\((\\d+)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 396
    const-string v1, "mBitsPerSample:0x[0-9a-f]+\\((\\d+)\\)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 397
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-virtual {v1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "bit"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_7e

    :cond_7d
    move-object v1, v3

    .line 398
    :goto_7e
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_90

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lorg/lunaris/dolby/info/AudioNames;->rate(I)Ljava/lang/String;

    move-result-object v3

    :cond_90
    if-nez v1, :cond_94

    if-eqz v3, :cond_b7

    :cond_94
    const/16 v0, 0x20

    .line 399
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-nez v1, :cond_9d

    move-object v1, v3

    goto :goto_b4

    :cond_9d
    if-nez v3, :cond_a0

    goto :goto_b4

    :cond_a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_b4
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    :cond_b7
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_bc
    return-object v3
.end method

.method public static channels(J)I
    .registers 6

    const/16 v0, 0x1e

    ushr-long v0, p0, v0

    const-wide/16 v2, 0x3

    and-long/2addr v0, v2

    const-wide/16 v2, 0x2

    cmp-long v0, v0, v2

    const-wide/32 v1, 0x3fffffff

    if-nez v0, :cond_11

    and-long/2addr p0, v1

    :cond_11
    and-long/2addr p0, v1

    .line 164
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    return p0
.end method

.method public static codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;
    .registers 16

    .line 286
    new-instance v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioDump$CodecClients;-><init>()V

    .line 287
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 290
    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v2, p0

    const/4 v3, -0x1

    const/4 v4, 0x0

    const-wide/high16 v5, -0x8000000000000000L

    move v7, v4

    move-wide v8, v5

    :goto_17
    if-ge v4, v2, :cond_a7

    aget-object v10, p0, v4

    .line 291
    const-string v11, "Events logs"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_25

    goto/16 :goto_a7

    .line 292
    :cond_25
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_PID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 293
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    const/4 v13, 0x1

    if-eqz v12, :cond_3c

    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    :goto_3a
    move-wide v8, v5

    goto :goto_a3

    .line 294
    :cond_3c
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_ID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 295
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    if-eqz v12, :cond_51

    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    goto :goto_a3

    .line 296
    :cond_51
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 297
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_a3

    .line 298
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eq v3, p1, :cond_6f

    .line 300
    invoke-static {v10}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a3

    iget v10, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    add-int/2addr v10, v13

    iput v10, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    goto :goto_a3

    .line 303
    :cond_6f
    invoke-static {v10}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_a3

    const-string v11, "encoder"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_7e

    goto :goto_a3

    .line 304
    :cond_7e
    iget-object v11, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    cmp-long v11, v8, v5

    if-eqz v11, :cond_88

    goto :goto_8b

    :cond_88
    add-int/lit8 v7, v7, -0x1

    int-to-long v8, v7

    .line 306
    :goto_8b
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ":"

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_a3
    :goto_a3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_17

    .line 310
    :cond_a7
    :goto_a7
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 311
    const-string p0, "|"

    invoke-static {p0, v1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->signature:Ljava/lang/String;

    return-object v0
.end method

.method public static codecs(Ljava/lang/String;I)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 317
    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/AudioDump;->codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    move-result-object p0

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;

    return-object p0
.end method

.method private static db(Ljava/lang/String;)D
    .registers 3

    .line 119
    const-string v0, "-inf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-wide/high16 v0, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    return-wide v0

    :cond_b
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    return-wide v0
.end method

.method public static dropIdleAc4(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 269
    invoke-static {p1}, Lorg/lunaris/dolby/info/AudioDump;->ac4Idle(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    return-object p0

    .line 270
    :cond_7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 271
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_10

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_26
    return-object p1
.end method

.method private static effectOn(Ljava/lang/String;)Z
    .registers 3

    .line 101
    const-string v0, "\\s+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 102
    array-length v0, p0

    const/4 v1, 0x6

    if-lt v0, v1, :cond_21

    const/4 v0, 0x4

    aget-object v0, p0, v0

    const-string v1, "y"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x5

    aget-object p0, p0, v0

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1f

    goto :goto_21

    :cond_1f
    const/4 p0, 0x0

    return p0

    :cond_21
    :goto_21
    const/4 p0, 0x1

    return p0
.end method

.method public static extractors(Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioDump$Extractors;
    .registers 18

    .line 332
    new-instance v0, Lorg/lunaris/dolby/info/AudioDump$Extractors;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioDump$Extractors;-><init>()V

    .line 336
    const-string v1, "\n"

    move-object/from16 v2, p0

    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const-string v5, ""

    move-object v8, v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, -0x1

    :goto_14
    if-ge v6, v2, :cond_125

    aget-object v10, v1, v6

    .line 337
    const-string v11, "mediaserver "

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_29

    const/16 v11, 0xc

    invoke-static {v10, v11}, Lorg/lunaris/dolby/info/AudioDump;->number(Ljava/lang/String;I)I

    move-result v10

    iput v10, v0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    goto :goto_5b

    .line 338
    :cond_29
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_PID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 339
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-eqz v12, :cond_5e

    .line 340
    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 341
    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "active"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 342
    sget-object v8, Lorg/lunaris/dolby/info/AudioDump;->EX_OWNER:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 343
    invoke-virtual {v8}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_5a

    invoke-virtual {v8, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_5b

    :cond_5a
    move-object v8, v5

    :cond_5b
    :goto_5b
    move-object v15, v5

    goto/16 :goto_120

    :cond_5e
    if-eqz v7, :cond_5b

    .line 346
    const-string v11, "track {"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_5b

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    const-string v12, ": active"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_75

    goto :goto_5b

    .line 347
    :cond_75
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_MIME:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 348
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    if-eqz v12, :cond_5b

    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    const-string v15, "audio/"

    invoke-virtual {v12, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-nez v12, :cond_8e

    goto :goto_5b

    .line 349
    :cond_8e
    new-instance v12, Lorg/lunaris/dolby/info/AudioText$Source;

    invoke-direct {v12}, Lorg/lunaris/dolby/info/AudioText$Source;-><init>()V

    .line 350
    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lorg/lunaris/dolby/info/AudioNames;->mimeKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v12, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 352
    const-string v15, "audio/raw"

    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b3

    const-string v11, "FLAC"

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_b3

    iput-object v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 353
    :cond_b3
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_INT:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 354
    :goto_b9
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_10b

    .line 355
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 356
    invoke-virtual {v10, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    move-result v16

    sparse-switch v16, :sswitch_data_126

    :goto_d5
    const/4 v3, -0x1

    goto :goto_f7

    :sswitch_d7
    const-string v3, "srte"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e0

    goto :goto_d5

    :cond_e0
    move v3, v13

    goto :goto_f7

    :sswitch_e2
    const-string v3, "brte"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_eb

    goto :goto_d5

    :cond_eb
    move v3, v14

    goto :goto_f7

    :sswitch_ed
    const-string v3, "#chn"

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f6

    goto :goto_d5

    :cond_f6
    const/4 v3, 0x0

    :goto_f7
    packed-switch v3, :pswitch_data_134

    .line 360
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    goto :goto_ff

    .line 358
    :pswitch_fd
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    :goto_ff
    move-object v15, v5

    goto :goto_109

    :pswitch_101
    move-object v15, v5

    int-to-long v4, v11

    .line 359
    iput-wide v4, v12, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    goto :goto_109

    :pswitch_106
    move-object v15, v5

    .line 357
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    :goto_109
    move-object v5, v15

    goto :goto_b9

    :cond_10b
    move-object v15, v5

    .line 363
    iget-object v4, v0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v10, Lorg/lunaris/dolby/info/AudioDump$$ExternalSyntheticLambda1;

    invoke-direct {v10}, Lorg/lunaris/dolby/info/AudioDump$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v4, v5, v10}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_120
    add-int/lit8 v6, v6, 0x1

    move-object v5, v15

    goto/16 :goto_14

    :cond_125
    return-object v0

    :sswitch_data_126
    .sparse-switch
        0x1169a6 -> :sswitch_ed
        0x2e46c1 -> :sswitch_e2
        0x360110 -> :sswitch_d7
    .end sparse-switch

    :pswitch_data_134
    .packed-switch 0x0
        :pswitch_106
        :pswitch_101
        :pswitch_fd
    .end packed-switch
.end method

.method private static finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;",
            ">;",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;",
            ">;",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_3c

    .line 123
    iget v0, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3c

    iget v0, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_3c

    .line 124
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/info/AudioDump$Playing;

    .line 125
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    .line 126
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    .line 127
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    .line 128
    iget-wide v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    iput-wide v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    .line 129
    iget-wide v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    iput-wide v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    .line 130
    iget-boolean v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    iput-boolean v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    .line 131
    iget-boolean v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    iput-boolean v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    .line 132
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 135
    :cond_3c
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static hex(Ljava/lang/String;)J
    .registers 3

    .line 174
    sget-object v0, Lorg/lunaris/dolby/info/AudioDump;->HEX:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 175
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v0

    return-wide v0

    :cond_18
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static key(Lorg/lunaris/dolby/info/AudioDump$Playing;)Ljava/lang/String;
    .registers 13

    .line 140
    iget v0, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    iget v1, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->uid:I

    iget v2, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->session:I

    iget v3, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->id:I

    iget v4, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->port:I

    iget v5, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    iget-wide v6, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    iget v8, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    iget v9, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    iget-wide v10, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$extractors$0(Ljava/lang/Integer;)Ljava/util/List;
    .registers 1

    .line 363
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static main(Ljava/util/List;)Lorg/lunaris/dolby/info/AudioDump$Playing;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;",
            ">;)",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;"
        }
    .end annotation

    .line 147
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, -0x1

    :cond_6
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/lunaris/dolby/info/AudioDump$Playing;

    .line 149
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/4 v4, 0x4

    const/16 v5, 0x8

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-ne v3, v6, :cond_1d

    move v3, v5

    goto :goto_33

    .line 150
    :cond_1d
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v8, 0xe

    if-ne v3, v8, :cond_25

    move v3, v4

    goto :goto_33

    .line 151
    :cond_25
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    if-nez v3, :cond_2b

    move v3, v7

    goto :goto_33

    .line 152
    :cond_2b
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v8, 0x10

    if-eq v3, v8, :cond_32

    goto :goto_6

    :cond_32
    const/4 v3, 0x0

    .line 153
    :goto_33
    iget-boolean v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->muted:Z

    if-nez v8, :cond_39

    add-int/lit8 v3, v3, 0x10

    .line 154
    :cond_39
    iget v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v9, 0x7

    if-ne v8, v9, :cond_40

    add-int/lit8 v3, v3, 0x2

    .line 155
    :cond_40
    iget-wide v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    invoke-static {v8, v9}, Lorg/lunaris/dolby/info/AudioDump;->channels(J)I

    move-result v8

    if-le v8, v7, :cond_4a

    add-int/lit8 v3, v3, 0x2

    .line 156
    :cond_4a
    iget v7, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-eq v7, v6, :cond_56

    iget v6, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-eq v6, v4, :cond_56

    iget v4, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    if-ne v4, v5, :cond_58

    :cond_56
    add-int/lit8 v3, v3, 0x1

    :cond_58
    if-le v3, v1, :cond_6

    move-object v0, v2

    move v1, v3

    goto :goto_6

    :cond_5d
    return-object v0
.end method

.method private static number(Ljava/lang/String;I)I
    .registers 4

    const/4 v0, 0x0

    .line 169
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge p1, v1, :cond_1d

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-static {v1}, Ljava/lang/Character;->isDigit(C)Z

    move-result v1

    if-eqz v1, :cond_1d

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x30

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_1d
    return v0
.end method

.method public static parse(Ljava/lang/String;)Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/lunaris/dolby/info/AudioDump$Playing;",
            ">;"
        }
    .end annotation

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 49
    const-string v2, "\n"

    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    move v7, v5

    move v9, v7

    move v11, v9

    move v10, v6

    const/4 v8, 0x0

    :goto_1a
    if-ge v7, v3, :cond_19e

    aget-object v12, v2, v7

    .line 50
    sget-object v13, Lorg/lunaris/dolby/info/AudioDump;->THREAD:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 51
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    const/4 v15, 0x2

    if-eqz v14, :cond_44

    .line 52
    invoke-static {v0, v1, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;)V

    .line 53
    new-instance v8, Lorg/lunaris/dolby/info/AudioDump$Playing;

    invoke-direct {v8}, Lorg/lunaris/dolby/info/AudioDump$Playing;-><init>()V

    .line 54
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    iput v9, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    move v9, v5

    move v11, v9

    move v10, v6

    :cond_40
    :goto_40
    move/from16 v16, v7

    goto/16 :goto_198

    :cond_44
    if-nez v8, :cond_47

    goto :goto_40

    .line 61
    :cond_47
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_67

    invoke-virtual {v12, v5}, Ljava/lang/String;->charAt(I)C

    move-result v13

    invoke-static {v13}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v13

    if-nez v13, :cond_67

    const-string v13, " thread 0x"

    invoke-virtual {v12, v13}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_67

    .line 62
    invoke-static {v0, v1, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;)V

    move/from16 v16, v7

    const/4 v8, 0x0

    goto/16 :goto_198

    .line 66
    :cond_67
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    if-eqz v9, :cond_73

    .line 67
    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioDump;->effectOn(Ljava/lang/String;)Z

    move-result v10

    move v9, v5

    goto :goto_40

    .line 68
    :cond_73
    const-string v14, "Local log"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_7c

    move v11, v6

    .line 69
    :cond_7c
    const-string v14, "Sample rate: "

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    const/16 v4, 0xd

    if-eqz v14, :cond_8d

    invoke-static {v13, v4}, Lorg/lunaris/dolby/info/AudioDump;->number(Ljava/lang/String;I)I

    move-result v4

    iput v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    goto :goto_40

    .line 70
    :cond_8d
    const-string v14, "HAL format: "

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_9d

    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v12

    long-to-int v4, v12

    iput v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    goto :goto_40

    .line 71
    :cond_9d
    const-string v14, "Channel mask: "

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_ac

    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v12

    iput-wide v12, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    goto :goto_40

    .line 72
    :cond_ac
    const-string v14, "Output devices: "

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_bb

    invoke-static {v13}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v12

    iput-wide v12, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    goto :goto_40

    .line 73
    :cond_bb
    const-string v14, "Session State Registered Internal Enabled Suspended"

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_c6

    move v9, v6

    goto/16 :goto_40

    .line 74
    :cond_c6
    const-string v14, "- name: DAP"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d5

    iget-boolean v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    or-int/2addr v4, v10

    iput-boolean v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    goto/16 :goto_40

    .line 75
    :cond_d5
    const-string v14, "- name: OplusAudioX"

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_e4

    iget-boolean v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    or-int/2addr v4, v10

    iput-boolean v4, v8, Lorg/lunaris/dolby/info/AudioDump$Playing;->oplus:Z

    goto/16 :goto_40

    :cond_e4
    if-nez v11, :cond_40

    .line 76
    const-string v14, " yes "

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_f6

    const-string v14, "yes "

    invoke-virtual {v13, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_40

    .line 77
    :cond_f6
    sget-object v13, Lorg/lunaris/dolby/info/AudioDump;->TRACK:Ljava/util/regex/Pattern;

    invoke-virtual {v13, v12}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v13

    .line 78
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    move-result v14

    if-eqz v14, :cond_40

    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v14

    const-string v15, "yes"

    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_40

    .line 79
    new-instance v14, Lorg/lunaris/dolby/info/AudioDump$Playing;

    invoke-direct {v14}, Lorg/lunaris/dolby/info/AudioDump$Playing;-><init>()V

    .line 80
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iput v15, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->id:I

    const/4 v15, 0x3

    .line 81
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iput v15, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    const/4 v15, 0x4

    .line 82
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iput v15, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->uid:I

    const/4 v15, 0x5

    .line 83
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iput v15, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->session:I

    const/4 v15, 0x6

    .line 84
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    iput v15, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->port:I

    const/16 v15, 0x9

    .line 85
    invoke-virtual {v13, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    const/16 v5, 0x10

    move/from16 v16, v7

    invoke-static {v15, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    long-to-int v6, v6

    iput v6, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    const/16 v6, 0xa

    .line 86
    invoke-virtual {v13, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v5

    iput-wide v5, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    const/16 v5, 0xb

    .line 87
    invoke-virtual {v13, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    .line 88
    invoke-virtual {v13, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v4, 0xf

    .line 89
    invoke-virtual {v13, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "-inf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v14, Lorg/lunaris/dolby/info/AudioDump$Playing;->muted:Z

    .line 90
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->end()I

    move-result v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v14, v4}, Lorg/lunaris/dolby/info/AudioDump;->volumes(Lorg/lunaris/dolby/info/AudioDump$Playing;Ljava/lang/String;)V

    .line 91
    invoke-interface {v1, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_198
    add-int/lit8 v7, v16, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    goto/16 :goto_1a

    .line 95
    :cond_19e
    invoke-static {v0, v1, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;)V

    return-object v0
.end method

.method public static parseAc4Cfg(Ljava/lang/String;)[I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 239
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 240
    array-length v1, p0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_45

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const-string v2, "ac4cfg"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_45

    :cond_1e
    const/4 v1, 0x1

    .line 242
    :try_start_1f
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    .line 243
    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    .line 244
    aget-object p0, p0, v4

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-eqz v2, :cond_37

    if-ne v2, v1, :cond_45

    :cond_37
    if-ltz v3, :cond_45

    if-gt v3, v4, :cond_45

    if-eqz p0, :cond_40

    if-eq p0, v1, :cond_40

    goto :goto_45

    .line 246
    :cond_40
    filled-new-array {v2, v3, p0}, [I

    move-result-object p0
    :try_end_44
    .catch Ljava/lang/NumberFormatException; {:try_start_1f .. :try_end_44} :catch_45

    return-object p0

    :catch_45
    :cond_45
    :goto_45
    return-object v0
.end method

.method public static parseHrirCfg(Ljava/lang/String;)[I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 255
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 256
    array-length v1, p0

    const/4 v2, 0x3

    if-lt v1, v2, :cond_3a

    const/4 v1, 0x0

    aget-object v1, p0, v1

    const-string v3, "hrircfg"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_3a

    :cond_1e
    const/4 v1, 0x1

    .line 258
    :try_start_1f
    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x2

    .line 259
    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz v1, :cond_3a

    if-gt v1, v2, :cond_3a

    if-ltz p0, :cond_3a

    if-le p0, v2, :cond_35

    goto :goto_3a

    .line 261
    :cond_35
    filled-new-array {v1, p0}, [I

    move-result-object p0
    :try_end_39
    .catch Ljava/lang/NumberFormatException; {:try_start_1f .. :try_end_39} :catch_3a

    return-object p0

    :catch_3a
    :cond_3a
    :goto_3a
    return-object v0
.end method

.method public static playerExclusive(Ljava/lang/String;I)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p0, :cond_43

    if-gtz p1, :cond_6

    goto :goto_43

    .line 188
    :cond_6
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    move v2, v0

    move v3, v2

    :goto_f
    if-ge v2, v1, :cond_42

    aget-object v4, p0, v2

    .line 189
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 190
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1e

    goto :goto_3e

    .line 191
    :cond_1e
    invoke-virtual {v4}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object v3

    new-instance v5, Lorg/lunaris/dolby/info/AudioDump$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lorg/lunaris/dolby/info/AudioDump$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v3, v5}, Ljava/util/stream/IntStream;->allMatch(Ljava/util/function/IntPredicate;)Z

    move-result v3

    if-eqz v3, :cond_41

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0xa

    if-lt v3, v5, :cond_36

    goto :goto_41

    .line 192
    :cond_36
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    if-eq v3, p1, :cond_3d

    return v0

    :cond_3d
    const/4 v3, 0x1

    :goto_3e
    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :cond_41
    :goto_41
    return v0

    :cond_42
    return v3

    :cond_43
    :goto_43
    return v0
.end method

.method public static systemHasActive(Lorg/lunaris/dolby/info/AudioDump$Extractors;)Z
    .registers 2

    .line 376
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    iget p0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_18

    .line 377
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method public static uniqueExtractor(Lorg/lunaris/dolby/info/AudioDump$Extractors;I)Lorg/lunaris/dolby/info/AudioText$Source;
    .registers 3

    .line 370
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_1d

    .line 371
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1d

    const/4 p1, 0x0

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/lunaris/dolby/info/AudioText$Source;

    return-object p0

    :cond_1d
    const/4 p0, 0x0

    return-object p0
.end method

.method private static volumes(Lorg/lunaris/dolby/info/AudioDump$Playing;Ljava/lang/String;)V
    .registers 5

    .line 106
    sget-object v0, Lorg/lunaris/dolby/info/AudioDump;->VOLUMES:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 107
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_3d

    :cond_d
    const/4 v0, 0x1

    .line 109
    :try_start_e
    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioDump;->db(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->left:D

    const/4 v1, 0x2

    .line 110
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioDump;->db(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->right:D

    const/4 v1, 0x4

    .line 111
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lorg/lunaris/dolby/info/AudioDump;->db(Ljava/lang/String;)D

    move-result-wide v1

    iput-wide v1, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->system:D

    const/4 v1, 0x5

    .line 112
    invoke-virtual {p1, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "true"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->systemMuted:Z

    .line 113
    iput-boolean v0, p0, Lorg/lunaris/dolby/info/AudioDump$Playing;->volumes:Z
    :try_end_3d
    .catch Ljava/lang/NumberFormatException; {:try_start_e .. :try_end_3d} :catch_3d

    :catch_3d
    :goto_3d
    return-void
.end method
