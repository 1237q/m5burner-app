.class Lcom/m5burner/app/Jit2Activity$Lcd$1;
.super Landroid/view/ViewOutlineProvider;
.source "Jit2Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Jit2Activity$Lcd;-><init>(Lcom/m5burner/app/Jit2Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/m5burner/app/Jit2Activity$Lcd;

.field final synthetic val$this$0:Lcom/m5burner/app/Jit2Activity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/Jit2Activity$Lcd;Lcom/m5burner/app/Jit2Activity;)V
    .locals 0

    .line 435
    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Lcd$1;->this$1:Lcom/m5burner/app/Jit2Activity$Lcd;

    iput-object p2, p0, Lcom/m5burner/app/Jit2Activity$Lcd$1;->val$this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-direct {p0}, Landroid/view/ViewOutlineProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public getOutline(Landroid/view/View;Landroid/graphics/Outline;)V
    .locals 6

    .line 437
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v4

    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity$Lcd$1;->this$1:Lcom/m5burner/app/Jit2Activity$Lcd;

    iget-object p1, p1, Lcom/m5burner/app/Jit2Activity$Lcd;->this$0:Lcom/m5burner/app/Jit2Activity;

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p1, v0}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v5, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v0, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Outline;->setRoundRect(IIIIF)V

    return-void
.end method
