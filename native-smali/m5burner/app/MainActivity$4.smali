.class Lcom/m5burner/app/MainActivity$4;
.super Landroid/webkit/WebChromeClient;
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

    .line 157
    iput-object p1, p0, Lcom/m5burner/app/MainActivity$4;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method static synthetic lambda$onJsAlert$0(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 166
    invoke-virtual {p0}, Landroid/webkit/JsResult;->confirm()V

    return-void
.end method

.method static synthetic lambda$onJsAlert$1(Landroid/webkit/JsResult;Landroid/content/DialogInterface;)V
    .locals 0

    .line 167
    invoke-virtual {p0}, Landroid/webkit/JsResult;->cancel()V

    return-void
.end method

.method static synthetic lambda$onJsConfirm$2(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 180
    invoke-virtual {p0}, Landroid/webkit/JsResult;->confirm()V

    return-void
.end method

.method static synthetic lambda$onJsConfirm$3(Landroid/webkit/JsResult;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 181
    invoke-virtual {p0}, Landroid/webkit/JsResult;->cancel()V

    return-void
.end method

.method static synthetic lambda$onJsConfirm$4(Landroid/webkit/JsResult;Landroid/content/DialogInterface;)V
    .locals 0

    .line 182
    invoke-virtual {p0}, Landroid/webkit/JsResult;->cancel()V

    return-void
.end method


# virtual methods
.method public onJsAlert(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 1

    .line 160
    iget-object p1, p0, Lcom/m5burner/app/MainActivity$4;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-virtual {p1}, Lcom/m5burner/app/MainActivity;->isFinishing()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 161
    invoke-virtual {p4}, Landroid/webkit/JsResult;->cancel()V

    return p2

    .line 164
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/m5burner/app/MainActivity$4;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda3;

    invoke-direct {p3, p4}, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda3;-><init>(Landroid/webkit/JsResult;)V

    .line 166
    const-string v0, "\u597d"

    invoke-virtual {p1, v0, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda4;

    invoke-direct {p3, p4}, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda4;-><init>(Landroid/webkit/JsResult;)V

    .line 167
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 168
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return p2
.end method

.method public onJsConfirm(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsResult;)Z
    .locals 1

    .line 174
    iget-object p1, p0, Lcom/m5burner/app/MainActivity$4;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-virtual {p1}, Lcom/m5burner/app/MainActivity;->isFinishing()Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_0

    .line 175
    invoke-virtual {p4}, Landroid/webkit/JsResult;->cancel()V

    return p2

    .line 178
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/m5burner/app/MainActivity$4;->this$0:Lcom/m5burner/app/MainActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 179
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {p3, p4}, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda0;-><init>(Landroid/webkit/JsResult;)V

    .line 180
    const-string v0, "\u5220\u9664"

    invoke-virtual {p1, v0, p3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda1;

    invoke-direct {p3, p4}, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda1;-><init>(Landroid/webkit/JsResult;)V

    .line 181
    const-string v0, "\u53d6\u6d88"

    invoke-virtual {p1, v0, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p3, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda2;

    invoke-direct {p3, p4}, Lcom/m5burner/app/MainActivity$4$$ExternalSyntheticLambda2;-><init>(Landroid/webkit/JsResult;)V

    .line 182
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 183
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return p2
.end method
