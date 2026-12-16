.class public final synthetic Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/Bridge;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/Bridge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda12;->f$0:Lcom/m5burner/app/Bridge;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/Bridge$$ExternalSyntheticLambda12;->f$0:Lcom/m5burner/app/Bridge;

    invoke-virtual {v0}, Lcom/m5burner/app/Bridge;->lambda$pickFile$8$com-m5burner-app-Bridge()V

    return-void
.end method
