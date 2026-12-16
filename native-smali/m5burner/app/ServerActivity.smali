.class public final Lcom/m5burner/app/ServerActivity;
.super Landroid/app/Activity;
.source "ServerActivity.java"


# static fields
.field private static final BRAND:I = -0xffa23b

.field private static final CARD:I = -0x1

.field private static final INK:I = -0xe9e9e7

.field private static final MUTED:I = -0xababa4

.field private static final PAGE:I = -0xd0d09

.field private static final PREF:Ljava/lang/String; = "my-server"

.field private static final SOFT:I = -0x180e01


# instance fields
.field private firmwareBox:Landroid/widget/LinearLayout;

.field private noticeBox:Landroid/widget/LinearLayout;

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private prefs:Landroid/content/SharedPreferences;

.field private state:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private updateBox:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 51
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/m5burner/app/ServerActivity;->pool:Ljava/util/concurrent/ExecutorService;

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/m5burner/app/ServerActivity;->ui:Landroid/os/Handler;

    return-void
.end method

.method private bar()Landroid/view/View;
    .locals 7

    .line 92
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 93
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 94
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xa0b11

    .line 95
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v2, 0x8

    .line 96
    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 97
    const-string v3, "\u2039"

    const/high16 v4, 0x41d00000    # 26.0f

    const v5, -0xe9e9e7

    invoke-direct {p0, v3, v4, v5, v1}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/m5burner/app/PaperUi;->chip(Landroid/content/Context;Landroid/widget/TextView;)V

    .line 100
    new-instance v2, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda10;-><init>(Lcom/m5burner/app/ServerActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x28

    invoke-direct {p0, v4}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v4

    const/16 v6, 0x28

    invoke-direct {p0, v6}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v6

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41900000    # 18.0f

    const/4 v3, 0x1

    .line 102
    const-string v4, "\u516c\u544a\u4e0e\u66f4\u65b0"

    invoke-direct {p0, v4, v2, v5, v3}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2
    invoke-static {v2}, Lcom/m5burner/app/PaperUi;->title(Landroid/widget/TextView;)V


    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v4, 0xa

    invoke-direct {p0, v4}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private card()Landroid/widget/LinearLayout;
    .locals 4

    .line 300
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 301
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v2, -0x1

    .line 302
    invoke-static {p0}, Lcom/m5burner/app/PaperUi;->cardBgAuto(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xe

    .line 303
    invoke-direct {p0, v1}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v1

    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v3

    .line 304
    invoke-virtual {v0, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 305
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xc

    .line 306
    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 307
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private download(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 215
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u8fd9\u6761\u6ca1\u6709\u4e0b\u8f7d\u5730\u5740"

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 216
    invoke-virtual {p3, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 217
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u6b63\u5728\u4e0b\u8f7d "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 218
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "firmware"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 219
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 220
    :cond_1
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 221
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;

    move-object v3, p0

    move-object v4, p1

    move-object v7, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda9;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;Ljava/io/File;Landroid/view/View;Ljava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 357
    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private hide(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 296
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private httpGet(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    .line 256
    :try_start_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 257
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    .line 258
    new-array v2, v2, [B

    .line 259
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 260
    :cond_0
    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    .line 261
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 262
    :cond_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v1

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_2

    .line 256
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    .line 262
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 263
    throw v0
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 342
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 343
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 345
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 346
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    return-object v0
.end method

.method private load(Ljava/lang/String;)V
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    const-string v1, "\u6b63\u5728\u68c0\u67e5\u66f4\u65b0\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    .line 123
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private localVersion()I
    .locals 3

    const/4 v0, 0x0

    .line 279
    :try_start_0
    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget v0, v1, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method private open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 267
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    const/16 v0, 0x2710

    .line 268
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x4e20

    .line 269
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 270
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 271
    const-string v0, "User-Agent"

    const-string v1, "M5Burner-Native"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 273
    div-int/lit8 v1, v0, 0x64

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 2

    .line 287
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/ServerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 289
    :catch_0
    const-string p1, "\u65e0\u6cd5\u6253\u5f00\u4e0b\u8f7d\u94fe\u63a5"

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 2

    .line 319
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 320
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41700000    # 15.0f

    .line 321
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    .line 322
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 323
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, -0x1

    .line 324
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const p1, -0xe8e8e4

    const/16 v1, 0xc

    .line 325
    invoke-direct {p0, p1, v1}, Lcom/m5burner/app/ServerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 326
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private render(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    .line 137
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    const-string v3, "\u5df2\u8fde\u63a5\u5b98\u65b9\u670d\u52a1\u5668"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 139
    const-string v2, "notice"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 140
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    const/16 v6, 0x8

    const/high16 v7, 0x41600000    # 14.0f

    const/high16 v8, 0x41800000    # 16.0f

    const v9, -0xe9e9e7

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-nez v4, :cond_2

    .line 141
    iget-object v4, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 142
    iget-object v4, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    const-string v12, "\u516c\u544a"

    invoke-direct {v0, v12, v8, v9, v10}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    invoke-direct {v0, v2, v7, v9, v11}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 144
    invoke-direct {v0, v6}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v4

    invoke-virtual {v2, v11, v4, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 145
    iget-object v4, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 146
    const-string v2, "noticeImage"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 147
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    iget-object v4, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-static {v0, v4, v2}, Lcom/m5burner/app/Updater;->loadInto(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 148
    :cond_0
    const-string v2, "noticeLink"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 149
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    .line 151
    new-instance v4, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0, v2}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;)V

    const-string v2, "\u7acb\u5373\u52a0\u5165"

    invoke-static {v0, v2, v4}, Lcom/m5burner/app/NativeUi;->primary(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    .line 154
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42380000    # 46.0f

    invoke-static {v0, v12}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v4, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 155
    invoke-static {v0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 156
    iget-object v12, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    :cond_1
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Lcom/m5burner/app/ServerActivity;->show(Landroid/view/View;)V

    .line 161
    :cond_2
    const-string v2, "app"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 162
    const-string v4, "url"

    const-string v12, "\uff09"

    const-string v13, "note"

    const v15, -0xababa4

    if-eqz v2, :cond_7

    .line 163
    const-string v5, "versionCode"

    invoke-virtual {v2, v5, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 164
    invoke-direct {v0}, Lcom/m5burner/app/ServerActivity;->localVersion()I

    move-result v7

    .line 165
    iget-object v14, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-virtual {v14}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 166
    iget-object v14, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    const-string v6, "\u5e94\u7528\u66f4\u65b0"

    invoke-direct {v0, v6, v8, v9, v10}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    invoke-virtual {v2, v13, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 168
    new-instance v14, Ljava/lang/StringBuilder;

    const-string v8, "\u5f53\u524d vc"

    invoke-direct {v14, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 \u670d\u52a1\u5668 vc"

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 169
    const-string v8, "versionName"

    invoke-virtual {v2, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Ljava/lang/String;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_3

    move-object v8, v3

    goto :goto_0

    :cond_3
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\uff08"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_0
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    move-object v6, v3

    goto :goto_1

    :cond_4
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\n"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41500000    # 13.0f

    .line 168
    invoke-direct {v0, v6, v8, v15, v11}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v9, 0x8

    .line 171
    invoke-direct {v0, v9}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v9

    const/16 v10, 0xa

    invoke-direct {v0, v10}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v14

    invoke-virtual {v6, v11, v9, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 172
    iget-object v9, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-le v5, v7, :cond_5

    .line 174
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    .line 175
    iget-object v5, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    new-instance v6, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda4;

    invoke-direct {v6, v0, v2}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;)V

    const-string v2, "\u4e0b\u8f7d\u65b0\u7248\u672c"

    invoke-direct {v0, v2, v6}, Lcom/m5burner/app/ServerActivity;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_3

    .line 177
    :cond_5
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    if-le v5, v7, :cond_6

    const-string v5, "\u670d\u52a1\u5668\u672a\u63d0\u4f9b\u4e0b\u8f7d\u5730\u5740"

    goto :goto_2

    :cond_6
    const-string v5, "\u5df2\u662f\u6700\u65b0\u7248\u672c"

    :goto_2
    invoke-direct {v0, v5, v8, v15, v11}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 179
    :goto_3
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Lcom/m5burner/app/ServerActivity;->show(Landroid/view/View;)V

    .line 182
    :cond_7
    const-string v2, "firmwares"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 183
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_10

    .line 184
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 185
    iget-object v2, v0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u6211\u7684\u56fa\u4ef6\uff08"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41800000    # 16.0f

    const v7, -0xe9e9e7

    const/4 v8, 0x1

    invoke-direct {v0, v5, v6, v7, v8}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v2, v11

    .line 186
    :goto_4
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_f

    .line 187
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_8

    move v15, v11

    const v11, -0xe9e9e7

    const/4 v14, 0x1

    goto/16 :goto_7

    .line 189
    :cond_8
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "firmware-"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v7, v2, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ".bin"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v8, "name"

    invoke-virtual {v5, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 190
    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 191
    :cond_9
    invoke-virtual {v5, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 192
    const-string v8, "version"

    invoke-virtual {v5, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 193
    invoke-virtual {v5, v13, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 194
    invoke-direct {v0}, Lcom/m5burner/app/ServerActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    const/16 v10, 0xa

    .line 195
    invoke-direct {v0, v10}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v14

    invoke-virtual {v9, v11, v12, v11, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 196
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 197
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41600000    # 14.0f

    const v11, -0xe9e9e7

    .line 198
    invoke-direct {v0, v6, v10, v11, v14}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 199
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 200
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    if-nez v16, :cond_a

    const-string v10, "v"

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    :cond_a
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_c

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_b

    const-string v8, " \u00b7 "

    goto :goto_5

    :cond_b
    move-object v8, v3

    :goto_5
    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    :cond_c
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_d

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v8, 0x41400000    # 12.0f

    const v10, -0xababa4

    const/4 v15, 0x0

    invoke-direct {v0, v5, v8, v10, v15}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_6

    :cond_d
    const/high16 v8, 0x41400000    # 12.0f

    const v10, -0xababa4

    const/4 v15, 0x0

    .line 203
    :goto_6
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v15, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 205
    new-instance v5, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda5;

    invoke-direct {v5, v0, v7, v6}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "\u4e0b\u8f7d"

    invoke-direct {v0, v6, v5}, Lcom/m5burner/app/ServerActivity;->soft(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v5

    .line 206
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-virtual {v5, v15}, Landroid/widget/Button;->setEnabled(Z)V

    .line 207
    :cond_e
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x4e

    invoke-direct {v0, v7}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v7

    const/16 v8, 0x26

    invoke-direct {v0, v8}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0x5

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v7, 0xa

    invoke-direct {v0, v7}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v12, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    iget-object v5, v0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_7
    add-int/lit8 v2, v2, 0x1

    move v11, v15

    const v15, -0xababa4

    goto/16 :goto_4

    .line 210
    :cond_f
    iget-object v1, v0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Lcom/m5burner/app/ServerActivity;->show(Landroid/view/View;)V

    :cond_10
    return-void
.end method

.method private round(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 351
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 352
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 353
    invoke-direct {p0, p2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 2

    .line 312
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 313
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 314
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private show(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x0

    .line 295
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private soft(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;
    .locals 2

    .line 331
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 332
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 333
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    .line 334
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const p1, -0x1

    .line 335
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    const p1, -0xe8e8e4

    const/16 v1, 0xc

    .line 336
    invoke-direct {p0, p1, v1}, Lcom/m5burner/app/ServerActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 337
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private statusCard()Landroid/view/View;
    .locals 6

    .line 107
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->card()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 108
    const-string v1, "\u6b63\u5728\u8fde\u63a5\u670d\u52a1\u5668\u2026"

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xababa4

    const/4 v4, 0x0

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/m5burner/app/ServerActivity;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0xa

    .line 111
    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    new-instance v2, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda8;-><init>(Lcom/m5burner/app/ServerActivity;)V

    const-string v3, "\u5237\u65b0"

    invoke-direct {p0, v3, v2}, Lcom/m5burner/app/ServerActivity;->primary(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    .line 113
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2c

    invoke-direct {p0, v4}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 297
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method synthetic lambda$bar$0$com-m5burner-app-ServerActivity(Landroid/view/View;)V
    .locals 0

    .line 100
    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->finish()V

    return-void
.end method

.method synthetic lambda$download$10$com-m5burner-app-ServerActivity(Ljava/lang/String;Ljava/io/File;Landroid/view/View;Ljava/lang/String;)V
    .locals 11

    .line 0
    const/4 v1, 0x0

    .line 224
    :try_start_0
    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 225
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    :try_start_1
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    const/16 v0, 0x4000

    .line 226
    :try_start_2
    new-array v0, v0, [B

    const-wide/16 v3, 0x0

    move-wide v9, v3

    .line 228
    :goto_0
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    int-to-long v4, v3

    add-long/2addr v9, v4

    const-wide/32 v4, 0x800000

    cmp-long v4, v9, v4

    if-gtz v4, :cond_0

    const/4 v4, 0x0

    .line 231
    :try_start_3
    invoke-virtual {v2, v0, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p4, v0

    move-object v6, p0

    move-object v7, p3

    goto :goto_2

    .line 230
    :cond_0
    new-instance p4, Ljava/io/IOException;

    const-string v0, "\u6587\u4ef6\u8d85\u8fc7 8 MB"

    invoke-direct {p4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 233
    :cond_1
    :try_start_4
    const-string v0, "download"

    invoke-static {p0, v0}, Lcom/m5burner/app/Telemetry;->ping(Landroid/content/Context;Ljava/lang/String;)V

    .line 235
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->ui:Landroid/os/Handler;

    new-instance v5, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda1;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object v6, p0

    move-object v7, p3

    move-object v8, p4

    :try_start_5
    invoke-direct/range {v5 .. v10}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/ServerActivity;Landroid/view/View;Ljava/lang/String;J)V

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 240
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz p1, :cond_2

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_8

    :cond_2
    if-eqz v1, :cond_6

    .line 249
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    :catchall_1
    move-exception v0

    goto :goto_1

    :catchall_2
    move-exception v0

    move-object v6, p0

    move-object v7, p3

    :goto_1
    move-object p4, v0

    .line 225
    :goto_2
    :try_start_8
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object p3, v0

    :try_start_9
    invoke-virtual {p4, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception v0

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object v6, p0

    move-object v7, p3

    :goto_4
    move-object p3, v0

    if-eqz p1, :cond_3

    :try_start_a
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception v0

    move-object p1, v0

    :try_start_b
    invoke-virtual {p3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_5
    throw p3
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    :catch_0
    move-exception v0

    goto :goto_7

    :catchall_7
    move-exception v0

    move-object v6, p0

    :goto_6
    move-object p1, v0

    goto :goto_9

    :catch_1
    move-exception v0

    move-object v6, p0

    move-object v7, p3

    :goto_7
    move-object p1, v0

    .line 242
    :try_start_c
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 243
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_5

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    goto :goto_8

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    .line 244
    :goto_8
    iget-object p1, v6, Lcom/m5burner/app/ServerActivity;->ui:Landroid/os/Handler;

    new-instance p2, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, v7}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/ServerActivity;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    if-eqz v1, :cond_6

    .line 249
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    return-void

    :catchall_8
    move-exception v0

    goto :goto_6

    :goto_9
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 250
    :cond_7
    throw p1
.end method

.method synthetic lambda$download$8$com-m5burner-app-ServerActivity(Landroid/view/View;Ljava/lang/String;J)V
    .locals 3

    .line 0
    const/4 v0, 0x1

    .line 236
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 237
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5df2\u4e0b\u8f7d "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\uff08"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v1, 0x400

    div-long/2addr p3, v1

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, " KB\uff09\uff0c\u53ef\u5728\u672c\u673a\u56fa\u4ef6\u91cc\u70e7\u5f55\u6216\u6a21\u62df"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 238
    const-string p1, "\u4e0b\u8f7d\u5b8c\u6210"

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$download$9$com-m5burner-app-ServerActivity(Landroid/view/View;)V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 245
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 246
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    const-string v0, "\u4e0b\u8f7d\u5931\u8d25\uff0c\u8bf7\u91cd\u8bd5"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$load$2$com-m5burner-app-ServerActivity(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 128
    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/ServerActivity;->render(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$load$3$com-m5burner-app-ServerActivity(Ljava/lang/String;)V
    .locals 3

    .line 131
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->state:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u8bfb\u53d6\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$load$4$com-m5burner-app-ServerActivity(Ljava/lang/String;)V
    .locals 3

    .line 125
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/index.json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/m5burner/app/ServerActivity;->httpGet(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 126
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 127
    const-string v0, "server"

    invoke-static {p0, v0}, Lcom/m5burner/app/Telemetry;->ping(Landroid/content/Context;Ljava/lang/String;)V

    .line 128
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, p1, v1}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda6;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 130
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 131
    :goto_0
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/ServerActivity$$ExternalSyntheticLambda7;-><init>(Lcom/m5burner/app/ServerActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$render$5$com-m5burner-app-ServerActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 152
    :try_start_0
    new-instance p2, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p2, v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, p2}, Lcom/m5burner/app/ServerActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$render$6$com-m5burner-app-ServerActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 175
    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$render$7$com-m5burner-app-ServerActivity(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 205
    invoke-direct {p0, p1, p2, p3}, Lcom/m5burner/app/ServerActivity;->download(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$statusCard$1$com-m5burner-app-ServerActivity(Landroid/view/View;)V
    .locals 0

    .line 112
    const-string p1, "https://your-server.example.com/m5admin/m5"

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->load(Ljava/lang/String;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 58
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 59
    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, -0xa0b11

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    const/4 v0, -0x1

    .line 60
    invoke-virtual {p0}, Lcom/m5burner/app/ServerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x2000

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 61
    const-string p1, "my-server"

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1}, Lcom/m5burner/app/ServerActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity;->prefs:Landroid/content/SharedPreferences;

    .line 63
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 64
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 65
    invoke-static {}, Lcom/m5burner/app/PaperUi;->resetSeq()V

    invoke-static {p0}, Lcom/m5burner/app/PaperUi;->gridBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 66
    invoke-virtual {p0, p1}, Lcom/m5burner/app/ServerActivity;->setContentView(Landroid/view/View;)V

    .line 67
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->bar()Landroid/view/View;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 71
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 72
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0xc

    .line 73
    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v5

    const/16 v7, 0x10

    invoke-direct {p0, v7}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v6

    invoke-direct {p0, v2}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v2

    const/16 v7, 0x18

    invoke-direct {p0, v7}, Lcom/m5burner/app/ServerActivity;->dp(I)I

    move-result v7

    invoke-virtual {v4, v5, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 74
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v2, v0, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 75
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v0, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 77
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->statusCard()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 78
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->card()Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    .line 79
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->card()Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    .line 80
    invoke-direct {p0}, Lcom/m5burner/app/ServerActivity;->card()Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    .line 81
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 82
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->noticeBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    .line 85
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->updateBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    .line 86
    iget-object p1, p0, Lcom/m5burner/app/ServerActivity;->firmwareBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->hide(Landroid/view/View;)V

    .line 88
    const-string p1, "https://your-server.example.com/m5admin/m5"

    invoke-direct {p0, p1}, Lcom/m5burner/app/ServerActivity;->load(Ljava/lang/String;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 360
    iget-object v0, p0, Lcom/m5burner/app/ServerActivity;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 361
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
