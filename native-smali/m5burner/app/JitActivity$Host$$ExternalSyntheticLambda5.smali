.class public final synthetic Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/JitActivity$Host;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/JitActivity$Host;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;->f$0:Lcom/m5burner/app/JitActivity$Host;

    iput p2, p0, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;->f$0:Lcom/m5burner/app/JitActivity$Host;

    iget v1, p0, Lcom/m5burner/app/JitActivity$Host$$ExternalSyntheticLambda5;->f$1:I

    invoke-virtual {v0, v1}, Lcom/m5burner/app/JitActivity$Host;->lambda$start$3$com-m5burner-app-JitActivity$Host(I)V

    return-void
.end method
