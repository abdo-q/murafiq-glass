.class Lcom/rafeeq/almuslim/Banner$6;
.super Ljava/lang/Object;
.source "Banner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Banner;->build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Landroid/widget/LinearLayout;

.field final synthetic val$c:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 116
    iput-object p1, p0, Lcom/rafeeq/almuslim/Banner$6;->val$box:Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/rafeeq/almuslim/Banner$6;->val$c:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 117
    sget-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$6;->val$box:Landroid/widget/LinearLayout;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/Banner$6;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$6;->val$box:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/rafeeq/almuslim/Banner;->kill(Landroid/content/Context;Landroid/view/View;)V

    :cond_0
    return-void
.end method
