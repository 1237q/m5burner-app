.class Lcom/m5burner/app/WebActivity$1;
.super Landroid/webkit/WebViewClient;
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

.field final synthetic val$title:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/m5burner/app/WebActivity;Landroid/widget/TextView;)V
    .locals 0

    .line 178
    iput-object p1, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    iput-object p2, p0, Lcom/m5burner/app/WebActivity$1;->val$title:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 2

    if-eqz p2, :cond_0

    const-string v0, "cover-edit"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "pick=1"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->startCoverPick()V

    .line 199
    :cond_0
    :try_start_0
    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 200
    :catch_0
    const-string v0, ""

    .line 202
    :goto_0
    invoke-static {p2}, Lcom/m5burner/app/WebActivity;->access$300(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 203
    iget-object p2, p0, Lcom/m5burner/app/WebActivity$1;->val$title:Landroid/widget/TextView;

    const-string v0, "Cardputer ADV \u00b7 \u517c\u5bb9\u6a21\u5f0f"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    iget-object p2, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p2, p1}, Lcom/m5burner/app/WebActivity;->access$400(Lcom/m5burner/app/WebActivity;Landroid/webkit/WebView;)V

    return-void

    :cond_1
    if-eqz v0, :cond_2

    .line 207
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 208
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$1;->val$title:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 8

    .line 181
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$000(Lcom/m5burner/app/WebActivity;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "GET"

    .line 182
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    .line 183
    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$000(Lcom/m5burner/app/WebActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 185
    :cond_0
    :try_start_0
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "application/octet-stream"

    const-string v4, "OK"

    const-string p1, "Cache-Control"

    const-string p2, "no-store"

    .line 186
    invoke-static {p1, p2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    .line 187
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p1}, Lcom/m5burner/app/WebActivity;->access$100(Lcom/m5burner/app/WebActivity;)Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/io/FileInputStream;

    iget-object p2, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p2}, Lcom/m5burner/app/WebActivity;->access$200(Lcom/m5burner/app/WebActivity;)Ljava/io/File;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    .line 188
    :cond_1
    iget-object p1, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-virtual {p1}, Lcom/m5burner/app/WebActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object p2, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-static {p2}, Lcom/m5burner/app/WebActivity;->access$100(Lcom/m5burner/app/WebActivity;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    :goto_0
    move-object v6, p1

    const/4 v2, 0x0

    const/16 v3, 0xc8

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 190
    :catch_0
    new-instance v1, Landroid/webkit/WebResourceResponse;

    .line 191
    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v7, Ljava/io/ByteArrayInputStream;

    const/4 p1, 0x0

    new-array p1, p1, [B

    invoke-direct {v7, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v2, "text/plain"

    const-string v3, "UTF-8"

    const/16 v4, 0x194

    const-string v5, "Not Found"

    invoke-direct/range {v1 .. v7}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v1

    :cond_2
    :goto_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    if-eqz p2, :cond_0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "m5back:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    if-eqz p2, :cond_0

    const-string v0, "m5back:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/WebActivity$1;->this$0:Lcom/m5burner/app/WebActivity;

    invoke-virtual {v0}, Lcom/m5burner/app/WebActivity;->finish()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
