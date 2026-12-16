.class Lcom/m5burner/app/FeedbackActivity$1$2;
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


# direct methods
.method constructor <init>(Lcom/m5burner/app/FeedbackActivity$1;)V
    .locals 0

    .line 218
    iput-object p1, p0, Lcom/m5burner/app/FeedbackActivity$1$2;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 220
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$2;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$100(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 221
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1$2;->this$1:Lcom/m5burner/app/FeedbackActivity$1;

    iget-object v0, v0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v0}, Lcom/m5burner/app/FeedbackActivity;->access$200(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u7f51\u7edc\u5f02\u5e38\uff0c\u63d0\u4ea4\u5931\u8d25\uff0c\u8bf7\u7a0d\u540e\u91cd\u8bd5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
