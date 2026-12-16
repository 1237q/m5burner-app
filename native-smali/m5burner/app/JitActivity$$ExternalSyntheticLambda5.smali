.class public final synthetic Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/JitActivity;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/JitActivity;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;->f$0:Lcom/m5burner/app/JitActivity;

    iput-object p2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;->f$0:Lcom/m5burner/app/JitActivity;

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda5;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity;->lambda$onActivityResult$2$com-m5burner-app-JitActivity(Ljava/lang/String;)V

    return-void
.end method
