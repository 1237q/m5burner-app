.class final Lcom/m5burner/app/Jit2Activity$Lcd;
.super Landroid/view/View;
.source "Jit2Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/Jit2Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Lcd"
.end annotation


# instance fields
.field private final bitmap:Landroid/graphics/Bitmap;

.field private final destination:Landroid/graphics/Rect;

.field private final paint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/m5burner/app/Jit2Activity;


# direct methods
.method constructor <init>(Lcom/m5burner/app/Jit2Activity;)V
    .locals 3

    .line 431
    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->this$0:Lcom/m5burner/app/Jit2Activity;

    .line 432
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x87

    .line 427
    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0xf0

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->bitmap:Landroid/graphics/Bitmap;

    .line 428
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->paint:Landroid/graphics/Paint;

    .line 429
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->destination:Landroid/graphics/Rect;

    const/high16 v0, -0x1000000

    .line 433
    invoke-virtual {p0, v0}, Lcom/m5burner/app/Jit2Activity$Lcd;->setBackgroundColor(I)V

    const/4 v0, 0x1

    .line 434
    invoke-virtual {p0, v0}, Lcom/m5burner/app/Jit2Activity$Lcd;->setClipToOutline(Z)V

    .line 435
    new-instance v0, Lcom/m5burner/app/Jit2Activity$Lcd$1;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/Jit2Activity$Lcd$1;-><init>(Lcom/m5burner/app/Jit2Activity$Lcd;Lcom/m5burner/app/Jit2Activity;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/Jit2Activity$Lcd;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    return-void
.end method


# virtual methods
.method clear()V
    .locals 2

    .line 443
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->bitmap:Landroid/graphics/Bitmap;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Bitmap;->eraseColor(I)V

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Lcd;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 451
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->destination:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Lcd;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Lcd;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 452
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->bitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->destination:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 446
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    mul-int/lit16 p2, p1, 0x87

    .line 447
    div-int/lit16 p2, p2, 0xf0

    invoke-virtual {p0, p1, p2}, Lcom/m5burner/app/Jit2Activity$Lcd;->setMeasuredDimension(II)V

    return-void
.end method

.method show([B)V
    .locals 1

    .line 442
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Lcd;->bitmap:Landroid/graphics/Bitmap;

    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Lcd;->invalidate()V

    return-void
.end method
