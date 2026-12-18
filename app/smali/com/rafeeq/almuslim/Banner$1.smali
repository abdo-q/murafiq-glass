.class Lcom/rafeeq/almuslim/Banner$1;
.super Ljava/lang/Object;
.source "Banner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Banner;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$id:I

.field final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 38
    iput-object p1, p0, Lcom/rafeeq/almuslim/Banner$1;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/rafeeq/almuslim/Banner$1;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lcom/rafeeq/almuslim/Banner$1;->val$body:Ljava/lang/String;

    iput p4, p0, Lcom/rafeeq/almuslim/Banner$1;->val$id:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 39
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Banner$1;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$1;->val$title:Ljava/lang/String;

    iget-object v2, p0, Lcom/rafeeq/almuslim/Banner$1;->val$body:Ljava/lang/String;

    iget v3, p0, Lcom/rafeeq/almuslim/Banner$1;->val$id:I

    invoke-static {v0, v1, v2, v3}, Lcom/rafeeq/almuslim/Banner;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
