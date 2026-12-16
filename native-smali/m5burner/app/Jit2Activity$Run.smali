.class final Lcom/m5burner/app/Jit2Activity$Run;
.super Ljava/lang/Object;
.source "Jit2Activity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/Jit2Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Run"
.end annotation


# instance fields
.field private announced:Z

.field private final latest:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[B>;"
        }
    .end annotation
.end field

.field private final pending:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private volatile process:Ljava/lang/Process;

.field private final sourceFile:Ljava/io/File;

.field private final sourceUri:Landroid/net/Uri;

.field private volatile stopped:Z

.field final synthetic this$0:Lcom/m5burner/app/Jit2Activity;

.field private final withSd:Z


# direct methods
.method constructor <init>(Lcom/m5burner/app/Jit2Activity;Landroid/net/Uri;Ljava/io/File;Z)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 328
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    .line 329
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Run;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 334
    iput-object p2, p0, Lcom/m5burner/app/Jit2Activity$Run;->sourceUri:Landroid/net/Uri;

    iput-object p3, p0, Lcom/m5burner/app/Jit2Activity$Run;->sourceFile:Ljava/io/File;

    iput-boolean p4, p0, Lcom/m5burner/app/Jit2Activity$Run;->withSd:Z

    return-void
.end method

.method private prepareCore()Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 419
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v1}, Lcom/m5burner/app/Jit2Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v2, "libcardputer_stream.so"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 421
    invoke-virtual {v0, v1, v2}, Ljava/io/File;->setExecutable(ZZ)Z

    return-object v0

    .line 420
    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u5b89\u88c5\u5305\u91cc\u6ca1\u6709 ARM64 \u6a21\u62df\u5185\u6838"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private schedule()V
    .locals 3

    .line 385
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 386
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v0}, Lcom/m5burner/app/Jit2Activity;->access$500(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Lcd;

    move-result-object v0

    new-instance v1, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/Jit2Activity$Run;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/Jit2Activity$Lcd;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$com-m5burner-app-Jit2Activity$Run(Ljava/lang/String;)V
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v0}, Lcom/m5burner/app/Jit2Activity;->access$600(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Run;

    move-result-object v0

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v0}, Lcom/m5burner/app/Jit2Activity;->access$700(Lcom/m5burner/app/Jit2Activity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$schedule$1$com-m5burner-app-Jit2Activity$Run()V
    .locals 2

    .line 387
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 388
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$600(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Run;

    move-result-object v1

    if-ne v1, p0, :cond_0

    if-eqz v0, :cond_0

    .line 389
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$500(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Lcd;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/m5burner/app/Jit2Activity$Lcd;->show([B)V

    .line 390
    iget-boolean v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->announced:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 391
    iput-boolean v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->announced:Z

    .line 392
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v0}, Lcom/m5burner/app/Jit2Activity;->access$700(Lcom/m5burner/app/Jit2Activity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u6b63\u5728\u8fd0\u884c \u00b7 \u5df2\u6536\u5230\u5c4f\u5e55\u753b\u9762"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    const-string v1, "\u5df2\u6536\u5230\u5c4f\u5e55\u753b\u9762 240\u00d7135"

    invoke-static {v0, v1}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 396
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->pending:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 397
    iget-boolean v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity$Run;->schedule()V

    :cond_1
    return-void
.end method

.method public run()V
    .locals 11

    .line 338
    const-string v0, "\u539f\u751f\u6838\u5fc3\u5df2\u9000\u51fa"

    const/4 v1, 0x0

    .line 340
    :try_start_0
    const-string v2, "adv-firmware-"

    const-string v3, ".bin"

    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v4}, Lcom/m5burner/app/Jit2Activity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 341
    :try_start_1
    const-string v3, "adv-rom-"

    const-string v4, ".elf"

    iget-object v5, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v5}, Lcom/m5burner/app/Jit2Activity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 342
    const-string v3, "adv-jit-"

    const-string v4, ".log"

    iget-object v5, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v5}, Lcom/m5burner/app/Jit2Activity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    .line 343
    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    iget-object v5, p0, Lcom/m5burner/app/Jit2Activity$Run;->sourceUri:Landroid/net/Uri;

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Lcom/m5burner/app/Jit2Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    iget-object v6, p0, Lcom/m5burner/app/Jit2Activity$Run;->sourceUri:Landroid/net/Uri;

    invoke-virtual {v5, v6}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5

    goto :goto_0

    .line 344
    :cond_0
    new-instance v5, Ljava/io/FileInputStream;

    iget-object v6, p0, Lcom/m5burner/app/Jit2Activity$Run;->sourceFile:Ljava/io/File;

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :goto_0
    const-wide/32 v6, 0x800000

    .line 343
    invoke-static {v4, v5, v2, v6, v7}, Lcom/m5burner/app/Jit2Activity;->access$000(Lcom/m5burner/app/Jit2Activity;Ljava/io/InputStream;Ljava/io/File;J)V

    .line 345
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/32 v8, 0x10000

    cmp-long v4, v4, v8

    if-ltz v4, :cond_e

    .line 346
    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v4}, Lcom/m5burner/app/Jit2Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v5

    const-string v8, "jit/esp32s3_rev0_rom.elf"

    invoke-virtual {v5, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v4, v5, v1, v6, v7}, Lcom/m5burner/app/Jit2Activity;->access$000(Lcom/m5burner/app/Jit2Activity;Ljava/io/InputStream;Ljava/io/File;J)V

    .line 347
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity$Run;->prepareCore()Ljava/io/File;

    move-result-object v4

    .line 348
    invoke-virtual {v4}, Ljava/io/File;->canExecute()Z

    move-result v5

    if-eqz v5, :cond_d

    .line 349
    iget-boolean v5, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_3

    .line 375
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    if-eqz v2, :cond_1

    .line 376
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_1
    if-eqz v1, :cond_2

    .line 377
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 379
    :cond_2
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1, v0}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 350
    :cond_3
    :try_start_2
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 351
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 352
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 353
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 354
    iget-boolean v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->withSd:Z

    if-eqz v4, :cond_4

    .line 355
    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v4}, Lcom/m5burner/app/Jit2Activity;->access$100(Lcom/m5burner/app/Jit2Activity;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 356
    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    const-string v6, "\u5df2\u6302\u8f7d\u865a\u62df microSD\uff0832 MB\uff09"

    invoke-static {v4, v6}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 358
    :cond_4
    iget-object v7, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v7, v8}, Lcom/m5burner/app/diag/M5SimCfg;->adjust(Ljava/util/List;Landroid/content/Context;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/ProcessBuilder;

    invoke-direct {v4, v5}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v7

    iget-object v8, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v7, v8}, Lcom/m5burner/app/diag/M5SimCfg;->applyEnv(Ljava/util/Map;Landroid/content/Context;)V

    # route the core's PCM into a FIFO and play it on the phone speaker
    invoke-static {v4, v8}, Lcom/m5burner/app/diag/AudioPump;->attach(Ljava/lang/ProcessBuilder;Landroid/content/Context;)V

    # feed the phone accelerometer to the emulated BMI270
    invoke-static {v8}, Lcom/m5burner/app/diag/ImuBridge;->attach(Landroid/content/Context;)V

    invoke-virtual {v4, v3}, Ljava/lang/ProcessBuilder;->redirectError(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 359
    iput-object v3, p0, Lcom/m5burner/app/Jit2Activity$Run;->process:Ljava/lang/Process;

    .line 360
    iget-boolean v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v4, :cond_7

    .line 375
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    if-eqz v2, :cond_5

    .line 376
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_5
    if-eqz v1, :cond_6

    .line 377
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 379
    :cond_6
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1, v0}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;Ljava/lang/String;)V

    goto :goto_1

    .line 361
    :cond_7
    :try_start_3
    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v4}, Lcom/m5burner/app/Jit2Activity;->access$300(Lcom/m5burner/app/Jit2Activity;)Z

    move-result v4

    if-nez v4, :cond_8

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v4}, Lcom/m5burner/app/Jit2Activity$Run;->send(II)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 362
    :cond_8
    :try_start_4
    new-instance v4, Ljava/io/DataInputStream;

    new-instance v5, Ljava/io/BufferedInputStream;

    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    const v6, 0xfd20

    invoke-direct {v5, v3, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v4, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_4
    .catch Ljava/io/EOFException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 363
    :goto_2
    :try_start_5
    iget-boolean v3, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z

    if-nez v3, :cond_9

    .line 364
    new-array v3, v6, [B

    .line 365
    invoke-virtual {v4, v3}, Ljava/io/DataInputStream;->readFully([B)V

    .line 366
    iget-object v5, p0, Lcom/m5burner/app/Jit2Activity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v5, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 367
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity$Run;->schedule()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_2

    .line 369
    :cond_9
    :try_start_6
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_6
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_4

    :catchall_0
    move-exception v3

    .line 362
    :try_start_7
    invoke-virtual {v4}, Ljava/io/DataInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v4

    :try_start_8
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v3
    :try_end_8
    .catch Ljava/io/EOFException; {:try_start_8 .. :try_end_8} :catch_0
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 370
    :catch_0
    :try_start_9
    iget-boolean v3, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z

    if-nez v3, :cond_a

    const-string v0, "\u6838\u5fc3\u5df2\u9000\u51fa\uff0c\u8bf7\u91cd\u542f"
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 375
    :cond_a
    :goto_4
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    if-eqz v2, :cond_b

    .line 376
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_b
    if-eqz v1, :cond_c

    .line 377
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 379
    :cond_c
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1, v0}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;Ljava/lang/String;)V

    goto :goto_8

    .line 348
    :cond_d
    :try_start_a
    new-instance v3, Ljava/io/IOException;

    const-string v4, "\u6b64\u8bbe\u5907\u6ca1\u6709\u53ef\u8fd0\u884c\u7684 ARM64 \u6838\u5fc3"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 345
    :cond_e
    new-instance v3, Ljava/io/IOException;

    const-string v4, "\u8bf7\u9009\u62e9\u53ef\u542f\u52a8\u7684\u6574\u5305\u56fa\u4ef6"

    invoke-direct {v3, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    :catchall_2
    move-exception v3

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    goto :goto_9

    :catch_1
    move-exception v3

    goto :goto_5

    :catch_2
    move-exception v3

    :goto_5
    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    goto :goto_7

    :catchall_3
    move-exception v3

    move-object v2, v1

    goto :goto_9

    :catch_3
    move-exception v3

    goto :goto_6

    :catch_4
    move-exception v3

    :goto_6
    move-object v2, v1

    .line 373
    :goto_7
    :try_start_b
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 375
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    if-eqz v1, :cond_f

    .line 376
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_f
    if-eqz v2, :cond_10

    .line 377
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 379
    :cond_10
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1, v0}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;Ljava/lang/String;)V

    :goto_8
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_4
    move-exception v3

    .line 375
    :goto_9
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    if-eqz v1, :cond_11

    .line 376
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_11
    if-eqz v2, :cond_12

    .line 377
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 379
    :cond_12
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1, v0}, Lcom/m5burner/app/Jit2Activity;->access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    .line 380
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {v1}, Lcom/m5burner/app/Jit2Activity;->access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/Jit2Activity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 381
    throw v3
.end method

.method declared-synchronized send(II)V
    .locals 3

    monitor-enter p0

    .line 402
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->process:Ljava/lang/Process;

    if-eqz v0, :cond_1

    .line 403
    iget-boolean v1, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_0

    .line 405
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    int-to-byte p1, p1

    int-to-byte p2, p2

    const/4 v1, 0x2

    .line 406
    new-array v1, v1, [B

    const/4 v2, 0x0

    aput-byte p1, v1, v2

    const/4 p1, 0x1

    aput-byte p2, v1, p1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 407
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 409
    :catch_0
    monitor-exit p0

    return-void

    .line 403
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x1

    .line 412
    iput-boolean v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->stopped:Z

    .line 413
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Run;->process:Ljava/lang/Process;

    if-eqz v0, :cond_0

    .line 414
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_0
    return-void
.end method
