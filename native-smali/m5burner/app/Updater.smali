.class public final Lcom/m5burner/app/Updater;
.super Ljava/lang/Object;
.source "Updater.java"


# static fields
.field private static lastImg:[B


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/app/Activity;)V
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/m5burner/app/Updater;->start(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$100(Landroid/app/Activity;Landroid/content/SharedPreferences;ILorg/json/JSONObject;)V
    .locals 0

    .line 36
    invoke-static {p0, p1, p2, p3}, Lcom/m5burner/app/Updater;->show(Landroid/app/Activity;Landroid/content/SharedPreferences;ILorg/json/JSONObject;)V

    return-void
.end method

.method static synthetic access$200(Ljava/lang/String;)[B
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/m5burner/app/Updater;->fetch(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$302([B)[B
    .locals 0

    .line 36
    sput-object p0, Lcom/m5burner/app/Updater;->lastImg:[B

    return-object p0
.end method

.method static synthetic access$400(Landroid/view/View;)Landroid/widget/ImageView;
    .locals 0

    .line 36
    invoke-static {p0}, Lcom/m5burner/app/Updater;->findImg(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->findTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Landroid/app/Activity;[B)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->saveBytes(Landroid/app/Activity;[B)V

    return-void
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method private static attach(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 2

    .line 314
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Updater$3;

    invoke-direct {v1, p2, p0, p1, p3}, Lcom/m5burner/app/Updater$3;-><init>(Ljava/lang/String;Landroid/app/Activity;Landroid/app/Dialog;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 334
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static bind(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 2

    .line 246
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 247
    :goto_0
    invoke-static {v0}, Lcom/m5burner/app/Updater;->findGo(Landroid/view/View;)Landroid/widget/Button;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 249
    :cond_1
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 250
    const-string p0, "\u77e5\u9053\u4e86"

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 251
    new-instance p0, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda4;

    invoke-direct {p0, p1}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 253
    :cond_2
    new-instance v1, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda5;

    invoke-direct {v1, p1, p0, p2}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda5;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static bindNotice(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 3

    .line 262
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 263
    :goto_0
    invoke-static {v0}, Lcom/m5burner/app/Updater;->findGo(Landroid/view/View;)Landroid/widget/Button;

    move-result-object v1

    .line 264
    invoke-static {v0}, Lcom/m5burner/app/Updater;->findLater(Landroid/view/View;)Landroid/widget/Button;

    move-result-object v0

    if-eqz v1, :cond_2

    .line 266
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 268
    const-string v2, "\u7acb\u5373\u52a0\u5165"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 269
    new-instance v2, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 273
    :cond_1
    const-string p2, "\u77e5\u9053\u4e86"

    invoke-virtual {v1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 274
    new-instance p2, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda1;

    invoke-direct {p2, p1}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_1
    if-eqz v0, :cond_4

    if-eqz p3, :cond_3

    .line 279
    const-string p1, "\u4fdd\u5b58\u56fe\u7247"

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 280
    new-instance p1, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 282
    :cond_3
    const-string p0, "\u5173\u95ed"

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 283
    new-instance p0, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda3;

    invoke-direct {p0, p1}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda3;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    return-void
.end method

.method public static block(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 134
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 135
    :cond_0
    const-string v0, ""

    invoke-static {p0, p1, v0, p2, v0}, Lcom/m5burner/app/Updater;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    .line 136
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 137
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_1

    move-object p2, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p2

    :goto_0
    invoke-static {p2}, Lcom/m5burner/app/Updater;->findGo(Landroid/view/View;)Landroid/widget/Button;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 139
    const-string v1, "\u9000\u51fa"

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 140
    new-instance v1, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1, p0}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda7;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    :cond_2
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lcom/m5burner/app/Updater;->findLater(Landroid/view/View;)Landroid/widget/Button;

    move-result-object p0

    if-eqz p0, :cond_4

    const/16 p1, 0x8

    .line 143
    invoke-virtual {p0, p1}, Landroid/widget/Button;->setVisibility(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method private static card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;
    .locals 16

    move-object/from16 v0, p0

    .line 160
    new-instance v1, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 161
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const/4 v3, 0x0

    .line 162
    invoke-virtual {v1, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 164
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 165
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v5, -0x1

    const/high16 v6, 0x41a00000    # 20.0f

    .line 166
    invoke-static {v5, v6, v0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 167
    invoke-static {v0, v6}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 168
    invoke-virtual {v4, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 170
    invoke-static {v0}, Lcom/m5burner/app/NativeUi;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 171
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v8, -0xffa23b

    const/high16 v9, 0x40000000    # 2.0f

    .line 172
    invoke-static {v8, v9, v0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 173
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v0, v9}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41900000    # 18.0f

    invoke-static {v0, v11}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v7, -0xe9e9e7

    move-object/from16 v8, p1

    .line 174
    invoke-static {v0, v8, v11, v7, v2}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v10, 0x41000000    # 8.0f

    .line 175
    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v8, v12, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 176
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/high16 v8, 0x41500000    # 13.0f

    const/high16 v12, 0x41200000    # 10.0f

    const v14, -0xababa4

    if-nez v6, :cond_0

    move-object/from16 v6, p2

    .line 180
    invoke-static {v0, v6, v8, v14, v3}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 181
    invoke-static {v0, v12}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v6, v3, v15, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 182
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    :cond_0
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v11, 0x41600000    # 14.0f

    if-nez v6, :cond_1

    move-object/from16 v6, p3

    .line 185
    invoke-static {v0, v6, v11, v7, v3}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v10, 0x40400000    # 3.0f

    .line 186
    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v6, v10, v15}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 187
    invoke-static {v0, v12}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v6, v3, v10, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 188
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    :cond_1
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const/high16 v10, 0x41400000    # 12.0f

    if-nez v6, :cond_2

    .line 191
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 192
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v12, -0xd0d09

    .line 193
    invoke-static {v12, v11, v0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 195
    invoke-virtual {v6, v12, v12, v12, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    const-string v12, "\u516c\u544a"

    invoke-static {v0, v12, v10, v14, v2}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v12, p4

    .line 197
    invoke-static {v0, v12, v8, v7, v3}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 198
    invoke-static {v0, v9}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v7, v3, v8, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 199
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 200
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 201
    invoke-static {v0, v11}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 202
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    :cond_2
    new-instance v6, Landroid/widget/ImageView;

    invoke-direct {v6, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 206
    const-string v7, "img"

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    const/16 v7, 0x8

    .line 207
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 208
    invoke-virtual {v6, v2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v7, 0x437a0000    # 250.0f
    invoke-static {v0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I
    move-result v8
    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 209
    sget-object v8, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v8}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 210
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 211
    invoke-static {v0, v11}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 212
    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    const-string v6, "\u70b9\u300c\u4fdd\u5b58\u56fe\u7247\u300d\u5b58\u5230\u76f8\u518c\uff0c\u518d\u7528\u5fae\u4fe1\u626b\u4e00\u626b\u8fdb\u7fa4"

    invoke-static {v0, v6, v10, v14, v3}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 215
    const-string v8, "imghint"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 216
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 217
    invoke-static {v0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v3, v7, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 218
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 220
    invoke-static {v0}, Lcom/m5burner/app/NativeUi;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 221
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 222
    invoke-static {v0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 223
    new-instance v5, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda6;

    invoke-direct {v5, v1}, Lcom/m5burner/app/Updater$$ExternalSyntheticLambda6;-><init>(Landroid/app/Dialog;)V

    const-string v8, "\u4ee5\u540e\u518d\u8bf4"

    invoke-static {v0, v8, v5}, Lcom/m5burner/app/NativeUi;->soft(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    .line 224
    const-string v8, "later"

    invoke-virtual {v5, v8}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 225
    const-string v8, "\u7acb\u5373\u66f4\u65b0"

    const/4 v9, 0x0

    invoke-static {v0, v8, v9}, Lcom/m5burner/app/NativeUi;->primary(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v8

    .line 226
    const-string v9, "go"

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTag(Ljava/lang/Object;)V

    .line 227
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42480000    # 50.0f

    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v3, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 229
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v0, v11}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v9, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v3, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 231
    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 232
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    new-instance v2, Landroid/widget/ScrollView;
    invoke-direct {v2, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 235
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 237
    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v3, 0x3ee66666    # 0.45f

    .line 238
    invoke-virtual {v2, v3}, Landroid/view/Window;->setDimAmount(F)V

    .line 239
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/high16 v4, 0x43d20000    # 420.0f

    .line 240
    invoke-static {v0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {v2, v0, v13}, Landroid/view/Window;->setLayout(II)V

    :cond_3
    return-object v1
.end method

.method public static check(Landroid/app/Activity;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 42
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/m5burner/app/Updater$1;

    invoke-direct {v1, p0}, Lcom/m5burner/app/Updater$1;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x4b0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static fetch(Ljava/lang/String;)[B
    .locals 7

    const/4 v0, 0x0

    .line 368
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x1f40

    .line 369
    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2710

    .line 370
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 371
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 372
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x2000

    .line 373
    new-array v3, v3, [B

    .line 374
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 375
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 376
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    .line 379
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object v6, v0

    move-object v0, p0

    move-object p0, v6

    :goto_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    throw v0

    :catch_0
    move-object p0, v0

    :catch_1
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-object v0
.end method

.method private static findGo(Landroid/view/View;)Landroid/widget/Button;
    .locals 2

    .line 420
    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    const-string v0, "go"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/Button;

    return-object p0

    .line 421
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 422
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 423
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 424
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/m5burner/app/Updater;->findGo(Landroid/view/View;)Landroid/widget/Button;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findImg(Landroid/view/View;)Landroid/widget/ImageView;
    .locals 2

    .line 289
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const-string v0, "img"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/ImageView;

    return-object p0

    .line 290
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 291
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 292
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 293
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/m5burner/app/Updater;->findImg(Landroid/view/View;)Landroid/widget/ImageView;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findLater(Landroid/view/View;)Landroid/widget/Button;
    .locals 2

    .line 147
    instance-of v0, p0, Landroid/widget/Button;

    if-eqz v0, :cond_0

    const-string v0, "later"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/widget/Button;

    return-object p0

    .line 148
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 149
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 150
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 151
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/m5burner/app/Updater;->findLater(Landroid/view/View;)Landroid/widget/Button;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private static findTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 2

    .line 301
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 302
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 303
    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    .line 304
    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 305
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1}, Lcom/m5burner/app/Updater;->findTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$bind$2(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 251
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$bind$3(Landroid/app/Dialog;Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 254
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    .line 255
    :try_start_0
    new-instance p0, Landroid/content/Intent;

    const-string p3, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {p0, p3, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$bindNotice$4(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 270
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$bindNotice$5(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 274
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$bindNotice$6(Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 280
    sget-object p1, Lcom/m5burner/app/Updater;->lastImg:[B

    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->saveBytes(Landroid/app/Activity;[B)V

    return-void
.end method

.method static synthetic lambda$bindNotice$7(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 283
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$block$0(Landroid/app/Dialog;Landroid/app/Activity;Landroid/view/View;)V
    .locals 0

    .line 140
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    invoke-virtual {p1}, Landroid/app/Activity;->finishAffinity()V

    return-void
.end method

.method static synthetic lambda$card$1(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 223
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method public static loadInto(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 2

    .line 339
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Updater$4;

    invoke-direct {v1, p2, p0, p1}, Lcom/m5burner/app/Updater$4;-><init>(Ljava/lang/String;Landroid/app/Activity;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 362
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static saveBytes(Landroid/app/Activity;[B)V
    .locals 2

    if-nez p1, :cond_0

    .line 384
    const-string p1, "\u56fe\u7247\u8fd8\u6ca1\u52a0\u8f7d\u597d"

    invoke-static {p0, p1}, Lcom/m5burner/app/Updater;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 385
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/m5burner/app/Updater$5;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Updater$5;-><init>(Landroid/app/Activity;[B)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 410
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static show(Landroid/app/Activity;Landroid/content/SharedPreferences;ILorg/json/JSONObject;)V
    .locals 9

    .line 100
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 101
    :cond_0
    const-string v0, "app"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 102
    const-string v1, ""

    if-nez v0, :cond_1

    move-object v2, v1

    goto :goto_0

    :cond_1
    const-string v2, "url"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    const/4 v3, 0x0

    if-nez v0, :cond_2

    move v4, v3

    goto :goto_1

    .line 103
    :cond_2
    const-string v4, "versionCode"

    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 104
    :goto_1
    const-string v5, "notice"

    invoke-virtual {p3, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 105
    const-string v6, "noticeImage"

    invoke-virtual {p3, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 106
    const-string v7, "noticeLink"

    invoke-virtual {p3, v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    if-le v4, p2, :cond_5

    .line 108
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    .line 109
    const-string p1, "versionName"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 110
    const-string p3, "note"

    invoke-virtual {v0, p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 112
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 113
    :catch_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "\u5f53\u524d "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v8, "v"

    if-eqz v7, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "  \u2192  \u6700\u65b0 "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_4
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 115
    const-string p2, "\u53d1\u73b0\u65b0\u7248\u672c"

    invoke-static {p0, p2, p1, p3, v5}, Lcom/m5burner/app/Updater;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    .line 116
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 117
    invoke-static {p0, p1, v2}, Lcom/m5burner/app/Updater;->bind(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7

    invoke-static {p0, p1, v6, v3}, Lcom/m5burner/app/Updater;->attach(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V

    goto :goto_2

    .line 122
    :cond_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 123
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    :cond_6
    const-string v0, "last-notice"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    .line 124
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 125
    const-string p1, "\u516c\u544a"

    invoke-static {p0, p1, v1, v5, v1}, Lcom/m5burner/app/Updater;->card(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/Dialog;

    move-result-object p1

    .line 126
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 127
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    invoke-static {p0, p1, p3, p2}, Lcom/m5burner/app/Updater;->bindNotice(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V

    .line 128
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_7

    invoke-static {p0, p1, v6, v0}, Lcom/m5burner/app/Updater;->attach(Landroid/app/Activity;Landroid/app/Dialog;Ljava/lang/String;Z)V

    :cond_7
    :goto_2
    return-void
.end method

.method private static start(Landroid/app/Activity;)V
    .locals 4

    .line 48
    const-string v0, "my-server"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 50
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v1, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    :catch_0
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/m5burner/app/Updater$2;

    invoke-direct {v3, v0, p0, v1}, Lcom/m5burner/app/Updater$2;-><init>(Landroid/content/SharedPreferences;Landroid/app/Activity;I)V

    const-string p0, "m5-update"

    invoke-direct {v2, v3, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 96
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    .line 414
    new-instance v0, Lcom/m5burner/app/Updater$6;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/Updater$6;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
