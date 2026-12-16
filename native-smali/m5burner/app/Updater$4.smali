.class Lcom/m5burner/app/Updater$4;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater;->loadInto(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 339
    iput-object p1, p0, Lcom/m5burner/app/Updater$4;->val$url:Ljava/lang/String;

    iput-object p2, p0, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/m5burner/app/Updater$4;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 341
    iget-object v0, p0, Lcom/m5burner/app/Updater$4;->val$url:Ljava/lang/String;

    invoke-static {v0}, Lcom/m5burner/app/Updater;->access$200(Ljava/lang/String;)[B

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 343
    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_1

    :goto_0
    return-void

    .line 345
    :cond_1
    iget-object v2, p0, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    new-instance v3, Lcom/m5burner/app/Updater$4$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/m5burner/app/Updater$4$1;-><init>(Lcom/m5burner/app/Updater$4;[BLandroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
