.class Lcom/rafeeq/almuslim/PrayerLockService$1;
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
    .line 17
    iput-object p1, p0, Lcom/rafeeq/almuslim/PrayerLockService$1;->this$0:Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 17
    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService$1;->this$0:Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-static {v0}, Lcom/rafeeq/almuslim/PrayerLockService;->access$000(Lcom/rafeeq/almuslim/PrayerLockService;)V

    return-void
.end method
