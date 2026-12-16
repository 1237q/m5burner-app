.class Lcom/m5burner/app/UsbDevices$Entry;
.super Ljava/lang/Object;
.source "UsbDevices.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/UsbDevices;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Entry"
.end annotation


# instance fields
.field device:Landroid/hardware/usb/UsbDevice;

.field driver:Lcom/hoho/android/usbserial/driver/UsbSerialDriver;

.field kind:Ljava/lang/String;

.field label:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
