.class public Lcom/rafeeq/almuslim/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 3
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 4
    invoke-static {p1}, Lcom/rafeeq/almuslim/Alarms;->arm(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/rafeeq/almuslim/LockStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/rafeeq/almuslim/PrayerLockService;->start(Landroid/content/Context;)V

    :cond_0
    invoke-static {p1}, Lcom/rafeeq/almuslim/ShieldX;->boot(Landroid/content/Context;)V

    return-void
.end method
