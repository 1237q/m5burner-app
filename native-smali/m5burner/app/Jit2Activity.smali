.class public final Lcom/m5burner/app/Jit2Activity;
.super Landroid/app/Activity;
.source "Jit2Activity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/m5burner/app/Jit2Activity$Run;,
        Lcom/m5burner/app/Jit2Activity$Lcd;,
        Lcom/m5burner/app/Jit2Activity$Keyboard;
    }
.end annotation


# static fields
.field private static final EXPORT:I = 0x641

.field private static final FRAME:I = 0xfd20

.field private static final HEIGHT:I = 0x87

.field private static final KEYS:[[Ljava/lang/String;

.field private static final MAX_FIRMWARE:J = 0x800000L

.field private static final PICK:I = 0x640

.field private static final SD_BYTES:J = 0x2000000L

.field private static final WIDTH:I = 0xf0


# instance fields
.field private volatile foreground:Z

.field private final held:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final inputs:Ljava/util/concurrent/ExecutorService;

.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private logBody:Landroid/widget/TextView;

.field private logHead:Landroid/widget/TextView;

.field private logOpen:Z

.field private microSd:Landroid/widget/CheckBox;

.field private panel:Landroid/widget/LinearLayout;

.field private restart:Landroid/widget/Button;

.field private volatile run:Lcom/m5burner/app/Jit2Activity$Run;

.field private saved:Ljava/io/File;

.field private screen:Lcom/m5burner/app/Jit2Activity$Lcd;

.field private setBtn:Landroid/widget/TextView;

.field private status:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private uri:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 57
    const-string v12, "="

    const-string v13, "del"

    const-string v0, "esc"

    const-string v1, "1"

    const-string v2, "2"

    const-string v3, "3"

    const-string v4, "4"

    const-string v5, "5"

    const-string v6, "6"

    const-string v7, "7"

    const-string v8, "8"

    const-string v9, "9"

    const-string v10, "0"

    const-string v11, "-"

    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    move-result-object v0

    const-string v13, "]"

    const-string v14, "\\"

    const-string v1, "tab"

    const-string v2, "Q"

    const-string v3, "W"

    const-string v4, "E"

    const-string v5, "R"

    const-string v6, "T"

    const-string v7, "Y"

    const-string v8, "U"

    const-string v9, "I"

    const-string v10, "O"

    const-string v11, "P"

    const-string v12, "["

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v1

    const-string v14, "\'"

    const-string v15, "ok"

    const-string v2, "fn"

    const-string v3, "Aa"

    const-string v4, "A"

    const-string v5, "S"

    const-string v6, "D"

    const-string v7, "F"

    const-string v8, "G"

    const-string v9, "H"

    const-string v10, "J"

    const-string v11, "K"

    const-string v12, "L"

    const-string v13, ";"

    filled-new-array/range {v2 .. v15}, [Ljava/lang/String;

    move-result-object v2

    const-string v15, "/"

    const-string v16, "\u2423"

    const-string v3, "ctrl"

    const-string v4, "opt"

    const-string v5, "alt"

    const-string v6, "Z"

    const-string v7, "X"

    const-string v8, "C"

    const-string v9, "V"

    const-string v10, "B"

    const-string v11, "N"

    const-string v12, "M"

    const-string v13, ","

    const-string v14, "."

    filled-new-array/range {v3 .. v16}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/m5burner/app/Jit2Activity;->KEYS:[[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 50
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->inputs:Ljava/util/concurrent/ExecutorService;

    .line 65
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->held:Ljava/util/Set;

    .line 66
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->ui:Landroid/os/Handler;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->lines:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/Jit2Activity;Ljava/io/InputStream;Ljava/io/File;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/m5burner/app/Jit2Activity;->copy(Ljava/io/InputStream;Ljava/io/File;J)V

    return-void
.end method

.method static synthetic access$100(Lcom/m5burner/app/Jit2Activity;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->sdImage()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/m5burner/app/Jit2Activity;->append(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/m5burner/app/Jit2Activity;)Z
    .locals 0

    .line 50
    iget-boolean p0, p0, Lcom/m5burner/app/Jit2Activity;->foreground:Z

    return p0
.end method

.method static synthetic access$400(Lcom/m5burner/app/Jit2Activity;)Landroid/os/Handler;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/m5burner/app/Jit2Activity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$500(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Lcd;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/m5burner/app/Jit2Activity;->screen:Lcom/m5burner/app/Jit2Activity$Lcd;

    return-object p0
.end method

.method static synthetic access$600(Lcom/m5burner/app/Jit2Activity;)Lcom/m5burner/app/Jit2Activity$Run;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    return-object p0
.end method

.method static synthetic access$700(Lcom/m5burner/app/Jit2Activity;)Landroid/widget/TextView;
    .locals 0

    .line 50
    iget-object p0, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/m5burner/app/Jit2Activity;II)V
    .locals 0

    .line 50
    invoke-direct {p0, p1, p2}, Lcom/m5burner/app/Jit2Activity;->send(II)V

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .locals 3

    invoke-static {p1}, Lcom/m5burner/app/diag/M5Diag;->annotate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    move-object p1, v2

    .line 281
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda8;-><init>(Lcom/m5burner/app/Jit2Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private choose()V
    .locals 2

    .line 195
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 196
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 197
    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x640

    .line 198
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/Jit2Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private copy(Ljava/io/InputStream;Ljava/io/File;J)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_4

    .line 313
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 p2, 0x4000

    .line 315
    :try_start_1
    new-array p2, p2, [B

    const-wide/16 v1, 0x0

    .line 316
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    int-to-long v4, v3

    add-long/2addr v1, v4

    cmp-long v4, v1, p3

    if-gtz v4, :cond_0

    const/4 v4, 0x0

    .line 319
    invoke-virtual {v0, p2, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    .line 318
    :cond_0
    new-instance p2, Ljava/io/IOException;

    const-string p3, "\u6587\u4ef6\u8d85\u8fc7 8 MB"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    :cond_1
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_2
    return-void

    :catchall_0
    move-exception p2

    .line 313
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p3

    :try_start_4
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_2
    throw p2

    .line 312
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u8bfb\u53d6\u6587\u4ef6"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private exportFirmware()V
    .locals 3

    .line 229
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    const-string v1, "\u8fd8\u6ca1\u6709\u8f7d\u5165\u56fa\u4ef6"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 230
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 231
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 232
    const-string v1, "application/octet-stream"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 233
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const-string v1, "cardputer-adv.bin"

    .line 234
    :goto_0
    const-string v2, "android.intent.extra.TITLE"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x641

    .line 235
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/Jit2Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private firmwareCard()Landroid/view/View;
    .locals 8

    .line 135
    invoke-static {p0}, Lcom/m5burner/app/NativeUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 136
    const-string v1, "\u56fa\u4ef6"

    invoke-static {p0, v1}, Lcom/m5burner/app/NativeUi;->banner(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    invoke-static {p0}, Lcom/m5burner/app/NativeUi;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 139
    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda6;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    const-string v3, "\u9009\u62e9\u6574\u5305 .bin"

    invoke-static {p0, v3, v2}, Lcom/m5burner/app/NativeUi;->primary(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    .line 140
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v3, v7, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda7;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    const-string v3, "\u91cd\u542f"

    invoke-static {p0, v3, v2}, Lcom/m5burner/app/NativeUi;->soft(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/m5burner/app/Jit2Activity;->restart:Landroid/widget/Button;

    .line 142
    invoke-virtual {v2, v7}, Landroid/widget/Button;->setEnabled(Z)V

    .line 143
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 144
    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 145
    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity;->restart:Landroid/widget/Button;

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v5, v7, v4, v7}, Landroid/widget/Button;->setPadding(IIII)V

    .line 146
    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity;->restart:Landroid/widget/Button;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    .line 150
    const-string v2, "\u865a\u62df microSD\uff08\u91cd\u542f\u751f\u6548\uff09"

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 151
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 152
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    const v2, -0xa5a5ac

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setTextColor(I)V

    .line 153
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v7, v3, v7, v7}, Landroid/widget/CheckBox;->setPadding(IIII)V

    .line 154
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41500000    # 13.0f

    const v3, -0xababa4

    .line 156
    const-string v4, "\u9009\u62e9 Cardputer ADV \u6574\u5305\u56fa\u4ef6\u3002"

    invoke-static {p0, v4, v1, v3, v7}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    .line 157
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v7, v2, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 158
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static label(I)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    .line 272
    :goto_0
    sget-object v2, Lcom/m5burner/app/Jit2Activity;->KEYS:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    move v2, v0

    .line 273
    :goto_1
    sget-object v3, Lcom/m5burner/app/Jit2Activity;->KEYS:[[Ljava/lang/String;

    aget-object v3, v3, v1

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 274
    div-int/lit8 v4, v2, 0x2

    mul-int/lit8 v4, v4, 0xa

    add-int/2addr v4, v1

    rem-int/lit8 v5, v2, 0x2

    mul-int/lit8 v5, v5, 0x4

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x1

    if-ne v4, p0, :cond_0

    aget-object p0, v3, v2

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 277
    :cond_2
    const-string p0, "?"

    return-object p0
.end method

.method static synthetic lambda$onStart$7(Lcom/m5burner/app/Jit2Activity$Run;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 293
    invoke-virtual {p0, v0, v1}, Lcom/m5burner/app/Jit2Activity$Run;->send(II)V

    return-void
.end method

.method static synthetic lambda$onStop$8(Lcom/m5burner/app/Jit2Activity$Run;)V
    .locals 1

    const/4 v0, 0x0

    .line 301
    invoke-virtual {p0, v0, v0}, Lcom/m5burner/app/Jit2Activity$Run;->send(II)V

    return-void
.end method

.method static synthetic lambda$send$5(Lcom/m5burner/app/Jit2Activity$Run;II)V
    .locals 0

    .line 267
    invoke-virtual {p0, p1, p2}, Lcom/m5burner/app/Jit2Activity$Run;->send(II)V

    return-void
.end method

.method private logCard()Landroid/view/View;
    .locals 5

    .line 175
    invoke-static {p0}, Lcom/m5burner/app/NativeUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0xe9e9e7

    const/4 v2, 0x1

    .line 176
    const-string v3, "\u25b6  \u8fd0\u884c\u65e5\u5fd7"

    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {p0, v3, v4, v1, v2}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logHead:Landroid/widget/TextView;

    .line 177
    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda4;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, -0xe8e8e4

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3, p0}, Lcom/m5burner/app/NativeUi;->round(IFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logHead:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v2, -0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 182
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logHead:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    const-string v1, "\u7b49\u5f85\u56fa\u4ef6\u542f\u52a8\u2026"

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0xc8beaf

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    .line 185
    sget-object v2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 186
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 187
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v4, v2, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 188
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private openFirmware()Ljava/io/InputStream;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 223
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private screenCard()Landroid/view/View;
    .locals 5

    .line 163
    invoke-static {p0}, Lcom/m5burner/app/NativeUi;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 164
    const-string v1, "\u6a21\u62df\u5c4f\u5e55"

    invoke-static {p0, v1}, Lcom/m5burner/app/NativeUi;->banner(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 165
    new-instance v1, Lcom/m5burner/app/Jit2Activity$Lcd;

    invoke-direct {v1, p0}, Lcom/m5burner/app/Jit2Activity$Lcd;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->screen:Lcom/m5burner/app/Jit2Activity$Lcd;

    .line 166
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v1, Lcom/m5burner/app/Jit2Activity$Keyboard;

    invoke-direct {v1, p0}, Lcom/m5burner/app/Jit2Activity$Keyboard;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    .line 168
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 169
    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 170
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private sdImage()Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 239
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "sdcard.img"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 240
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/32 v2, 0x2000000

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v1, v4, v2

    if-gez v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 241
    :cond_1
    :goto_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    invoke-direct {v1, v0, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v1, v2, v3}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0
.end method

.method private send(II)V
    .locals 3

    .line 266
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    if-eqz v0, :cond_0

    .line 267
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0, p1, p2}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda5;-><init>(Lcom/m5burner/app/Jit2Activity$Run;II)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    if-eqz p1, :cond_2

    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[\u6309\u952e] "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/m5burner/app/Jit2Activity;->label(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 \u7801 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    if-ne p2, p1, :cond_1

    const-string p1, " \u2193"

    goto :goto_0

    :cond_1
    const-string p1, " \u2191"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/Jit2Activity;->append(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private startImage()V
    .locals 5

    .line 247
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 248
    :cond_0
    move-object v0, p0

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    iget-object v2, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    invoke-static {v0, v1, v2}, Lcom/m5burner/app/diag/M5Diag;->precheck(Landroid/content/Context;Landroid/net/Uri;Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    invoke-direct {p0, v3}, Lcom/m5burner/app/Jit2Activity;->append(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->stopImage()V

    .line 249
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->restart:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 250
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->screen:Lcom/m5burner/app/Jit2Activity$Lcd;

    invoke-virtual {v0}, Lcom/m5burner/app/Jit2Activity$Lcd;->clear()V

    .line 251
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    const-string v2, "\u6b63\u5728\u542f\u52a8 ARM64 JIT\u2026"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    const-string v0, "\u542f\u52a8\u6a21\u62df\u5185\u6838\u2026"

    invoke-direct {p0, v0}, Lcom/m5burner/app/Jit2Activity;->append(Ljava/lang/String;)V

    .line 253
    new-instance v0, Lcom/m5burner/app/Jit2Activity$Run;

    iget-object v2, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    iget-object v3, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    iget-object v4, p0, Lcom/m5burner/app/Jit2Activity;->microSd:Landroid/widget/CheckBox;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-direct {v0, p0, v2, v3, v1}, Lcom/m5burner/app/Jit2Activity$Run;-><init>(Lcom/m5burner/app/Jit2Activity;Landroid/net/Uri;Ljava/io/File;Z)V

    .line 254
    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    .line 255
    new-instance v1, Ljava/lang/Thread;

    const-string v2, "cardputer-jit"

    invoke-direct {v1, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private stopImage()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    const/4 v1, 0x0

    .line 260
    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    if-eqz v0, :cond_0

    .line 261
    invoke-virtual {v0}, Lcom/m5burner/app/Jit2Activity$Run;->stop()V

    .line 262
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->held:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

.method private topBar()Landroid/view/View;
    .locals 9

    .line 110
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 111
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 112
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v2, -0x1

    .line 113
    const v2, -0xe8e8e4

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 114
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v0, v3, v4, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 116
    const-string v3, "\u2039"

    const/high16 v4, 0x41d00000    # 26.0f

    const v6, -0x1

    invoke-static {p0, v3, v4, v6, v1}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 117
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v4, v1, v7, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 119
    new-instance v4, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda1;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-static {p0, v7}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, -0x2

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    const-string v3, "Cardputer ADV \u6a21\u62df\u5668"

    const/high16 v4, 0x41900000    # 18.0f

    const/4 v7, 0x1

    invoke-static {p0, v3, v4, v6, v7}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 123
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 124
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 125
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    const-string v3, "\u5bfc\u51fa .bin"

    const v4, -0x1d46c5

    invoke-static {p0, v3, v5, v4, v1}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 128
    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda2;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u8bbe\u7f6e"

    const/high16 v2, 0x41600000    # 14.0f

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-static {p0, v1, v2, v3, v4}, Lcom/m5burner/app/NativeUi;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/view/View;->setClickable(Z)V

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {p0, v2}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {p0, v4}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda9;-><init>(Lcom/m5burner/app/Jit2Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object v1, p0, Lcom/m5burner/app/Jit2Activity;->setBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$append$6$com-m5burner-app-Jit2Activity(Ljava/lang/String;)V
    .locals 2

    .line 282
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 283
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->lines:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 284
    :goto_0
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity;->lines:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x78

    if-le p1, v0, :cond_1

    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity;->lines:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 285
    :cond_1
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const-string v0, "\n"

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->lines:Ljava/util/List;

    invoke-static {v0, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$firmwareCard$2$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 0

    .line 139
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->choose()V

    return-void
.end method

.method synthetic lambda$firmwareCard$3$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->startImage()V

    return-void
.end method

.method synthetic lambda$logCard$4$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 2

    .line 178
    iget-boolean p1, p0, Lcom/m5burner/app/Jit2Activity;->logOpen:Z

    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/m5burner/app/Jit2Activity;->logOpen:Z

    .line 179
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->logBody:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 180
    iget-object p1, p0, Lcom/m5burner/app/Jit2Activity;->logHead:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/m5burner/app/Jit2Activity;->logOpen:Z

    if-eqz v0, :cond_1

    const-string v0, "\u25bc  "

    goto :goto_1

    :cond_1
    const-string v0, "\u25b6  "

    :goto_1
    const-string v1, "\u8fd0\u884c\u65e5\u5fd7"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$topBar$0$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 0

    .line 119
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->finish()V

    return-void
.end method

.method synthetic lambda$topBar$1$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 0

    .line 129
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->exportFirmware()V

    return-void
.end method

.method synthetic lambda$topBar$9$com-m5burner-app-Jit2Activity(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->panel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->setBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const-string v2, "\u8bbe\u7f6e"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->setBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    const-string v2, "\u6536\u8d77"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 202
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x640

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 203
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 204
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity;->uri:Landroid/net/Uri;

    const/4 p1, 0x0

    .line 205
    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    .line 206
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->startImage()V

    return-void

    :cond_0
    const/16 v0, 0x641

    if-ne p1, v0, :cond_6

    if-ne p2, v1, :cond_6

    if-eqz p3, :cond_6

    .line 207
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 208
    :try_start_0
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->openFirmware()Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    const/16 p3, 0x4000

    .line 210
    :try_start_2
    new-array p3, p3, [B

    .line 211
    :goto_0
    invoke-virtual {p1, p3}, Ljava/io/InputStream;->read([B)I

    move-result v0

    if-eq v0, v1, :cond_1

    const/4 v2, 0x0

    invoke-virtual {p2, p3, v2, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 212
    :cond_1
    iget-object p3, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    const-string v0, "\u5df2\u5bfc\u51fa .bin"

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p2, :cond_2

    .line 213
    :try_start_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_2
    if-eqz p1, :cond_6

    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    .line 209
    :cond_3
    :try_start_5
    new-instance p3, Ljava/io/IOException;

    const-string v0, "\u6ca1\u6709\u53ef\u5bfc\u51fa\u7684\u56fa\u4ef6"

    invoke-direct {p3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_0
    move-exception p3

    if-eqz p2, :cond_4

    .line 208
    :try_start_6
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    :try_start_7
    invoke-virtual {p3, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_5

    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_9
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_2
    throw p2
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_9} :catch_0

    :catch_0
    move-exception p1

    goto :goto_3

    :catch_1
    move-exception p1

    .line 214
    :goto_3
    iget-object p2, p0, Lcom/m5burner/app/Jit2Activity;->status:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 8

    :try_start_c

    .line 77
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/m5burner/app/GpsBridge;->start(Landroid/content/Context;)V

    .line 78
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    const v0, -0xe8e8e4

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 79
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 81
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 82
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, -0x101016

    .line 83
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 84
    invoke-virtual {p0, p1}, Lcom/m5burner/app/Jit2Activity;->setContentView(Landroid/view/View;)V

    .line 85
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->topBar()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0x1d46c5

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {p0, v6}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, -0x1

    .line 87
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 89
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 91
    invoke-static {p0, v1}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v1}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-static {p0, v6}, Lcom/m5burner/app/NativeUi;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v4, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 92
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v0, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x8

    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    iput-object p1, p0, Lcom/m5burner/app/Jit2Activity;->panel:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->firmwareCard()Landroid/view/View;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->logCard()Landroid/view/View;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->screenCard()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 99
    invoke-virtual {p0}, Lcom/m5burner/app/Jit2Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "firmwarePath"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 101
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 102
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 103
    iput-object v0, p0, Lcom/m5burner/app/Jit2Activity;->saved:Ljava/io/File;

    .line 104
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->startImage()V

    :cond_0
    :try_end_c
    return-void

    :catch_c
    move-exception v0
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x1
    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void

    .catch Ljava/lang/Throwable; {:try_start_c .. :try_end_c} :catch_c
.end method

.method protected onDestroy()V
    .locals 1

    .line 306
    invoke-direct {p0}, Lcom/m5burner/app/Jit2Activity;->stopImage()V

    .line 307
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->inputs:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 308
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method protected onStart()V
    .locals 3

    .line 290
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    const/4 v0, 0x1

    .line 291
    iput-boolean v0, p0, Lcom/m5burner/app/Jit2Activity;->foreground:Z

    .line 292
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    if-eqz v0, :cond_0

    .line 293
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda3;

    invoke-direct {v2, v0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda3;-><init>(Lcom/m5burner/app/Jit2Activity$Run;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 3

    const/4 v0, 0x0

    .line 297
    iput-boolean v0, p0, Lcom/m5burner/app/Jit2Activity;->foreground:Z

    .line 298
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->held:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2, v0}, Lcom/m5burner/app/Jit2Activity;->send(II)V

    goto :goto_0

    .line 299
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->held:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 300
    iget-object v0, p0, Lcom/m5burner/app/Jit2Activity;->run:Lcom/m5burner/app/Jit2Activity$Run;

    if-eqz v0, :cond_1

    .line 301
    iget-object v1, p0, Lcom/m5burner/app/Jit2Activity;->inputs:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/m5burner/app/Jit2Activity$$ExternalSyntheticLambda0;-><init>(Lcom/m5burner/app/Jit2Activity$Run;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 302
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method
