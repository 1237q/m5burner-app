.class public final Lcom/m5burner/app/PaperUi;
.super Ljava/lang/Object;
.source "PaperUi.java"


# static fields
.field private static final STRIPES:[I

.field private static seq:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    .line 24
    nop

    .line 25
    nop

    .line 23
    sput-object v0, Lcom/m5burner/app/PaperUi;->STRIPES:[I

    .line 27
    const/4 v0, 0x0

    sput v0, Lcom/m5burner/app/PaperUi;->seq:I

    return-void

    nop

    :array_0
    .array-data 4
        -0xd09028
        -0x17cbd6
        -0xe05fb6
        -0x75b041
        -0xd8bf4
        -0x3c00
        -0xe8e8e4
        -0x909088
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static card(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 4

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 134
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    invoke-static {p0}, Lcom/m5burner/app/PaperUi;->cardBgAuto(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 136
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {p0, v1}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v1

    .line 137
    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v2

    .line 138
    invoke-virtual {v0, v2, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 139
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 140
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 141
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    return-object v0
.end method

.method public static cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 63
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, p1, v0}, Lcom/m5burner/app/PaperUi;->cardBg(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static cardBg(Landroid/content/Context;IF)Landroid/graphics/drawable/Drawable;
    .locals 13

    .line 69
    const v0, -0x1d1d1a

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x1

    const/4 v3, 0x1

    :try_start_0
    invoke-static {p0, p2}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    .line 70
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 71
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 72
    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 73
    invoke-static {p0, v1}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {v5, v4, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 75
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 76
    invoke-virtual {v4, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 77
    const/16 p1, 0x8

    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-virtual {v4, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 79
    new-instance p1, Landroid/graphics/drawable/LayerDrawable;

    const/4 v12, 0x2

    new-array v6, v12, [Landroid/graphics/drawable/Drawable;

    const/4 v7, 0x0

    aput-object v5, v6, v7

    aput-object v4, v6, v3

    invoke-direct {p1, v6}, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V

    .line 80
    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/drawable/LayerDrawable;->setLayerInset(IIIII)V

    .line 81
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x17

    if-lt v4, v5, :cond_0

    .line 82
    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v12, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/drawable/LayerDrawable;->setLayerWidth(II)V

    .line 83
    const/16 v4, 0x73

    invoke-virtual {p1, v3, v4}, Landroid/graphics/drawable/LayerDrawable;->setLayerGravity(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    :cond_0
    return-object p1

    .line 86
    :catchall_0
    move-exception p1

    .line 87
    invoke-static {p0, v1}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v2, p0, p2, p1, v0}, Lcom/m5burner/app/PaperUi;->plain(ILandroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public static cardBgAuto(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 101
    sget-object v0, Lcom/m5burner/app/PaperUi;->STRIPES:[I

    sget v1, Lcom/m5burner/app/PaperUi;->seq:I

    array-length v2, v0

    rem-int v2, v1, v2

    aget v0, v0, v2

    .line 102
    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/m5burner/app/PaperUi;->seq:I

    .line 103
    invoke-static {p0, v0}, Lcom/m5burner/app/PaperUi;->cardBg(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static chip(Landroid/content/Context;Landroid/widget/TextView;)V
    .locals 4

    .line 111
    :try_start_0
    const-string v0, "\u2190"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 112
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 113
    const v0, -0xe8e8e4

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 114
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 115
    const/16 v0, 0x11

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 116
    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 117
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 118
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v1, -0x1d1d1a

    const/4 v2, -0x1

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, p0, v3, v0, v1}, Lcom/m5burner/app/PaperUi;->plain(ILandroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 119
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 120
    return-void
.end method

.method public static darkButton(Landroid/content/Context;Landroid/widget/Button;)V
    .locals 2

    .line 148
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 149
    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 150
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 151
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 152
    const v1, -0xe8e8e4

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 153
    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 154
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 155
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 156
    return-void
.end method

.method public static gridBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 11

    .line 43
    const/high16 v0, 0x41800000    # 16.0f

    const/4 v1, -0x1

    :try_start_0
    invoke-static {p0, v0}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result v0

    .line 44
    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    const/16 v0, 0x8

    .line 45
    :cond_0
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 46
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 47
    invoke-virtual {v9, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 48
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    .line 49
    const v3, 0x7202022

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 51
    const/4 v4, 0x0

    const/high16 v5, 0x3f000000    # 0.5f

    int-to-float v0, v0

    const/high16 v7, 0x3f000000    # 0.5f

    move-object v3, v9

    move v6, v0

    move-object v8, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 52
    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    const/high16 v6, 0x3f000000    # 0.5f

    move-object v3, v9

    move v7, v0

    move-object v8, v10

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 53
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 54
    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;->setTileModeXY(Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 55
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v2, v3}, Landroid/graphics/Bitmap;->setDensity(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    return-object v0

    .line 57
    :catchall_0
    move-exception v0

    .line 58
    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-static {v1, p0, v0, v2, v2}, Lcom/m5burner/app/PaperUi;->plain(ILandroid/content/Context;FII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static line()I
    .locals 1

    .line 162
    const v0, -0x15151e

    return v0
.end method

.method private static plain(ILandroid/content/Context;FII)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 92
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 93
    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 94
    const/4 p0, 0x0

    cmpl-float p0, p2, p0

    if-lez p0, :cond_0

    invoke-static {p1, p2}, Lcom/m5burner/app/PaperUi;->px(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 95
    :cond_0
    if-lez p3, :cond_1

    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 96
    :cond_1
    return-object v0
.end method

.method public static px(Landroid/content/Context;F)I
    .locals 1

    .line 33
    nop

    .line 34
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 33
    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    nop

    .line 33
    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0

    .line 35
    :catchall_0
    move-exception p0

    .line 36
    float-to-int p0, p1

    return p0
.end method

.method public static resetSeq()V
    .locals 1

    .line 106
    const/4 v0, 0x0

    sput v0, Lcom/m5burner/app/PaperUi;->seq:I

    return-void
.end method

.method public static text1()I
    .locals 1

    .line 160
    const v0, -0xe8e8e4

    return v0
.end method

.method public static text2()I
    .locals 1

    .line 158
    const v0, -0xababa4

    return v0
.end method

.method public static title(Landroid/widget/TextView;)V
    .locals 1

    .line 125
    const/high16 v0, 0x41a00000    # 20.0f

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 126
    const v0, -0xe8e8e4

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 127
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 128
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 129
    return-void
.end method
