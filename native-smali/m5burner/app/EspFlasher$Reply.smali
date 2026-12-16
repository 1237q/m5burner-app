.class Lcom/m5burner/app/EspFlasher$Reply;
.super Ljava/lang/Object;
.source "EspFlasher.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/m5burner/app/EspFlasher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Reply"
.end annotation


# instance fields
.field body:[B

.field value:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 560
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 562
    new-array v0, v0, [B

    iput-object v0, p0, Lcom/m5burner/app/EspFlasher$Reply;->body:[B

    return-void
.end method

.method synthetic constructor <init>(Lcom/m5burner/app/EspFlasher$1;)V
    .locals 0

    .line 560
    invoke-direct {p0}, Lcom/m5burner/app/EspFlasher$Reply;-><init>()V

    return-void
.end method
