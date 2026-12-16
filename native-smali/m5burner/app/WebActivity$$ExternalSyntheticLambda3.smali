.class public final synthetic Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/WebActivity;

.field public final synthetic f$1:Landroid/webkit/WebView;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/WebActivity;Landroid/webkit/WebView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;->f$0:Lcom/m5burner/app/WebActivity;

    iput-object p2, p0, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;->f$1:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;->f$0:Lcom/m5burner/app/WebActivity;

    iget-object v1, p0, Lcom/m5burner/app/WebActivity$$ExternalSyntheticLambda3;->f$1:Landroid/webkit/WebView;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/m5burner/app/WebActivity;->lambda$configureCardputerEmulator$2$com-m5burner-app-WebActivity(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method
