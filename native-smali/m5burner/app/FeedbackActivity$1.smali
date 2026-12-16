.class Lcom/m5burner/app/FeedbackActivity$1;
.super Ljava/lang/Object;
.source "FeedbackActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/FeedbackActivity;->submit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/m5burner/app/FeedbackActivity;

.field final synthetic val$ct:Ljava/lang/String;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/m5burner/app/FeedbackActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    iput-object p2, p0, Lcom/m5burner/app/FeedbackActivity$1;->val$text:Ljava/lang/String;

    iput-object p3, p0, Lcom/m5burner/app/FeedbackActivity$1;->val$ct:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 173
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    .line 175
    :try_start_0
    iget-object v2, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    const-string v3, "my-server"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/m5burner/app/FeedbackActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 176
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 177
    const-string v5, "id"

    const-string v6, "did"

    const-string v7, ""

    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 178
    const-string v2, "kind"

    iget-object v5, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-static {v5}, Lcom/m5burner/app/FeedbackActivity;->access$000(Lcom/m5burner/app/FeedbackActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 179
    const-string v2, "text"

    iget-object v5, p0, Lcom/m5burner/app/FeedbackActivity$1;->val$text:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 180
    const-string v2, "contact"

    iget-object v5, p0, Lcom/m5burner/app/FeedbackActivity$1;->val$ct:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 181
    const-string v2, "brand"

    sget-object v5, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    const-string v2, "model"

    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 183
    const-string v2, "android"

    sget-object v5, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 185
    :try_start_1
    const-string v2, "vc"

    iget-object v5, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-virtual {v5}, Lcom/m5burner/app/FeedbackActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    iget-object v6, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-virtual {v6}, Lcom/m5burner/app/FeedbackActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 186
    const-string v2, "vn"

    iget-object v5, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-virtual {v5}, Lcom/m5burner/app/FeedbackActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    iget-object v6, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    invoke-virtual {v6}, Lcom/m5burner/app/FeedbackActivity;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 188
    :catch_0
    :try_start_2
    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 189
    new-instance v3, Ljava/net/URL;

    const-string v5, "https://your-server.example.com/m5admin/m5/feedback"

    invoke-direct {v3, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 190
    :try_start_3
    const-string v1, "POST"

    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v1, 0x1f40

    .line 191
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2710

    .line 192
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v1, 0x1

    .line 193
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 194
    const-string v1, "Content-Type"

    const-string v5, "application/json; charset=utf-8"

    invoke-virtual {v3, v1, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 196
    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 197
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 198
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 199
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v5, 0x1000

    .line 200
    new-array v5, v5, [B

    .line 201
    :goto_0
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_0

    invoke-virtual {v2, v5, v4, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 202
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 203
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "ok"

    invoke-virtual {v1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 204
    iget-object v1, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    new-instance v2, Lcom/m5burner/app/FeedbackActivity$1$1;

    invoke-direct {v2, p0, v0}, Lcom/m5burner/app/FeedbackActivity$1$1;-><init>(Lcom/m5burner/app/FeedbackActivity$1;Z)V

    invoke-virtual {v1, v2}, Lcom/m5burner/app/FeedbackActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v3, :cond_1

    .line 224
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v3

    goto :goto_3

    :catch_1
    move-object v1, v3

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    .line 218
    :catch_2
    :goto_1
    :try_start_4
    iget-object v0, p0, Lcom/m5burner/app/FeedbackActivity$1;->this$0:Lcom/m5burner/app/FeedbackActivity;

    new-instance v2, Lcom/m5burner/app/FeedbackActivity$1$2;

    invoke-direct {v2, p0}, Lcom/m5burner/app/FeedbackActivity$1$2;-><init>(Lcom/m5burner/app/FeedbackActivity$1;)V

    invoke-virtual {v0, v2}, Lcom/m5burner/app/FeedbackActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_1

    .line 224
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    :goto_2
    return-void

    :goto_3
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    throw v0
.end method
