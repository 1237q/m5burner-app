.class public final synthetic Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/JitActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/JitActivity;Ljava/io/File;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$0:Lcom/m5burner/app/JitActivity;

    iput-object p2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iput-object p3, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$0:Lcom/m5burner/app/JitActivity;

    iget-object v1, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iget-object v2, p0, Lcom/m5burner/app/JitActivity$$ExternalSyntheticLambda1;->f$2:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Lcom/m5burner/app/JitActivity;->lambda$onActivityResult$3$com-m5burner-app-JitActivity(Ljava/io/File;Landroid/net/Uri;)V

    return-void
.end method
