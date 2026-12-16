.class public final synthetic Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/Bridge;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/Bridge;Ljava/io/File;Ljava/lang/String;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$0:Lcom/m5burner/app/Bridge;

    iput-object p2, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$0:Lcom/m5burner/app/Bridge;

    iget-object v1, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda6;->f$4:Ljava/lang/String;

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/m5burner/app/Bridge;->lambda$editLocalFwNote$17$com-m5burner-app-Bridge(Ljava/io/File;Ljava/lang/String;Landroid/widget/EditText;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method
