.class public Lcom/m5burner/app/Bridge;
.super Ljava/lang/Object;
.source "Bridge.java"


# instance fields
.field private final activity:Lcom/m5burner/app/MainActivity;

.field private final cacheDir:Ljava/io/File;

.field private final firmwareDir:Ljava/io/File;

.field private final firmwareNotes:Landroid/content/SharedPreferences;

.field private final flashLock:Ljava/lang/Object;

.field private flasher:Lcom/m5burner/app/EspFlasher;

.field private monitor:Lcom/m5burner/app/SerialMonitor;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/m5burner/app/MainActivity;Landroid/webkit/WebView;)V
    .locals 3

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    .line 43
    iput-object p1, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    .line 44
    iput-object p2, p0, Lcom/m5burner/app/Bridge;->web:Landroid/webkit/WebView;

    .line 45
    new-instance p2, Ljava/io/File;

    invoke-virtual {p1}, Lcom/m5burner/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "api-cache"

    invoke-direct {p2, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/m5burner/app/Bridge;->cacheDir:Ljava/io/File;

    .line 46
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/m5burner/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "firmware"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    .line 47
    const-string v1, "firmware-notes"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Lcom/m5burner/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/Bridge;->firmwareNotes:Landroid/content/SharedPreferences;

    .line 48
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 49
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 51
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_1

    .line 52
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->emitFlash(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/m5burner/app/Bridge;)Ljava/lang/Object;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic access$202(Lcom/m5burner/app/Bridge;Lcom/m5burner/app/EspFlasher;)Lcom/m5burner/app/EspFlasher;
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/m5burner/app/Bridge;->flasher:Lcom/m5burner/app/EspFlasher;

    return-object p1
.end method

.method private cacheFile(Ljava/lang/String;)Ljava/io/File;
    .locals 7

    .line 696
    :try_start_0
    const-string v0, "MD5"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 697
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p1

    .line 698
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 699
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, p1, v3

    .line 700
    const-string v5, "%02x"

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v2

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 702
    :cond_0
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->cacheDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private deliver(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 653
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__nativeResolve && window.__nativeResolve("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 654
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 655
    iget-object p2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda23;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private deliverError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 659
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__nativeReject && window.__nativeReject("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 660
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 661
    iget-object p2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda11;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dirSize(Ljava/io/File;)J
    .locals 6

    const-wide/16 v0, 0x0

    if-eqz p1, :cond_3

    .line 211
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 214
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_1

    return-wide v0

    .line 219
    :cond_1
    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p1, v3

    .line 220
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-direct {p0, v4}, Lcom/m5burner/app/Bridge;->dirSize(Ljava/io/File;)J

    move-result-wide v4

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    :goto_1
    add-long/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-wide v0
.end method

.method private emitFlash(Ljava/lang/String;)V
    .locals 2

    .line 648
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__flashEvent && window.__flashEvent("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 649
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda18;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private findUsbDevice(Ljava/lang/String;)Lcom/m5burner/app/UsbDevices$Entry;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 476
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v0

    invoke-static {v0}, Lcom/m5burner/app/UsbDevices;->list(Landroid/hardware/usb/UsbManager;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/m5burner/app/UsbDevices$Entry;

    .line 477
    iget-object v2, v1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v2}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 481
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u672a\u627e\u5230\u8be5 USB \u8bbe\u5907\uff0c\u8bf7\u91cd\u65b0\u63d2\u62d4\u540e\u5237\u65b0"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 672
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2ee0

    .line 673
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 674
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 675
    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 676
    const-string v0, "Accept"

    const-string v1, "application/json"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 677
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 14) M5BurnerApp/2.0"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 678
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_1

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_1

    .line 682
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 683
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    .line 684
    new-array v2, v2, [B

    .line 686
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    .line 687
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 689
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 690
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 691
    const-string p1, "UTF-8"

    invoke-virtual {v1, p1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 680
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private isAllowedApi(Ljava/lang/String;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 668
    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "https://burner.m5stack.com/api/v1/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const-string v0, "https://your-server.example.com/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$localFwList$14(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 298
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private openAndFlash(Lcom/m5burner/app/UsbDevices$Entry;Ljava/io/File;Z)V
    .locals 3

    const-string v0, "{\"type\":\"error\",\"message\":"

    .line 574
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    monitor-enter v1

    .line 575
    :try_start_0
    iget-object v2, p0, Lcom/m5burner/app/Bridge;->flasher:Lcom/m5burner/app/EspFlasher;

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/m5burner/app/SerialMonitor;->isActive()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    goto :goto_1

    .line 581
    :cond_0
    :try_start_1
    iget-object v2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v2}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/m5burner/app/UsbDevices;->open(Landroid/hardware/usb/UsbManager;Lcom/m5burner/app/UsbDevices$Entry;)Lcom/m5burner/app/Link;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 587
    :try_start_2
    new-instance v0, Lcom/m5burner/app/EspFlasher;

    new-instance v2, Lcom/m5burner/app/Bridge$1;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Bridge$1;-><init>(Lcom/m5burner/app/Bridge;)V

    invoke-direct {v0, p1, p2, v2, p3}, Lcom/m5burner/app/EspFlasher;-><init>(Lcom/m5burner/app/Link;Ljava/io/File;Lcom/m5burner/app/EspFlasher$Listener;Z)V

    .line 613
    iput-object v0, p0, Lcom/m5burner/app/Bridge;->flasher:Lcom/m5burner/app/EspFlasher;

    .line 614
    const-string p1, "{\"type\":\"start\",\"message\":\"\u5f00\u59cb\u70e7\u5f55\"}"

    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->emitFlash(Ljava/lang/String;)V

    .line 615
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 616
    monitor-exit v1

    return-void

    :catch_0
    move-exception p1

    .line 583
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 584
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_1

    const-string p1, "\u6253\u5f00 USB \u5931\u8d25"

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 583
    :goto_0
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->emitFlash(Ljava/lang/String;)V

    .line 585
    monitor-exit v1

    return-void

    .line 576
    :cond_2
    :goto_1
    const-string p1, "{\"type\":\"error\",\"message\":\"USB \u4e32\u53e3\u6b63\u5728\u4f7f\u7528\uff0c\u8bf7\u5148\u505c\u6b62\u8c03\u8bd5\u6216\u70e7\u5f55\"}"

    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->emitFlash(Ljava/lang/String;)V

    .line 577
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    .line 616
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method private readCache(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 709
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->cacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 710
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x14

    cmp-long v5, v1, v3

    if-gez v5, :cond_0

    goto :goto_1

    .line 714
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 715
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    .line 716
    new-array v2, v2, [B

    .line 718
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_1

    const/4 v4, 0x0

    .line 719
    invoke-virtual {p1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 721
    :cond_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 722
    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method private readMeta(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 3

    .line 435
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 436
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    .line 439
    :cond_0
    invoke-direct {p0, v0}, Lcom/m5burner/app/Bridge;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 444
    :cond_1
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    return-object v1
.end method

.method private readTextFile(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 420
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 421
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 422
    new-array v1, v1, [B

    .line 424
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 425
    invoke-virtual {p1, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 427
    :cond_0
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 428
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private writeCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 729
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->cacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 734
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 735
    const-string p1, "UTF-8"

    invoke-virtual {p2, p1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 736
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method


# virtual methods
.method public about()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/AboutActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public captchaStart(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 229
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 247
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public captchaVerify(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 252
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1, p3}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 264
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public clearCache()V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 187
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->cacheDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 189
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 190
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    const-string v1, "\u7f13\u5b58\u5df2\u6e05\u7406"

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method public confirm(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 78
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public copyText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 60
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p2, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda24;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public download(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 270
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda9;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda9;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 281
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public editLocalFwNote(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 354
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p1, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda25;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public exportFirmwareZip()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 288
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda13;

    invoke-direct {v1, v0}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda13;-><init>(Lcom/m5burner/app/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public flash(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 559
    :try_start_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->findUsbDevice(Ljava/lang/String;)Lcom/m5burner/app/UsbDevices$Entry;

    move-result-object p1

    .line 560
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 561
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-eqz p2, :cond_1

    .line 564
    iget-object p2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {p2}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object p2

    iget-object v1, p1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {p2, v1}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 567
    invoke-direct {p0, p1, v0, p3}, Lcom/m5burner/app/Bridge;->openAndFlash(Lcom/m5burner/app/UsbDevices$Entry;Ljava/io/File;Z)V

    return-void

    .line 565
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u672a\u6388\u4e88 USB \u8bbf\u95ee\u6743\u9650"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 562
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u56fa\u4ef6\u6587\u4ef6\u4e0d\u5b58\u5728\u6216\u4e3a\u7a7a"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 569
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "{\"type\":\"error\",\"message\":"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->emitFlash(Ljava/lang/String;)V

    return-void
.end method

.method public flashAbort()V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 621
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->flasher:Lcom/m5burner/app/EspFlasher;

    if-eqz v0, :cond_0

    .line 623
    invoke-virtual {v0}, Lcom/m5burner/app/EspFlasher;->abort()V

    :cond_0
    return-void
.end method

.method public get(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 115
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->isAllowedApi(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 116
    const-string p1, "URL \u4e0d\u5728\u5141\u8bb8\u8303\u56f4"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 119
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda21;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 132
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getCache(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 106
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->readCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 110
    :cond_0
    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public inspectFile(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 631
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 632
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 635
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 636
    const-string v1, "path"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 637
    const-string v1, "name"

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 638
    const-string v1, "size"

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 639
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 633
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 641
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$captchaStart$11$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 231
    const-string v0, "targetCount"

    const-string v1, "instruction"

    const-string v2, "height"

    const-string v3, "width"

    const-string v4, "captchaImage"

    const-string v5, "captchaToken"

    :try_start_0
    invoke-static {p1, p2}, Lcom/m5burner/app/M5Api;->requestCaptcha(Ljava/lang/String;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 235
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 236
    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 237
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/16 v4, 0x208

    .line 238
    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const/16 v3, 0x12c

    .line 239
    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 240
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v1, 0x0

    .line 241
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 242
    const-string v0, "expiresIn"

    const-string v1, "expiresInSeconds"

    const/16 v2, 0x78

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 243
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 233
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\u9a8c\u8bc1\u7801\u83b7\u53d6\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 245
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$captchaVerify$12$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 254
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 255
    invoke-static {p2, v0}, Lcom/m5burner/app/M5Api;->verifyCaptcha(Ljava/lang/String;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 259
    new-instance p2, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 257
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\u9a8c\u8bc1\u7801\u6821\u9a8c\u5931\u8d25"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 262
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$confirm$1$com-m5burner-app-Bridge([ZLjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p3, 0x0

    const/4 p4, 0x1

    .line 88
    aput-boolean p4, p1, p3

    .line 89
    const-string p1, "{\"ok\":true}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$confirm$2$com-m5burner-app-Bridge([ZLjava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p3, 0x0

    const/4 p4, 0x1

    .line 92
    aput-boolean p4, p1, p3

    .line 93
    const-string p1, "{\"ok\":false}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$confirm$3$com-m5burner-app-Bridge([ZLjava/lang/String;Landroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p3, 0x0

    .line 96
    aget-boolean p1, p1, p3

    if-nez p1, :cond_0

    const-string p1, "{\"ok\":false}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$confirm$4$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 79
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/MainActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 80
    const-string p2, "{\"ok\":false}"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 83
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 84
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v2, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 86
    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 87
    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, v1, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda14;-><init>(Lcom/m5burner/app/Bridge;[ZLjava/lang/String;)V

    const-string v2, "\u5220\u9664"

    invoke-virtual {p2, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 91
    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0, v1, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda15;-><init>(Lcom/m5burner/app/Bridge;[ZLjava/lang/String;)V

    const-string v2, "\u53d6\u6d88"

    invoke-virtual {p2, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 95
    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, v1, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda16;-><init>(Lcom/m5burner/app/Bridge;[ZLjava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 98
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$copyText$0$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 62
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    const-string v1, "clipboard"

    .line 63
    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    .line 65
    const-string p2, "\u65e0\u6cd5\u8bbf\u95ee\u526a\u8d34\u677f"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 68
    :cond_0
    const-string v1, "M5Burner"

    invoke-static {v1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 69
    const-string p2, "{\"ok\":true}"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 71
    :catch_0
    const-string p2, "\u65e0\u6cd5\u5199\u5165\u526a\u8d34\u677f"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$deliver$25$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 2

    .line 655
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$deliverError$26$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 2

    .line 661
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$download$13$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 272
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/m5burner/app/M5Api;->downloadFirmware(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 273
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 274
    const-string p3, "path"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 275
    const-string p3, "name"

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 276
    const-string p3, "size"

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p2, p3, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 277
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p5, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 279
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p5, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editLocalFwNote$17$com-m5burner-app-Bridge(Ljava/io/File;Ljava/lang/String;Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 381
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_0

    .line 382
    const-string p1, "\u56fa\u4ef6\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 385
    :cond_0
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 386
    iget-object p3, p0, Lcom/m5burner/app/Bridge;->firmwareNotes:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 387
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p5

    if-eqz p5, :cond_1

    invoke-interface {p3, p4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    .line 388
    :cond_1
    invoke-interface {p3, p4, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 389
    :goto_0
    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 390
    const-string p1, "{\"ok\":true}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editLocalFwNote$18$com-m5burner-app-Bridge(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 392
    const-string p2, "{\"ok\":false}"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editLocalFwNote$19$com-m5burner-app-Bridge(Ljava/lang/String;Landroid/content/DialogInterface;)V
    .locals 0

    .line 393
    const-string p2, "{\"ok\":false}"

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editLocalFwNote$20$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 355
    new-instance v2, Ljava/io/File;

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-direct {v2, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/MainActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 361
    :cond_0
    new-instance v4, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-direct {v4, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 362
    const-string v0, "\u4f8b\u5982\uff1a\u5236\u51b7\u53ef\u7528\uff0c\u5236\u70ed\u5f85\u6d4b"

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v0, 0x20001

    .line 363
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setInputType(I)V

    const/4 v0, 0x1

    .line 365
    new-array v0, v0, [Landroid/text/InputFilter;

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0xc8

    invoke-direct {v1, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 366
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareNotes:Landroid/content/SharedPreferences;

    const-string v1, ""

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 367
    invoke-virtual {v4}, Landroid/widget/EditText;->length()I

    move-result v0

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setSelection(I)V

    const/4 v0, 0x2

    .line 368
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v0, 0x5

    .line 369
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 371
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 372
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v1}, Lcom/m5burner/app/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41c00000    # 24.0f

    mul-float v1, v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 373
    invoke-virtual {v0, v1, v3, v1, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 374
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v1, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u56fa\u4ef6\u5907\u6ce8"

    .line 377
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 378
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 379
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;

    move-object v1, p0

    move-object v5, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;-><init>(Lcom/m5burner/app/Bridge;Ljava/io/File;Ljava/lang/String;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 380
    const-string p1, "\u4fdd\u5b58"

    invoke-virtual {v6, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, v3}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda7;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    .line 392
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0, v3}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda8;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    .line 393
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 394
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_1
    :goto_0
    move-object v1, p0

    move-object v3, p2

    .line 357
    const-string p1, "\u56fa\u4ef6\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-direct {p0, v3, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$emitFlash$24$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 2

    .line 649
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void
.end method

.method synthetic lambda$get$5$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 121
    :try_start_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 122
    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->writeCache(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0, p2, v0}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 125
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->readCache(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 127
    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 129
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, "\u7f51\u7edc\u8fde\u63a5\u5931\u8d25"

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method synthetic lambda$localFwDelete$21$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 402
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 403
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 404
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u5220\u9664\u56fa\u4ef6\u6587\u4ef6"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 406
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->firmwareNotes:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 407
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 408
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 409
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 411
    :cond_2
    const-string p1, "{\"ok\":true}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 413
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$localFwList$15$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 14

    .line 295
    const-string v0, "firmwareId"

    const-string v1, "author"

    const-string v2, "cover"

    const-string v3, "version"

    const-string v4, ""

    :try_start_0
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 296
    iget-object v6, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 298
    new-instance v7, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda17;

    invoke-direct {v7}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda17;-><init>()V

    invoke-static {v6, v7}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 299
    array-length v7, v6

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_3

    aget-object v9, v6, v8

    .line 300
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_2

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v10

    const-string v11, ".bin"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    goto/16 :goto_2

    .line 303
    :cond_0
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    .line 304
    const-string v11, "file"

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 305
    const-string v11, "path"

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 306
    const-string v11, "size"

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    invoke-virtual {v10, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 307
    const-string v11, "note"

    iget-object v12, p0, Lcom/m5burner/app/Bridge;->firmwareNotes:Landroid/content/SharedPreferences;

    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 308
    const-string v11, "time"

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v12

    invoke-virtual {v10, v11, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 309
    invoke-direct {p0, v9}, Lcom/m5burner/app/Bridge;->readMeta(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 310
    const-string v12, "source"

    const-string v13, "name"

    if-eqz v11, :cond_1

    .line 311
    :try_start_1
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v11, v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 312
    invoke-virtual {v11, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v3, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 313
    invoke-virtual {v11, v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v2, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 314
    invoke-virtual {v11, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v1, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 315
    invoke-virtual {v11, v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v0, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 316
    const-string v9, "download"

    invoke-virtual {v11, v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_1

    .line 318
    :cond_1
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v11, "(?i)\\.bin$"

    invoke-virtual {v9, v11, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v13, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 319
    const-string v9, "local"

    invoke-virtual {v10, v12, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 321
    :goto_1
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 324
    :cond_3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 325
    const-string v1, "files"

    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 326
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 328
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$localFwMeta$16$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 337
    :try_start_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 338
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 341
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 342
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    if-nez p2, :cond_0

    .line 343
    const-string p2, "{}"

    :cond_0
    const-string v0, "UTF-8"

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 344
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 345
    const-string p1, "{\"ok\":true}"

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 339
    :cond_1
    new-instance p1, Ljava/lang/Exception;

    const-string p2, "\u56fa\u4ef6\u6587\u4ef6\u4e0d\u5b58\u5728"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception p1

    .line 347
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pickFile$8$com-m5burner-app-Bridge()V
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/MainActivity;->pickBinFile()V

    return-void
.end method

.method synthetic lambda$setTheme$9$com-m5burner-app-Bridge(Z)V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0, p1}, Lcom/m5burner/app/MainActivity;->applyTheme(Z)V

    return-void
.end method

.method synthetic lambda$simulateFirmware$7$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 3

    .line 154
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    const-class v2, Lcom/m5burner/app/WebActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 155
    const-string v1, "url"

    const-string v2, "https://espressif.github.io/esp-emulator/"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 156
    const-string v1, "firmwarePath"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 157
    iget-object p1, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {p1, v0}, Lcom/m5burner/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$storageStats$10$com-m5burner-app-Bridge(Ljava/lang/String;)V
    .locals 4

    .line 200
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 201
    const-string v1, "cache"

    iget-object v2, p0, Lcom/m5burner/app/Bridge;->cacheDir:Ljava/io/File;

    invoke-direct {p0, v2}, Lcom/m5burner/app/Bridge;->dirSize(Ljava/io/File;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 202
    const-string v1, "firmware"

    iget-object v2, p0, Lcom/m5burner/app/Bridge;->firmwareDir:Ljava/io/File;

    invoke-direct {p0, v2}, Lcom/m5burner/app/Bridge;->dirSize(Ljava/io/File;)J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 203
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 205
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$translate$6$com-m5burner-app-Bridge(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 140
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 141
    invoke-static {v0}, Lcom/m5burner/app/Translator;->translate(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move-result-object p1

    .line 142
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 143
    const-string v1, "list"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 144
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 146
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "\u7ffb\u8bd1\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$usbPermission$22$com-m5burner-app-Bridge(Ljava/lang/String;Z)V
    .locals 2

    .line 494
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{\"granted\":"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p2, "}"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$usbPermission$23$com-m5burner-app-Bridge(Lcom/m5burner/app/UsbDevices$Entry;Ljava/lang/String;)V
    .locals 2

    .line 494
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    iget-object p1, p1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, p1, v1}, Lcom/m5burner/app/MainActivity;->requestUsbPermission(Landroid/hardware/usb/UsbDevice;Lcom/m5burner/app/MainActivity$PermissionCallback;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 497
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public localFwDelete(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 400
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda19;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 415
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public localFwList(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 293
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda22;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 330
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public localFwMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 335
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda26;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 349
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public monitorProbe(Ljava/lang/String;)V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 528
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 529
    :try_start_1
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    if-eqz v1, :cond_0

    .line 530
    invoke-virtual {v1}, Lcom/m5burner/app/SerialMonitor;->sendProbe()V

    .line 531
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 532
    :try_start_2
    const-string v0, "{\"ok\":true}"

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    .line 529
    :cond_0
    :try_start_3
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u4e32\u53e3\u672a\u8fde\u63a5"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v1

    .line 531
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    .line 534
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public monitorRead(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 541
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 542
    :try_start_1
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    if-nez v1, :cond_0

    const-string v1, "{\"active\":false}"

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/m5burner/app/SerialMonitor;->drain()Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {p0, p1, v1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 545
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public monitorStart(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 508
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 509
    :try_start_1
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->flasher:Lcom/m5burner/app/EspFlasher;

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/m5burner/app/SerialMonitor;->isActive()Z

    move-result v1

    if-nez v1, :cond_2

    .line 512
    :cond_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->findUsbDevice(Ljava/lang/String;)Lcom/m5burner/app/UsbDevices$Entry;

    move-result-object v1

    .line 513
    iget-object v2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v2}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v2

    .line 514
    iget-object v3, v1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v2, v3}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 515
    invoke-static {v2, v1}, Lcom/m5burner/app/UsbDevices;->open(Landroid/hardware/usb/UsbManager;Lcom/m5burner/app/UsbDevices$Entry;)Lcom/m5burner/app/Link;

    move-result-object v1

    .line 516
    new-instance v3, Lcom/m5burner/app/SerialMonitor;

    invoke-direct {v3, v1, v2, p1}, Lcom/m5burner/app/SerialMonitor;-><init>(Lcom/m5burner/app/Link;Landroid/hardware/usb/UsbManager;Ljava/lang/String;)V

    iput-object v3, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    .line 517
    invoke-virtual {v3}, Lcom/m5burner/app/SerialMonitor;->start()V

    .line 518
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 519
    :try_start_2
    const-string p1, "{\"ok\":true}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-void

    .line 514
    :cond_1
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string v1, "\u8bf7\u5148\u6388\u4e88 USB \u6743\u9650"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 510
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string v1, "USB \u4e32\u53e3\u6b63\u5728\u4f7f\u7528"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 518
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 521
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public monitorStop()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 551
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->flashLock:Ljava/lang/Object;

    monitor-enter v0

    .line 552
    :try_start_0
    iget-object v1, p0, Lcom/m5burner/app/Bridge;->monitor:Lcom/m5burner/app/SerialMonitor;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/m5burner/app/SerialMonitor;->stop()V

    .line 553
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public myServer()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/ServerActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public openExternal(Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-eqz p1, :ret

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :ret

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    iget-object v1, p0, Lcom/m5burner/app/Bridge;->web:Landroid/webkit/WebView;

    new-instance v2, Lcom/m5burner/app/ExtOpen;

    invoke-direct {v2, v0, p1, v1}, Lcom/m5burner/app/ExtOpen;-><init>(Landroid/app/Activity;Ljava/lang/String;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v2}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :ret
    return-void
.end method

.method public open(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 166
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/m5burner/app/MainActivity;->openInternal(Ljava/lang/String;)V

    return-void
.end method

.method public pickFile()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 171
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda12;-><init>(Lcom/m5burner/app/Bridge;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public privacyAccept()V
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "my-server"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "privacy_ok"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public setTheme(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 181
    const-string v0, "dark"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 182
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;-><init>(Lcom/m5burner/app/Bridge;Z)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public simulateFirmware(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 153
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public storageStats(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 198
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 207
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 1
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    invoke-virtual {v0, p1}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method public translate(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 138
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda27;-><init>(Lcom/m5burner/app/Bridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 148
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public usbList(Ljava/lang/String;)V
    .locals 9
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 453
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 454
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 455
    iget-object v2, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v2}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v2

    invoke-static {v2}, Lcom/m5burner/app/UsbDevices;->list(Landroid/hardware/usb/UsbManager;)Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    .line 456
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 457
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/m5burner/app/UsbDevices$Entry;

    .line 458
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 459
    const-string v6, "index"

    invoke-virtual {v5, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 460
    const-string v6, "id"

    iget-object v7, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 461
    const-string v6, "name"

    iget-object v7, v4, Lcom/m5burner/app/UsbDevices$Entry;->label:Ljava/lang/String;

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 462
    const-string v6, "vendorId"

    iget-object v7, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getVendorId()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 463
    const-string v6, "productId"

    iget-object v7, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7}, Landroid/hardware/usb/UsbDevice;->getProductId()I

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 464
    const-string v6, "permission"

    iget-object v7, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v7}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v7

    iget-object v8, v4, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v7, v8}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v7

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 465
    const-string v6, "native"

    const-string v7, "raw"

    iget-object v4, v4, Lcom/m5burner/app/UsbDevices$Entry;->kind:Ljava/lang/String;

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 466
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 468
    :cond_0
    const-string v2, "devices"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 469
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 471
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public usbPermission(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 487
    :try_start_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/Bridge;->findUsbDevice(Ljava/lang/String;)Lcom/m5burner/app/UsbDevices$Entry;

    move-result-object p1

    .line 488
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/MainActivity;->getUsbManager()Landroid/hardware/usb/UsbManager;

    move-result-object v0

    iget-object v1, p1, Lcom/m5burner/app/UsbDevices$Entry;->device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v0, v1}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 489
    const-string p1, "{\"granted\":true}"

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliver(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 492
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    new-instance v1, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1, p2}, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda20;-><init>(Lcom/m5burner/app/Bridge;Lcom/m5burner/app/UsbDevices$Entry;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 501
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/m5burner/app/Bridge;->deliverError(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setSimConfig(Ljava/lang/String;)V
    .locals 2

    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    invoke-static {v0, p1}, Lcom/m5burner/app/diag/M5SimCfg;->save(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public did()Ljava/lang/String;
    .locals 3
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    iget-object v0, p0, Lcom/m5burner/app/Bridge;->activity:Lcom/m5burner/app/MainActivity;

    const-string v1, "my-server"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/m5burner/app/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0

    const-string v1, "did"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method
