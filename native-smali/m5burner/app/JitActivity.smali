.class public final Lcom/m5burner/app/JitActivity;
.super Landroid/app/Activity;
.source "JitActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/m5burner/app/JitActivity$Host;,
        Lcom/m5burner/app/JitActivity$Run;
    }
.end annotation


# static fields
.field private static final ASSETS:[Ljava/lang/String;

.field private static final EXPORT:I = 0x641

.field private static final FRAME:I = 0xfd20

.field private static final MAX_FIRMWARE:J = 0x800000L

.field private static final ORIGIN:Ljava/lang/String; = "https://cardputer.local/"

.field private static final PICK:I = 0x640


# instance fields
.field private final current:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lcom/m5burner/app/JitActivity$Run;",
            ">;"
        }
    .end annotation
.end field

.field private volatile destroyed:Z

.field private final files:Ljava/util/concurrent/ExecutorService;

.field private volatile foreground:Z

.field private final inputs:Ljava/util/concurrent/ExecutorService;

.field private pageReady:Z

.field private volatile selected:Ljava/io/File;

.field private selectedName:Ljava/lang/String;

.field private selection:I

.field private temporary:Ljava/io/File;

.field private web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 33
    const-string v8, "pkg/esp_emu.js"

    const-string v9, "pkg/esp_emu_bg.wasm"

    const-string v0, "local.html"

    const-string v1, "local.css"

    const-string v2, "local-init.js"

    const-string v3, "cardputer-parts.js"

    const-string v4, "meshtastic-boot.js"

    const-string v5, "firmware-image.js"

    const-string v6, "cardputer-setup.js"

    const-string v7, "cardputer-adv.webp"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/m5burner/app/JitActivity;->ASSETS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 38
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/m5burner/app/JitActivity;->files:Ljava/util/concurrent/ExecutorService;

    .line 39
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/m5burner/app/JitActivity;->inputs:Ljava/util/concurrent/ExecutorService;

    .line 40
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/JitActivity;->current:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method static synthetic access$100()Landroid/webkit/WebResourceResponse;
    .locals 1

    .line 29
    invoke-static {}, Lcom/m5burner/app/JitActivity;->denied()Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1000(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/m5burner/app/JitActivity;->evaluate(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/m5burner/app/JitActivity;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/JitActivity;->selectedName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/m5burner/app/JitActivity;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/m5burner/app/JitActivity;->pageReady:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/m5burner/app/JitActivity;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/m5burner/app/JitActivity;->foreground:Z

    return p0
.end method

.method static synthetic access$1400(Lcom/m5burner/app/JitActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->showSelection()V

    return-void
.end method

.method static synthetic access$1500(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    invoke-static {p0, p1}, Lcom/m5burner/app/JitActivity;->transfer(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/m5burner/app/JitActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/JitActivity;)Ljava/io/File;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$300(Ljava/lang/String;Ljava/io/InputStream;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lcom/m5burner/app/JitActivity;->response(Ljava/lang/String;Ljava/io/InputStream;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400()[Ljava/lang/String;
    .locals 1

    .line 29
    sget-object v0, Lcom/m5burner/app/JitActivity;->ASSETS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Lcom/m5burner/app/JitActivity;)Ljava/io/File;
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->executable()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/atomic/AtomicReference;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/JitActivity;->current:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static synthetic access$700(Lcom/m5burner/app/JitActivity;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/m5burner/app/JitActivity;->destroyed:Z

    return p0
.end method

.method static synthetic access$800(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/JitActivity;->inputs:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static synthetic access$900(Lcom/m5burner/app/JitActivity;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->stopRun()V

    return-void
.end method

.method private static denied()Landroid/webkit/WebResourceResponse;
    .locals 7

    .line 114
    new-instance v0, Landroid/webkit/WebResourceResponse;

    .line 115
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v1, 0x0

    new-array v1, v1, [B

    invoke-direct {v6, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x194

    const-string v4, "Not Found"

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v0
.end method

.method private evaluate(Ljava/lang/String;)V
    .locals 2

    .line 119
    iget-boolean v0, p0, Lcom/m5burner/app/JitActivity;->destroyed:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_0
    return-void
.end method

.method private executable()Ljava/io/File;
    .locals 3

    .line 51
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libcardputer_stream.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private importImage(Landroid/net/Uri;I)V
    .locals 8

    const/4 v1, 0x0

    .line 230
    :try_start_0
    const-string v0, "\u56fa\u4ef6.bin"

    .line 231
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "_display_name"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    .line 233
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-interface {p1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_0

    .line 231
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_3
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v2

    :cond_1
    :goto_1
    if-eqz p1, :cond_2

    .line 234
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 235
    :cond_2
    const-string p1, "cardputer-firmware-"

    const-string v2, ".bin"

    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-static {p1, v2, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 236
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_0

    .line 237
    :try_start_4
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 238
    :try_start_5
    invoke-static {p1, v2}, Lcom/m5burner/app/JitActivity;->transfer(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 239
    :try_start_6
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz p1, :cond_3

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 240
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x24

    cmp-long p1, v2, v4

    if-ltz p1, :cond_4

    .line 243
    new-instance p1, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0, p2, v1, v0}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity;ILjava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 240
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u56fa\u4ef6\u6587\u4ef6\u4e3a\u7a7a\u6216\u4e0d\u5b8c\u6574"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_0

    :catchall_2
    move-exception v0

    move-object v3, v0

    .line 236
    :try_start_8
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_9
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_5

    :try_start_a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_3

    :catchall_5
    move-exception v0

    move-object p1, v0

    :try_start_b
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_3
    throw v2
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_b} :catch_0

    :catch_0
    move-exception v0

    goto :goto_4

    :catch_1
    move-exception v0

    :goto_4
    move-object p1, v0

    if-eqz v1, :cond_6

    .line 252
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 253
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_7

    const-string p1, "\u8bfb\u53d6\u5931\u8d25"

    goto :goto_5

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 254
    :goto_5
    new-instance v0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2, p1}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/JitActivity;ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$sendForeground$0(Lcom/m5burner/app/JitActivity$Run;Z)V
    .locals 1

    const/4 v0, 0x0

    .line 134
    invoke-virtual {p0, v0, p1}, Lcom/m5burner/app/JitActivity$Run;->send(IZ)V

    return-void
.end method

.method private static response(Ljava/lang/String;Ljava/io/InputStream;)Landroid/webkit/WebResourceResponse;
    .locals 7

    .line 109
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "text/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "UTF-8"

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v2, v1

    const-string v1, "Cache-Control"

    const-string v3, "no-store"

    .line 110
    invoke-static {v1, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    const/16 v3, 0xc8

    const-string v4, "OK"

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v0
.end method

.method private sendForeground(Z)V
    .locals 3

    .line 133
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->current:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/m5burner/app/JitActivity$Run;

    if-eqz v0, :cond_0

    .line 134
    iget-object v1, p0, Lcom/m5burner/app/JitActivity;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0, p1}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/JitActivity$Run;Z)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private showSelection()V
    .locals 2

    .line 123
    iget-boolean v0, p0, Lcom/m5burner/app/JitActivity;->pageReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "window.m5LoadLocalFirmware(\'firmware.bin?v="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/m5burner/app/JitActivity;->selection:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "\',"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/m5burner/app/JitActivity;->selectedName:Ljava/lang/String;

    .line 124
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 123
    invoke-direct {p0, v0}, Lcom/m5burner/app/JitActivity;->evaluate(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private stopRun()V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->current:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/m5burner/app/JitActivity$Run;

    if-eqz v0, :cond_0

    .line 129
    invoke-virtual {v0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    :cond_0
    return-void
.end method

.method private static transfer(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    const/16 v0, 0x4000

    .line 260
    new-array v0, v0, [B

    const-wide/16 v1, 0x0

    .line 262
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    int-to-long v4, v3

    add-long/2addr v1, v4

    const-wide/32 v4, 0x800000

    cmp-long v6, v1, v4

    if-gtz v6, :cond_0

    const/4 v4, 0x0

    .line 265
    invoke-virtual {p1, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 264
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u6587\u4ef6\u8d85\u8fc7 8 MB"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    return-void

    .line 259
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u6587\u4ef6\u4e0d\u53ef\u8bfb\u5199"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method synthetic lambda$importImage$4$com-m5burner-app-JitActivity(ILjava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 244
    iget-boolean v0, p0, Lcom/m5burner/app/JitActivity;->destroyed:Z

    if-nez v0, :cond_2

    iget v0, p0, Lcom/m5burner/app/JitActivity;->selection:I

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 245
    :cond_0
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->stopRun()V

    .line 246
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->temporary:Ljava/io/File;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 247
    :cond_1
    iput-object p2, p0, Lcom/m5burner/app/JitActivity;->temporary:Ljava/io/File;

    iput-object p2, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    .line 248
    iput-object p3, p0, Lcom/m5burner/app/JitActivity;->selectedName:Ljava/lang/String;

    .line 249
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->showSelection()V

    return-void

    .line 244
    :cond_2
    :goto_0
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    return-void
.end method

.method synthetic lambda$importImage$5$com-m5burner-app-JitActivity(ILjava/lang/String;)V
    .locals 1

    .line 254
    iget v0, p0, Lcom/m5burner/app/JitActivity;->selection:I

    if-ne p1, v0, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "window.m5LocalError("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/JitActivity;->evaluate(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$1$com-m5burner-app-JitActivity(Landroid/net/Uri;I)V
    .locals 0

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/JitActivity;->importImage(Landroid/net/Uri;I)V

    return-void
.end method

.method synthetic lambda$onActivityResult$2$com-m5burner-app-JitActivity(Ljava/lang/String;)V
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/m5burner/app/JitActivity;->destroyed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onActivityResult$3$com-m5burner-app-JitActivity(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 217
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    :try_start_1
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "w"

    invoke-virtual {p1, p2, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 219
    :try_start_2
    invoke-static {v0, p1}, Lcom/m5burner/app/JitActivity;->transfer(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_0

    .line 220
    :try_start_3
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_0
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    const-string p1, "\u5df2\u5bfc\u51fa\u56fa\u4ef6"

    goto :goto_2

    :catchall_0
    move-exception p2

    if-eqz p1, :cond_1

    .line 217
    :try_start_5
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p2

    :try_start_8
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_0

    .line 220
    :catch_0
    const-string p1, "\u5bfc\u51fa\u5931\u8d25"

    .line 222
    :goto_2
    new-instance p2, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0, p1}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 207
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_2

    if-eqz p3, :cond_2

    .line 208
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/16 p3, 0x640

    if-ne p1, p3, :cond_1

    .line 211
    iget p1, p0, Lcom/m5burner/app/JitActivity;->selection:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/m5burner/app/JitActivity;->selection:I

    .line 212
    iget-object p3, p0, Lcom/m5burner/app/JitActivity;->files:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2, p1}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/JitActivity;Landroid/net/Uri;I)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    const/16 p3, 0x641

    if-ne p1, p3, :cond_2

    .line 213
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    if-eqz p1, :cond_2

    .line 214
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    .line 215
    iget-object p3, p0, Lcom/m5burner/app/JitActivity;->files:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/JitActivity;Ljava/io/File;Landroid/net/Uri;)V

    invoke-interface {p3, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 56
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 57
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    const v0, -0xd0d09

    .line 59
    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 60
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 61
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 62
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    const/16 v0, 0x2010

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setSystemUiVisibility(I)V

    .line 63
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, p1}, Lcom/m5burner/app/JitActivity;->setContentView(Landroid/view/View;)V

    .line 64
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 65
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 66
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 67
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setBlockNetworkLoads(Z)V

    .line 68
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/m5burner/app/JitActivity$Host;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/m5burner/app/JitActivity$Host;-><init>(Lcom/m5burner/app/JitActivity;Lcom/m5burner/app/JitActivity$1;)V

    const-string v1, "CardputerHost"

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/m5burner/app/JitActivity$1;

    invoke-direct {v0, p0}, Lcom/m5burner/app/JitActivity$1;-><init>(Lcom/m5burner/app/JitActivity;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 94
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "firmwarePath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 97
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "firmware"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v0

    .line 98
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 99
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x800000

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    .line 100
    iput-object p1, p0, Lcom/m5burner/app/JitActivity;->selected:Ljava/io/File;

    .line 101
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/JitActivity;->selectedName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    :catch_0
    :cond_0
    iget-object p1, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    const-string v0, "https://cardputer.local/local.html"

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const/4 v0, 0x1

    .line 152
    iput-boolean v0, p0, Lcom/m5burner/app/JitActivity;->destroyed:Z

    .line 153
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity;->stopRun()V

    .line 154
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->files:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 155
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->inputs:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 156
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->temporary:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 158
    const-string v1, "CardputerHost"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    .line 160
    iput-object v0, p0, Lcom/m5burner/app/JitActivity;->web:Landroid/webkit/WebView;

    .line 162
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 138
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x1

    .line 139
    iput-boolean v0, p0, Lcom/m5burner/app/JitActivity;->foreground:Z

    .line 140
    invoke-direct {p0, v0}, Lcom/m5burner/app/JitActivity;->sendForeground(Z)V

    .line 141
    const-string v0, "window.m5SetForeground && window.m5SetForeground(true)"

    invoke-direct {p0, v0}, Lcom/m5burner/app/JitActivity;->evaluate(Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 2

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Lcom/m5burner/app/JitActivity;->foreground:Z

    .line 146
    const-string v1, "window.m5SetForeground && window.m5SetForeground(false)"

    invoke-direct {p0, v1}, Lcom/m5burner/app/JitActivity;->evaluate(Ljava/lang/String;)V

    .line 147
    invoke-direct {p0, v0}, Lcom/m5burner/app/JitActivity;->sendForeground(Z)V

    .line 148
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
