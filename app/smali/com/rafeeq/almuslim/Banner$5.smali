.class Lcom/rafeeq/almuslim/Banner$5;
.super Ljava/lang/Object;
.source "Banner.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$yn:Z


# direct methods
.method constructor <init>(ZLandroid/content/Context;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 103
    iput-boolean p1, p0, Lcom/rafeeq/almuslim/Banner$5;->val$yn:Z

    iput-object p2, p0, Lcom/rafeeq/almuslim/Banner$5;->val$c:Landroid/content/Context;

    iput-object p3, p0, Lcom/rafeeq/almuslim/Banner$5;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 103
    iget-boolean v0, p0, Lcom/rafeeq/almuslim/Banner$5;->val$yn:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/Banner$5;->val$c:Landroid/content/Context;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Banner$5;->val$box:Landroid/widget/LinearLayout;

    invoke-static {v0, v1}, Lcom/rafeeq/almuslim/Banner;->kill(Landroid/content/Context;Landroid/view/View;)V

    :cond_0
    return-void
.end method
