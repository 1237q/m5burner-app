.class public final synthetic Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/JitActivity$Run;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/JitActivity$Run;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;->f$0:Lcom/m5burner/app/JitActivity$Run;

    iput-boolean p2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;->f$0:Lcom/m5burner/app/JitActivity$Run;

    iget-boolean v1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda4;->f$1:Z

    invoke-static {v0, v1}, Lcom/m5burner/app/JitActivity;->lambda$sendForeground$0(Lcom/m5burner/app/JitActivity$Run;Z)V

    return-void
.end method
