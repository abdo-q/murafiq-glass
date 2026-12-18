.class Lcom/rafeeq/almuslim/Shield$1;
.super Ljava/lang/Object;
.source "Shield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Shield;->onStartCommand(Landroid/content/Intent;II)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/Shield;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/Shield;)V
    .locals 0

    .prologue
    .line 60
    iput-object p1, p0, Lcom/rafeeq/almuslim/Shield$1;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 61
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield$1;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/Shield;->begin()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 62
    :goto_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rafeeq/almuslim/Shield;->starting:Z

    .line 63
    sget-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield$1;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-static {v0}, Lcom/rafeeq/almuslim/Shield;->alert(Landroid/content/Context;)V

    :try_start_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield$1;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/Shield;->stopSelf()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 64
    :cond_0
    :goto_1
    return-void

    .line 63
    :catch_0
    move-exception v0

    goto :goto_1

    .line 61
    :catch_1
    move-exception v0

    goto :goto_0
.end method
