.class Lcom/m5burner/app/Updater$2$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/Updater$2;

.field final synthetic val$json:Lorg/json/JSONObject;

.field final synthetic val$stop:Z


# direct methods
.method constructor <init>(Lcom/m5burner/app/Updater$2;ZLorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/m5burner/app/Updater$2$1;->this$0:Lcom/m5burner/app/Updater$2;

    iput-boolean p2, p0, Lcom/m5burner/app/Updater$2$1;->val$stop:Z

    iput-object p3, p0, Lcom/m5burner/app/Updater$2$1;->val$json:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 84
    iget-boolean v0, p0, Lcom/m5burner/app/Updater$2$1;->val$stop:Z

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/m5burner/app/Updater$2$1;->this$0:Lcom/m5burner/app/Updater$2;

    iget-object v0, v0, Lcom/m5burner/app/Updater$2;->val$a:Landroid/app/Activity;

    const-string v1, "\u670d\u52a1\u5df2\u505c\u6b62"

    const-string v2, "\u8be5\u8bbe\u5907\u6216\u8be5\u526f\u672c\u5df2\u88ab\u5b98\u65b9\u505c\u7528\u3002\n\n\u8bf7\u4f7f\u7528\u5b98\u65b9\u6e20\u9053\u4e0b\u8f7d\u7684\u6b63\u7248\u5e94\u7528\u3002"

    invoke-static {v0, v1, v2}, Lcom/m5burner/app/Updater;->block(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Updater$2$1;->this$0:Lcom/m5burner/app/Updater$2;

    iget-object v0, v0, Lcom/m5burner/app/Updater$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/m5burner/app/Updater$2$1;->this$0:Lcom/m5burner/app/Updater$2;

    iget-object v1, v1, Lcom/m5burner/app/Updater$2;->val$p:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/m5burner/app/Updater$2$1;->this$0:Lcom/m5burner/app/Updater$2;

    iget v2, v2, Lcom/m5burner/app/Updater$2;->val$local:I

    iget-object v3, p0, Lcom/m5burner/app/Updater$2$1;->val$json:Lorg/json/JSONObject;

    invoke-static {v0, v1, v2, v3}, Lcom/m5burner/app/Updater;->access$100(Landroid/app/Activity;Landroid/content/SharedPreferences;ILorg/json/JSONObject;)V

    return-void
.end method
