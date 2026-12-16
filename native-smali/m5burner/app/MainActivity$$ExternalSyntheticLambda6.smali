.class public final synthetic Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/MainActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/m5burner/app/MainActivity;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/m5burner/app/MainActivity;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/m5burner/app/MainActivity;->lambda$onBackPressed$9$com-m5burner-app-MainActivity(Ljava/lang/String;)V

    return-void
.end method
