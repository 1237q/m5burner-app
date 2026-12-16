.class Lcom/m5burner/app/UsbPortLink;
.super Ljava/lang/Object;
.source "UsbPortLink.java"

# interfaces
.implements Lcom/m5burner/app/Link;


# instance fields
.field private final port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;


# direct methods
.method constructor <init>(Lcom/hoho/android/usbserial/driver/UsbSerialDriver;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    invoke-interface {p1}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    iput-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    return-void
.end method

.method static deviceOf(Lcom/hoho/android/usbserial/driver/UsbSerialPort;)Landroid/hardware/usb/UsbDevice;
    .locals 0

    .line 90
    invoke-interface {p0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->getDriver()Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    move-result-object p0

    invoke-interface {p0}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object p0

    return-object p0
.end method

.method static unused()Ljava/util/EnumSet;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/EnumSet<",
            "*>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 84
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public enterBootloader(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    :try_start_0
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setDTR(Z)V

    .line 38
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    .line 39
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    const-wide/16 v2, 0x64

    .line 40
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 41
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setDTR(Z)V

    .line 42
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    const-wide/16 v1, 0x78

    .line 43
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    .line 44
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v0}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setDTR(Z)V

    const-wide/16 v0, 0x32

    .line 45
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 49
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u590d\u4f4d\u8bbe\u5907\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 47
    :catch_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method

.method open(Landroid/hardware/usb/UsbDeviceConnection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, p1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->open(Landroid/hardware/usb/UsbDeviceConnection;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 26
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/16 v0, 0x8

    const/4 v1, 0x1

    const v2, 0x1c200

    const/4 v3, 0x0

    invoke-interface {p1, v2, v0, v1, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setParameters(IIII)V

    .line 28
    :try_start_1
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setDTR(Z)V

    .line 29
    iget-object p1, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {p1, v3}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-void

    :catch_1
    move-exception p1

    .line 24
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u4e32\u53e3\u6253\u5f00\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public rebootIntoFirmware()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setDTR(Z)V

    .line 56
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    const-wide/16 v2, 0x64

    .line 58
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 60
    :try_start_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 61
    new-instance v2, Ljava/io/IOException;

    const-string v3, "\u8bbe\u5907\u590d\u4f4d\u88ab\u4e2d\u65ad"

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    :goto_0
    iget-object v2, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v2, v1}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->setRTS(Z)V

    .line 64
    throw v0
.end method

.method public receive([BI)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, p1, p2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->read([BI)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    const/4 p1, 0x0

    return p1
.end method

.method public send([BI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lcom/m5burner/app/UsbPortLink;->port:Lcom/hoho/android/usbserial/driver/UsbSerialPort;

    invoke-interface {v0, p1, p2}, Lcom/hoho/android/usbserial/driver/UsbSerialPort;->write([BI)V

    return-void
.end method
