.class Lcom/m5burner/app/Bridge$1;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Lcom/m5burner/app/EspFlasher$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Bridge;->openAndFlash(Lcom/m5burner/app/UsbDevices$Entry;Ljava/io/File;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/Bridge;


# direct methods
.method constructor <init>(Lcom/m5burner/app/Bridge;)V
    .locals 0

    .line 587
    iput-object p1, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(ZLjava/lang/String;)V
    .locals 3

    .line 606
    iget-object v0, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    invoke-static {v0}, Lcom/m5burner/app/Bridge;->access$100(Lcom/m5burner/app/Bridge;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 607
    :try_start_0
    iget-object v1, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/m5burner/app/Bridge;->access$202(Lcom/m5burner/app/Bridge;Lcom/m5burner/app/EspFlasher;)Lcom/m5burner/app/EspFlasher;

    .line 608
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 609
    iget-object v0, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"type\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    const-string p1, "done"

    goto :goto_0

    :cond_0
    const-string p1, "error"

    :goto_0
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\",\"message\":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 610
    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 609
    invoke-static {v0, p1}, Lcom/m5burner/app/Bridge;->access$000(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    .line 608
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onLog(Ljava/lang/String;)V
    .locals 3

    .line 590
    iget-object v0, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"type\":\"log\",\"message\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/m5burner/app/Bridge;->access$000(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    return-void
.end method

.method public onPhase(Ljava/lang/String;)V
    .locals 3

    .line 595
    iget-object v0, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"type\":\"phase\",\"phase\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/m5burner/app/Bridge;->access$000(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(IJJ)V
    .locals 3

    .line 600
    iget-object v0, p0, Lcom/m5burner/app/Bridge$1;->this$0:Lcom/m5burner/app/Bridge;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"type\":\"progress\",\"percent\":"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\"written\":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ",\"total\":"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "}"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/m5burner/app/Bridge;->access$000(Lcom/m5burner/app/Bridge;Ljava/lang/String;)V

    return-void
.end method
