.class Lcom/m5burner/app/SerialMonitor$1;
.super Ljava/io/InputStream;
.source "SerialMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/SerialMonitor;->receive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final buffer:[B

.field private position:I

.field private remaining:I

.field final synthetic this$0:Lcom/m5burner/app/SerialMonitor;


# direct methods
.method constructor <init>(Lcom/m5burner/app/SerialMonitor;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/m5burner/app/SerialMonitor$1;->this$0:Lcom/m5burner/app/SerialMonitor;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/16 p1, 0x1000

    .line 67
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/m5burner/app/SerialMonitor$1;->buffer:[B

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 71
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 72
    invoke-virtual {p0, v1, v2, v0}, Lcom/m5burner/app/SerialMonitor$1;->read([BII)I

    move-result v0

    if-gez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    .line 78
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/m5burner/app/SerialMonitor$1;->this$0:Lcom/m5burner/app/SerialMonitor;

    invoke-static {v1}, Lcom/m5burner/app/SerialMonitor;->access$000(Lcom/m5burner/app/SerialMonitor;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 79
    iget v1, p0, Lcom/m5burner/app/SerialMonitor$1;->remaining:I

    if-lez v1, :cond_1

    .line 80
    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 81
    iget-object v0, p0, Lcom/m5burner/app/SerialMonitor$1;->buffer:[B

    iget v1, p0, Lcom/m5burner/app/SerialMonitor$1;->position:I

    invoke-static {v0, v1, p1, p2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 82
    iget p1, p0, Lcom/m5burner/app/SerialMonitor$1;->remaining:I

    sub-int/2addr p1, p3

    iput p1, p0, Lcom/m5burner/app/SerialMonitor$1;->remaining:I

    .line 83
    iget p1, p0, Lcom/m5burner/app/SerialMonitor$1;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/m5burner/app/SerialMonitor$1;->position:I

    return p3

    .line 86
    :cond_1
    iget-object v1, p0, Lcom/m5burner/app/SerialMonitor$1;->this$0:Lcom/m5burner/app/SerialMonitor;

    invoke-static {v1}, Lcom/m5burner/app/SerialMonitor;->access$100(Lcom/m5burner/app/SerialMonitor;)Lcom/m5burner/app/Link;

    move-result-object v1

    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor$1;->buffer:[B

    const/16 v3, 0xc8

    invoke-interface {v1, v2, v3}, Lcom/m5burner/app/Link;->receive([BI)I

    move-result v1

    iput v1, p0, Lcom/m5burner/app/SerialMonitor$1;->remaining:I

    .line 87
    iput v0, p0, Lcom/m5burner/app/SerialMonitor$1;->position:I

    if-lez v1, :cond_2

    goto :goto_0

    .line 89
    :cond_2
    iget-object v1, p0, Lcom/m5burner/app/SerialMonitor$1;->this$0:Lcom/m5burner/app/SerialMonitor;

    invoke-static {v1}, Lcom/m5burner/app/SerialMonitor;->access$300(Lcom/m5burner/app/SerialMonitor;)Landroid/hardware/usb/UsbManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/hardware/usb/UsbManager;->getDeviceList()Ljava/util/HashMap;

    move-result-object v1

    iget-object v2, p0, Lcom/m5burner/app/SerialMonitor$1;->this$0:Lcom/m5burner/app/SerialMonitor;

    invoke-static {v2}, Lcom/m5burner/app/SerialMonitor;->access$200(Lcom/m5burner/app/SerialMonitor;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 90
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "USB \u8bbe\u5907\u5df2\u65ad\u5f00"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    const/4 p1, -0x1

    return p1
.end method
