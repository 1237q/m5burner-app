.class public final Lcom/m5burner/app/AboutActivity;
.super Landroid/app/Activity;
.source "AboutActivity.java"


# static fields
.field private static final ACCENT:I = -0xd07091

.field private static final CARD:I = -0x1

.field private static final DOUYIN_ID:Ljava/lang/String; = "46237530700"

.field private static final DOUYIN_NAME:Ljava/lang/String; = "Whitesmith"

.field private static final INK:I = -0xe9e9e7

.field private static final MUTED:I = -0xababa4

.field private static final PAGE:I = -0xd0d09

.field private static final SOFT:I = -0xd0a06


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 4

    .line 138
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 139
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x12

    const/4 v2, -0x1

    .line 140
    invoke-direct {p0, v2, v1}, Lcom/m5burner/app/AboutActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x10

    .line 141
    invoke-direct {p0, v1}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v1

    .line 142
    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 143
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 144
    invoke-direct {p0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 145
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 172
    invoke-virtual {p0}, Lcom/m5burner/app/AboutActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private infoRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .locals 7

    .line 89
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 90
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 91
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v3, 0x8

    .line 92
    invoke-direct {p0, v3}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v3, -0xababa4

    const/high16 v4, 0x41600000    # 14.0f

    .line 93
    invoke-direct {p0, p1, v4, v3, v1}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 94
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v5, 0x60

    invoke-direct {p0, v5}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_0

    const p1, -0xd07091

    goto :goto_0

    :cond_0
    const p1, -0xe9e9e7

    :goto_0
    const/high16 v3, 0x41800000    # 16.0f

    const/4 v5, 0x1

    .line 95
    invoke-direct {p0, p2, v3, p1, v5}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 96
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_1

    .line 98
    const-string p1, "\u590d\u5236"

    const p2, -0xd06030

    invoke-direct {p0, p1, v4, p2, v1}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 99
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 100
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 101
    invoke-direct {p0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 102
    invoke-direct {p0, v5}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p3

    const v1, -0x802f12

    invoke-virtual {p2, p3, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 103
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 p2, 0xe

    .line 104
    invoke-direct {p0, p2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p3

    const/4 v1, 0x7

    invoke-direct {p0, v1}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v2

    invoke-direct {p0, p2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, v1}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v1

    invoke-virtual {p1, p3, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 105
    new-instance p2, Lcom/m5burner/app/AboutActivity$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/m5burner/app/AboutActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/AboutActivity;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    return-object v0
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 156
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 158
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 160
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private paragraph(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0xe9e9e7

    const/4 v1, 0x0

    const/high16 v2, 0x41700000    # 15.0f

    .line 132
    invoke-direct {p0, p1, v2, v0, v1}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x4

    .line 133
    invoke-direct {p0, v0}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object p1
.end method

.method private round(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 165
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 166
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 167
    invoke-direct {p0, p2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private section(Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 118
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 119
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 120
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, 0x4

    .line 121
    invoke-direct {p0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v3

    const/16 v4, 0xc

    invoke-direct {p0, v4}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 122
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0xd07091

    .line 123
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 124
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v2

    const/16 v5, 0x12

    invoke-direct {p0, v5}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v5

    invoke-direct {v4, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0xe9e9e7

    const/4 v3, 0x1

    const/high16 v4, 0x41900000    # 18.0f

    .line 125
    invoke-direct {p0, p1, v4, v2, v3}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v2, 0x8

    .line 126
    invoke-direct {p0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v2, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 127
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private spacer(I)Landroid/view/View;
    .locals 3

    .line 150
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 151
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p0, p1}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result p1

    invoke-direct {v1, v2, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$infoRow$1$com-m5burner-app-AboutActivity(Landroid/view/View;)V
    .locals 2

    .line 106
    const-string p1, "clipboard"

    invoke-virtual {p0, p1}, Lcom/m5burner/app/AboutActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    if-eqz p1, :cond_0

    .line 108
    const-string v0, "douyin"

    const-string v1, "46237530700"

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 109
    const-string p1, "\u5df2\u590d\u5236\u6296\u97f3\u53f7"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onCreate$0$com-m5burner-app-AboutActivity(Landroid/view/View;)V
    .locals 0

    .line 43
    invoke-virtual {p0}, Lcom/m5burner/app/AboutActivity;->finish()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    .line 26
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 27
    invoke-virtual {v0}, Lcom/m5burner/app/AboutActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 28
    invoke-virtual {v0}, Lcom/m5burner/app/AboutActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x2000

    invoke-virtual {v1, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 30
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 31
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xd0d09

    .line 32
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 33
    invoke-virtual {v0, v1}, Lcom/m5burner/app/AboutActivity;->setContentView(Landroid/view/View;)V

    .line 35
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 36
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 37
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 38
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v7, 0x8

    .line 39
    invoke-direct {v0, v7}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v8

    invoke-direct {v0, v7}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v9

    const/16 v10, 0xe

    invoke-direct {v0, v10}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v11

    invoke-direct {v0, v7}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v12

    invoke-virtual {v4, v8, v9, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 40
    const-string v8, "\u2039"

    const/high16 v9, 0x41d00000    # 26.0f

    const v11, -0xe9e9e7

    invoke-direct {v0, v8, v9, v11, v5}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/16 v9, 0x11

    .line 41
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 42
    invoke-direct {v0, v7}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v12

    invoke-virtual {v8, v9, v5, v12, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 43
    new-instance v9, Lcom/m5burner/app/AboutActivity$$ExternalSyntheticLambda0;

    invoke-direct {v9, v0}, Lcom/m5burner/app/AboutActivity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/AboutActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v12, 0x28

    invoke-direct {v0, v12}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v9, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41900000    # 18.0f

    .line 45
    const-string v9, "\u5173\u4e8e"

    invoke-direct {v0, v9, v8, v11, v3}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v5, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 48
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 49
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 50
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 51
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0xc

    .line 52
    invoke-direct {v0, v12}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v15

    invoke-direct {v0, v12}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v7

    invoke-direct {v0, v12}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v11

    const/16 v6, 0x18

    invoke-direct {v0, v6}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v6

    invoke-virtual {v8, v15, v7, v11, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 53
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v2, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 54
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    invoke-direct {v0, v9}, Lcom/m5burner/app/AboutActivity;->section(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 57
    invoke-direct {v0}, Lcom/m5burner/app/AboutActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 58
    const-string v4, "\u514d\u8d39\u58f0\u660e"

    invoke-direct {v0, v4}, Lcom/m5burner/app/AboutActivity;->section(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 59
    const-string v4, "M5Burner \u662f\u514d\u8d39\u5de5\u5177\uff0c\u6240\u6709\u529f\u80fd\u5f00\u653e\u4f7f\u7528\uff0c\u4e0d\u5b58\u5728\u4efb\u4f55\u5f3a\u5236\u4ed8\u8d39\u9879\u76ee\u3002"

    invoke-direct {v0, v4}, Lcom/m5burner/app/AboutActivity;->paragraph(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    invoke-direct {v0, v12}, Lcom/m5burner/app/AboutActivity;->spacer(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    const-string v4, "\u91cd\u8981\u63d0\u9192\uff1a\u672c\u8f6f\u4ef6\u7981\u6b62\u552e\u5356\uff0c\u4efb\u4f55\u4ed8\u8d39\u51fa\u552e\u672c\u5e94\u7528\u7684\u884c\u4e3a\u5747\u5c5e\u76d7\u7248\u3002"

    invoke-direct {v0, v4}, Lcom/m5burner/app/AboutActivity;->paragraph(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 63
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 64
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, -0xd0a06

    .line 65
    invoke-direct {v0, v6, v10}, Lcom/m5burner/app/AboutActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-direct {v0, v10}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v6

    .line 67
    invoke-virtual {v4, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 68
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x10

    .line 69
    invoke-direct {v0, v2}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 70
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 71
    const-string v2, "\u5b98\u65b9\u6296\u97f3\u53f7"

    const-string v6, "Whitesmith\uff08\u5728\u6296\u97f3\u641c\u7d22\uff09"

    invoke-direct {v0, v2, v6, v5}, Lcom/m5burner/app/AboutActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    const-string v2, "\u6296\u97f3 ID"

    const-string v6, "46237530700"

    invoke-direct {v0, v2, v6, v3}, Lcom/m5burner/app/AboutActivity;->infoRow(Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    const-string v2, "\u5b98\u65b9\u6e20\u9053\u4ec5\u4ee5\u4e0a\u8ff0\u6296\u97f3\u53f7\u4e3a\u51c6\uff0c\u5b98\u65b9\u4e0d\u4f1a\u79c1\u4e0b\u7d22\u8981\u8d39\u7528\u3002"

    const/high16 v4, 0x41500000    # 13.0f

    const v6, -0xababa4

    invoke-direct {v0, v2, v4, v6, v5}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 76
    invoke-direct {v0, v10}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v5, v7, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 77
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 80
    invoke-direct {v0}, Lcom/m5burner/app/AboutActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 81
    const-string v2, "M5Burner \u00b7 Cardputer ADV"

    const/high16 v7, 0x41700000    # 15.0f

    const v9, -0xe9e9e7

    invoke-direct {v0, v2, v7, v9, v3}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    const-string v2, "\u7248\u672c 4.61-native-kb\uff08vc90\uff09\n\u6a21\u62df\u5668\uff1a\u539f\u751f ARM64 JIT \u5185\u6838\uff0c\u79bb\u7ebf\u53ef\u7528"

    invoke-direct {v0, v2, v4, v6, v5}, Lcom/m5burner/app/AboutActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x8

    .line 83
    invoke-direct {v0, v3}, Lcom/m5burner/app/AboutActivity;->dp(I)I

    move-result v3

    invoke-virtual {v2, v5, v3, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 84
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 85
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method
