.class Lcom/m5burner/app/MainActivity$1;
.super Landroid/content/BroadcastReceiver;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/MainActivity;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/m5burner/app/MainActivity$1;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 52
    const-string p1, "com.m5burner.app.parallel.USB_PERMISSION"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 53
    const-string p1, "device"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbDevice;

    .line 54
    const-string v0, "permission"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p1, :cond_1

    .line 56
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$1;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {v0}, Lcom/m5burner/app/MainActivity;->access$000(Lcom/m5burner/app/MainActivity;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/m5burner/app/MainActivity$PermissionCallback;

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    .line 58
    iget-object p2, p0, Lcom/m5burner/app/MainActivity$1;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-static {p2}, Lcom/m5burner/app/MainActivity;->access$100(Lcom/m5burner/app/MainActivity;)Landroid/hardware/usb/UsbManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/hardware/usb/UsbManager;->hasPermission(Landroid/hardware/usb/UsbDevice;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    invoke-interface {v0, v1}, Lcom/m5burner/app/MainActivity$PermissionCallback;->onResult(Z)V

    :cond_1
    return-void
.end method
