.class public final synthetic Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/Bridge;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/Bridge;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;->f$0:Lcom/m5burner/app/Bridge;

    iput-boolean p2, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;->f$0:Lcom/m5burner/app/Bridge;

    iget-boolean v1, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda10;->f$1:Z

    invoke-virtual {v0, v1}, Lcom/m5burner/app/Bridge;->lambda$setTheme$9$com-m5burner-app-Bridge(Z)V

    return-void
.end method
