.class final Lcom/m5burner/app/JitActivity$Host;
.super Ljava/lang/Object;
.source "JitActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/JitActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Host"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/JitActivity;


# direct methods
.method private constructor <init>(Lcom/m5burner/app/JitActivity;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/m5burner/app/JitActivity;Lcom/m5burner/app/JitActivity$1;)V
    .locals 0

    .line 165
    invoke-direct {p0, p1}, Lcom/m5burner/app/JitActivity$Host;-><init>(Lcom/m5burner/app/JitActivity;)V

    return-void
.end method

.method static synthetic lambda$key$5(Lcom/m5burner/app/JitActivity$Run;IZ)V
    .locals 0

    .line 201
    invoke-virtual {p0, p1, p2}, Lcom/m5burner/app/JitActivity$Run;->send(IZ)V

    return-void
.end method

.method static synthetic lambda$stop$4(Lcom/m5burner/app/JitActivity;)V
    .locals 0

    .line 197
    invoke-static {p0}, Lcom/m5burner/app/JitActivity;->access$900(Lcom/m5burner/app/JitActivity;)V

    return-void
.end method


# virtual methods
.method public choose()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 176
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/JitActivity$Host;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public close()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/JitActivity;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public exportImage()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 180
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda7;-><init>(Lcom/m5burner/app/JitActivity$Host;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public key(IIZ)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 198
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/JitActivity$Host;IIZ)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$choose$1$com-m5burner-app-JitActivity$Host()V
    .locals 3

    .line 177
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    const/16 v2, 0x640

    invoke-virtual {v1, v0, v2}, Lcom/m5burner/app/JitActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$exportImage$2$com-m5burner-app-JitActivity$Host()V
    .locals 3

    .line 181
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$200(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "application/octet-stream"

    .line 183
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$1100(Lcom/m5burner/app/JitActivity;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 184
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    const/16 v2, 0x641

    invoke-virtual {v1, v0, v2}, Lcom/m5burner/app/JitActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method synthetic lambda$key$6$com-m5burner-app-JitActivity$Host(IIZ)V
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$600(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/m5burner/app/JitActivity$Run;

    .line 200
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$700(Lcom/m5burner/app/JitActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    iget v1, v0, Lcom/m5burner/app/JitActivity$Run;->id:I

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    if-lt p2, p1, :cond_0

    const/16 p1, 0x44

    if-gt p2, p1, :cond_0

    .line 201
    iget-object p1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {p1}, Lcom/m5burner/app/JitActivity;->access$800(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda3;

    invoke-direct {v1, v0, p2, p3}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/JitActivity$Run;IZ)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$ready$0$com-m5burner-app-JitActivity$Host()V
    .locals 3

    .line 171
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/m5burner/app/JitActivity;->access$1202(Lcom/m5burner/app/JitActivity;Z)Z

    .line 172
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.m5SetForeground("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v2}, Lcom/m5burner/app/JitActivity;->access$1300(Lcom/m5burner/app/JitActivity;)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/m5burner/app/JitActivity;->access$1000(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$1400(Lcom/m5burner/app/JitActivity;)V

    return-void
.end method

.method synthetic lambda$start$3$com-m5burner-app-JitActivity$Host(I)V
    .locals 3

    .line 187
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$700(Lcom/m5burner/app/JitActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 188
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$900(Lcom/m5burner/app/JitActivity;)V

    .line 189
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$200(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/m5burner/app/JitActivity$Host;->supportsJit()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 193
    :cond_1
    new-instance v0, Lcom/m5burner/app/JitActivity$Run;

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {v1}, Lcom/m5burner/app/JitActivity;->access$200(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v1, p1, v2}, Lcom/m5burner/app/JitActivity$Run;-><init>(Lcom/m5burner/app/JitActivity;ILjava/io/File;)V

    .line 194
    iget-object p1, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {p1}, Lcom/m5burner/app/JitActivity;->access$600(Lcom/m5burner/app/JitActivity;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 195
    new-instance p1, Ljava/lang/Thread;

    const-string v1, "cardputer-jit"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    .line 190
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "window.m5NativeError("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",\'\u65e0\u6cd5\u542f\u52a8\u672c\u5730 JIT\')"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/m5burner/app/JitActivity;->access$1000(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V

    return-void
.end method

.method public ready()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 170
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda6;-><init>(Lcom/m5burner/app/JitActivity$Host;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public start(I)V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 186
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/JitActivity$Host;I)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public stop()V
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 197
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    new-instance v1, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda4;

    invoke-direct {v1, v0}, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/JitActivity;)V

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public supportsJit()Z
    .locals 2
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 167
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "arm64-v8a"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host;->this$0:Lcom/m5burner/app/JitActivity;

    .line 168
    invoke-static {v0}, Lcom/m5burner/app/JitActivity;->access$500(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
