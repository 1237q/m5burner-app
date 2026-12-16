.class public final synthetic Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/JitActivity;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/JitActivity;Landroid/net/Uri;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$0:Lcom/m5burner/app/JitActivity;

    iput-object p2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iput p3, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$0:Lcom/m5burner/app/JitActivity;

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$1:Landroid/net/Uri;

    iget v2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda0;->f$2:I

    invoke-virtual {v0, v1, v2}, Lcom/m5burner/app/JitActivity;->lambda$onActivityResult$1$com-m5burner-app-JitActivity(Landroid/net/Uri;I)V

    return-void
.end method
