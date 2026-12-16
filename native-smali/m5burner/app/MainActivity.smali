.class public Lcom/m5burner/app/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/m5burner/app/MainActivity$PermissionCallback;
    }
.end annotation


# static fields
.field static final ACTION_USB_PERMISSION:Ljava/lang/String; = "com.m5burner.app.parallel.USB_PERMISSION"

.field private static final REQ_EXPORT_FIRMWARE_ZIP:I = 0x3ea

.field private static final REQ_PICK_BIN:I = 0x3e9


# instance fields
.field private bridge:Lcom/m5burner/app/Bridge;

.field private final permCallbacks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/m5burner/app/MainActivity$PermissionCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final usbAttachReceiver:Landroid/content/BroadcastReceiver;

.field private usbManager:Landroid/hardware/usb/UsbManager;

.field private final usbReceiver:Landroid/content/BroadcastReceiver;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 43
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/MainActivity;->permCallbacks:Ljava/util/Map;

    .line 49
    new-instance v0, Lcom/m5burner/app/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/m5burner/app/MainActivity$1;-><init>(Lcom/m5burner/app/MainActivity;)V

    iput-object v0, p0, Lcom/m5burner/app/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    .line 66
    new-instance v0, Lcom/m5burner/app/MainActivity$2;

    invoke-direct {v0, p0}, Lcom/m5burner/app/MainActivity$2;-><init>(Lcom/m5burner/app/MainActivity;)V

    iput-object v0, p0, Lcom/m5burner/app/MainActivity;->usbAttachReceiver:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/MainActivity;)Ljava/util/Map;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/m5burner/app/MainActivity;->permCallbacks:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$100(Lcom/m5burner/app/MainActivity;)Landroid/hardware/usb/UsbManager;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/m5burner/app/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/m5burner/app/MainActivity;->emitUsbEvent(Ljava/lang/String;)V

    return-void
.end method

.method private emitUsbEvent(Ljava/lang/String;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 82
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.__usbEvent && window.__usbEvent(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\')"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 83
    new-instance v0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$chooseFirmwareZip$1(Ljava/io/File;)Z
    .locals 1

    .line 260
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".bin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$writeFirmwareZip$2(Ljava/io/File;)Z
    .locals 1

    .line 282
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ".bin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private queryFileName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    const/4 v1, 0x0

    .line 373
    :try_start_0
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_1

    .line 374
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 375
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    .line 377
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 382
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, p1

    goto :goto_0

    :catch_0
    nop

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_3

    goto :goto_2

    :catchall_1
    move-exception v0

    :goto_0
    if-eqz v1, :cond_2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 383
    :cond_2
    throw v0

    :catch_1
    nop

    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_3

    .line 382
    :goto_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_3
    return-object v1
.end method

.method private setupWindow()V
    .locals 3

    .line 193
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 194
    const-string v1, "#EFEFE6"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 195
    const-string v1, "#EFEFE6"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 196
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_0

    const/4 v1, 0x0

    .line 197
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarContrastEnforced(Z)V

    .line 198
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarContrastEnforced(Z)V

    .line 201
    :cond_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    const/16 v1, 0x2010

    goto :goto_0

    :cond_1
    const/16 v1, 0x2000

    .line 204
    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private writeFirmwareZip(Landroid/net/Uri;)V
    .locals 2

    .line 277
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/MainActivity;Landroid/net/Uri;)V

    const-string p1, "firmware-zip"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 304
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method applyTheme(Z)V
    .locals 6

    .line 388
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 389
    const-string v1, "#101012"

    goto :goto_0

    :cond_0
    const-string v1, "#EFEFE6"

    :goto_0
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 390
    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    if-eqz p1, :cond_1

    .line 391
    const-string v2, "#19191B"

    goto :goto_1

    :cond_1
    const-string v2, "#EFEFE6"

    :goto_1
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/4 v2, 0x0

    if-eqz p1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    const/16 v3, 0x2000

    :goto_2
    if-nez p1, :cond_3

    .line 393
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-lt v4, v5, :cond_3

    or-int/lit8 v3, v3, 0x10

    .line 396
    :cond_3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 397
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_5

    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    .line 398
    :goto_3
    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :cond_5
    return-void
.end method

.method chooseFirmwareZip()V
    .locals 3

    .line 259
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "firmware"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 261
    array-length v0, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 266
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 267
    const-string v1, "application/zip"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 268
    const-string v1, "android.intent.extra.TITLE"

    const-string v2, "Cardputer-ADV-Firmware.zip"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x3ea

    .line 270
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 272
    :catch_0
    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u4fdd\u5b58\u754c\u9762"

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 262
    :cond_1
    :goto_0
    const-string v0, "\u672c\u673a\u8fd8\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u56fa\u4ef6"

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method getUsbManager()Landroid/hardware/usb/UsbManager;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    return-object v0
.end method

.method synthetic lambda$emitUsbEvent$0$com-m5burner-app-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 84
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 85
    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$6$com-m5burner-app-MainActivity(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 3

    .line 355
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 356
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.__filePicked && window.__filePicked("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 357
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    .line 356
    invoke-virtual {v0, p1, p2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$7$com-m5burner-app-MainActivity(Ljava/lang/Exception;)V
    .locals 1

    .line 362
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "\u8bfb\u53d6\u56fa\u4ef6\u5931\u8d25"

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$8$com-m5burner-app-MainActivity(Landroid/net/Uri;)V
    .locals 11

    .line 317
    const-string v0, ".tmp"

    const-string v1, "import-"

    const-string v2, ".bin"

    const/4 v3, 0x0

    .line 319
    :try_start_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/MainActivity;->queryFileName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 320
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

    .line 323
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    const-string v6, "firmware"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 324
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    if-nez v5, :cond_1

    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_0

    .line 325
    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u521b\u5efa\u56fa\u4ef6\u76ee\u5f55"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto/16 :goto_9

    :catch_0
    move-exception v0

    move-object p1, v0

    move-object v1, p0

    goto/16 :goto_8

    .line 327
    :cond_1
    :goto_0
    :try_start_2
    invoke-static {v1, v0, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 328
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_8

    .line 329
    :try_start_3
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    if-eqz p1, :cond_7

    .line 330
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v6

    const/16 v8, 0xe9

    if-ne v6, v8, :cond_7

    .line 333
    invoke-virtual {v5, v8}, Ljava/io/FileOutputStream;->write(I)V

    const/16 v6, 0x4000

    .line 334
    new-array v6, v6, [B

    .line 336
    :goto_1
    invoke-virtual {p1, v6}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    const/4 v10, 0x0

    if-eq v8, v9, :cond_2

    .line 337
    invoke-virtual {v5, v6, v10, v8}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    .line 339
    :cond_2
    :try_start_5
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    if-eqz p1, :cond_3

    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 340
    :cond_3
    :try_start_7
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v5, 0x10000

    cmp-long p1, v8, v5

    if-ltz p1, :cond_6

    const-wide/32 v5, 0x800000

    cmp-long p1, v8, v5

    if-gtz p1, :cond_6

    const/16 p1, 0x2f

    const/16 v5, 0x5f

    .line 344
    invoke-virtual {v7, p1, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    .line 345
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 346
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    if-eqz v6, :cond_4

    .line 347
    :try_start_8
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "-"

    invoke-virtual {v5, v1, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v5, ""

    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 348
    new-instance v5, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x4

    invoke-virtual {p1, v10, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 350
    :cond_4
    :try_start_9
    invoke-virtual {v3, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 353
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 354
    new-instance v4, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda3;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    move-object v5, p0

    :try_start_a
    invoke-direct/range {v4 .. v9}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/MainActivity;Ljava/lang/String;Ljava/lang/String;J)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    move-object v1, v5

    :try_start_b
    invoke-virtual {p0, v4}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    if-eqz v3, :cond_a

    .line 364
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    return-void

    :catchall_1
    move-exception v0

    move-object v1, v5

    goto :goto_6

    :catch_1
    move-exception v0

    move-object v1, v5

    goto :goto_7

    :cond_5
    move-object v1, p0

    .line 351
    :try_start_c
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u65e0\u6cd5\u4fdd\u5b58\u56fa\u4ef6\u6587\u4ef6"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    move-object v1, p0

    .line 342
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u8bf7\u9009\u62e9\u5b8c\u6574\u7684\u56fa\u4ef6\u955c\u50cf\uff08\u5f15\u5bfc\u7a0b\u5e8f + \u5206\u533a\u8868 + \u5e94\u7528\uff09"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_2
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    :catchall_2
    move-exception v0

    move-object v1, p0

    goto :goto_2

    :cond_7
    move-object v1, p0

    .line 331
    :try_start_d
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u6587\u4ef6\u4e3a\u7a7a\u6216\u7f3a\u5c11 ESP \u56fa\u4ef6\u5934\uff0c\u8bf7\u9009\u62e9\u6574\u5305\u56fa\u4ef6"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    :catchall_3
    move-exception v0

    :goto_2
    move-object v2, v0

    .line 328
    :try_start_e
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_4

    :catchall_6
    move-exception v0

    move-object v1, p0

    :goto_4
    move-object v2, v0

    if-eqz p1, :cond_8

    :try_start_10
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    goto :goto_5

    :catchall_7
    move-exception v0

    move-object p1, v0

    :try_start_11
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_5
    throw v2

    :cond_9
    move-object v1, p0

    .line 321
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u8bf7\u9009\u62e9 Cardputer ADV \u7684\u6574\u5305 .bin \u56fa\u4ef6"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_2
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    :catch_2
    move-exception v0

    goto :goto_7

    :catchall_8
    move-exception v0

    move-object v1, p0

    :goto_6
    move-object p1, v0

    goto :goto_9

    :catch_3
    move-exception v0

    move-object v1, p0

    :goto_7
    move-object p1, v0

    .line 362
    :goto_8
    :try_start_12
    new-instance v0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    if-eqz v3, :cond_a

    .line 364
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    :cond_a
    return-void

    :catchall_9
    move-exception v0

    goto :goto_6

    :goto_9
    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 365
    :cond_b
    throw p1
.end method

.method synthetic lambda$onBackPressed$9$com-m5burner-app-MainActivity(Ljava/lang/String;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 416
    const-string v0, "\""

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 418
    :cond_0
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->finish()V

    return-void
.end method

.method synthetic lambda$writeFirmwareZip$3$com-m5burner-app-MainActivity(I)V
    .locals 2

    .line 300
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u5bfc\u51fa "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u4e2a\u56fa\u4ef6"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$writeFirmwareZip$4$com-m5burner-app-MainActivity(Ljava/lang/Exception;)V
    .locals 2

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$writeFirmwareZip$5$com-m5burner-app-MainActivity(Landroid/net/Uri;)V
    .locals 10

    .line 280
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "firmware"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 281
    new-instance v1, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 283
    array-length v1, v0

    if-eqz v1, :cond_5

    .line 284
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "w"

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_3

    .line 286
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipOutputStream;

    invoke-direct {v1, p1}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    const v2, 0x8000

    .line 287
    :try_start_2
    new-array v2, v2, [B

    .line 288
    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v7, v0, v5

    .line 289
    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v7}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 290
    :try_start_3
    new-instance v9, Ljava/util/zip/ZipEntry;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v7}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 292
    :goto_1
    invoke-virtual {v8, v2}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v9, -0x1

    if-eq v7, v9, :cond_0

    invoke-virtual {v1, v2, v4, v7}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_1

    .line 293
    :cond_0
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->closeEntry()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v6, v6, 0x1

    .line 295
    :try_start_4
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 289
    :try_start_5
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {v0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 297
    :cond_1
    :try_start_7
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz p1, :cond_2

    .line 298
    :try_start_8
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 300
    :cond_2
    new-instance p1, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0, v6}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/m5burner/app/MainActivity;I)V

    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    return-void

    :catchall_2
    move-exception v0

    .line 286
    :try_start_9
    invoke-virtual {v1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_a
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v0

    :catchall_4
    move-exception v0

    goto :goto_4

    .line 285
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u76ee\u6807\u6587\u4ef6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :goto_4
    if-eqz p1, :cond_4

    .line 284
    :try_start_b
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception p1

    :try_start_c
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_5
    throw v0

    .line 283
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u56fa\u4ef6"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    :catch_0
    move-exception p1

    .line 302
    new-instance v0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/m5burner/app/MainActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 309
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x40c

    if-ne p1, v0, :cond_0

    invoke-static {p2, p3}, Lcom/m5burner/app/LanBridge;->onImagePicked(ILandroid/content/Intent;)V

    return-void

    :cond_0
    const/16 v0, 0x3ea

    const/4 v1, -0x1

    if-ne p1, v0, :cond_1

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    .line 311
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/MainActivity;->writeFirmwareZip(Landroid/net/Uri;)V

    return-void

    :cond_1
    const/16 v0, 0x3e9

    if-ne p1, v0, :cond_2

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    .line 314
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 315
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 316
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {p3, p0, p1}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/MainActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 366
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    :cond_2
    return-void
.end method

.method public onBackPressed()V
    .locals 3

    .line 414
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 415
    new-instance v1, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda6;-><init>(Lcom/m5burner/app/MainActivity;)V

    const-string v2, "(window.m5back && window.m5back()) ? \'true\' : \'false\'"

    invoke-virtual {v0, v2, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 422
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 93
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/m5burner/app/Telemetry;->appStart(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/m5burner/app/Guard;->enforce(Landroid/app/Activity;)V

    # 启动公告弹窗已停用：改由前端单弹窗（公告/更新双入口）承接

    .line 94
    invoke-direct {p0}, Lcom/m5burner/app/MainActivity;->setupWindow()V

    .line 96
    const-string p1, "usb"

    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/usb/UsbManager;

    iput-object p1, p0, Lcom/m5burner/app/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    const/16 p1, 0x21

    .line 98
    :try_start_0
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.m5burner.app.parallel.USB_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 99
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, p1, :cond_0

    .line 100
    iget-object v1, p0, Lcom/m5burner/app/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x4

    invoke-virtual {p0, v1, v0, v2}, Lcom/m5burner/app/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 102
    :cond_0
    iget-object v1, p0, Lcom/m5burner/app/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/m5burner/app/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    const/4 v0, 0x2

    .line 107
    :try_start_1
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 108
    const-string v2, "android.hardware.usb.action.USB_DEVICE_ATTACHED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 109
    const-string v2, "android.hardware.usb.action.USB_DEVICE_DETACHED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 110
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, p1, :cond_1

    .line 111
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->usbAttachReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, p1, v1, v0}, Lcom/m5burner/app/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_1

    .line 113
    :cond_1
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->usbAttachReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, p1, v1}, Lcom/m5burner/app/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 118
    :catch_1
    :goto_1
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    const/4 v1, 0x0

    .line 119
    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 120
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 122
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    .line 123
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 124
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 125
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 126
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 128
    :try_start_2
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 129
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    const/4 v2, -0x1

    .line 132
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    const/16 v2, 0x64

    .line 133
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 134
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 135
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 136
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    .line 137
    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 139
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/m5burner/app/MainActivity$3;

    invoke-direct {v0, p0}, Lcom/m5burner/app/MainActivity$3;-><init>(Lcom/m5burner/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 152
    new-instance p1, Lcom/m5burner/app/Bridge;

    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {p1, p0, v0}, Lcom/m5burner/app/Bridge;-><init>(Lcom/m5burner/app/MainActivity;Landroid/webkit/WebView;)V

    iput-object p1, p0, Lcom/m5burner/app/MainActivity;->bridge:Lcom/m5burner/app/Bridge;

    .line 153
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "Native"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    new-instance v1, Lcom/m5burner/app/LanBridge;

    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v1, v0}, Lcom/m5burner/app/LanBridge;-><init>(Landroid/webkit/WebView;)V

    const-string v2, "LanBridge"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/m5burner/app/MainActivity$4;

    invoke-direct {v0, p0}, Lcom/m5burner/app/MainActivity$4;-><init>(Lcom/m5burner/app/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 188
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lcom/m5burner/app/MainActivity;->setContentView(Landroid/view/View;)V

    .line 189
    iget-object p1, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-static {p0}, Lcom/m5burner/app/GuardAssets;->url(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 428
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->bridge:Lcom/m5burner/app/Bridge;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/m5burner/app/Bridge;->monitorStop()V

    .line 430
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->usbReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 434
    :catch_0
    :try_start_1
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->usbAttachReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    nop

    .line 437
    :goto_0
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 438
    const-string v1, "Native"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 440
    iput-object v0, p0, Lcom/m5burner/app/MainActivity;->web:Landroid/webkit/WebView;

    .line 442
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const-string v0, "open"

    invoke-static {p0, v0}, Lcom/m5burner/app/Telemetry;->ping(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method openInternal(Ljava/lang/String;)V
    .locals 2

    .line 403
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/m5burner/app/WebActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 404
    const-string v1, "url"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 405
    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method pickBinFile()V
    .locals 2

    .line 248
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 249
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 250
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x3e9

    .line 252
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 254
    :catch_0
    const-string v0, "\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-virtual {p0, v0}, Lcom/m5burner/app/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method requestUsbPermission(Landroid/hardware/usb/UsbDevice;Lcom/m5burner/app/MainActivity$PermissionCallback;)V
    .locals 8

    .line 212
    invoke-virtual {p1}, Landroid/hardware/usb/UsbDevice;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    .line 213
    iget-object v0, p0, Lcom/m5burner/app/MainActivity;->permCallbacks:Ljava/util/Map;

    invoke-interface {v0, v2, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 216
    new-instance v7, Landroid/os/Handler;

    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 217
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v3, 0x61a8

    add-long v5, v0, v3

    .line 218
    new-instance v0, Lcom/m5burner/app/MainActivity$5;

    move-object v1, p0

    move-object v4, p1

    move-object v3, p2

    invoke-direct/range {v0 .. v7}, Lcom/m5burner/app/MainActivity$5;-><init>(Lcom/m5burner/app/MainActivity;Ljava/lang/String;Lcom/m5burner/app/MainActivity$PermissionCallback;Landroid/hardware/usb/UsbDevice;JLandroid/os/Handler;)V

    const-wide/16 p1, 0x190

    invoke-virtual {v7, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 238
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.m5burner.app.parallel.USB_PERMISSION"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-virtual {p0}, Lcom/m5burner/app/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 240
    invoke-virtual {v4}, Landroid/hardware/usb/UsbDevice;->getDeviceId()I

    move-result p2

    .line 241
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v0, v2, :cond_0

    const/high16 v0, 0x2000000

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/high16 v2, 0x40000000    # 2.0f

    or-int/2addr v0, v2

    .line 240
    invoke-static {p0, p2, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 243
    iget-object p2, v1, Lcom/m5burner/app/MainActivity;->usbManager:Landroid/hardware/usb/UsbManager;

    invoke-virtual {p2, v4, p1}, Landroid/hardware/usb/UsbManager;->requestPermission(Landroid/hardware/usb/UsbDevice;Landroid/app/PendingIntent;)V

    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 409
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
