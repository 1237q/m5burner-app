.class Lcom/m5burner/app/Updater$4$1;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/Updater$4;

.field final synthetic val$bm:Landroid/graphics/Bitmap;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Lcom/m5burner/app/Updater$4;[BLandroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 345
    iput-object p1, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iput-object p2, p0, Lcom/m5burner/app/Updater$4$1;->val$data:[B

    iput-object p3, p0, Lcom/m5burner/app/Updater$4$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;[BLandroid/view/View;)V
    .locals 0

    .line 355
    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->access$600(Landroid/app/Activity;[B)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 347
    iget-object v0, p0, Lcom/m5burner/app/Updater$4$1;->val$data:[B

    invoke-static {v0}, Lcom/m5burner/app/Updater;->access$302([B)[B

    .line 348
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v1, v1, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 349
    iget-object v1, p0, Lcom/m5burner/app/Updater$4$1;->val$bm:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v1, 0x1

    .line 350
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 351
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 352
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 353
    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v2, v2, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 354
    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v2, v2, Lcom/m5burner/app/Updater$4;->val$box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    iget-object v0, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v0, v0, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v1, v1, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->val$data:[B

    new-instance v4, Lcom/m5burner/app/Updater$4$1$$ExternalSyntheticLambda0;

    invoke-direct {v4, v1, v2}, Lcom/m5burner/app/Updater$4$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;[B)V

    const-string v1, "\u4fdd\u5b58\u56fe\u7247\u5230\u76f8\u518c"

    invoke-static {v0, v1, v4}, Lcom/m5burner/app/NativeUi;->soft(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v0

    .line 356
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v2, v2, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    const/high16 v4, 0x42380000    # 46.0f

    invoke-static {v2, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 357
    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v2, v2, Lcom/m5burner/app/Updater$4;->val$a:Landroid/app/Activity;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 358
    iget-object v2, p0, Lcom/m5burner/app/Updater$4$1;->this$0:Lcom/m5burner/app/Updater$4;

    iget-object v2, v2, Lcom/m5burner/app/Updater$4;->val$box:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
