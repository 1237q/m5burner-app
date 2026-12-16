.class final Lcom/m5burner/app/SerialMonitor;
.super Ljava/lang/Object;
.source "SerialMonitor.java"


# static fields
.field private static final LIMIT:I = 0x8000


# instance fields
.field private active:Z

.field private final deviceId:Ljava/lang/String;

.field private final link:Lcom/m5burner/app/Link;

.field private final manager:Landroid/hardware/usb/UsbManager;

.field private message:Ljava/lang/String;

.field private final pending:Ljava/lang/StringBuilder;

.field private volatile stopping:Z

.field private final worker:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$SlaDE3GBoihvEwbjj-eFRHJcK1s(Lcom/m5burner/app/SerialMonitor;)V
    .locals 0

    invoke-direct {p0}, Lcom/m5burner/app/SerialMonitor;->receive()V

    return-void
.end method

.method constructor <init>(Lcom/m5burner/app/Link;Landroid/hardware/usb/UsbManager;Ljava/lang/String;)V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/m5burner/app/SerialMonitor;->active:Z

    .line 23
    const-string v0, ""

    iput-object v0, p0, Lcom/m5burner/app/SerialMonitor;->message:Ljava/lang/String;

    .line 26
    iput-object p1, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    .line 27
    iput-object p2, p0, Lcom/m5burner/app/SerialMonitor;->manager:Landroid/hardware/usb/UsbManager;

    .line 28
    iput-object p3, p0, Lcom/m5burner/app/SerialMonitor;->deviceId:Ljava/lang/String;

    .line 29
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lcom/m5burner/app/SerialMonitor$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/m5burner/app/SerialMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/SerialMonitor;)V

    const-string p3, "usb-console"

    invoke-direct {p1, p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/m5burner/app/SerialMonitor;->worker:Ljava/lang/Thread;

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/SerialMonitor;)Z
    .locals 0

    .line 14
    iget-boolean p0, p0, Lcom/m5burner/app/SerialMonitor;->stopping:Z

    return p0
.end method

.method static synthetic access$100(Lcom/m5burner/app/SerialMonitor;)Lcom/m5burner/app/Link;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/SerialMonitor;)Ljava/lang/String;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/m5burner/app/SerialMonitor;->deviceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/m5burner/app/SerialMonitor;)Landroid/hardware/usb/UsbManager;
    .locals 0

    .line 14
    iget-object p0, p0, Lcom/m5burner/app/SerialMonitor;->manager:Landroid/hardware/usb/UsbManager;

    return-object p0
.end method

.method private receive()V
    .locals 7

    .line 64
    const-string v0, ""

    const/4 v1, 0x0

    .line 66
    :try_start_0
    new-instance v2, Lcom/m5burner/app/SerialMonitor$1;

    invoke-direct {v2, p0}, Lcom/m5burner/app/SerialMonitor$1;-><init>(Lcom/m5burner/app/SerialMonitor;)V

    .line 99
    new-instance v3, Ljava/io/InputStreamReader;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v2, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/16 v2, 0x1000

    .line 100
    :try_start_1
    new-array v2, v2, [C

    .line 102
    :goto_0
    iget-boolean v4, p0, Lcom/m5burner/app/SerialMonitor;->stopping:Z

    if-nez v4, :cond_1

    invoke-virtual {v3, v2}, Ljava/io/InputStreamReader;->read([C)I

    move-result v4

    if-ltz v4, :cond_1

    .line 103
    monitor-enter p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 104
    :try_start_2
    iget-object v5, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2, v1, v4}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    .line 105
    iget-object v4, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const v5, 0x8000

    if-le v4, v5, :cond_0

    iget-object v4, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-virtual {v4, v1, v6}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 106
    :cond_0
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 108
    :cond_1
    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStreamReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 112
    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    invoke-interface {v2}, Lcom/m5burner/app/Link;->close()V

    .line 113
    monitor-enter p0

    .line 114
    :try_start_5
    iput-object v0, p0, Lcom/m5burner/app/SerialMonitor;->message:Ljava/lang/String;

    .line 115
    iput-boolean v1, p0, Lcom/m5burner/app/SerialMonitor;->active:Z

    .line 116
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :catchall_2
    move-exception v2

    .line 99
    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStreamReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v3

    :try_start_7
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :catchall_4
    move-exception v2

    goto :goto_4

    :catch_0
    move-exception v2

    goto :goto_2

    :catch_1
    move-exception v2

    .line 110
    :goto_2
    :try_start_8
    iget-boolean v3, p0, Lcom/m5burner/app/SerialMonitor;->stopping:Z

    if-nez v3, :cond_3

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    const-string v0, "\u4e32\u53e3\u8bfb\u53d6\u5931\u8d25"

    goto :goto_3

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 112
    :cond_3
    :goto_3
    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    invoke-interface {v2}, Lcom/m5burner/app/Link;->close()V

    .line 113
    monitor-enter p0

    .line 114
    :try_start_9
    iput-object v0, p0, Lcom/m5burner/app/SerialMonitor;->message:Ljava/lang/String;

    .line 115
    iput-boolean v1, p0, Lcom/m5burner/app/SerialMonitor;->active:Z

    .line 116
    monitor-exit p0

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    throw v0

    .line 112
    :goto_4
    iget-object v3, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    invoke-interface {v3}, Lcom/m5burner/app/Link;->close()V

    .line 113
    monitor-enter p0

    .line 114
    :try_start_a
    iput-object v0, p0, Lcom/m5burner/app/SerialMonitor;->message:Ljava/lang/String;

    .line 115
    iput-boolean v1, p0, Lcom/m5burner/app/SerialMonitor;->active:Z

    .line 116
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 117
    throw v2

    :catchall_6
    move-exception v0

    .line 116
    :try_start_b
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    throw v0
.end method


# virtual methods
.method declared-synchronized drain()Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    monitor-enter p0

    .line 55
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 56
    const-string v1, "active"

    iget-boolean v2, p0, Lcom/m5burner/app/SerialMonitor;->active:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 57
    const-string v1, "text"

    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 58
    const-string v1, "message"

    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor;->message:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 59
    iget-object v1, p0, Lcom/m5burner/app/SerialMonitor;->pending:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method declared-synchronized isActive()Z
    .locals 1

    monitor-enter p0

    .line 46
    :try_start_0
    iget-boolean v0, p0, Lcom/m5burner/app/SerialMonitor;->active:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method sendProbe()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-boolean v0, p0, Lcom/m5burner/app/SerialMonitor;->stopping:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/m5burner/app/SerialMonitor;->isActive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/m5burner/app/SerialMonitor;->link:Lcom/m5burner/app/Link;

    const/4 v1, 0x1

    new-array v1, v1, [B

    const/16 v2, 0xa

    const/4 v3, 0x0

    aput-byte v2, v1, v3

    const/16 v2, 0x1f4

    invoke-interface {v0, v1, v2}, Lcom/m5burner/app/Link;->send([BI)V

    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u4e32\u53e3\u672a\u8fde\u63a5"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method start()V
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/m5burner/app/SerialMonitor;->worker:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/m5burner/app/SerialMonitor;->stopping:Z

    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/SerialMonitor;->worker:Ljava/lang/Thread;

    const-wide/16 v1, 0x2ee

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 41
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    return-void
.end method
