.class Lcom/m5burner/app/FeedbackActivity$1$1;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/FeedbackActivity$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/m5burner/app/FeedbackActivity$1;

.field final synthetic val$ok:Z


# direct methods
.method constructor <init>(Lcom/m5burner/app/FeedbackActivity$1;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 204
    iput-object p1, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iput-boolean p2, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->val$ok:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 206
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$100(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 207
    iget-boolean v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->val$ok:Z

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$200(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u5df2\u6536\u5230\uff0c\u611f\u8c22\u53cd\u9988\u3002\u4f5c\u8005\u4f1a\u5c3d\u5feb\u67e5\u770b\u3002"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$300(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/EditText;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 210
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$400(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    const-string v1, "\u53cd\u9988\u5df2\u63d0\u4ea4"

    invoke-static {v0, v1}, Lcom/m5burner/app/FeedbackActivity;->access$500(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;)V

    return-void

    .line 213
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$1;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$200(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u63d0\u4ea4\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
