.class final Lcom/m5burner/app/JitActivity$Run;
.super Ljava/lang/Object;
.source "JitActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/JitActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Run"
.end annotation


# instance fields
.field volatile child:Ljava/lang/Process;

.field private final held:[Z

.field final id:I

.field final image:Ljava/io/File;

.field final latest:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final queued:Ljava/util/concurrent/atomic/AtomicBoolean;

.field volatile stopped:Z

.field final synthetic this$0:Lcom/m5burner/app/JitActivity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/JitActivity;ILjava/io/File;)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 272
    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    .line 273
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Run;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/16 p1, 0x45

    .line 276
    new-array p1, p1, [Z

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Run;->held:[Z

    .line 278
    iput p2, p0, Lcom/m5burner/app/JitActivity$Run;->id:I

    iput-object p3, p0, Lcom/m5burner/app/JitActivity$Run;->image:Ljava/io/File;

    return-void
.end method

.method private finishPublication()V
    .locals 2

    .line 344
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 345
    iget-boolean v0, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/m5burner/app/JitActivity$Run;->publish()V

    :cond_0
    return-void
.end method

.method private publish()V
    .locals 3

    .line 331
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 332
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/JitActivity$Run;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$publish$1$com-m5burner-app-JitActivity$Run(Ljava/lang/String;)V
    .locals 0

    .line 339
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity$Run;->finishPublication()V

    return-void
.end method

.method synthetic lambda$publish$2$com-m5burner-app-JitActivity$Run()V
    .locals 4

    .line 333
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 334
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$600(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p0, :cond_1

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$1300(Lcom/m5burner/app/JitActivity;)Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$1600(Lcom/m5burner/app/JitActivity;)Landroid/webkit/WebView;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 338
    :cond_0
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$1600(Lcom/m5burner/app/JitActivity;)Landroid/webkit/WebView;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "window.m5NativeFrame("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/m5burner/app/JitActivity$Run;->id:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\')"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/JitActivity$Run;)V

    invoke-virtual {v1, v0, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    return-void

    .line 335
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity$Run;->finishPublication()V

    return-void
.end method

.method synthetic lambda$run$0$com-m5burner-app-JitActivity$Run(Ljava/lang/String;)V
    .locals 3

    .line 323
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$600(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/hoho/android/usbserial/util/SerialInputOutputManager$$ExternalSyntheticBackportWithForwarding0;->m(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.m5NativeError("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/m5burner/app/JitActivity$Run;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 324
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 323
    invoke-static {v0, p1}, Lcom/m5burner/app/JitActivity;->access$1000(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 11

    .line 282
    const-string v0, "\u539f\u751f\u8fdb\u7a0b\u5df2\u9000\u51fa\u3002\u53ef\u91cd\u542f\u6216\u5207\u6362\u517c\u5bb9\u6a21\u5f0f\u3002"

    const/4 v1, 0x0

    .line 284
    :try_start_0
    const-string v2, "cardputer-rom-"

    const-string v3, ".elf"

    iget-object v4, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-virtual {v4}, Lcom/m5burner/app/JitActivity;->getCacheDir()Ljava/io/File;

    move-result-object v4

    invoke-static {v2, v3, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 285
    :try_start_1
    const-string v3, "cardputer-jit-"

    const-string v4, ".log"

    iget-object v5, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-virtual {v5}, Lcom/m5burner/app/JitActivity;->getCacheDir()Ljava/io/File;

    move-result-object v5

    invoke-static {v3, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 286
    iget-object v3, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-virtual {v3}, Lcom/m5burner/app/JitActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "jit/esp32s3_rev0_rom.elf"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_b

    .line 287
    :try_start_2
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 288
    :try_start_3
    invoke-static {v3, v4}, Lcom/m5burner/app/JitActivity;->access$1500(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 289
    :try_start_4
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-eqz v3, :cond_0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 290
    :cond_0
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z
    :try_end_5
    .catch Ljava/io/EOFException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_b

    if-eqz v3, :cond_3

    .line 316
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v2, :cond_1

    .line 318
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_1
    if-eqz v1, :cond_2

    .line 319
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_2
    if-nez v3, :cond_16

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    :goto_0
    invoke-virtual {v1, v2}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 291
    :cond_3
    :try_start_6
    new-instance v3, Ljava/lang/ProcessBuilder;

    iget-object v4, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v4}, Lcom/m5burner/app/JitActivity;->access$500(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/m5burner/app/JitActivity$Run;->image:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 292
    invoke-virtual {v3, v1}, Ljava/lang/ProcessBuilder;->redirectError(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    iput-object v3, p0, Lcom/m5burner/app/JitActivity$Run;->child:Ljava/lang/Process;

    .line 293
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z
    :try_end_6
    .catch Ljava/io/EOFException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    if-eqz v3, :cond_6

    .line 316
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v2, :cond_4

    .line 318
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_4
    if-eqz v1, :cond_5

    .line 319
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_5
    if-nez v3, :cond_16

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    goto :goto_0

    .line 294
    :cond_6
    :try_start_7
    iget-object v3, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v3}, Lcom/m5burner/app/JitActivity;->access$1300(Lcom/m5burner/app/JitActivity;)Z

    move-result v3

    if-nez v3, :cond_7

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3}, Lcom/m5burner/app/JitActivity$Run;->send(IZ)V

    :cond_7
    const v3, 0xfd20

    .line 295
    new-array v4, v3, [B

    .line 296
    new-instance v5, Ljava/io/DataInputStream;

    new-instance v6, Ljava/io/BufferedInputStream;

    iget-object v7, p0, Lcom/m5burner/app/JitActivity$Run;->child:Ljava/lang/Process;

    invoke-virtual {v7}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    invoke-direct {v6, v7, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v5, v6}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_7
    .catch Ljava/io/EOFException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_b

    .line 297
    :goto_1
    :try_start_8
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    if-nez v3, :cond_9

    .line 298
    invoke-virtual {v5, v4}, Ljava/io/DataInputStream;->readFully([B)V

    .line 299
    iget-object v3, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v3}, Lcom/m5burner/app/JitActivity;->access$1300(Lcom/m5burner/app/JitActivity;)Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_1

    .line 300
    :cond_8
    iget-object v3, p0, Lcom/m5burner/app/JitActivity$Run;->latest:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v6, 0x2

    invoke-static {v4, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 301
    invoke-direct {p0}, Lcom/m5burner/app/JitActivity$Run;->publish()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_1

    .line 303
    :cond_9
    :try_start_9
    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V
    :try_end_9
    .catch Ljava/io/EOFException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_b

    .line 316
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v2, :cond_a

    .line 318
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_a
    if-eqz v1, :cond_b

    .line 319
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_b
    if-nez v3, :cond_16

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    goto/16 :goto_0

    :catchall_0
    move-exception v3

    .line 296
    :try_start_a
    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v4

    :try_start_b
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v3
    :try_end_b
    .catch Ljava/io/EOFException; {:try_start_b .. :try_end_b} :catch_2
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    :catchall_2
    move-exception v5

    .line 286
    :try_start_c
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v4

    :try_start_d
    invoke-virtual {v5, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v5
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    :catchall_4
    move-exception v4

    if-eqz v3, :cond_c

    :try_start_e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v3

    :try_start_f
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c
    :goto_4
    throw v4
    :try_end_f
    .catch Ljava/io/EOFException; {:try_start_f .. :try_end_f} :catch_2
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_b

    :catch_0
    move-exception v3

    goto :goto_5

    :catch_1
    move-exception v3

    :goto_5
    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    goto :goto_7

    :catch_2
    nop

    goto :goto_9

    :catchall_6
    move-exception v3

    move-object v2, v1

    goto/16 :goto_b

    :catch_3
    move-exception v3

    goto :goto_6

    :catch_4
    move-exception v3

    :goto_6
    move-object v2, v1

    .line 314
    :goto_7
    :try_start_10
    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 316
    :cond_d
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v1, :cond_e

    .line 318
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_e
    if-eqz v2, :cond_f

    .line 319
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_f
    if-nez v3, :cond_16

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    :goto_8
    invoke-virtual {v1, v2}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_d

    :catchall_7
    move-exception v3

    goto :goto_b

    :catch_5
    nop

    move-object v2, v1

    :goto_9
    if-eqz v1, :cond_13

    .line 305
    :try_start_11
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_b

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-lez v7, :cond_13

    .line 306
    :try_start_12
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    invoke-direct {v3, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_12} :catch_7
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    .line 307
    :try_start_13
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x1000

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v5, v4

    new-array v4, v5, [B

    .line 308
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    int-to-long v8, v5

    sub-long/2addr v6, v8

    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 309
    invoke-virtual {v3, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 310
    new-instance v5, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 311
    :try_start_14
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_14} :catch_6
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    :catch_6
    move-object v0, v5

    goto :goto_c

    :catchall_8
    move-exception v3

    move-object v0, v2

    move-object v2, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_b

    :catchall_9
    move-exception v4

    .line 306
    :try_start_15
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    goto :goto_a

    :catchall_a
    move-exception v3

    :try_start_16
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_a
    throw v4
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_16} :catch_7
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    :catchall_b
    move-exception v3

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    .line 316
    :goto_b
    iget-boolean v4, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v1, :cond_10

    .line 318
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_10
    if-eqz v2, :cond_11

    .line 319
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_11
    if-nez v4, :cond_12

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 327
    :cond_12
    throw v3

    .line 316
    :catch_7
    :cond_13
    :goto_c
    iget-boolean v3, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 317
    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Run;->stop()V

    if-eqz v2, :cond_14

    .line 318
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_14
    if-eqz v1, :cond_15

    .line 319
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_15
    if-nez v3, :cond_16

    .line 322
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v2, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/JitActivity$Run$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Run;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_16
    :goto_d
    return-void
.end method

.method declared-synchronized send(IZ)V
    .locals 7

    monitor-enter p0

    .line 349
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->child:Ljava/lang/Process;

    .line 350
    iget-boolean v1, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_6

    if-nez v0, :cond_0

    goto :goto_3

    .line 352
    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_2

    if-nez p2, :cond_2

    const/4 v4, 0x1

    .line 354
    :goto_0
    iget-object v5, p0, Lcom/m5burner/app/JitActivity$Run;->held:[Z

    array-length v6, v5

    if-ge v4, v6, :cond_5

    .line 355
    aget-boolean v5, v5, v4

    if-eqz v5, :cond_1

    int-to-byte v5, v4

    .line 356
    new-array v6, v1, [B

    aput-byte v5, v6, v2

    aput-byte v2, v6, v3

    invoke-virtual {v0, v6}, Ljava/io/OutputStream;->write([B)V

    .line 357
    iget-object v5, p0, Lcom/m5burner/app/JitActivity$Run;->held:[Z

    aput-boolean v2, v5, v4

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-eqz p1, :cond_5

    .line 361
    iget-object v4, p0, Lcom/m5burner/app/JitActivity$Run;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v4}, Lcom/m5burner/app/JitActivity;->access$1300(Lcom/m5burner/app/JitActivity;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/m5burner/app/JitActivity$Run;->held:[Z

    aget-boolean v5, v4, p1

    if-ne v5, p2, :cond_3

    goto :goto_1

    .line 362
    :cond_3
    aput-boolean p2, v4, p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 361
    :cond_4
    :goto_1
    monitor-exit p0

    return-void

    :cond_5
    :goto_2
    int-to-byte p1, p1

    int-to-byte p2, p2

    .line 364
    :try_start_2
    new-array v1, v1, [B

    aput-byte p1, v1, v2

    aput-byte p2, v1, v3

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 365
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 367
    :catch_0
    monitor-exit p0

    return-void

    .line 350
    :cond_6
    :goto_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x1

    .line 370
    iput-boolean v0, p0, Lcom/m5burner/app/JitActivity$Run;->stopped:Z

    .line 371
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Run;->child:Ljava/lang/Process;

    if-eqz v0, :cond_0

    .line 372
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V

    :cond_0
    return-void
.end method
