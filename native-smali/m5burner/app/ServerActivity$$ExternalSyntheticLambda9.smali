.class public final synthetic Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/ServerActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/io/File;

.field public final synthetic f$3:Landroid/view/View;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;Ljava/io/File;Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$0:Lcom/m5burner/app/ServerActivity;

    iput-object p2, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$2:Ljava/io/File;

    iput-object p4, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$3:Landroid/view/View;

    iput-object p5, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$0:Lcom/m5burner/app/ServerActivity;

    iget-object v1, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$2:Ljava/io/File;

    iget-object v3, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$3:Landroid/view/View;

    iget-object v4, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;->f$4:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/m5burner/app/ServerActivity;->lambda$download$10$com-m5burner-app-ServerActivity(Ljava/lang/String;Ljava/io/File;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method
