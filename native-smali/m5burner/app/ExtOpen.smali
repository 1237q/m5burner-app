.class public final Lcom/m5burner/app/ExtOpen;
.super Ljava/lang/Object;
.source "ExtOpen.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final act:Landroid/app/Activity;

.field private final h:Landroid/os/Handler;

.field private step:I

.field private final url:Ljava/lang/String;

.field private final web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Landroid/webkit/WebView;)V
    .registers 6

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/m5burner/app/ExtOpen;->h:Landroid/os/Handler;

    .line 25
    const/4 v0, 0x0

    iput v0, p0, Lcom/m5burner/app/ExtOpen;->step:I

    .line 27
    iput-object p1, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/m5burner/app/ExtOpen;->url:Ljava/lang/String;

    iput-object p3, p0, Lcom/m5burner/app/ExtOpen;->web:Landroid/webkit/WebView;

    return-void
.end method

.method static synthetic access$000(Lcom/m5burner/app/ExtOpen;)Landroid/app/Activity;
    .registers 1

    .line 20
    iget-object p0, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/m5burner/app/ExtOpen;Ljava/lang/String;)V
    .registers 2

    .line 20
    invoke-direct {p0, p1}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/m5burner/app/ExtOpen;)V
    .registers 1

    .line 20
    invoke-direct {p0}, Lcom/m5burner/app/ExtOpen;->next()V

    return-void
.end method

.method private checkLater()V
    .registers 5

    .line 52
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->h:Landroid/os/Handler;

    new-instance v1, Lcom/m5burner/app/ExtOpen$1;

    invoke-direct {v1, p0}, Lcom/m5burner/app/ExtOpen$1;-><init>(Lcom/m5burner/app/ExtOpen;)V

    const-wide/16 v2, 0x514

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 58
    return-void
.end method

.method private fallbackNotification(Landroid/net/Uri;)V
    .registers 8

    .line 95
    const-string v0, "\u8df3\u8f6c\u88ab\u7cfb\u7edf\u62e6\u622a\uff1a\u5df2\u53d1\u901a\u77e5\uff0c\u4e0b\u62c9\u70b9\u901a\u77e5\u5373\u53ef\u6253\u5f00\uff1b\u6216\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u5141\u8bb8\u672c\u5e94\u7528\u300c\u540e\u53f0\u5f39\u51fa\u754c\u9762/\u94fe\u5f0f\u542f\u52a8\u300d"

    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 97
    :try_start_5
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 98
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_6f

    const-string v2, "m5upd"

    const/16 v3, 0x1a

    if-lt v1, v3, :cond_22

    .line 99
    :try_start_17
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v4, "\u66f4\u65b0\u4e0b\u8f7d"

    const/4 v5, 0x4

    invoke-direct {v1, v2, v4, v5}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 100
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 102
    :cond_22
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v1, v4, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 103
    nop

    .line 104
    iget-object p1, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    const/16 v4, 0x3e9

    const/high16 v5, 0xc000000

    invoke-static {p1, v4, v1, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 105
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_40

    .line 106
    new-instance v1, Landroid/app/Notification$Builder;

    iget-object v3, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-direct {v1, v3, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_47

    :cond_40
    new-instance v1, Landroid/app/Notification$Builder;

    iget-object v2, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 107
    :goto_47
    const-string v2, "\u6253\u5f00 M5Burner \u4e0b\u8f7d\u9875"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v3, "\u70b9\u8fd9\u91cc\u7528\u6d4f\u89c8\u5668\u6253\u5f00\u5b98\u7f51\u4e0b\u8f7d\u6700\u65b0\u5b89\u88c5\u5305"

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    iget-object v3, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    .line 108
    invoke-virtual {v3}, Landroid/app/Activity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->icon:I

    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 109
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    invoke-virtual {v0, v4, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_6e
    .catchall {:try_start_17 .. :try_end_6e} :catchall_6f

    .line 112
    goto :goto_8c

    .line 110
    :catchall_6f
    move-exception p1

    .line 111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u901a\u77e5\u4e5f\u5931\u8d25\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\uff1b\u8bf7\u624b\u52a8\u7528\u6d4f\u89c8\u5668\u6253\u5f00 your-server.example.com/m5/dl"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 113
    :goto_8c
    return-void
.end method

.method private next()V
    .registers 9

    .line 61
    iget v0, p0, Lcom/m5burner/app/ExtOpen;->step:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/m5burner/app/ExtOpen;->step:I

    .line 62
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->url:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 63
    iget v2, p0, Lcom/m5burner/app/ExtOpen;->step:I

    const-string v3, "android.intent.action.VIEW"

    if-ne v2, v1, :cond_24

    .line 64
    const-string v1, "\u5c1d\u8bd5\u76f4\u63a5\u6253\u5f00\u6d4f\u89c8\u5668\u2026"

    invoke-direct {p0, v1}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 65
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0, v1}, Lcom/m5burner/app/ExtOpen;->tryStart(Landroid/content/Intent;)Z

    .line 66
    invoke-direct {p0}, Lcom/m5burner/app/ExtOpen;->checkLater()V

    goto/16 :goto_d6

    .line 67
    :cond_24
    const/4 v4, 0x2

    if-ne v2, v4, :cond_57

    .line 68
    const-string v1, "\u76f4\u5f00\u88ab\u62e6\uff0c\u6539\u7528\u7cfb\u7edf\u9009\u62e9\u5668\u2026"

    invoke-direct {p0, v1}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 69
    :try_start_2c
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "\u9009\u62e9\u6d4f\u89c8\u5668"

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->tryStart(Landroid/content/Intent;)Z
    :try_end_3a
    .catchall {:try_start_2c .. :try_end_3a} :catchall_3b

    .line 70
    goto :goto_52

    :catchall_3b
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u9009\u62e9\u5668\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 71
    :goto_52
    invoke-direct {p0}, Lcom/m5burner/app/ExtOpen;->checkLater()V

    goto/16 :goto_d6

    .line 72
    :cond_57
    const/4 v4, 0x3

    if-ne v2, v4, :cond_d3

    .line 73
    const-string v2, "\u9009\u62e9\u5668\u88ab\u62e6\uff0c\u9010\u4e2a\u5c1d\u8bd5\u5df2\u88c5\u6d4f\u89c8\u5668\u2026"

    invoke-direct {p0, v2}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 74
    nop

    .line 76
    const/4 v2, 0x0

    :try_start_61
    iget-object v4, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 77
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v4, v5, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    .line 78
    if-eqz v4, :cond_ae

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_76
    :goto_76
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_ae

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/ResolveInfo;

    .line 79
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v6, :cond_87

    goto :goto_76

    .line 80
    :cond_87
    iget-object v6, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 81
    if-eqz v6, :cond_76

    iget-object v7, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-virtual {v7}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9a

    goto :goto_76

    .line 82
    :cond_9a
    new-instance v7, Landroid/content/Intent;

    invoke-direct {v7, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 83
    iget-object v5, v5, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-virtual {v7, v6, v5}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 84
    invoke-direct {p0, v7}, Lcom/m5burner/app/ExtOpen;->tryStart(Landroid/content/Intent;)Z

    move-result v5
    :try_end_aa
    .catchall {:try_start_61 .. :try_end_aa} :catchall_b1

    if-eqz v5, :cond_ad

    goto :goto_af

    .line 85
    :cond_ad
    goto :goto_76

    .line 86
    :cond_ae
    const/4 v1, 0x0

    :goto_af
    move v2, v1

    goto :goto_c8

    :catchall_b1
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u679a\u4e3e\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 87
    :goto_c8
    if-nez v2, :cond_cf

    const-string v0, "\u6ca1\u6709\u53ef\u7528\u6d4f\u89c8\u5668"

    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 88
    :cond_cf
    invoke-direct {p0}, Lcom/m5burner/app/ExtOpen;->checkLater()V

    .line 89
    goto :goto_d6

    .line 90
    :cond_d3
    invoke-direct {p0, v0}, Lcom/m5burner/app/ExtOpen;->fallbackNotification(Landroid/net/Uri;)V

    .line 92
    :goto_d6
    return-void
.end method

.method private say(Ljava/lang/String;)V
    .registers 5

    .line 30
    :try_start_0
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_c

    :catchall_b
    move-exception v0

    .line 32
    :goto_c
    :try_start_c
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_41

    .line 33
    const-string v0, "\\"

    const-string v1, "\\\\"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\'"

    const-string v1, "\\\'"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 34
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->web:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "window.__m5dbg&&__m5dbg(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\')"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_3f
    .catchall {:try_start_c .. :try_end_3f} :catchall_40

    goto :goto_41

    .line 36
    :catchall_40
    move-exception p1

    :cond_41
    :goto_41
    nop

    .line 37
    return-void
.end method

.method private tryStart(Landroid/content/Intent;)Z
    .registers 4

    .line 41
    const/high16 v0, 0x10000000

    :try_start_2
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 42
    iget-object v0, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_c

    .line 43
    const/4 p1, 0x1

    return p1

    .line 44
    :catchall_c
    move-exception p1

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u7b2c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/m5burner/app/ExtOpen;->step:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u6b65\u5f02\u5e38\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/m5burner/app/ExtOpen;->say(Ljava/lang/String;)V

    .line 46
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 116
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_20

    .line 118
    :try_start_8
    iget-object v1, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1f

    .line 119
    iget-object v1, p0, Lcom/m5burner/app/ExtOpen;->act:Landroid/app/Activity;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/16 v0, 0x4d

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    goto :goto_1f

    .line 121
    :catchall_1e
    move-exception v0

    :cond_1f
    :goto_1f
    nop

    .line 123
    :cond_20
    invoke-direct {p0}, Lcom/m5burner/app/ExtOpen;->next()V

    .line 124
    return-void
.end method
