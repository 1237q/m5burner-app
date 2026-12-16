.class Lcom/m5burner/app/Updater$5;
.super Ljava/lang/Object;
.source "Updater.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/m5burner/app/Updater;->saveBytes(Landroid/app/Activity;[B)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$data:[B


# direct methods
.method constructor <init>(Landroid/app/Activity;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 385
    iput-object p1, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/m5burner/app/Updater$5;->val$data:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "m5burner-"

    .line 388
    :try_start_0
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 389
    const-string v2, "_display_name"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ".png"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    const-string v0, "mime_type"

    const-string v2, "image/png"

    invoke-virtual {v1, v0, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "is_pending"

    const/16 v3, 0x1d

    if-lt v0, v3, :cond_0

    .line 392
    :try_start_1
    const-string v0, "relative_path"

    const-string v4, "Pictures/M5Burner"

    invoke-virtual {v1, v0, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 393
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 395
    :cond_0
    iget-object v0, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v4, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v4, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 397
    iget-object v4, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v4

    .line 398
    iget-object v5, p0, Lcom/m5burner/app/Updater$5;->val$data:[B

    invoke-virtual {v4, v5}, Ljava/io/OutputStream;->write([B)V

    .line 399
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 400
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v4, v3, :cond_1

    .line 401
    invoke-virtual {v1}, Landroid/content/ContentValues;->clear()V

    const/4 v3, 0x0

    .line 402
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 403
    iget-object v2, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v1, v3, v3}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 405
    :cond_1
    iget-object v0, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    const-string v1, "\u5df2\u4fdd\u5b58\u5230\u76f8\u518c Pictures/M5Burner"

    invoke-static {v0, v1}, Lcom/m5burner/app/Updater;->access$700(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 396
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "insert failed"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 407
    :catch_0
    iget-object v0, p0, Lcom/m5burner/app/Updater$5;->val$a:Landroid/app/Activity;

    const-string v1, "\u4fdd\u5b58\u5931\u8d25\uff0c\u53ef\u76f4\u63a5\u622a\u56fe"

    invoke-static {v0, v1}, Lcom/m5burner/app/Updater;->access$700(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
