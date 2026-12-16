.class Lcom/m5burner/app/EspFlasher;
.super Ljava/lang/Object;
.source "EspFlasher.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/m5burner/app/EspFlasher$Listener;,
        Lcom/m5burner/app/EspFlasher$Reply;
    }
.end annotation


# static fields
.field private static final BLOCK:I = 0x400

.field private static final OP_ATTACH:I = 0xd

.field private static final OP_FLASH_BEGIN:I = 0x2

.field private static final OP_FLASH_DATA:I = 0x3

.field private static final OP_FLASH_MD5:I = 0x13

.field private static final OP_READ_REG:I = 0xa

.field private static final OP_SECURITY_INFO:I = 0x14

.field private static final OP_SPI_PARAMS:I = 0xb

.field private static final OP_SYNC:I = 0x8

.field private static final OP_WRITE_REG:I = 0x9

.field private static final SEND_TIMEOUT:I = 0xbb8

.field private static final TIMEOUT:I = 0xbb8

.field private static final WRITE_TIMEOUT:I = 0xbb8


# instance fields
.field private volatile aborted:Z

.field private final checkAutoFlash:Z

.field private escaped:Z

.field private final firmware:Ljava/io/File;

.field private final frame:Ljava/io/ByteArrayOutputStream;

.field private final frames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation
.end field

.field private final incoming:[B

.field private inside:Z

.field private final link:Lcom/m5burner/app/Link;

.field private final listener:Lcom/m5burner/app/EspFlasher$Listener;


# direct methods
.method constructor <init>(Lcom/m5burner/app/Link;Ljava/io/File;Lcom/m5burner/app/EspFlasher$Listener;)V
    .locals 1

    const/4 v0, 0x0

    .line 62
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/m5burner/app/EspFlasher;-><init>(Lcom/m5burner/app/Link;Ljava/io/File;Lcom/m5burner/app/EspFlasher$Listener;Z)V

    return-void
.end method

.method constructor <init>(Lcom/m5burner/app/Link;Ljava/io/File;Lcom/m5burner/app/EspFlasher$Listener;Z)V
    .locals 2

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->aborted:Z

    const/16 v1, 0x1000

    .line 55
    new-array v1, v1, [B

    iput-object v1, p0, Lcom/m5burner/app/EspFlasher;->incoming:[B

    .line 56
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/m5burner/app/EspFlasher;->frames:Ljava/util/List;

    .line 57
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    iput-object v1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    .line 58
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    .line 59
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    .line 66
    iput-object p1, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    .line 67
    iput-object p2, p0, Lcom/m5burner/app/EspFlasher;->firmware:Ljava/io/File;

    .line 68
    iput-object p3, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    .line 69
    iput-boolean p4, p0, Lcom/m5burner/app/EspFlasher;->checkAutoFlash:Z

    return-void
.end method

.method private checkCanceled()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->aborted:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u5df2\u53d6\u6d88\u70e7\u5f55"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static checkMergedImage([B)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const v1, 0x8000

    .line 102
    invoke-static {p0, v0, v1}, Lcom/m5burner/app/EspFlasher;->hasS3Image([BII)Z

    move-result v0

    if-eqz v0, :cond_3

    :goto_0
    const v0, 0x8c00

    if-ge v1, v0, :cond_2

    .line 107
    aget-byte v0, p0, v1

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xaa

    if-ne v0, v2, :cond_2

    add-int/lit8 v0, v1, 0x1

    aget-byte v0, p0, v0

    const/16 v2, 0x50

    if-ne v0, v2, :cond_2

    add-int/lit8 v0, v1, 0x2

    .line 108
    aget-byte v0, p0, v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v1, 0x4

    .line 109
    invoke-static {p0, v0}, Lcom/m5burner/app/EspFlasher;->i32([BI)I

    move-result v0

    add-int/lit8 v2, v1, 0x8

    .line 110
    invoke-static {p0, v2}, Lcom/m5burner/app/EspFlasher;->i32([BI)I

    move-result v2

    const/high16 v3, 0x10000

    if-lt v0, v3, :cond_1

    .line 111
    array-length v4, p0

    if-ge v0, v4, :cond_1

    rem-int v3, v0, v3

    if-nez v3, :cond_1

    const/16 v3, 0x18

    if-lt v2, v3, :cond_1

    const/high16 v3, 0x800000

    sub-int/2addr v3, v0

    if-gt v2, v3, :cond_1

    array-length v3, p0

    add-int/2addr v2, v0

    .line 113
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/m5burner/app/EspFlasher;->hasS3Image([BII)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x20

    goto :goto_0

    .line 117
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u56fa\u4ef6\u7f3a\u5c11\u6807\u51c6\u5206\u533a\u8868\u6216\u5b8c\u6574\u7684 ESP32-S3 \u5e94\u7528\uff0c\u8bf7\u5bfc\u5165\u6574\u5305 .bin\u3002"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 103
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "\u7f3a\u5c11\u5b8c\u6574\u7684 ESP32-S3 \u5f15\u5bfc\u7a0b\u5e8f\uff0c\u8bf7\u9009\u62e9 Cardputer ADV \u7684\u6574\u5305 .bin\u3002"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static chipTitle(I)Ljava/lang/String;
    .locals 2

    const/4 v0, -0x1

    if-eq p0, v0, :cond_7

    if-eqz p0, :cond_6

    const/4 v0, 0x2

    if-eq p0, v0, :cond_5

    const/16 v0, 0x9

    .line 475
    const-string v1, "ESP32-S3"

    if-eq p0, v0, :cond_4

    const/16 v0, 0x10

    if-eq p0, v0, :cond_3

    const/4 v0, 0x4

    if-eq p0, v0, :cond_2

    const/4 v0, 0x5

    if-eq p0, v0, :cond_2

    const/16 v0, 0xc

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_0

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u672a\u77e5\u82af\u7247\uff08ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "\uff09"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 482
    :cond_0
    const-string p0, "ESP32-C3"

    return-object p0

    .line 481
    :cond_1
    const-string p0, "ESP32-S2/S3 \u53d8\u4f53"

    return-object p0

    :cond_2
    return-object v1

    .line 483
    :cond_3
    const-string p0, "ESP32-C6"

    return-object p0

    :cond_4
    return-object v1

    .line 477
    :cond_5
    const-string p0, "ESP32-S2"

    return-object p0

    .line 476
    :cond_6
    const-string p0, "ESP32"

    return-object p0

    .line 484
    :cond_7
    const-string p0, "\u578b\u53f7\u672a\u8bc6\u522b"

    return-object p0
.end method

.method private command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v4, 0x0

    .line 368
    invoke-static {p1}, Lcom/m5burner/app/EspFlasher;->respLen(I)I

    move-result v5

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/m5burner/app/EspFlasher;->command(I[BIII)Lcom/m5burner/app/EspFlasher$Reply;

    move-result-object p1

    return-object p1
.end method

.method private command(I[BIII)Lcom/m5burner/app/EspFlasher$Reply;
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    array-length v0, p2

    const/16 v1, 0x8

    add-int/2addr v0, v1

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 380
    sget-object v2, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    .line 381
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    int-to-byte v3, p1

    .line 382
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 383
    array-length v3, p2

    int-to-short v3, v3

    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    .line 384
    invoke-virtual {v0, p4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 385
    invoke-virtual {v0, p2}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 386
    iget-object p2, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p4

    invoke-static {p4}, Lcom/m5burner/app/EspFlasher;->slip([B)[B

    move-result-object p4

    const/16 v0, 0xbb8

    invoke-interface {p2, p4, v0}, Lcom/m5burner/app/Link;->send([BI)V

    .line 388
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    int-to-long p2, p3

    const-wide/32 v5, 0xf4240

    mul-long p2, p2, v5

    add-long/2addr v3, p2

    .line 389
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p2

    const/4 p4, 0x1

    cmp-long v0, p2, v3

    if-gez v0, :cond_5

    .line 390
    iget-object p2, p0, Lcom/m5burner/app/EspFlasher;->frames:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    .line 391
    iget-object p2, p0, Lcom/m5burner/app/EspFlasher;->frames:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 392
    array-length p3, p2

    const/4 v0, 0x2

    if-lt p3, v1, :cond_1

    invoke-static {p2, v0}, Lcom/m5burner/app/EspFlasher;->u16([BI)I

    move-result p3

    goto :goto_0

    :cond_1
    const/4 p3, -0x1

    .line 393
    :goto_0
    array-length v7, p2

    if-lt v7, v1, :cond_0

    aget-byte v7, p2, v2

    if-ne v7, p4, :cond_0

    aget-byte v7, p2, p4

    invoke-static {v7}, Lcom/m5burner/app/EspFlasher;->u8(B)I

    move-result v7

    if-ne v7, p1, :cond_0

    if-ltz p3, :cond_0

    array-length v7, p2

    add-int/lit8 p3, p3, 0x8

    if-lt v7, p3, :cond_0

    .line 394
    invoke-static {p2, v1, p3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p3

    .line 395
    array-length v1, p3

    add-int/lit8 v3, p5, 0x2

    if-lt v1, v3, :cond_3

    .line 396
    aget-byte v1, p3, p5

    invoke-static {v1}, Lcom/m5burner/app/EspFlasher;->u8(B)I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 398
    :cond_2
    new-instance p2, Ljava/io/IOException;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 399
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    add-int/2addr p5, p4

    aget-byte p3, p3, p5

    invoke-static {p3}, Lcom/m5burner/app/EspFlasher;->u8(B)I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-array p5, v0, [Ljava/lang/Object;

    aput-object p1, p5, v2

    aput-object p3, p5, p4

    .line 398
    const-string p1, "\u8bbe\u5907\u62d2\u7edd\u6307\u4ee4 0x%02X\uff08\u9519\u8bef 0x%02X\uff09\u3002"

    invoke-static {v1, p1, p5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 402
    :cond_3
    :goto_1
    new-instance p1, Lcom/m5burner/app/EspFlasher$Reply;

    const/4 p4, 0x0

    invoke-direct {p1, p4}, Lcom/m5burner/app/EspFlasher$Reply;-><init>(Lcom/m5burner/app/EspFlasher$1;)V

    const/4 p4, 0x4

    .line 403
    invoke-static {p2, p4}, Lcom/m5burner/app/EspFlasher;->i32([BI)I

    move-result p2

    iput p2, p1, Lcom/m5burner/app/EspFlasher$Reply;->value:I

    .line 404
    iput-object p3, p1, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    return-object p1

    .line 409
    :cond_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p2

    sub-long p2, v3, p2

    div-long/2addr p2, v5

    const-wide/16 v7, 0x0

    cmp-long v0, p2, v7

    if-lez v0, :cond_5

    .line 413
    iget-object p4, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    iget-object v0, p0, Lcom/m5burner/app/EspFlasher;->incoming:[B

    const-wide/16 v7, 0xfa

    invoke-static {p2, p3, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p2

    long-to-int p3, p2

    invoke-interface {p4, v0, p3}, Lcom/m5burner/app/Link;->receive([BI)I

    move-result p2

    const/4 p3, 0x0

    :goto_2
    if-ge p3, p2, :cond_0

    .line 415
    iget-object p4, p0, Lcom/m5burner/app/EspFlasher;->incoming:[B

    aget-byte p4, p4, p3

    and-int/lit16 p4, p4, 0xff

    invoke-direct {p0, p4}, Lcom/m5burner/app/EspFlasher;->ingest(I)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_2

    .line 418
    :cond_5
    new-instance p2, Ljava/io/IOException;

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array p4, p4, [Ljava/lang/Object;

    aput-object p1, p4, v2

    const-string p1, "\u8bbe\u5907\u54cd\u5e94\u8d85\u65f6\uff08\u6307\u4ee4 0x%02X\uff09\u3002"

    invoke-static {p3, p1, p4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static digest([B)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 529
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 531
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8ba1\u7b97\u6821\u9a8c\u503c\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private disableWatchdogs(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    .line 330
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v0, "\u975e ESP32-S3 \u82af\u7247\uff0c\u8df3\u8fc7\u770b\u95e8\u72d7\u8bbe\u7f6e\u3002"

    invoke-interface {p1, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    return-void

    :cond_0
    const p1, 0x50d83aa1

    const v0, 0x600080b0

    .line 333
    invoke-direct {p0, v0, p1}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    const p1, 0x60008098

    const/4 v1, 0x0

    .line 334
    invoke-direct {p0, p1, v1}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    .line 335
    invoke-direct {p0, v0, v1}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    const p1, -0x70e2ced6

    const v0, 0x600080b8

    .line 336
    invoke-direct {p0, v0, p1}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    const p1, 0x600080b4

    .line 337
    filled-new-array {p1}, [I

    move-result-object v2

    invoke-static {v2}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object v2

    const/16 v3, 0xbb8

    const/16 v4, 0xa

    invoke-direct {p0, v4, v2, v3}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    move-result-object v2

    .line 338
    iget v2, v2, Lcom/m5burner/app/EspFlasher$Reply;->value:I

    const/high16 v3, -0x80000000

    or-int/2addr v2, v3

    invoke-direct {p0, p1, v2}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    .line 339
    invoke-direct {p0, v0, v1}, Lcom/m5burner/app/EspFlasher;->setRegister(II)V

    .line 340
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v0, "\u5df2\u5173\u95ed\u770b\u95e8\u72d7\uff08USB \u70e7\u5f55\u5fc5\u9700\uff09\u3002"

    invoke-interface {p1, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    return-void
.end method

.method private drain(I)V
    .locals 6

    .line 294
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    int-to-long v2, p1

    const-wide/32 v4, 0xf4240

    mul-long v2, v2, v4

    add-long/2addr v0, v2

    .line 295
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const/4 p1, 0x0

    cmp-long v4, v2, v0

    if-gez v4, :cond_2

    .line 298
    :try_start_0
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    iget-object v3, p0, Lcom/m5burner/app/EspFlasher;->incoming:[B

    const/16 v4, 0x1e

    invoke-interface {v2, v3, v4}, Lcom/m5burner/app/Link;->receive([BI)I

    move-result v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-gtz v2, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    if-ge p1, v2, :cond_0

    .line 306
    iget-object v3, p0, Lcom/m5burner/app/EspFlasher;->incoming:[B

    aget-byte v3, v3, p1

    and-int/lit16 v3, v3, 0xff

    invoke-direct {p0, v3}, Lcom/m5burner/app/EspFlasher;->ingest(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 309
    :catch_0
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/m5burner/app/EspFlasher;->frames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 310
    iget-object v0, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 311
    iput-boolean p1, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    .line 312
    iput-boolean p1, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    return-void
.end method

.method private flashMd5(II)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 348
    filled-new-array {p1, p2, v0, v0}, [I

    move-result-object p1

    invoke-static {p1}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object p1

    const p2, 0xea60

    const/16 v1, 0x13

    invoke-direct {p0, v1, p1, p2}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    move-result-object p1

    .line 349
    iget-object p2, p1, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    array-length p2, p2

    const-string v1, "[0-9a-fA-F]{32}"

    const/16 v2, 0x20

    if-lt p2, v2, :cond_0

    .line 350
    new-instance p2, Ljava/lang/String;

    iget-object v3, p1, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p2, v3, v0, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 351
    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object p2

    .line 355
    :cond_0
    iget-object p2, p1, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    array-length p2, p2

    const-string v2, "\u8bbe\u5907\u672a\u8fd4\u56de\u6709\u6548\u7684\u95ea\u5b58\u6821\u9a8c\u503c\u3002"

    const/16 v3, 0x10

    if-lt p2, v3, :cond_2

    .line 358
    new-instance p2, Ljava/lang/String;

    iget-object p1, p1, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p2, p1, v0, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 359
    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    return-object p1

    .line 360
    :cond_1
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 356
    :cond_2
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static hasS3Image([BII)Z
    .locals 7

    .line 121
    array-length v0, p0

    const/4 v1, 0x0

    if-gt p2, v0, :cond_7

    sub-int v0, p2, p1

    const/16 v2, 0x18

    if-lt v0, v2, :cond_7

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    const/16 v2, 0xe9

    if-ne v0, v2, :cond_7

    add-int/lit8 v0, p1, 0xc

    aget-byte v0, p0, v0

    const/16 v2, 0x9

    if-ne v0, v2, :cond_7

    add-int/lit8 v0, p1, 0xd

    aget-byte v0, p0, v0

    if-eqz v0, :cond_0

    goto :goto_3

    :cond_0
    add-int/lit8 v0, p1, 0x1

    .line 123
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_7

    const/16 v2, 0x10

    if-le v0, v2, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v3, p1, 0x18

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_5

    sub-int v5, p2, v3

    const/16 v6, 0x8

    if-ge v5, v6, :cond_2

    return v1

    :cond_2
    add-int/lit8 v5, v3, 0x4

    .line 128
    invoke-static {p0, v5}, Lcom/m5burner/app/EspFlasher;->i32([BI)I

    move-result v5

    add-int/lit8 v3, v3, 0x8

    if-ltz v5, :cond_4

    sub-int v6, p2, v3

    if-le v5, v6, :cond_3

    goto :goto_1

    :cond_3
    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v1

    :cond_5
    add-int/2addr v3, v2

    and-int/lit8 v0, v3, -0x10

    add-int/lit8 p1, p1, 0x17

    .line 134
    aget-byte p0, p0, p1

    const/4 p1, 0x1

    if-ne p0, p1, :cond_6

    const/16 p0, 0x20

    goto :goto_2

    :cond_6
    const/4 p0, 0x0

    :goto_2
    sub-int/2addr p2, p0

    if-gt v0, p2, :cond_7

    return p1

    :cond_7
    :goto_3
    return v1
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 7

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 521
    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p0, v3

    .line 522
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    const-string v4, "%02x"

    invoke-static {v5, v4, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 524
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static i32([BI)I
    .locals 2

    .line 508
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private ingest(I)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0xc0

    if-ne p1, v2, :cond_1

    .line 423
    iget-boolean p1, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    if-lez p1, :cond_0

    .line 424
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frames:Ljava/util/List;

    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    :cond_0
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->reset()V

    .line 427
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    .line 428
    iput-boolean v1, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    return-void

    .line 431
    :cond_1
    iget-boolean v3, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    if-eqz v3, :cond_6

    .line 432
    iget-boolean v3, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    const/16 v4, 0xdb

    if-eqz v3, :cond_4

    const/16 v0, 0xdc

    if-ne p1, v0, :cond_2

    .line 434
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    :cond_2
    const/16 v0, 0xdd

    if-ne p1, v0, :cond_3

    .line 436
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_0

    .line 438
    :cond_3
    iput-boolean v1, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    .line 440
    :goto_0
    iput-boolean v1, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    goto :goto_1

    :cond_4
    if-ne p1, v4, :cond_5

    .line 442
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->escaped:Z

    goto :goto_1

    .line 444
    :cond_5
    iget-object v0, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 447
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/m5burner/app/EspFlasher;->frame:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p1

    const/16 v0, 0x100

    if-le p1, v0, :cond_7

    .line 448
    iput-boolean v1, p0, Lcom/m5burner/app/EspFlasher;->inside:Z

    :cond_7
    return-void
.end method

.method private static varargs ints([I)[B
    .locals 4

    .line 491
    array-length v0, p0

    mul-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 492
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 493
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, p0, v2

    .line 494
    invoke-virtual {v0, v3}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 496
    :cond_0
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p0

    return-object p0
.end method

.method private static putInt([BII)V
    .locals 2

    int-to-byte v0, p2

    .line 513
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x8

    int-to-byte v1, v1

    .line 514
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x10

    int-to-byte v1, v1

    .line 515
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    shr-int/lit8 p2, p2, 0x18

    int-to-byte p2, p2

    .line 516
    aput-byte p2, p0, p1

    return-void
.end method

.method private static read(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 536
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 538
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    long-to-int p0, v1

    new-array v1, p0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    sub-int v3, p0, v2

    .line 541
    invoke-virtual {v0, v1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gtz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v2, v3

    goto :goto_0

    .line 549
    :cond_1
    :goto_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 550
    throw p0
.end method

.method private readChipId()I
    .locals 3

    const/4 v0, 0x0

    .line 317
    :try_start_0
    new-array v0, v0, [B

    const/16 v1, 0xbb8

    const/16 v2, 0x14

    invoke-direct {p0, v2, v0, v1}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    move-result-object v0

    .line 318
    iget-object v1, v0, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    array-length v1, v1

    const/16 v2, 0x10

    if-lt v1, v2, :cond_0

    .line 319
    iget-object v0, v0, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/m5burner/app/EspFlasher;->i32([BI)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    :cond_0
    const/4 v0, -0x1

    return v0
.end method

.method private static respLen(I)I
    .locals 1

    const/16 v0, 0x13

    if-ne p0, v0, :cond_0

    const/16 p0, 0x20

    return p0

    :cond_0
    const/16 v0, 0x14

    if-ne p0, v0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private setRegister(II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    .line 344
    filled-new-array {p1, p2, v0, v1}, [I

    move-result-object p1

    invoke-static {p1}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object p1

    const/16 p2, 0xbb8

    const/16 v0, 0x9

    invoke-direct {p0, v0, p1, p2}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    return-void
.end method

.method private static sleep(J)V
    .locals 0

    .line 555
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private static slip([B)[B
    .locals 6

    .line 453
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 v1, 0xc0

    .line 454
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 455
    array-length v2, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xdb

    if-ne v4, v1, :cond_0

    .line 458
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v4, 0xdc

    .line 459
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    :cond_0
    if-ne v4, v5, :cond_1

    .line 461
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 v4, 0xdd

    .line 462
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    .line 464
    :cond_1
    invoke-virtual {v0, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 467
    :cond_2
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 468
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private sync()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 253
    filled-new-array {v0, v1, v0}, [I

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_4

    .line 255
    iget-boolean v6, p0, Lcom/m5burner/app/EspFlasher;->aborted:Z

    const-string v7, "\u5df2\u53d6\u6d88\u70e7\u5f55"

    if-nez v6, :cond_3

    .line 258
    iget-object v6, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    if-nez v4, :cond_0

    const-string v8, "\u6b63\u5728\u590d\u4f4d\u8bbe\u5907\u8fdb\u5165\u4e0b\u8f7d\u6a21\u5f0f\u2026"

    goto :goto_1

    .line 259
    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u6362\u4e00\u79cd\u590d\u4f4d\u65b9\u5f0f\u91cd\u8bd5\uff08"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v9, v4, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "/3\uff09\u2026"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 258
    :goto_1
    invoke-interface {v6, v8}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 261
    :try_start_0
    iget-object v6, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    aget v8, v2, v4

    invoke-interface {v6, v8}, Lcom/m5burner/app/Link;->enterBootloader(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 264
    iget-object v6, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u590d\u4f4d\u5931\u8d25\uff1a"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    :goto_2
    const/16 v6, 0x50

    .line 266
    invoke-direct {p0, v6}, Lcom/m5burner/app/EspFlasher;->drain(I)V

    const/4 v6, 0x0

    :goto_3
    const/4 v8, 0x5

    if-ge v6, v8, :cond_2

    .line 268
    iget-boolean v3, p0, Lcom/m5burner/app/EspFlasher;->aborted:Z

    if-nez v3, :cond_1

    const/16 v3, 0x24

    .line 272
    :try_start_1
    new-array v3, v3, [B

    const/16 v8, 0x55

    .line 273
    invoke-static {v3, v8}, Ljava/util/Arrays;->fill([BB)V

    const/4 v8, 0x7

    .line 274
    aput-byte v8, v3, v0

    .line 275
    aput-byte v8, v3, v1

    const/4 v8, 0x2

    const/16 v9, 0x12

    .line 276
    aput-byte v9, v3, v8

    const/16 v8, 0x20

    .line 277
    aput-byte v8, v3, v5

    const/16 v8, 0x8

    const/16 v9, 0x1f4

    .line 278
    invoke-direct {p0, v8, v3, v9}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    const/16 v3, 0x78

    .line 279
    invoke-direct {p0, v3}, Lcom/m5burner/app/EspFlasher;->drain(I)V

    .line 280
    iget-object v3, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v8, "\u63e1\u624b\u6210\u529f\u3002"

    invoke-interface {v3, v8}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception v3

    const-wide/16 v8, 0x3c

    .line 284
    invoke-static {v8, v9}, Lcom/m5burner/app/EspFlasher;->sleep(J)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 269
    :cond_1
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 256
    :cond_3
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 288
    :cond_4
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8bbe\u5907\u6ca1\u6709\u8fdb\u5165\u4e0b\u8f7d\u6a21\u5f0f\u3002\u8bf7\u6309\u4f4f G0\uff08BOOT\uff09\u4e0d\u653e\uff0c\u63d2\u4e00\u4e0b USB-C \u518d\u677e\u5f00\uff0c\u7136\u540e\u91cd\u8bd5\u3002"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v3, :cond_5

    .line 289
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\uff08"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_5
    const-string v2, ""

    :goto_4
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static u16([BI)I
    .locals 1

    .line 504
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static u8(B)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private write()V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 143
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->firmware:Ljava/io/File;

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->read(Ljava/io/File;)[B

    move-result-object v7

    .line 144
    array-length v0, v7

    const/high16 v2, 0x10000

    if-lt v0, v2, :cond_c

    array-length v0, v7

    const/high16 v2, 0x800000

    if-gt v0, v2, :cond_c

    .line 147
    iget-boolean v0, v1, Lcom/m5burner/app/EspFlasher;->checkAutoFlash:Z

    if-eqz v0, :cond_0

    invoke-static {v7}, Lcom/m5burner/app/EspFlasher;->checkMergedImage([B)V

    .line 148
    :cond_0
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->checkCanceled()V

    .line 149
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "connect"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onPhase(Ljava/lang/String;)V

    .line 150
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u56fa\u4ef6\u5305 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, v1, Lcom/m5burner/app/EspFlasher;->firmware:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, v7

    const/16 v8, 0x400

    div-int/2addr v3, v8

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " KB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 151
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "\u6b63\u5728\u8fde\u63a5\u4e0b\u8f7d\u6a21\u5f0f\u2026"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 153
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->sync()V

    .line 155
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->readChipId()I

    move-result v0

    .line 156
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5df2\u8fde\u63a5\u5f15\u5bfc\u7a0b\u5e8f \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->chipTitle(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 157
    iget-boolean v2, v1, Lcom/m5burner/app/EspFlasher;->checkAutoFlash:Z

    const/4 v9, -0x1

    const/16 v3, 0x9

    if-eqz v2, :cond_2

    if-eq v0, v3, :cond_2

    .line 158
    new-instance v2, Ljava/io/IOException;

    if-ne v0, v9, :cond_1

    .line 159
    const-string v0, "\u65e0\u6cd5\u786e\u8ba4\u8bbe\u5907\u82af\u7247\uff0c\u8bf7\u5c06 Cardputer ADV \u91cd\u65b0\u63a5\u5165\u4e0b\u8f7d\u6a21\u5f0f\u540e\u91cd\u8bd5\u3002"

    goto :goto_0

    .line 160
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u76ee\u6807\u8bbe\u5907\u82af\u7247\u4e0d\u5339\u914d\uff08ID "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\uff09\uff0c\u8bf7\u8fde\u63a5 Cardputer ADV\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_2
    if-ltz v0, :cond_3

    if-eq v0, v3, :cond_3

    .line 163
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v3, "\u63d0\u793a\uff1a\u70e7\u5f55\u6d41\u7a0b\u6309 Cardputer ADV\uff08ESP32-S3\uff09\u8c03\u6821\uff0c\u5176\u4ed6\u673a\u578b\u4e0d\u4fdd\u8bc1\u3002"

    invoke-interface {v2, v3}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 166
    :cond_3
    invoke-direct {v1, v0}, Lcom/m5burner/app/EspFlasher;->disableWatchdogs(I)V

    const/4 v10, 0x0

    .line 168
    filled-new-array {v10, v10}, [I

    move-result-object v0

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object v0

    const/16 v2, 0xd

    const/16 v3, 0xbb8

    invoke-direct {v1, v2, v0, v3}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    const/4 v0, 0x6

    .line 171
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object v0

    const/16 v2, 0xb

    invoke-direct {v1, v2, v0, v3}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    .line 173
    invoke-static {v7}, Lcom/m5burner/app/EspFlasher;->digest([B)[B

    move-result-object v0

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->hex([B)Ljava/lang/String;

    move-result-object v11

    .line 177
    :try_start_0
    array-length v0, v7

    invoke-direct {v1, v10, v0}, Lcom/m5burner/app/EspFlasher;->flashMd5(II)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v14, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    .line 180
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u95ea\u5b58\u6821\u9a8c\u4e0d\u53ef\u7528\uff08"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff09\uff0c\u6539\u4e3a\u76f4\u63a5\u5199\u5165\u3002"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v14, 0x0

    .line 182
    :goto_1
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->checkCanceled()V

    if-eqz v14, :cond_4

    .line 183
    invoke-virtual {v11, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 184
    iget-object v15, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    array-length v0, v7

    int-to-long v2, v0

    array-length v0, v7

    int-to-long v4, v0

    const/16 v16, 0x64

    move-wide/from16 v17, v2

    move-wide/from16 v19, v4

    invoke-interface/range {v15 .. v20}, Lcom/m5burner/app/EspFlasher$Listener;->onProgress(IJJ)V

    .line 185
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "\u8bbe\u5907\u91cc\u7684\u56fa\u4ef6\u5df2\u4e00\u81f4\uff0c\u8df3\u8fc7\u5199\u5165\u3002"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    return-void

    .line 189
    :cond_4
    array-length v0, v7

    add-int/lit16 v0, v0, 0x3ff

    div-int/lit16 v15, v0, 0x400

    .line 190
    array-length v0, v7

    add-int/lit16 v0, v0, 0xfff

    div-int/lit16 v0, v0, 0x1000

    mul-int/lit16 v0, v0, 0x1000

    .line 191
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v3, "erase"

    invoke-interface {v2, v3}, Lcom/m5burner/app/EspFlasher$Listener;->onPhase(Ljava/lang/String;)V

    .line 192
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u6b63\u5728\u64e6\u9664\u95ea\u5b58 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    div-int/2addr v0, v8

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " KB\uff0c\u8bf7\u7b49\u5f85\uff08\u5927\u5bb9\u91cf\u56fa\u4ef6\u7ea6 10\u201340 \u79d2\uff09\u2026"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 193
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 196
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->checkCanceled()V

    .line 197
    array-length v0, v7

    filled-new-array {v0, v15, v8, v10, v10}, [I

    move-result-object v0

    invoke-static {v0}, Lcom/m5burner/app/EspFlasher;->ints([I)[B

    move-result-object v0

    const v4, 0x1d4c0

    const/4 v5, 0x2

    invoke-direct {v1, v5, v0, v4}, Lcom/m5burner/app/EspFlasher;->command(I[BI)Lcom/m5burner/app/EspFlasher$Reply;

    .line 198
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v4, "write"

    invoke-interface {v0, v4}, Lcom/m5burner/app/EspFlasher$Listener;->onPhase(Ljava/lang/String;)V

    .line 199
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u64e6\u9664\u5b8c\u6210\uff08"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v5, v2

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u79d2\uff09\uff0c\u5f00\u59cb\u5199\u5165 \u00b7 \u5171 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u5757"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    const/16 v2, 0x410

    .line 201
    new-array v3, v2, [B

    const/4 v4, 0x0

    const/16 v16, 0x0

    :goto_2
    if-ge v4, v15, :cond_9

    .line 204
    iget-boolean v0, v1, Lcom/m5burner/app/EspFlasher;->aborted:Z

    if-nez v0, :cond_8

    .line 207
    invoke-static {v3, v10, v8}, Lcom/m5burner/app/EspFlasher;->putInt([BII)V

    const/16 v0, 0x10

    .line 208
    invoke-static {v3, v0, v2, v9}, Ljava/util/Arrays;->fill([BIIB)V

    mul-int/lit16 v5, v4, 0x400

    .line 210
    array-length v6, v7

    sub-int/2addr v6, v5

    invoke-static {v8, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 211
    invoke-static {v7, v5, v3, v0, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v5, 0x4

    .line 212
    invoke-static {v3, v5, v4}, Lcom/m5burner/app/EspFlasher;->putInt([BII)V

    const/16 v5, 0xef

    :goto_3
    if-ge v0, v2, :cond_5

    .line 216
    aget-byte v2, v3, v0

    and-int/lit16 v2, v2, 0xff

    xor-int/2addr v5, v2

    add-int/lit8 v0, v0, 0x1

    const/16 v2, 0x410

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_4
    const/4 v8, 0x3

    if-ge v2, v8, :cond_6

    move v8, v4

    const/16 v4, 0xbb8

    move/from16 v19, v6

    const/4 v6, 0x0

    move/from16 v20, v2

    const/4 v2, 0x3

    const/16 v17, 0x410

    .line 221
    :try_start_1
    invoke-direct/range {v1 .. v6}, Lcom/m5burner/app/EspFlasher;->command(I[BIII)Lcom/m5burner/app/EspFlasher$Reply;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v0, 0x0

    goto :goto_5

    :catch_1
    move-exception v0

    const-wide/16 v21, 0x78

    .line 226
    invoke-static/range {v21 .. v22}, Lcom/m5burner/app/EspFlasher;->sleep(J)V

    add-int/lit8 v2, v20, 0x1

    move v4, v8

    move/from16 v6, v19

    goto :goto_4

    :cond_6
    move v8, v4

    move/from16 v19, v6

    const/16 v17, 0x410

    :goto_5
    if-nez v0, :cond_7

    add-int v0, v16, v19

    .line 233
    iget-object v2, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    int-to-long v4, v0

    const-wide/16 v19, 0x64

    mul-long v19, v19, v4

    array-length v6, v7

    const/16 v25, 0x1

    int-to-long v12, v6

    div-long v12, v19, v12

    long-to-int v6, v12

    array-length v12, v7

    int-to-long v12, v12

    move-object/from16 v19, v2

    move-wide/from16 v21, v4

    move/from16 v20, v6

    move-wide/from16 v23, v12

    invoke-interface/range {v19 .. v24}, Lcom/m5burner/app/EspFlasher$Listener;->onProgress(IJJ)V

    add-int/lit8 v4, v8, 0x1

    move/from16 v16, v0

    const/16 v2, 0x410

    const/16 v8, 0x400

    goto :goto_2

    :cond_7
    const/16 v25, 0x1

    .line 230
    new-instance v2, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u5199\u5165\u7b2c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v4, v8, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u5757\u5931\u8d25\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 205
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u5df2\u53d6\u6d88\u70e7\u5f55"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 236
    :cond_9
    invoke-direct {v1}, Lcom/m5burner/app/EspFlasher;->checkCanceled()V

    if-eqz v14, :cond_b

    .line 238
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "verify"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onPhase(Ljava/lang/String;)V

    .line 239
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "\u6b63\u5728\u6821\u9a8c\u2026"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 240
    array-length v0, v7

    invoke-direct {v1, v10, v0}, Lcom/m5burner/app/EspFlasher;->flashMd5(II)Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-virtual {v11, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 244
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v2, "\u6821\u9a8c\u4e00\u81f4\u3002"

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    goto :goto_6

    .line 242
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u5199\u5165\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5\u3002"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 246
    :cond_b
    iget-object v0, v1, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u5df2\u5199\u5165 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v3, v7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u5b57\u8282\uff08\u672a\u505a MD5 \u6821\u9a8c\uff09\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    :goto_6
    return-void

    .line 145
    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u8bf7\u9009\u62e9\u5b8c\u6574\u7684\u56fa\u4ef6\u955c\u50cf\uff08\u5f15\u5bfc\u7a0b\u5e8f + \u5206\u533a\u8868 + \u5e94\u7528\uff09\u3002"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x800000
        0x10000
        0x1000
        0x100
        0xffff
    .end array-data
.end method


# virtual methods
.method abort()V
    .locals 1

    const/4 v0, 0x1

    .line 73
    iput-boolean v0, p0, Lcom/m5burner/app/EspFlasher;->aborted:Z

    return-void
.end method

.method public run()V
    .locals 5

    const-string v0, "\u91cd\u542f\u4fe1\u53f7\u672a\u83b7\u786e\u8ba4\uff1a"

    .line 81
    :try_start_0
    invoke-direct {p0}, Lcom/m5burner/app/EspFlasher;->write()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    .line 83
    :try_start_1
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v3, "restart"

    invoke-interface {v2, v3}, Lcom/m5burner/app/EspFlasher$Listener;->onPhase(Ljava/lang/String;)V

    .line 84
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    const-string v3, "\u6b63\u5728\u91cd\u542f\u8bbe\u5907\u2026"

    invoke-interface {v2, v3}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    :try_start_2
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    invoke-interface {v2}, Lcom/m5burner/app/Link;->rebootIntoFirmware()V

    .line 87
    const-string v0, "\u56fa\u4ef6\u5df2\u5c31\u7eea\uff0c\u5df2\u53d1\u9001\u91cd\u542f\u4fe1\u53f7\u3002\u82e5\u8bbe\u5907\u672a\u4eae\u5c4f\uff0c\u8bf7\u677e\u5f00 G0 \u540e\u6309\u4e00\u6b21 RST\u3002"
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_2

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    .line 89
    :goto_0
    :try_start_3
    iget-object v3, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onLog(Ljava/lang/String;)V

    .line 90
    const-string v0, "\u56fa\u4ef6\u5df2\u5c31\u7eea\uff0c\u81ea\u52a8\u91cd\u542f\u672a\u83b7\u786e\u8ba4\u3002\u8bf7\u677e\u5f00 G0 \u540e\u6309\u4e00\u6b21 RST\u3002"
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_2
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_3
    move-exception v0

    const/4 v1, 0x0

    .line 93
    :goto_1
    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    const-string v0, "\u70e7\u5f55\u5931\u8d25"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 96
    :cond_1
    :goto_2
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    invoke-interface {v2}, Lcom/m5burner/app/Link;->close()V

    .line 98
    iget-object v2, p0, Lcom/m5burner/app/EspFlasher;->listener:Lcom/m5burner/app/EspFlasher$Listener;

    invoke-interface {v2, v1, v0}, Lcom/m5burner/app/EspFlasher$Listener;->onDone(ZLjava/lang/String;)V

    return-void

    .line 96
    :goto_3
    iget-object v1, p0, Lcom/m5burner/app/EspFlasher;->link:Lcom/m5burner/app/Link;

    invoke-interface {v1}, Lcom/m5burner/app/Link;->close()V

    .line 97
    throw v0
.end method
