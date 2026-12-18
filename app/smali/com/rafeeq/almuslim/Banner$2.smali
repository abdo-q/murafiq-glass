.class Lcom/rafeeq/almuslim/Banner$2;
.super Ljava/lang/Object;
.source "Banner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Banner;->kill(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 47
    iput-object p1, p0, Lcom/rafeeq/almuslim/Banner$2;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/rafeeq/almuslim/Banner$2;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 48
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Banner$2;->val$c:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$2;->val$v:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    :goto_0
    sget-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$2;->val$v:Landroid/view/View;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    .line 50
    :cond_0
    return-void

    .line 48
    :catch_0
    move-exception v0

    goto :goto_0
.end method
