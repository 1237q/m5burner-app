.class public final synthetic Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/MainActivity;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/MainActivity;Ljava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/m5burner/app/MainActivity;

    iput-object p2, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;->f$0:Lcom/m5burner/app/MainActivity;

    iget-object v1, p0, Lcom/m5burner/app/MainActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/Exception;

    invoke-virtual {v0, v1}, Lcom/m5burner/app/MainActivity;->lambda$onActivityResult$7$com-m5burner-app-MainActivity(Ljava/lang/Exception;)V

    return-void
.end method
