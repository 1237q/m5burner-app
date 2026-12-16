.class final Lcom/m5burner/app/Jit2Activity$Keyboard;
.super Landroid/view/View;
.source "Jit2Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/Jit2Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Keyboard"
.end annotation


# static fields
.field private static final HALF_KEY:F = 27.0f

.field private static final PHOTO_H:F = 322.0f

.field private static final PHOTO_W:F = 846.0f


# instance fields
.field private final active:Landroid/util/SparseIntArray;

.field private final bottoms:[F

.field private final centers:[F

.field private final photo:Landroid/graphics/Bitmap;

.field private final pressEdge:Landroid/graphics/Paint;

.field private final pressFill:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/m5burner/app/Jit2Activity;

.field private final tops:[F


# direct methods
.method constructor <init>(Lcom/m5burner/app/Jit2Activity;)V
    .locals 3

    .line 466
    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    .line 467
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xe

    .line 459
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->centers:[F

    const/4 v0, 0x4

    .line 460
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->tops:[F

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->bottoms:[F

    .line 462
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressFill:Landroid/graphics/Paint;

    .line 463
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressEdge:Landroid/graphics/Paint;

    .line 464
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 468
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/Jit2Activity$Keyboard;->setLayerType(ILandroid/graphics/Paint;)V

    .line 470
    :try_start_0
    invoke-virtual {p1}, Lcom/m5burner/app/Jit2Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v2, "emulator/cardputer-keyboard.webp"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    :try_start_1
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 472
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception v2

    if-eqz v0, :cond_0

    .line 470
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    throw v2
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 473
    :catch_0
    :cond_1
    :goto_1
    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->photo:Landroid/graphics/Bitmap;

    .line 474
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressFill:Landroid/graphics/Paint;

    const v1, -0x66f49c0a

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 475
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressEdge:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 476
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressEdge:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 477
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressEdge:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v1}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void

    nop

    :array_0
    .array-data 4
        0x423c0000    # 47.0f
        0x42d20000    # 105.0f
        0x43240000    # 164.0f
        0x435e0000    # 222.0f
        0x438c8000    # 281.0f
        0x43a98000    # 339.0f
        0x43c70000    # 398.0f
        0x43e40000    # 456.0f
        0x4400c000    # 515.0f
        0x440f4000    # 573.0f
        0x441dc000    # 631.0f
        0x442c8000    # 690.0f
        0x443b0000    # 748.0f
        0x44498000    # 806.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x42a40000    # 82.0f
        0x43200000    # 160.0f
        0x436e0000    # 238.0f
    .end array-data

    :array_2
    .array-data 4
        0x42a40000    # 82.0f
        0x43200000    # 160.0f
        0x436e0000    # 238.0f
        0x43a10000    # 322.0f
    .end array-data
.end method

.method private codeAt(FF)I
    .locals 6

    const v0, 0x44538000    # 846.0f

    mul-float/2addr p1, v0

    .line 486
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x43a10000    # 322.0f

    mul-float/2addr p2, v0

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr p2, v1

    const/4 v1, 0x0

    cmpg-float v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_5

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    goto :goto_2

    .line 488
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->tops:[F

    const/4 v1, 0x1

    aget v3, v0, v1

    cmpg-float v3, p2, v3

    const/4 v4, 0x2

    if-gez v3, :cond_1

    move v3, v2

    goto :goto_0

    :cond_1
    aget v3, v0, v4

    cmpg-float v3, p2, v3

    if-gez v3, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    aget v0, v0, v3

    cmpg-float p2, p2, v0

    if-gez p2, :cond_3

    move v3, v4

    :cond_3
    :goto_0
    move p2, v2

    .line 489
    :goto_1
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->centers:[F

    array-length v5, v0

    if-ge p2, v5, :cond_5

    .line 490
    aget v0, v0, p2

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x41d80000    # 27.0f

    cmpg-float v0, v0, v5

    if-gtz v0, :cond_4

    .line 491
    div-int/lit8 p1, p2, 0x2

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr p1, v3

    rem-int/2addr p2, v4

    mul-int/lit8 p2, p2, 0x4

    add-int/2addr p1, p2

    add-int/2addr p1, v1

    return p1

    :cond_4
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    return v2
.end method

.method private highlight(Landroid/graphics/Canvas;IFF)V
    .locals 9

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    if-gez p2, :cond_0

    goto :goto_1

    .line 536
    :cond_0
    div-int/lit8 v1, p2, 0xa

    mul-int/lit8 v1, v1, 0x2

    rem-int/lit8 p2, p2, 0xa

    const/4 v2, 0x4

    if-lt p2, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    add-int/2addr v1, v0

    .line 537
    rem-int/2addr p2, v2

    if-ltz v1, :cond_3

    .line 538
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->centers:[F

    array-length v2, v0

    if-lt v1, v2, :cond_2

    goto :goto_1

    .line 539
    :cond_2
    aget v0, v0, v1

    mul-float/2addr v0, p3

    const/high16 v1, 0x41d80000    # 27.0f

    mul-float/2addr p3, v1

    sub-float v2, v0, p3

    add-float v4, v0, p3

    .line 541
    iget-object p3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->tops:[F

    aget p3, p3, p2

    mul-float v3, p3, p4

    iget-object p3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->bottoms:[F

    aget p2, p3, p2

    mul-float v5, p2, p4

    .line 542
    iget-object p2, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-static {p2, p3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float v6, p2

    iget-object p2, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {p2, p3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p2

    int-to-float v7, p2

    iget-object v8, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressFill:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 543
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {p1, p3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v6, p1

    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {p1, p3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float v7, p1

    iget-object v8, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->pressEdge:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_3
    :goto_1
    return-void
.end method

.method private release(I)V
    .locals 3

    .line 518
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result p1

    if-ltz p1, :cond_0

    .line 520
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/m5burner/app/Jit2Activity;->access$800(Lcom/m5burner/app/Jit2Activity;II)V

    .line 521
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->removeAt(I)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 526
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->photo:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 527
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getHeight()I

    move-result v4

    invoke-direct {v2, v1, v1, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 529
    :cond_0
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const v2, 0x44538000    # 846.0f

    div-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43a10000    # 322.0f

    div-float/2addr v2, v3

    .line 530
    :goto_0
    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v3

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/m5burner/app/Jit2Activity$Keyboard;->highlight(Landroid/graphics/Canvas;IFF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 481
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    int-to-float p2, p1

    const/high16 v0, 0x43a10000    # 322.0f

    mul-float/2addr p2, v0

    const v0, 0x44538000    # 846.0f

    div-float/2addr p2, v0

    .line 482
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/m5burner/app/Jit2Activity$Keyboard;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 498
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    const/4 v2, 0x5

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 508
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->size()I

    move-result p1

    sub-int/2addr p1, v1

    :goto_0
    if-ltz p1, :cond_1

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->release(I)V

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    .line 509
    :cond_1
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->invalidate()V

    goto :goto_2

    :cond_2
    if-eq v0, v1, :cond_3

    const/4 v2, 0x6

    if-ne v0, v2, :cond_5

    .line 511
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/Jit2Activity$Keyboard;->release(I)V

    .line 512
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->invalidate()V

    goto :goto_2

    .line 500
    :cond_4
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    .line 501
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    invoke-direct {p0, v2, v3}, Lcom/m5burner/app/Jit2Activity$Keyboard;->codeAt(FF)I

    move-result v2

    if-eqz v2, :cond_5

    .line 502
    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result v3

    if-gez v3, :cond_5

    .line 503
    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->active:Landroid/util/SparseIntArray;

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    invoke-virtual {v3, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 504
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity$Keyboard;->this$0:Lcom/m5burner/app/Jit2Activity;

    invoke-static {p1, v2, v1}, Lcom/m5burner/app/Jit2Activity;->access$800(Lcom/m5burner/app/Jit2Activity;II)V

    .line 505
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;->invalidate()V

    :cond_5
    :goto_2
    return v1
.end method
