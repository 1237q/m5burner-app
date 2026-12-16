.class Lcom/m5burner/app/MainActivity$3;
.super Landroid/webkit/WebViewClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/MainActivity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/MainActivity;)V
    .locals 0

    .line 139
    iput-object p1, p0, Lcom/m5burner/app/MainActivity$3;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    const/4 p1, 0x1

    if-nez p2, :cond_0

    return p1

    .line 145
    :cond_0
    const-string v0, "file://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    return p1

    .line 148
    :cond_1
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$3;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-virtual {v0, p2}, Lcom/m5burner/app/MainActivity;->openInternal(Ljava/lang/String;)V

    return p1
.end method
