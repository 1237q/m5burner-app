.class Lcom/m5burner/app/JitActivity$1;
.super Landroid/webkit/WebViewClient;
.source "JitActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/JitActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/JitActivity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/JitActivity;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/m5burner/app/JitActivity$1;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 3

    const-string p1, "emulator/"

    .line 73
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 74
    const-string v1, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "cardputer.local"

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "GET"

    .line 75
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto/16 :goto_2

    .line 76
    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_9

    .line 77
    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_1

    :cond_1
    const/4 v0, 0x1

    .line 78
    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    .line 80
    :try_start_0
    const-string v0, "firmware.bin"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 81
    iget-object p1, p0, Lcom/m5burner/app/JitActivity$1;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-static {p1}, Lcom/m5burner/app/JitActivity;->access$200(Lcom/m5burner/app/JitActivity;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    .line 82
    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$100()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 83
    :cond_2
    const-string p2, "application/octet-stream"

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {p2, v0}, Lcom/m5burner/app/JitActivity;->access$300(Ljava/lang/String;Ljava/io/InputStream;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 85
    :cond_3
    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$400()[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$100()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 86
    :cond_4
    const-string v0, ".wasm"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "application/wasm"

    goto :goto_0

    .line 87
    :cond_5
    const-string v0, ".js"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "text/javascript"

    goto :goto_0

    .line 88
    :cond_6
    const-string v0, ".css"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "text/css"

    goto :goto_0

    .line 89
    :cond_7
    const-string v0, ".webp"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "image/webp"

    goto :goto_0

    :cond_8
    const-string v0, "text/html"

    .line 90
    :goto_0
    iget-object v1, p0, Lcom/m5burner/app/JitActivity$1;->this$0:Lcom/m5burner/app/JitActivity;

    invoke-virtual {v1}, Lcom/m5burner/app/JitActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/m5burner/app/JitActivity;->access$300(Ljava/lang/String;Ljava/io/InputStream;)Landroid/webkit/WebResourceResponse;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 91
    :catch_0
    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$100()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 77
    :cond_9
    :goto_1
    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$100()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 75
    :cond_a
    :goto_2
    invoke-static {}, Lcom/m5burner/app/JitActivity;->access$100()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
