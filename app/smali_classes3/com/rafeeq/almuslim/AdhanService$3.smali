.class Lcom/rafeeq/almuslim/AdhanService$3;
.super Landroid/content/BroadcastReceiver;
.source "AdhanService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/AdhanService;->watchVolume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/AdhanService;

.field final synthetic val$from:J


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/AdhanService;J)V
    .locals 0

    .prologue
    .line 136
    iput-object p1, p0, Lcom/rafeeq/almuslim/AdhanService$3;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    iput-wide p2, p0, Lcom/rafeeq/almuslim/AdhanService$3;->val$from:J

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    const/4 v2, -0x1

    .line 138
    const-string v0, "android.media.EXTRA_VOLUME_STREAM_VALUE"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 139
    const-string v1, "android.media.EXTRA_PREV_VOLUME_STREAM_VALUE"

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 140
    if-eq v0, v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/rafeeq/almuslim/AdhanService$3;->val$from:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x5dc

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService$3;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/AdhanService;->stopSelf()V

    .line 141
    :cond_0
    return-void
.end method
