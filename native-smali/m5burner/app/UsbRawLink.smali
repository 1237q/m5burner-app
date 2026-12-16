.class Lcom/m5burner/app/UsbRawLink;
.super Ljava/lang/Object;
.source "UsbRawLink.java"

# interfaces
.implements Lcom/m5burner/app/Link;


# instance fields
.field private final connection:Landroid/hardware/usb/UsbDeviceConnection;

.field private final ctrl:Landroid/hardware/usb/UsbInterface;

.field private final ctrlIndex:I

.field private final data:Landroid/hardware/usb/UsbInterface;

.field private final in:Landroid/hardware/usb/UsbEndpoint;

.field private final out:Landroid/hardware/usb/UsbEndpoint;


# direct methods
.method constructor <init>(Landroid/hardware/usb/UsbManager;Landroid/hardware/usb/UsbDevice;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v3, v0

    const/4 v2, 0x0

    .line 33
    :goto_0
    invoke-virtual {p2}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v4

    if-ge v2, v4, :cond_6

    .line 34
    invoke-virtual {p2, v2}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v4

    .line 35
    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v5

    const/4 v6, 0x2

    if-ne v5, v6, :cond_0

    move-object v3, v4

    .line 38
    :cond_0
    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v5

    const/16 v7, 0xa

    if-eq v5, v7, :cond_1

    goto :goto_3

    :cond_1
    move-object v7, v0

    move-object v8, v7

    const/4 v5, 0x0

    .line 43
    :goto_1
    invoke-virtual {v4}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v9

    if-ge v5, v9, :cond_4

    .line 44
    invoke-virtual {v4, v5}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v9

    .line 45
    invoke-virtual {v9}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v10

    if-eq v10, v6, :cond_2

    goto :goto_2

    .line 48
    :cond_2
    invoke-virtual {v9}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v10

    const/16 v11, 0x80

    if-ne v10, v11, :cond_3

    move-object v7, v9

    goto :goto_2

    :cond_3
    move-object v8, v9

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    if-eqz v7, :cond_5

    if-eqz v8, :cond_5

    move-object v0, v4

    goto :goto_4

    :cond_5
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    move-object v7, v0

    move-object v8, v7

    :goto_4
    if-eqz v0, :cond_b

    .line 65
    invoke-virtual {p1, p2}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object p1

    if-eqz p1, :cond_a

    const/4 p2, 0x1

    .line 69
    invoke-virtual {p1, v0, p2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z

    move-result v1

    if-eqz v1, :cond_9

    if-eqz v3, :cond_7

    if-eq v3, v0, :cond_7

    .line 75
    :try_start_0
    invoke-virtual {p1, v3, p2}, Landroid/hardware/usb/UsbDeviceConnection;->claimInterface(Landroid/hardware/usb/UsbInterface;Z)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    nop

    .line 79
    :cond_7
    :goto_5
    iput-object p1, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    .line 80
    iput-object v0, p0, Lcom/m5burner/app/UsbRawLink;->data:Landroid/hardware/usb/UsbInterface;

    .line 81
    iput-object v3, p0, Lcom/m5burner/app/UsbRawLink;->ctrl:Landroid/hardware/usb/UsbInterface;

    if-eqz v3, :cond_8

    .line 82
    invoke-virtual {v3}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result p1

    goto :goto_6

    :cond_8
    invoke-virtual {v0}, Landroid/hardware/usb/UsbInterface;->getId()I

    move-result p1

    :goto_6
    iput p1, p0, Lcom/m5burner/app/UsbRawLink;->ctrlIndex:I

    .line 83
    iput-object v7, p0, Lcom/m5burner/app/UsbRawLink;->in:Landroid/hardware/usb/UsbEndpoint;

    .line 84
    iput-object v8, p0, Lcom/m5burner/app/UsbRawLink;->out:Landroid/hardware/usb/UsbEndpoint;

    return-void

    .line 70
    :cond_9
    invoke-virtual {p1}, Landroid/hardware/usb/UsbDeviceConnection;->close()V

    .line 71
    new-instance p1, Ljava/io/IOException;

    const-string p2, "USB \u4e32\u53e3\u6b63\u88ab\u5360\u7528\u6216\u65e0\u6cd5\u8bbf\u95ee\u3002"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 67
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u6253\u5f00 USB\uff0c\u8bf7\u68c0\u67e5\u7cfb\u7edf\u6388\u6743\u3002"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 62
    :cond_b
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u627e\u4e0d\u5230\u8bbe\u5907\u7684 USB \u4e32\u53e3\u63a5\u53e3\u3002"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private lineCoding()V
    .locals 9

    const/4 v0, 0x7

    .line 95
    new-array v6, v0, [B

    fill-array-data v6, :array_0

    .line 96
    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget v5, p0, Lcom/m5burner/app/UsbRawLink;->ctrlIndex:I

    const/16 v8, 0xc8

    const/16 v2, 0x21

    const/16 v3, 0x20

    const/4 v4, 0x0

    const/4 v7, 0x7

    invoke-virtual/range {v1 .. v8}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    return-void

    :array_0
    .array-data 1
        0x0t
        -0x3et
        0x1t
        0x0t
        0x0t
        0x0t
        0x8t
    .end array-data
.end method

.method private lines(ZZ)I
    .locals 8

    if-eqz p2, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    or-int v3, p1, p2

    .line 90
    iget-object v0, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget v4, p0, Lcom/m5burner/app/UsbRawLink;->ctrlIndex:I

    const/4 v6, 0x0

    const/16 v7, 0xc8

    const/16 v1, 0x21

    const/16 v2, 0x22

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/hardware/usb/UsbDeviceConnection;->controlTransfer(IIII[BII)I

    move-result p1

    return p1
.end method

.method private static pause(J)V
    .locals 0

    .line 101
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 103
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 164
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->data:Landroid/hardware/usb/UsbInterface;

    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 167
    :goto_0
    iget-object v0, p0, Lcom/m5burner/app/UsbRawLink;->ctrl:Landroid/hardware/usb/UsbInterface;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->data:Landroid/hardware/usb/UsbInterface;

    if-eq v0, v1, :cond_0

    .line 169
    :try_start_1
    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v1, v0}, Landroid/hardware/usb/UsbDeviceConnection;->releaseInterface(Landroid/hardware/usb/UsbInterface;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 174
    :catch_1
    :cond_0
    :try_start_2
    iget-object v0, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    invoke-virtual {v0}, Landroid/hardware/usb/UsbDeviceConnection;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method

.method public enterBootloader(I)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    invoke-direct {p0}, Lcom/m5burner/app/UsbRawLink;->lineCoding()V

    const-wide/16 v0, 0x32

    const-wide/16 v2, 0x64

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne p1, v5, :cond_0

    .line 112
    invoke-direct {p0, v4, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 113
    invoke-direct {p0, v4, v5}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 114
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 115
    invoke-direct {p0, v5, v5}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 116
    invoke-direct {p0, v5, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 117
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 118
    invoke-direct {p0, v4, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 119
    invoke-static {v0, v1}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    return-void

    .line 123
    :cond_0
    invoke-direct {p0, v4, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 124
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 125
    invoke-direct {p0, v5, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 126
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 127
    invoke-direct {p0, v5, v5}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 128
    invoke-direct {p0, v4, v5}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 129
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 130
    invoke-direct {p0, v4, v4}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    .line 131
    invoke-static {v0, v1}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    return-void
.end method

.method public rebootIntoFirmware()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 137
    invoke-direct {p0, v1, v0}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    move-result v0

    if-ltz v0, :cond_1

    const-wide/16 v2, 0xc8

    .line 138
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    .line 139
    invoke-direct {p0, v1, v1}, Lcom/m5burner/app/UsbRawLink;->lines(ZZ)I

    move-result v0

    if-ltz v0, :cond_0

    .line 140
    invoke-static {v2, v3}, Lcom/m5burner/app/UsbRawLink;->pause(J)V

    return-void

    .line 139
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "USB \u590d\u4f4d\u91ca\u653e\u672a\u83b7\u786e\u8ba4"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 137
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "USB \u62d2\u7edd\u590d\u4f4d\u8bf7\u6c42"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public receive([BI)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    iget-object v0, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->in:Landroid/hardware/usb/UsbEndpoint;

    array-length v2, p1

    invoke-virtual {v0, v1, p1, v2, p2}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BII)I

    move-result p1

    const/4 p2, 0x0

    .line 158
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method public send([BI)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 146
    :goto_0
    array-length v0, p1

    if-ge v4, v0, :cond_1

    .line 147
    iget-object v1, p0, Lcom/m5burner/app/UsbRawLink;->connection:Landroid/hardware/usb/UsbDeviceConnection;

    iget-object v2, p0, Lcom/m5burner/app/UsbRawLink;->out:Landroid/hardware/usb/UsbEndpoint;

    array-length v0, p1

    sub-int v5, v0, v4

    move-object v3, p1

    move v6, p2

    invoke-virtual/range {v1 .. v6}, Landroid/hardware/usb/UsbDeviceConnection;->bulkTransfer(Landroid/hardware/usb/UsbEndpoint;[BIII)I

    move-result p1

    if-lez p1, :cond_0

    add-int/2addr v4, p1

    move-object p1, v3

    move p2, v6

    goto :goto_0

    .line 149
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "USB \u5199\u5165\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u6570\u636e\u7ebf\u548c OTG \u8fde\u63a5\u3002"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method
