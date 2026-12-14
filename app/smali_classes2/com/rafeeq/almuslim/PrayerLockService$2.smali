.class Lcom/rafeeq/almuslim/PrayerLockService$2;
.super Ljava/lang/Object;
.source "PrayerLockService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rafeeq/almuslim/PrayerLockService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/PrayerLockService;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/PrayerLockService;)V
    .locals 0

    .prologue
    .line 18
    iput-object p1, p0, Lcom/rafeeq/almuslim/PrayerLockService$2;->this$0:Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 19
    const-wide/16 v0, 0xbb8

    .line 20
    :try_start_0
    iget-object v2, p0, Lcom/rafeeq/almuslim/PrayerLockService$2;->this$0:Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-static {v2}, Lcom/rafeeq/almuslim/PrayerLockService;->access$100(Lcom/rafeeq/almuslim/PrayerLockService;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    if-eqz v2, :cond_0

    const-wide/16 v0, 0x2bc

    .line 21
    :cond_0
    :goto_0
    iget-object v2, p0, Lcom/rafeeq/almuslim/PrayerLockService$2;->this$0:Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-static {v2}, Lcom/rafeeq/almuslim/PrayerLockService;->access$200(Lcom/rafeeq/almuslim/PrayerLockService;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 22
    return-void

    .line 20
    :catch_0
    move-exception v2

    goto :goto_0
.end method
