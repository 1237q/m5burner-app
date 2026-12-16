.class public Lcom/m5burner/app/WebActivity;
.super Landroid/app/Activity;
.source "WebActivity.java"


# static fields
.field static final COMPATIBILITY_MODE:Ljava/lang/String; = "simulatorCompatibilityMode"

.field static final EMULATOR_URL:Ljava/lang/String; = "https://espressif.github.io/esp-emulator/"

.field private static final EXPORT_EMULATOR_IMAGE:I = 0x516

.field private static final PICK_EMULATOR_IMAGE:I = 0x515


# instance fields
.field private coverPicked:Z

.field private imagePicker:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private simulatorImage:Ljava/io/File;

.field private simulatorImageUrl:Ljava/lang/String;

.field private simulatorUri:Landroid/net/Uri;

.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/WebActivity;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/WebActivity;->simulatorImageUrl:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/m5burner/app/WebActivity;)Landroid/net/Uri;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/WebActivity;->simulatorUri:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/WebActivity;)Ljava/io/File;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;)Z
    .locals 0

    .line 29
    invoke-static {p0}, Lcom/m5burner/app/WebActivity;->isEmulatorPage(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/m5burner/app/WebActivity;Landroid/webkit/WebView;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/m5burner/app/WebActivity;->configureCardputerEmulator(Landroid/webkit/WebView;)V

    return-void
.end method

.method static synthetic access$500(Lcom/m5burner/app/WebActivity;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    return-object p0
.end method

.method static synthetic access$502(Lcom/m5burner/app/WebActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    return-object p1
.end method

.method private configureCardputerEmulator(Landroid/webkit/WebView;)V
    .locals 11

    .line 259
    const-string v0, "UTF-8"

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/m5burner/app/WebActivity;->isEmulatorPage(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_7

    .line 260
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    :try_start_1
    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "emulator/cardputer-adv.webp"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 262
    :try_start_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    const/16 v4, 0x1000

    .line 263
    :try_start_3
    new-array v5, v4, [B

    .line 265
    :goto_0
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-eq v6, v7, :cond_1

    invoke-virtual {v3, v5, v8, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 266
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "data:image/webp;base64,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    const/4 v9, 0x2

    .line 266
    invoke-static {v6, v9}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 268
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "var cardputerChassisImage = "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v5}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ";\n"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 269
    invoke-virtual {v5, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v5

    .line 268
    invoke-virtual {v1, v5}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 270
    :try_start_4
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v2, :cond_2

    :try_start_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 271
    :cond_2
    const-string v2, "cardputer-parts.js"

    const-string v3, "meshtastic-boot.js"

    const-string v5, "firmware-image.js"

    const-string v6, "cardputer-setup.js"

    filled-new-array {v2, v3, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_1
    const/4 v5, 0x4

    if-ge v3, v5, :cond_6

    aget-object v5, v2, v3

    .line 272
    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "emulator/"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 273
    :try_start_6
    new-array v6, v4, [B

    .line 275
    :goto_2
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v7, :cond_3

    invoke-virtual {v1, v6, v8, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_2

    :cond_3
    const/16 v6, 0xa

    .line 276
    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v5, :cond_4

    .line 277
    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception p1

    if-eqz v5, :cond_5

    .line 272
    :try_start_8
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw p1

    .line 279
    :cond_6
    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1}, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/WebActivity;Landroid/webkit/WebView;)V

    invoke-virtual {p1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 290
    :try_start_a
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_0

    return-void

    :catchall_2
    move-exception p1

    .line 261
    :try_start_b
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :try_start_c
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    :catchall_4
    move-exception p1

    if-eqz v2, :cond_7

    :try_start_d
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v0

    :try_start_e
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_5
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception p1

    .line 260
    :try_start_f
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v0

    :try_start_10
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p1
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_0

    .line 291
    :catch_0
    const-string p1, "\u65e0\u6cd5\u8f7d\u5165\u9884\u8bbe\uff0c\u8bf7\u624b\u52a8\u9009\u62e9 ESP32-S3 \u548c Run\u3002"

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 292
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_7
    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 357
    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private exportSimulatorImage()V
    .locals 3

    .line 297
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 298
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 299
    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 300
    iget-object v1, p0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x516

    .line 302
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/WebActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 304
    :catch_0
    const-string v0, "\u624b\u673a\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u4fdd\u5b58\u754c\u9762"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 305
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private handleCoverPick(ILandroid/content/Intent;)V
    .locals 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    new-instance v0, Lcom/m5burner/app/CoverPickInline;

    iget-object v1, p0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    invoke-direct {v0, p0, p1, v1}, Lcom/m5burner/app/CoverPickInline;-><init>(Landroid/content/Context;Landroid/net/Uri;Landroid/webkit/WebView;)V

    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void
.end method

.method private static isEmulatorPage(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 43
    :cond_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 44
    const-string v1, "https"

    invoke-virtual {p0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "espressif.github.io"

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "/esp-emulator/"

    .line 45
    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    invoke-virtual {p0}, Landroid/net/Uri;->getPort()I

    move-result p0

    const/16 v1, 0x1bb

    if-ne p0, v1, :cond_2

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return v0
.end method


# virtual methods
.method synthetic lambda$configureCardputerEmulator$2$com-m5burner-app-WebActivity(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    .line 280
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/m5burner/app/WebActivity;->isEmulatorPage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 281
    :cond_0
    const-string v0, "true"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/m5burner/app/WebActivity;->simulatorImageUrl:Ljava/lang/String;

    if-eqz v1, :cond_2

    .line 282
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "window.m5LoadLocalFirmware("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/m5burner/app/WebActivity;->simulatorImageUrl:Ljava/lang/String;

    .line 283
    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    iget-object v0, p0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    if-nez v0, :cond_1

    const-string v0, "\u56fa\u4ef6.bin"

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 282
    invoke-virtual {p1, p2, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 285
    :cond_2
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 286
    const-string p1, "\u6a21\u62df\u5668\u7248\u9762\u5df2\u66f4\u6539\uff0c\u8bf7\u624b\u52a8\u9009\u62e9 ESP32-S3 \u548c Run\u3002"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 287
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_1
    return-void
.end method

.method synthetic lambda$onActivityResult$3$com-m5burner-app-WebActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 329
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 330
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$onActivityResult$4$com-m5burner-app-WebActivity(Ljava/io/File;Landroid/net/Uri;)V
    .locals 3

    .line 318
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 319
    :try_start_1
    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "w"

    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz p1, :cond_2

    const/16 p2, 0x4000

    .line 321
    :try_start_2
    new-array p2, p2, [B

    .line 323
    :goto_0
    invoke-virtual {v0, p2}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 324
    :cond_0
    const-string p2, "\u5df2\u5bfc\u51fa\u56fa\u4ef6"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_1

    .line 325
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_1
    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_4

    :catchall_0
    move-exception p2

    goto :goto_1

    .line 320
    :cond_2
    :try_start_5
    new-instance p2, Ljava/io/IOException;

    const-string v1, "\u65e0\u6cd5\u6253\u5f00\u76ee\u6807\u6587\u4ef6"

    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :goto_1
    if-eqz p1, :cond_3

    .line 318
    :try_start_6
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_8
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p2

    :try_start_9
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_0

    .line 326
    :catch_0
    const-string p2, "\u5bfc\u51fa\u5931\u8d25\uff0c\u8bf7\u91cd\u65b0\u9009\u62e9\u4fdd\u5b58\u4f4d\u7f6e"

    .line 329
    :goto_4
    new-instance p1, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0, p2}, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/WebActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/m5burner/app/WebActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-m5burner-app-WebActivity(Landroid/view/View;)V
    .locals 0

    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-m5burner-app-WebActivity(Landroid/view/View;)V
    .locals 2

    .line 146
    iget-object p1, p0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    if-eqz p1, :cond_0

    .line 147
    invoke-direct {p0}, Lcom/m5burner/app/WebActivity;->exportSimulatorImage()V

    return-void

    .line 151
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    .line 152
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/WebActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 311
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x516

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_2

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 313
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    :cond_0
    if-eqz v2, :cond_7

    .line 314
    iget-object p1, p0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    if-nez p1, :cond_1

    goto :goto_1

    .line 316
    :cond_1
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda4;

    invoke-direct {p3, p0, p1, v2}, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/WebActivity;Ljava/io/File;Landroid/net/Uri;)V

    const-string p1, "firmware-export"

    invoke-direct {p2, p3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 331
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void

    :cond_2
    const/16 v0, 0x40c

    if-ne p1, v0, :cond_3

    invoke-direct {p0, p2, p3}, Lcom/m5burner/app/WebActivity;->handleCoverPick(ILandroid/content/Intent;)V

    return-void

    :cond_3
    const/16 v0, 0x515

    if-ne p1, v0, :cond_7

    .line 334
    iget-object p1, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    if-nez p1, :cond_4

    goto :goto_1

    .line 336
    :cond_4
    iput-object v2, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    if-ne p2, v1, :cond_5

    if-eqz p3, :cond_5

    .line 337
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    goto :goto_0

    :cond_5
    move-object p2, v2

    :goto_0
    if-eqz p2, :cond_6

    .line 338
    const-string p3, "content"

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_6

    const/4 p3, 0x1

    .line 340
    new-array v2, p3, [Landroid/net/Uri;

    const/4 p3, 0x0

    aput-object p2, v2, p3

    :cond_6
    invoke-interface {p1, v2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    :cond_7
    :goto_1
    return-void
.end method

.method public onBackPressed()V
    .locals 0

    invoke-virtual {p0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    .line 51
    const-string v1, ""

    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "url"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 55
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    .line 59
    :cond_0
    const-string v1, "https://m5.local/server"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/ServerActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/WebActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    :cond_1
    const-string v1, "https://m5.local/about"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/AboutActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/WebActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    :cond_2
    const-string v1, "https://m5.local/feedback"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/FeedbackActivity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/WebActivity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    :cond_3
    const-string v1, ""

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "firmwarePath"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 60
    invoke-static {v2}, Lcom/m5burner/app/WebActivity;->isEmulatorPage(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 62
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcom/m5burner/app/Jit2Activity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/m5burner/app/WebActivity;->startActivity(Landroid/content/Intent;)V

    .line 63
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    .line 66
    :cond_4
    const-string v4, "https://espressif.github.io/esp-emulator/__m5_local__/"

    if-eqz v5, :cond_5

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 67
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v6}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v6

    const-string v7, "content"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 68
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    iput-object v6, v0, Lcom/m5burner/app/WebActivity;->simulatorUri:Landroid/net/Uri;

    .line 69
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v0, Lcom/m5burner/app/WebActivity;->simulatorImageUrl:Ljava/lang/String;

    :cond_5
    const/4 v6, 0x1

    if-eqz v3, :cond_7

    if-eqz v5, :cond_7

    .line 73
    :try_start_0
    new-instance v7, Ljava/io/File;

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getFilesDir()Ljava/io/File;

    move-result-object v8

    const-string v9, "firmware"

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v7

    .line 74
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    .line 75
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    .line 76
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_6

    const-wide/32 v10, 0x10000

    cmp-long v7, v8, v10

    if-ltz v7, :cond_6

    const-wide/32 v10, 0x800000

    cmp-long v7, v8, v10

    if-gtz v7, :cond_6

    .line 80
    iput-object v3, v0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    .line 81
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/m5burner/app/WebActivity;->simulatorImageUrl:Ljava/lang/String;

    goto :goto_0

    .line 78
    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u8bf7\u9009\u62e9 Cardputer ADV \u7684\u6574\u5305 .bin"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    :catch_0
    const-string v1, "\u627e\u4e0d\u5230\u53ef\u6a21\u62df\u7684\u672c\u673a\u6574\u5305\u56fa\u4ef6"

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 84
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 85
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    return-void

    :cond_7
    :goto_0
    if-eqz v5, :cond_8

    .line 90
    const-string v3, "#F2F2F7"

    goto :goto_1

    :cond_8
    const-string v3, "#FFFFFF"

    :goto_1
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    .line 91
    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    .line 92
    invoke-virtual {v4, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 93
    invoke-virtual {v4, v3}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 95
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1a

    if-lt v7, v8, :cond_9

    const/16 v7, 0x2010

    goto :goto_2

    :cond_9
    const/16 v7, 0x2000

    .line 98
    :goto_2
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 100
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 104
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 105
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 106
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v9, 0x6

    .line 107
    invoke-direct {v0, v9}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v10

    const/4 v11, 0x4

    invoke-direct {v0, v11}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v12

    const/16 v13, 0xa

    invoke-direct {v0, v13}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v14

    invoke-direct {v0, v11}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v11

    invoke-virtual {v7, v10, v12, v14, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 110
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 111
    const-string v11, "\u2039"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41d00000    # 26.0f

    .line 112
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 113
    const-string v11, "#111827"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v12, 0xc

    .line 114
    invoke-direct {v0, v12}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v13}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v13

    const/4 v14, 0x2

    invoke-direct {v0, v14}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v14

    invoke-virtual {v10, v12, v8, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 115
    new-instance v12, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda1;

    invoke-direct {v12, v0}, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/WebActivity;)V

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 126
    :try_start_1
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    invoke-virtual {v13}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v13
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    nop

    move-object v13, v1

    :goto_3
    if-nez v13, :cond_a

    goto :goto_4

    :cond_a
    move-object v1, v13

    .line 130
    :goto_4
    invoke-static {v2}, Lcom/m5burner/app/WebActivity;->isEmulatorPage(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_b

    const-string v1, "Cardputer ADV \u6a21\u62df\u5668"

    goto :goto_5

    :cond_b
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_c

    const-string v1, "\u7f51\u9875"

    :cond_c
    :goto_5
    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v5, :cond_d

    const/high16 v1, 0x41800000    # 16.0f

    goto :goto_6

    :cond_d
    const/high16 v1, 0x41700000    # 15.0f

    .line 131
    :goto_6
    invoke-virtual {v12, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x0

    if-eqz v5, :cond_e

    .line 132
    invoke-virtual {v12, v1, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 133
    :cond_e
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 134
    invoke-virtual {v12, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 135
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 136
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 138
    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 141
    iget-object v14, v0, Lcom/m5burner/app/WebActivity;->simulatorImage:Ljava/io/File;

    if-nez v14, :cond_f

    const-string v14, "\u5728\u6d4f\u89c8\u5668\u6253\u5f00"

    goto :goto_7

    :cond_f
    const-string v14, "\u5bfc\u51fa .bin"

    :goto_7
    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 142
    invoke-virtual {v5, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    const-string v14, "#1890FF"

    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v15, 0x8

    .line 144
    invoke-direct {v0, v15}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v13

    invoke-direct {v0, v9}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v15}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v9}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v9

    invoke-virtual {v5, v13, v11, v15, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 145
    new-instance v9, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda2;

    invoke-direct {v9, v0}, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/WebActivity;)V

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    .line 159
    .line 161
    new-instance v5, Landroid/widget/ProgressBar;

    const v9, 0x1010078

    invoke-direct {v5, v0, v1, v9}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v1, 0x64

    .line 162
    invoke-virtual {v5, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 163
    invoke-static {v14}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 164
    const-string v1, "#F2F4F7"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/widget/ProgressBar;->setBackgroundColor(I)V

    .line 166
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, v0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    .line 167
    invoke-virtual {v1, v3}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 168
    iget-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 169
    invoke-virtual {v1, v6}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 170
    invoke-virtual {v1, v6}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 171
    invoke-virtual {v1, v8}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 172
    invoke-virtual {v1, v6}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    const/4 v3, -0x1

    .line 173
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 174
    invoke-virtual {v1, v6}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 175
    invoke-virtual {v1, v6}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 176
    invoke-virtual {v1, v8}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 178
    iget-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v6, Lcom/m5burner/app/WebActivity$1;

    invoke-direct {v6, v0, v12}, Lcom/m5burner/app/WebActivity$1;-><init>(Lcom/m5burner/app/WebActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v6}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 212
    iget-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v6, Lcom/m5burner/app/WebActivity$2;

    invoke-direct {v6, v0, v5, v12}, Lcom/m5burner/app/WebActivity$2;-><init>(Lcom/m5burner/app/WebActivity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    invoke-virtual {v1, v6}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 247
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v1, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x3

    .line 250
    invoke-direct {v0, v6}, Lcom/m5burner/app/WebActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 249
    invoke-virtual {v4, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    iget-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    invoke-virtual {v0, v4}, Lcom/m5burner/app/WebActivity;->setContentView(Landroid/view/View;)V

    .line 255
    iget-object v1, v0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 345
    iget-object v0, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 346
    invoke-interface {v0, v1}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 347
    iput-object v1, p0, Lcom/m5burner/app/WebActivity;->imagePicker:Landroid/webkit/ValueCallback;

    .line 349
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 350
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 351
    iput-object v1, p0, Lcom/m5burner/app/WebActivity;->web:Landroid/webkit/WebView;

    .line 353
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public startCoverPick()V
    .locals 3

    iget-boolean v0, p0, Lcom/m5burner/app/WebActivity;->coverPicked:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/m5burner/app/WebActivity;->coverPicked:Z

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "image/*"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v2, 0x40c

    invoke-virtual {p0, v1, v2}, Lcom/m5burner/app/WebActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method
