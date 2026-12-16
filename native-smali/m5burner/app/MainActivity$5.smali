.class Lcom/m5burner/app/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/MainActivity;->requestUsbPermission(Landroid/hardware/usb/UsbDevice;Lcom/m5burner/app/MainActivity$PermissionCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/MainActivity;

.field final synthetic val$cb:Lcom/m5burner/app/MainActivity$PermissionCallback;

.field final synthetic val$deadline:J

.field final synthetic val$device:Landroid/hardware/usb/UsbDevice;

.field final synthetic val$handler:Landroid/os/Handler;

.field final synthetic val$key:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/m5burner/app/MainActivity;Ljava/lang/String;Lcom/m5burner/app/MainActivity$PermissionCallback;Landroid/hardware/usb/UsbDevice;JLandroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lcom/m5burner/app/MainActivity$5;->this$0:Lcom/m5burner/app/MainActivity;

    iput-object p2, p0, Lcom/m5burner/app/MainActivity$5;->val$key:Ljava/lang/String;

    iput-object p3, p0, Lcom/m5burner/app/MainActivity$5;->val$cb:Lcom/m5burner/app/MainActivity$PermissionCallback;

    iput-object p4, p0, Lcom/m5burner/app/MainActivity$5;->val$device:Landroid/hardware/usb/UsbDevice;

    iput-wide p5, p0, Lcom/m5burner/app/MainActivity$5;->val$deadline:J

    iput-object p7, p0, Lcom/m5burner/app/MainActivity$5;->val$handler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 221
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$5;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {v0}, Lcom/m5burner/app/MainActivity;->access$000(Lcom/m5burner/app/MainActivity;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/m5burner/app/MainActivity$5;->val$key:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/m5burner/app/MainActivity$PermissionCallback;

    .line 222
    iget-object v1, p0, Lcom/m5burner/app/MainActivity$5;->val$cb:Lcom/m5burner/app/MainActivity$PermissionCallback;

    if-eq v0, v1, :cond_0

    return-void

    .line 225
    :cond_0
    iget-object v1, p0, Lcom/m5burner/app/MainActivity$5;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {v1}, Lcom/m5burner/app/MainActivity;->access$100(Lcom/m5burner/app/MainActivity;)Landroid/hardware/usb/UsbManager;

    move-result-object v1

    iget-object v2, p0, Lcom/m5burner/app/MainActivity$5;->val$device:Landroid/hardware/usb/UsbDevice;

    invoke-virtual {v1, v2}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 226
    iget-object v1, p0, Lcom/m5burner/app/MainActivity$5;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {v1}, Lcom/m5burner/app/MainActivity;->access$000(Lcom/m5burner/app/MainActivity;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/m5burner/app/MainActivity$5;->val$key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    .line 227
    invoke-interface {v0, v1}, Lcom/m5burner/app/MainActivity$PermissionCallback;->onResult(Z)V

    return-void

    .line 230
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/m5burner/app/MainActivity$5;->val$deadline:J

    cmp-long v5, v1, v3

    if-ltz v5, :cond_2

    .line 231
    iget-object v1, p0, Lcom/m5burner/app/MainActivity$5;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {v1}, Lcom/m5burner/app/MainActivity;->access$000(Lcom/m5burner/app/MainActivity;)Ljava/util/Map;

    move-result-object v1

    iget-object v2, p0, Lcom/m5burner/app/MainActivity$5;->val$key:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x0

    .line 232
    invoke-interface {v0, v1}, Lcom/m5burner/app/MainActivity$PermissionCallback;->onResult(Z)V

    return-void

    .line 235
    :cond_2
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$5;->val$handler:Landroid/os/Handler;

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
