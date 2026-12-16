.class Lcom/m5burner/app/WebActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "WebActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/WebActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/WebActivity;

.field final synthetic val$progress:Landroid/widget/ProgressBar;

.field final synthetic val$title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/m5burner/app/WebActivity;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    iput-object p2, p0, Lcom/m5burner/app/WebActivity$2;->val$progress:Landroid/widget/ProgressBar;

    iput-object p3, p0, Lcom/m5burner/app/WebActivity$2;->val$title:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 1

    .line 235
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->val$progress:Landroid/widget/ProgressBar;

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 236
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->val$progress:Landroid/widget/ProgressBar;

    const/16 v0, 0x64

    if-lt p2, v0, :cond_0

    const/16 p2, 0x8

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    return-void
.end method

.method public onReceivedTitle(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 0

    .line 241
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$300(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "http"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 242
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->val$title:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/webkit/WebView;",
            "Landroid/webkit/ValueCallback<",
            "[",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/webkit/WebChromeClient$FileChooserParams;",
            ")Z"
        }
    .end annotation

    .line 216
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p1

    const-string v3, "/m5/userfw/cover-page"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$300(Ljava/lang/String;)Z

    move-result p1

    :goto_0
    const/4 p3, 0x0

    if-nez p1, :cond_1

    return p3

    .line 217
    :cond_1
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$500(Lcom/m5burner/app/WebActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$500(Lcom/m5burner/app/WebActivity;)Landroid/webkit/ValueCallback;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 218
    :cond_2
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1, p2}, Lcom/m5burner/app/WebActivity;->access$502(Lcom/m5burner/app/WebActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 219
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 220
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 221
    const-string v1, "*/*"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 223
    :try_start_0
    iget-object v1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    const/16 v2, 0x515

    invoke-virtual {v1, p1, v2}, Lcom/m5burner/app/WebActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 225
    :catch_0
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1, v0}, Lcom/m5burner/app/WebActivity;->access$502(Lcom/m5burner/app/WebActivity;Landroid/webkit/ValueCallback;)Landroid/webkit/ValueCallback;

    .line 226
    invoke-interface {p2, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 227
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$2;->this$0:Lcom/m5burner/app/WebActivity;

    const-string p2, "\u6ca1\u6709\u53ef\u7528\u7684\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p1, p2, p3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 228
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    const/4 p1, 0x1

    return p1
.end method
