.class public final synthetic Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/ServerActivity;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/ServerActivity;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;->f$0:Lcom/m5burner/app/ServerActivity;

    iput-object p2, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;->f$0:Lcom/m5burner/app/ServerActivity;

    iget-object v1, p0, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;->f$1:Landroid/view/View;

    invoke-virtual {v0, v1}, Lcom/m5burner/app/ServerActivity;->lambda$download$9$com-m5burner-app-ServerActivity(Landroid/view/View;)V

    return-void
.end method
