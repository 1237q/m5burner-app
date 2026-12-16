.class public final synthetic Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/m5burner/app/Jit2Activity$Run;


# direct methods
.method public synthetic constructor <init>(Lcom/m5burner/app/Jit2Activity$Run;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda3;->f$0:Lcom/m5burner/app/Jit2Activity$Run;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda3;->f$0:Lcom/m5burner/app/Jit2Activity$Run;

    invoke-static {v0}, Lcom/m5burner/app/Jit2Activity;->lambda$onStart$7(Lcom/m5burner/app/Jit2Activity$Run;)V

    return-void
.end method
