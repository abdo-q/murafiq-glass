.class Lcom/rafeeq/almuslim/BannerAct$2;
.super Ljava/lang/Object;
.source "BannerAct.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/BannerAct;->render(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/BannerAct;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/BannerAct;)V
    .locals 0

    .prologue
    .line 86
    iput-object p1, p0, Lcom/rafeeq/almuslim/BannerAct$2;->this$0:Lcom/rafeeq/almuslim/BannerAct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .prologue
    .line 86
    iget-object v0, p0, Lcom/rafeeq/almuslim/BannerAct$2;->this$0:Lcom/rafeeq/almuslim/BannerAct;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/BannerAct;->finish()V

    return-void
.end method
