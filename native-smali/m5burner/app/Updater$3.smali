.class Lcom/m5burner/app/Updater$3;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater;->attach(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$hint:Z

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/app/Dialog;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 314
    iput-object p1, p0, Lcom/m5burner/app/Updater$3;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/m5burner/app/Updater$3;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/m5burner/app/Updater$3;->val$d:Landroid/app/Dialog;

    iput-boolean p4, p0, Lcom/m5burner/app/Updater$3;->val$hint:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 316
    iget-object v0, p0, Lcom/m5burner/app/Updater$3;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lcom/m5burner/app/Updater;->access$200(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 318
    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    :goto_0
    return-void

    .line 320
    :cond_1
    iget-object v2, p0, Lcom/m5burner/app/Updater$3;->val$a:Landroid/app/Activity;

    new-instance v3, Lcom/m5burner/app/Updater$3$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/m5burner/app/Updater$3$1;-><init>(Lcom/m5burner/app/Updater$3;[BLandroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
