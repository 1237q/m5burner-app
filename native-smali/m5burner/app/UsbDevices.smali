.class Lcom/m5burner/app/UsbDevices;
.super Ljava/lang/Object;
.source "UsbDevices.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/m5burner/app/UsbDevices$Entry;
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static describe(Landroid/hardware/usb/UsbDevice;)Ljava/lang/String;
    .locals 3

    .line 111
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getProductName()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 115
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 116
    :cond_0
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    const-string p0, "USB \u8bbe\u5907 %04X:%04X"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method private static hasCdcInterface(Landroid/hardware/usb/UsbDevice;)Z
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 82
    :goto_0
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDevice;->getInterfaceCount()I

    move-result v2

    if-ge v1, v2, :cond_5

    .line 83
    invoke-virtual {p0, v1}, Landroid/hardware/usb/UsbDevice;->getInterface(I)Landroid/hardware/usb/UsbInterface;

    move-result-object v2

    .line 84
    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getInterfaceClass()I

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_0

    goto :goto_3

    :cond_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 90
    :goto_1
    invoke-virtual {v2}, Landroid/hardware/usb/UsbInterface;->getEndpointCount()I

    move-result v7

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-ge v3, v7, :cond_3

    .line 91
    invoke-virtual {v2, v3}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v7

    invoke-virtual {v7}, Landroid/hardware/usb/UsbEndpoint;->getType()I

    move-result v7

    if-eq v7, v8, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 95
    invoke-virtual {v2, v3}, Landroid/hardware/usb/UsbInterface;->getEndpoint(I)Landroid/hardware/usb/UsbEndpoint;

    move-result-object v7

    invoke-virtual {v7}, Landroid/hardware/usb/UsbEndpoint;->getDirection()I

    move-result v7

    const/16 v8, 0x80

    if-ne v7, v8, :cond_2

    const/4 v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v6, 0x1

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    if-ne v4, v8, :cond_4

    if-eqz v5, :cond_4

    if-eqz v6, :cond_4

    return v9

    :cond_4
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return v0
.end method

.method static list(Landroid/hardware/usb/UsbManager;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/hardware/usb/UsbManager;",
            ")",
            "Ljava/util/List<",
            "Lcom/m5burner/app/UsbDevices$Entry;",
            ">;"
        }
    .end annotation

    .line 27
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 31
    invoke-virtual {p0}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/usb/UsbDevice;

    .line 32
    invoke-static {v3}, Lcom/m5burner/app/UsbDevices;->hasCdcInterface(Landroid/hardware/usb/UsbDevice;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 33
    new-instance v4, Lcom/m5burner/app/UsbDevices$Entry;

    invoke-direct {v4}, Lcom/m5burner/app/UsbDevices$Entry;-><init>()V

    .line 34
    const-string v5, "raw"

    iput-object v5, v4, Lcom/m5burner/app/UsbDevices$Entry;->kind:Ljava/lang/String;

    .line 35
    iput-object v3, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    .line 36
    invoke-static {v3}, Lcom/m5burner/app/UsbDevices;->describe(Landroid/hardware/usb/UsbDevice;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/m5burner/app/UsbDevices$Entry;->label:Ljava/lang/String;

    .line 37
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    invoke-virtual {v3}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 44
    :cond_1
    :try_start_0
    invoke-static {}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->getDefaultProber()Lcom/hoho/android/usbserial/driver/UsbSerialProber;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/hoho/android/usbserial/driver/UsbSerialProber;->findAllDrivers(Landroid/hardware/usb/UsbManager;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    .line 45
    invoke-interface {v2}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getDevice()Landroid/hardware/usb/UsbDevice;

    move-result-object v3

    .line 46
    invoke-virtual {v3}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    .line 49
    :cond_2
    invoke-interface {v2}, Lcom/hoho/android/usbserial/driver/UsbSerialDriver;->getPorts()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 52
    :cond_3
    new-instance v4, Lcom/m5burner/app/UsbDevices$Entry;

    invoke-direct {v4}, Lcom/m5burner/app/UsbDevices$Entry;-><init>()V

    .line 53
    const-string v5, "serial"

    iput-object v5, v4, Lcom/m5burner/app/UsbDevices$Entry;->kind:Ljava/lang/String;

    .line 54
    iput-object v3, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    .line 55
    iput-object v2, v4, Lcom/m5burner/app/UsbDevices$Entry;->driver:Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    .line 56
    invoke-static {v3}, Lcom/m5burner/app/UsbDevices;->describe(Landroid/hardware/usb/UsbDevice;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/m5burner/app/UsbDevices$Entry;->label:Ljava/lang/String;

    .line 57
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_4
    return-object v0
.end method

.method static open(Landroid/hardware/usb/UsbManager;Lcom/m5burner/app/UsbDevices$Entry;)Lcom/m5burner/app/Link;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    const-string v0, "raw"

    iget-object v1, p1, Lcom/m5burner/app/UsbDevices$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 66
    new-instance v0, Lcom/m5burner/app/UsbRawLink;

    iget-object p1, p1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/UsbRawLink;-><init>(Landroid/hardware/usb/UsbManager;Landroid/hardware/usb/UsbDevice;)V

    return-object v0

    .line 68
    :cond_0
    new-instance v0, Lcom/m5burner/app/UsbPortLink;

    iget-object v1, p1, Lcom/m5burner/app/UsbDevices$Entry;->driver:Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

    invoke-direct {v0, v1}, Lcom/m5burner/app/UsbPortLink;-><init>(Lcom/hoho/android/usbserial/driver/UsbSerialDriver;)V

    .line 69
    iget-object p1, p1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {p0, p1}, Landroid/hardware/usb/UsbManager;->openDevice(Landroid/hardware/usb/UsbDevice;)Landroid/hardware/usb/UsbDeviceConnection;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 72
    :try_start_0
    invoke-virtual {v0, p0}, Lcom/m5burner/app/UsbPortLink;->open(Landroid/hardware/usb/UsbDeviceConnection;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 75
    :goto_0
    invoke-virtual {v0}, Lcom/m5burner/app/UsbPortLink;->close()V

    .line 76
    invoke-virtual {p0}, Landroid/hardware/usb/UsbDeviceConnection;->close()V

    .line 77
    throw p1

    .line 70
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u65e0\u6cd5\u6253\u5f00 USB \u4e32\u53e3"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
