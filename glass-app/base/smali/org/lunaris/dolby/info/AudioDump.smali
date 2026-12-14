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


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 30
    const-string v0, "^\\S[^\\n]*thread 0x[0-9a-f]+, name ([^,]+), tid \\d+, type (\\d+) \\((\\w+)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->THREAD:Ljava/util/regex/Pattern;

    .line 31
    const-string v0, "0x([0-9a-fA-F]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->HEX:Ljava/util/regex/Pattern;

    .line 32
    const-string v0, "^\\s+(?:\\S{1,2}\\s+)?(\\d+)\\s+(yes|no)\\s+(\\d+)/\\s*(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\S+)\\s+0x([0-9a-fA-F]+)\\s+([0-9A-Fa-f]{8})\\s+([0-9A-Fa-f]{8})\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->TRACK:Ljava/util/regex/Pattern;

    .line 140
    const-string v0, "^\\s*Pid:\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_PID:Ljava/util/regex/Pattern;

    .line 141
    const-string v0, "^\\s*Name:\\s*(\\S+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_NAME:Ljava/util/regex/Pattern;

    .line 244
    const-string v0, "^\\s*Id:\\s*(-?\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->RM_ID:Ljava/util/regex/Pattern;

    .line 282
    const-string v0, ", pid (\\d+): (active|deleted)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_PID:Ljava/util/regex/Pattern;

    .line 283
    const-string v0, "(\\w+)Extractor for mime"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_OWNER:Ljava/util/regex/Pattern;

    .line 284
    const-string v0, "(#chn|srte|brte|bits): \\(int32_t\\) (\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_INT:Ljava/util/regex/Pattern;

    .line 285
    const-string v0, "mime: \\(char\\*\\) ([\\w/.+-]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/lunaris/dolby/info/AudioDump;->EX_MIME:Ljava/util/regex/Pattern;

    .line 342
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

    .line 184
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 185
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

    .line 187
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

    .line 189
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

    .line 166
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 167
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

    .line 173
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 174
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

    .line 346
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

    .line 347
    const-string v5, "mCodecConfig:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_17

    goto :goto_45

    .line 349
    :cond_17
    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x7d

    .line 350
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_27

    .line 351
    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 352
    :cond_27
    sget-object v5, Lorg/lunaris/dolby/info/AudioDump;->BT:Ljava/util/regex/Pattern;

    invoke-virtual {v5, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    .line 353
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v6

    if-nez v6, :cond_34

    goto :goto_45

    :cond_34
    const/4 v6, 0x1

    .line 354
    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 355
    const-string v7, "INVALID CODEC"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_48

    :goto_45
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 356
    :cond_48
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 357
    const-string v0, "mSampleRate:0x[0-9a-f]+\\((\\d+)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 358
    const-string v1, "mBitsPerSample:0x[0-9a-f]+\\((\\d+)\\)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 359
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

    .line 360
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

    .line 361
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

    .line 362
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

    .line 126
    invoke-static {p0, p1}, Ljava/lang/Long;->bitCount(J)I

    move-result p0

    return p0
.end method

.method public static codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;
    .registers 16

    .line 248
    new-instance v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioDump$CodecClients;-><init>()V

    .line 249
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 252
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

    .line 253
    const-string v11, "Events logs"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_25

    goto/16 :goto_a7

    .line 254
    :cond_25
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_PID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 255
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

    .line 256
    :cond_3c
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_ID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 257
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    if-eqz v12, :cond_51

    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    goto :goto_a3

    .line 258
    :cond_51
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->RM_NAME:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 259
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_a3

    .line 260
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eq v3, p1, :cond_6f

    .line 262
    invoke-static {v10}, Lorg/lunaris/dolby/info/Ac4Probe;->probedCodec(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a3

    iget v10, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    add-int/2addr v10, v13

    iput v10, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->foreignVendorAc4:I

    goto :goto_a3

    .line 265
    :cond_6f
    invoke-static {v10}, Lorg/lunaris/dolby/info/AudioNames;->codecKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_a3

    const-string v11, "encoder"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_7e

    goto :goto_a3

    .line 266
    :cond_7e
    iget-object v11, v0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;

    invoke-interface {v11, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    cmp-long v11, v8, v5

    if-eqz v11, :cond_88

    goto :goto_8b

    :cond_88
    add-int/lit8 v7, v7, -0x1

    int-to-long v8, v7

    .line 268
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

    .line 272
    :cond_a7
    :goto_a7
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 273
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

    .line 279
    invoke-static {p0, p1}, Lorg/lunaris/dolby/info/AudioDump;->codecClients(Ljava/lang/String;I)Lorg/lunaris/dolby/info/AudioDump$CodecClients;

    move-result-object p0

    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioDump$CodecClients;->names:Ljava/util/List;

    return-object p0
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

    .line 231
    invoke-static {p1}, Lorg/lunaris/dolby/info/AudioDump;->ac4Idle(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    return-object p0

    .line 232
    :cond_7
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 233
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

.method public static extractors(Ljava/lang/String;)Lorg/lunaris/dolby/info/AudioDump$Extractors;
    .registers 18

    .line 294
    new-instance v0, Lorg/lunaris/dolby/info/AudioDump$Extractors;

    invoke-direct {v0}, Lorg/lunaris/dolby/info/AudioDump$Extractors;-><init>()V

    .line 298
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

    .line 299
    const-string v11, "mediaserver "

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_29

    const/16 v11, 0xc

    invoke-static {v10, v11}, Lorg/lunaris/dolby/info/AudioDump;->number(Ljava/lang/String;I)I

    move-result v10

    iput v10, v0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    goto :goto_5b

    .line 300
    :cond_29
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_PID:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 301
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    const/4 v13, 0x2

    const/4 v14, 0x1

    if-eqz v12, :cond_5e

    .line 302
    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    .line 303
    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "active"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 304
    sget-object v8, Lorg/lunaris/dolby/info/AudioDump;->EX_OWNER:Ljava/util/regex/Pattern;

    invoke-virtual {v8, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    .line 305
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

    .line 308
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

    .line 309
    :cond_75
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_MIME:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 310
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

    .line 311
    :cond_8e
    new-instance v12, Lorg/lunaris/dolby/info/AudioText$Source;

    invoke-direct {v12}, Lorg/lunaris/dolby/info/AudioText$Source;-><init>()V

    .line 312
    invoke-virtual {v11, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lorg/lunaris/dolby/info/AudioNames;->mimeKind(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iput-object v15, v12, Lorg/lunaris/dolby/info/AudioText$Source;->kind:Ljava/lang/String;

    .line 314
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

    .line 315
    :cond_b3
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->EX_INT:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 316
    :goto_b9
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_10b

    .line 317
    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    .line 318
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

    .line 322
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->bits:I

    goto :goto_ff

    .line 320
    :pswitch_fd
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->rate:I

    :goto_ff
    move-object v15, v5

    goto :goto_109

    :pswitch_101
    move-object v15, v5

    int-to-long v4, v11

    .line 321
    iput-wide v4, v12, Lorg/lunaris/dolby/info/AudioText$Source;->bitrate:J

    goto :goto_109

    :pswitch_106
    move-object v15, v5

    .line 319
    iput v11, v12, Lorg/lunaris/dolby/info/AudioText$Source;->channels:I

    :goto_109
    move-object v5, v15

    goto :goto_b9

    :cond_10b
    move-object v15, v5

    .line 325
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

.method private static finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;Z)V
    .registers 8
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
            "Z)V"
        }
    .end annotation

    if-eqz p2, :cond_36

    .line 86
    iget v0, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_36

    iget v0, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_36

    .line 87
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/lunaris/dolby/info/AudioDump$Playing;

    .line 88
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    .line 89
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    .line 90
    iget v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    iput v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    .line 91
    iget-wide v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    iput-wide v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    .line 92
    iget-wide v2, p2, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    iput-wide v2, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    .line 93
    iput-boolean p3, v1, Lorg/lunaris/dolby/info/AudioDump$Playing;->dap:Z

    .line 94
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 97
    :cond_36
    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method private static hex(Ljava/lang/String;)J
    .registers 3

    .line 136
    sget-object v0, Lorg/lunaris/dolby/info/AudioDump;->HEX:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 137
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

    .line 102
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

    .line 325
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

    .line 109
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

    .line 111
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/4 v4, 0x4

    const/16 v5, 0x8

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-ne v3, v6, :cond_1d

    move v3, v5

    goto :goto_33

    .line 112
    :cond_1d
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v8, 0xe

    if-ne v3, v8, :cond_25

    move v3, v4

    goto :goto_33

    .line 113
    :cond_25
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    if-nez v3, :cond_2b

    move v3, v7

    goto :goto_33

    .line 114
    :cond_2b
    iget v3, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v8, 0x10

    if-eq v3, v8, :cond_32

    goto :goto_6

    :cond_32
    const/4 v3, 0x0

    .line 115
    :goto_33
    iget-boolean v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->muted:Z

    if-nez v8, :cond_39

    add-int/lit8 v3, v3, 0x10

    .line 116
    :cond_39
    iget v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    const/4 v9, 0x7

    if-ne v8, v9, :cond_40

    add-int/lit8 v3, v3, 0x2

    .line 117
    :cond_40
    iget-wide v8, v2, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    invoke-static {v8, v9}, Lorg/lunaris/dolby/info/AudioDump;->channels(J)I

    move-result v8

    if-le v8, v7, :cond_4a

    add-int/lit8 v3, v3, 0x2

    .line 118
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

    .line 131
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
    .registers 17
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

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 37
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 40
    const-string v2, "\n"

    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v5, 0x0

    move v6, v5

    move v8, v6

    move v9, v8

    const/4 v7, 0x0

    :goto_18
    if-ge v6, v3, :cond_169

    aget-object v10, v2, v6

    .line 41
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->THREAD:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    .line 42
    invoke-virtual {v11}, Ljava/util/regex/Matcher;->find()Z

    move-result v12

    const/4 v13, 0x2

    if-eqz v12, :cond_3f

    .line 43
    invoke-static {v0, v1, v7, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;Z)V

    .line 44
    new-instance v7, Lorg/lunaris/dolby/info/AudioDump$Playing;

    invoke-direct {v7}, Lorg/lunaris/dolby/info/AudioDump$Playing;-><init>()V

    .line 45
    invoke-virtual {v11, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v7, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadType:I

    move v8, v5

    move v9, v8

    goto/16 :goto_164

    :cond_3f
    if-nez v7, :cond_43

    goto/16 :goto_164

    .line 51
    :cond_43
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_61

    invoke-virtual {v10, v5}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v11

    if-nez v11, :cond_61

    const-string v11, " thread 0x"

    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_61

    .line 52
    invoke-static {v0, v1, v7, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;Z)V

    const/4 v7, 0x0

    goto/16 :goto_164

    .line 56
    :cond_61
    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    .line 57
    const-string v12, "Local log"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/4 v14, 0x1

    if-eqz v12, :cond_6f

    move v9, v14

    .line 58
    :cond_6f
    const-string v12, "Sample rate: "

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    const/16 v15, 0xd

    if-eqz v12, :cond_81

    invoke-static {v11, v15}, Lorg/lunaris/dolby/info/AudioDump;->number(Ljava/lang/String;I)I

    move-result v10

    iput v10, v7, Lorg/lunaris/dolby/info/AudioDump$Playing;->threadRate:I

    goto/16 :goto_164

    .line 59
    :cond_81
    const-string v12, "HAL format: "

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_92

    invoke-static {v11}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v10

    long-to-int v10, v10

    iput v10, v7, Lorg/lunaris/dolby/info/AudioDump$Playing;->halFormat:I

    goto/16 :goto_164

    .line 60
    :cond_92
    const-string v12, "Channel mask: "

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a2

    invoke-static {v11}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v7, Lorg/lunaris/dolby/info/AudioDump$Playing;->halMask:J

    goto/16 :goto_164

    .line 61
    :cond_a2
    const-string v12, "Output devices: "

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_b2

    invoke-static {v11}, Lorg/lunaris/dolby/info/AudioDump;->hex(Ljava/lang/String;)J

    move-result-wide v10

    iput-wide v10, v7, Lorg/lunaris/dolby/info/AudioDump$Playing;->devices:J

    goto/16 :goto_164

    .line 62
    :cond_b2
    const-string v12, "- name: DAP"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_bd

    move v8, v14

    goto/16 :goto_164

    :cond_bd
    if-nez v9, :cond_164

    .line 63
    const-string v12, " yes "

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_cf

    const-string v12, "yes "

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_164

    .line 64
    :cond_cf
    sget-object v11, Lorg/lunaris/dolby/info/AudioDump;->TRACK:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    .line 65
    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-eqz v11, :cond_164

    invoke-virtual {v10, v13}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v11

    const-string v12, "yes"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_164

    .line 66
    new-instance v11, Lorg/lunaris/dolby/info/AudioDump$Playing;

    invoke-direct {v11}, Lorg/lunaris/dolby/info/AudioDump$Playing;-><init>()V

    .line 67
    invoke-virtual {v10, v14}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->id:I

    const/4 v12, 0x3

    .line 68
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->pid:I

    const/4 v12, 0x4

    .line 69
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->uid:I

    const/4 v12, 0x5

    .line 70
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->session:I

    const/4 v12, 0x6

    .line 71
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    iput v12, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->port:I

    const/16 v12, 0x9

    .line 72
    invoke-virtual {v10, v12}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x10

    invoke-static {v12, v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    long-to-int v4, v4

    iput v4, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->format:I

    const/16 v4, 0xa

    .line 73
    invoke-virtual {v10, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v13}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v4

    iput-wide v4, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->mask:J

    const/16 v4, 0xb

    .line 74
    invoke-virtual {v10, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->rate:I

    .line 75
    invoke-virtual {v10, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->usage:I

    const/16 v4, 0xf

    .line 76
    invoke-virtual {v10, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "-inf"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iput-boolean v4, v11, Lorg/lunaris/dolby/info/AudioDump$Playing;->muted:Z

    .line 77
    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_164
    :goto_164
    add-int/lit8 v6, v6, 0x1

    const/4 v5, 0x0

    goto/16 :goto_18

    .line 81
    :cond_169
    invoke-static {v0, v1, v7, v8}, Lorg/lunaris/dolby/info/AudioDump;->finish(Ljava/util/List;Ljava/util/List;Lorg/lunaris/dolby/info/AudioDump$Playing;Z)V

    return-object v0
.end method

.method public static parseAc4Cfg(Ljava/lang/String;)[I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 201
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 202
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

    .line 204
    :try_start_1f
    aget-object v2, p0, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    .line 205
    aget-object v3, p0, v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x3

    .line 206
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

    .line 208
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

    .line 217
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 218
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

    .line 220
    :try_start_1f
    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v3, 0x2

    .line 221
    aget-object p0, p0, v3

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz v1, :cond_3a

    if-gt v1, v2, :cond_3a

    if-ltz p0, :cond_3a

    if-le p0, v2, :cond_35

    goto :goto_3a

    .line 223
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

    .line 150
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

    .line 151
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 152
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1e

    goto :goto_3e

    .line 153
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

    .line 154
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

    .line 338
    iget-object v0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    iget p0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->system:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_18

    .line 339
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

    .line 332
    iget-object p0, p0, Lorg/lunaris/dolby/info/AudioDump$Extractors;->active:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_1d

    .line 333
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
