.class Lcom/m5burner/app/Updater$3$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/Updater$3;

.field final synthetic val$bm:Landroid/graphics/Bitmap;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/m5burner/app/Updater$3;[BLandroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcom/m5burner/app/Updater$3$1;->this$0:Lcom/m5burner/app/Updater$3;

    iput-object p2, p0, Lcom/m5burner/app/Updater$3$1;->val$data:[B

    iput-object p3, p0, Lcom/m5burner/app/Updater$3$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 322
    iget-object v0, p0, Lcom/m5burner/app/Updater$3$1;->val$data:[B

    invoke-static {v0}, Lcom/m5burner/app/Updater;->access$302([B)[B

    .line 323
    iget-object v0, p0, Lcom/m5burner/app/Updater$3$1;->this$0:Lcom/m5burner/app/Updater$3;

    iget-object v0, v0, Lcom/m5burner/app/Updater$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Updater$3$1;->this$0:Lcom/m5burner/app/Updater$3;

    iget-object v0, v0, Lcom/m5burner/app/Updater$3;->val$d:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 324
    :goto_0
    invoke-static {v0}, Lcom/m5burner/app/Updater;->access$400(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 326
    iget-object v3, p0, Lcom/m5burner/app/Updater$3$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 327
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 329
    :cond_1
    const-string v1, "imghint"

    invoke-static {v0, v1}, Lcom/m5burner/app/Updater;->access$500(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 330
    iget-object v1, p0, Lcom/m5burner/app/Updater$3$1;->this$0:Lcom/m5burner/app/Updater$3;

    iget-boolean v1, v1, Lcom/m5burner/app/Updater$3;->val$hint:Z

    if-eqz v1, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method
