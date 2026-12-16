.class public Lcom/m5burner/app/FeedbackActivity;
.super Landroid/app/Activity;
.source "FeedbackActivity.java"


# static fields
.field private static final KINDS:[Ljava/lang/String;


# instance fields
.field private body:Landroid/widget/EditText;

.field private contact:Landroid/widget/EditText;

.field private hint:Landroid/widget/TextView;

.field private kind:Ljava/lang/String;

.field private kindRow:Landroid/widget/LinearLayout;

.field private send:Landroid/widget/Button;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 30
    const-string v4, "\u754c\u9762/\u4f53\u9a8c"

    const-string v5, "\u5176\u4ed6"

    const-string v0, "\u70e7\u5f55\u5931\u8d25"

    const-string v1, "\u8fde\u4e0d\u4e0a\u8bbe\u5907"

    const-string v2, "\u6a21\u62df\u5668\u95ee\u9898"

    const-string v3, "\u56fa\u4ef6\u4e0b\u8f7d"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/m5burner/app/FeedbackActivity;->KINDS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 31
    sget-object v0, Lcom/m5burner/app/FeedbackActivity;->KINDS:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/m5burner/app/FeedbackActivity;->kind:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/FeedbackActivity;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/FeedbackActivity;->kind:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/Button;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/FeedbackActivity;->send:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/TextView;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/FeedbackActivity;->hint:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/EditText;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$400(Lcom/m5burner/app/FeedbackActivity;)Landroid/widget/EditText;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$500(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/m5burner/app/FeedbackActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private bar()Landroid/view/View;
    .locals 7

    .line 124
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 125
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 126
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v2, -0xa0b11

    .line 127
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 128
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 129
    const-string v3, "\u2039"

    const/high16 v4, 0x41d00000    # 26.0f

    const v5, -0xe9e9e7

    invoke-static {p0, v3, v4, v5, v1}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/m5burner/app/PaperUi;->chip(Landroid/content/Context;Landroid/widget/TextView;)V

    .line 132
    new-instance v2, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/FeedbackActivity;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x42200000    # 40.0f

    invoke-static {p0, v6}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v2, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41900000    # 18.0f

    const/4 v3, 0x1

    .line 134
    const-string v4, "\u95ee\u9898\u53cd\u9988"

    invoke-static {p0, v4, v2, v5, v3}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2
    invoke-static {v2}, Lcom/m5burner/app/PaperUi;->title(Landroid/widget/TextView;)V


    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private deviceLine()Ljava/lang/String;
    .locals 4

    .line 155
    const-string v0, ""

    const/4 v1, 0x0

    .line 158
    :try_start_0
    invoke-virtual {p0}, Lcom/m5burner/app/FeedbackActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/m5burner/app/FeedbackActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v0, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    .line 159
    invoke-virtual {p0}, Lcom/m5burner/app/FeedbackActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/m5burner/app/FeedbackActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget v1, v2, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 161
    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u5b89\u5353 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u5e94\u7528 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\uff08vc"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "\uff09"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private paintKinds()V
    .locals 5

    .line 139
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity;->kindRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 140
    :goto_0
    sget-object v1, Lcom/m5burner/app/FeedbackActivity;->KINDS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 141
    aget-object v1, v1, v0

    .line 142
    iget-object v2, p0, Lcom/m5burner/app/FeedbackActivity;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v3, -0x1

    goto :goto_1

    :cond_0
    const v3, -0xe9e9e7

    :goto_1
    const/high16 v4, 0x41600000    # 14.0f

    .line 143
    invoke-static {p0, v1, v4, v3, v2}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    if-eqz v2, :cond_1

    const v2, -0xe8e8e4

    goto :goto_2

    :cond_1
    const v2, -0xd0d09

    :goto_2
    const/high16 v4, 0x41200000    # 10.0f

    .line 144
    invoke-static {v2, v4, p0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 145
    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 146
    invoke-virtual {v3, v2, v2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    new-instance v2, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v0, :cond_2

    const/4 v2, 0x0

    goto :goto_3

    :cond_2
    const/high16 v2, 0x41000000    # 8.0f

    .line 149
    :goto_3
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 150
    iget-object v2, p0, Lcom/m5burner/app/FeedbackActivity;->kindRow:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private submit()V
    .locals 4

    .line 166
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 167
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "\u5148\u5199\u4e00\u4e0b\u95ee\u9898\u63cf\u8ff0"

    invoke-direct {p0, v0}, Lcom/m5burner/app/FeedbackActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 168
    :cond_0
    iget-object v1, p0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 169
    iget-object v2, p0, Lcom/m5burner/app/FeedbackActivity;->send:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setEnabled(Z)V

    .line 170
    iget-object v2, p0, Lcom/m5burner/app/FeedbackActivity;->hint:Landroid/widget/TextView;

    const-string v3, "\u6b63\u5728\u63d0\u4ea4\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/m5burner/app/FeedbackActivity$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/m5burner/app/FeedbackActivity$1;-><init>(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 226
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 230
    new-instance v0, Lcom/m5burner/app/FeedbackActivity$2;

    invoke-direct {v0, p0, p1}, Lcom/m5burner/app/FeedbackActivity$2;-><init>(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/m5burner/app/FeedbackActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$bar$1$com-m5burner-app-FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 132
    invoke-virtual {p0}, Lcom/m5burner/app/FeedbackActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$0$com-m5burner-app-FeedbackActivity(Landroid/view/View;)V
    .locals 0

    .line 117
    invoke-direct {p0}, Lcom/m5burner/app/FeedbackActivity;->submit()V

    return-void
.end method

.method synthetic lambda$paintKinds$2$com-m5burner-app-FeedbackActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lcom/m5burner/app/FeedbackActivity;->kind:Ljava/lang/String;

    invoke-direct {p0}, Lcom/m5burner/app/FeedbackActivity;->paintKinds()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16

    move-object/from16 v0, p0

    .line 38
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {v0}, Lcom/m5burner/app/FeedbackActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, -0xa0b11

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    const/4 v2, -0x1

    .line 40
    invoke-virtual {v0}, Lcom/m5burner/app/FeedbackActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x2000

    invoke-virtual {v1, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 41
    invoke-virtual {v0}, Lcom/m5burner/app/FeedbackActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 43
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 44
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, -0xd0d09

    .line 45
    invoke-static {}, Lcom/m5burner/app/PaperUi;->resetSeq()V

    invoke-static {v0}, Lcom/m5burner/app/PaperUi;->gridBg(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 46
    invoke-virtual {v0, v1}, Lcom/m5burner/app/FeedbackActivity;->setContentView(Landroid/view/View;)V

    .line 47
    invoke-direct {v0}, Lcom/m5burner/app/FeedbackActivity;->bar()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 49
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {v5, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 51
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 52
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 53
    invoke-static {v0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x41c00000    # 24.0f

    .line 54
    invoke-static {v0, v9}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v0, v10}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v6, v8, v10, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 55
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v2, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 56
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v8, v2, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    invoke-static {v0}, Lcom/m5burner/app/PaperUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 60
    const-string v5, "\u95ee\u9898\u7c7b\u578b"

    invoke-static {v0, v5}, Lcom/m5burner/app/NativeUi;->heading(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->kindRow:Landroid/widget/LinearLayout;

    .line 62
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 63
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41200000    # 10.0f

    .line 64
    invoke-static {v0, v8}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 65
    iget-object v10, v0, Lcom/m5burner/app/FeedbackActivity;->kindRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 66
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    invoke-direct {v0}, Lcom/m5burner/app/FeedbackActivity;->paintKinds()V

    .line 70
    invoke-static {v0}, Lcom/m5burner/app/PaperUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 71
    const-string v5, "\u95ee\u9898\u63cf\u8ff0"

    invoke-static {v0, v5}, Lcom/m5burner/app/NativeUi;->heading(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    const-string v5, "\u8bf4\u6e05\u695a\u5728\u54ea\u4e00\u6b65\u3001\u505a\u4e86\u4ec0\u4e48\u3001\u51fa\u73b0\u4ec0\u4e48\u73b0\u8c61"

    const/high16 v10, 0x41500000    # 13.0f

    const v12, -0xababa4

    invoke-static {v0, v5, v10, v12, v11}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    .line 74
    const-string v13, "\u4f8b\uff1a\u70b9\u70e7\u5f55\u540e\u8fdb\u5ea6\u5361\u5728 12%\uff0c\u6362\u4e86\u6570\u636e\u7ebf\u4e5f\u4e00\u6837"

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 75
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    const/4 v13, 0x4

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setMinLines(I)V

    .line 76
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    const v13, 0x800033

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setGravity(I)V

    .line 77
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    const/high16 v13, 0x41700000    # 15.0f

    invoke-virtual {v5, v13}, Landroid/widget/EditText;->setTextSize(F)V

    .line 78
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    const v14, -0xe9e9e7

    invoke-virtual {v5, v14}, Landroid/widget/EditText;->setTextColor(I)V

    .line 79
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    const v15, -0x65655e

    invoke-virtual {v5, v15}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 80
    iget-object v5, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    invoke-static {v4, v7, v0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v15

    invoke-virtual {v5, v15}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 81
    invoke-static {v0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 82
    iget-object v15, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    invoke-virtual {v15, v5, v5, v5, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 83
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 84
    invoke-static {v0, v8}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 85
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->body:Landroid/widget/EditText;

    invoke-virtual {v1, v2, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 86
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    invoke-static {v0}, Lcom/m5burner/app/PaperUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 90
    const-string v2, "\u8054\u7cfb\u65b9\u5f0f\uff08\u9009\u586b\uff09"

    invoke-static {v0, v2}, Lcom/m5burner/app/NativeUi;->heading(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    const-string v2, "\u7559\u4e86\u624d\u80fd\u56de\u590d\u4f60\uff0c\u5fae\u4fe1 / QQ / \u6296\u97f3\u53f7\u90fd\u884c"

    invoke-static {v0, v2, v10, v12, v11}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    .line 93
    const-string v15, "\u5fae\u4fe1\u53f7 / QQ / \u6296\u97f3\u53f7"

    invoke-virtual {v2, v15}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 94
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 95
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 96
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v2, v13}, Landroid/widget/EditText;->setTextSize(F)V

    .line 97
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v2, v14}, Landroid/widget/EditText;->setTextColor(I)V

    .line 98
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    const v3, -0x65655e

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 99
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-static {v4, v7, v0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 100
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 101
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 102
    invoke-static {v0, v8}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 103
    iget-object v3, v0, Lcom/m5burner/app/FeedbackActivity;->contact:Landroid/widget/EditText;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    invoke-static {v0}, Lcom/m5burner/app/PaperUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 108
    const-string v2, "\u968f\u53cd\u9988\u4e00\u8d77\u53d1\u9001"

    invoke-static {v0, v2}, Lcom/m5burner/app/NativeUi;->heading(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    invoke-direct {v0}, Lcom/m5burner/app/FeedbackActivity;->deviceLine()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v10, v12, v11}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 112
    const-string v1, ""

    invoke-static {v0, v1, v10, v12, v11}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/m5burner/app/FeedbackActivity;->hint:Landroid/widget/TextView;

    .line 113
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v1, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 114
    invoke-static {v0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 115
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->hint:Landroid/widget/TextView;

    invoke-virtual {v6, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 117
    new-instance v1, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Lcom/m5burner/app/FeedbackActivity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/FeedbackActivity;)V

    const-string v2, "\u63d0\u4ea4\u53cd\u9988"

    invoke-static {v0, v2, v1}, Lcom/m5burner/app/NativeUi;->primary(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v1

    iput-object v1, v0, Lcom/m5burner/app/FeedbackActivity;->send:Landroid/widget/Button;
    invoke-static {v0, v1}, Lcom/m5burner/app/PaperUi;->darkButton(Landroid/content/Context;Landroid/widget/Button;)V


    .line 118
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 119
    invoke-static {v0, v8}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 120
    iget-object v2, v0, Lcom/m5burner/app/FeedbackActivity;->send:Landroid/widget/Button;

    invoke-virtual {v6, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
