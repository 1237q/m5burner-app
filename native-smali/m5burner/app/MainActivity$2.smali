.class Lcom/m5burner/app/MainActivity$2;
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

    .line 66
    iput-object p1, p0, Lcom/m5burner/app/MainActivity$2;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 69
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    .line 70
    const-string p2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 71
    iget-object p1, p0, Lcom/m5burner/app/MainActivity$2;->this$0:Lcom/m5burner/app/MainActivity;

    const-string p2, "attached"

    invoke-static {p1, p2}, Lcom/m5burner/app/MainActivity;->access$200(Lcom/m5burner/app/MainActivity;Ljava/lang/String;)V

    return-void

    .line 72
    :cond_0
    const-string p2, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 73
    iget-object p1, p0, Lcom/m5burner/app/MainActivity$2;->this$0:Lcom/m5burner/app/MainActivity;

    const-string p2, "detached"

    invoke-static {p1, p2}, Lcom/m5burner/app/MainActivity;->access$200(Lcom/m5burner/app/MainActivity;Ljava/lang/String;)V

    :cond_1
    return-void
.end method
