.class Lcom/rafeeq/almuslim/BannerAct$1;
.super Ljava/lang/Object;
.source "BannerAct.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rafeeq/almuslim/BannerAct;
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
    .line 23
    iput-object p1, p0, Lcom/rafeeq/almuslim/BannerAct$1;->this$0:Lcom/rafeeq/almuslim/BannerAct;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 23
    iget-object v0, p0, Lcom/rafeeq/almuslim/BannerAct$1;->this$0:Lcom/rafeeq/almuslim/BannerAct;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/BannerAct;->finish()V

    return-void
.end method
