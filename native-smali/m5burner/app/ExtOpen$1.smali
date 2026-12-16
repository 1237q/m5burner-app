.class Lcom/m5burner/app/ExtOpen$1;
.super Ljava/lang/Object;
.source "ExtOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/ExtOpen;->checkLater()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/ExtOpen;


# direct methods
.method constructor <init>(Lcom/m5burner/app/ExtOpen;)V
    .registers 2

    .line 52
    iput-object p1, p0, Lcom/m5burner/app/ExtOpen$1;->this$0:Lcom/m5burner/app/ExtOpen;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 54
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen$1;->this$0:Lcom/m5burner/app/ExtOpen;

    # getter for: Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;
    invoke-static {v0}, Lcom/m5burner/app/ExtOpen;->access$000(Lcom/m5burner/app/ExtOpen;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_d

    :catchall_b
    move-exception v0

    const/4 v0, 0x1

    .line 55
    :goto_d
    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/m5burner/app/ExtOpen$1;->this$0:Lcom/m5burner/app/ExtOpen;

    const-string v1, "\u5df2\u8df3\u51fa\u5230\u5916\u90e8\u5e94\u7528"

    # invokes: Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/m5burner/app/ExtOpen;->access$100(Lcom/m5burner/app/ExtOpen;Ljava/lang/String;)V

    return-void

    .line 56
    :cond_17
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen$1;->this$0:Lcom/m5burner/app/ExtOpen;

    # invokes: Lcom/m5burner/app/ExtOpen;->next()V
    invoke-static {v0}, Lcom/m5burner/app/ExtOpen;->access$200(Lcom/m5burner/app/ExtOpen;)V

    .line 57
    return-void
.end method
