.class public Lcom/rafeeq/almuslim/PrayerLockService;
.super Landroid/app/Service;
.source "PrayerLockService.java"


# static fields
.field private static final CHANNEL_ID:Ljava/lang/String; = "prayer_lock_channel"


# instance fields
.field private foreground:Ljava/lang/String;

.field private final hide:Ljava/lang/Runnable;

.field private lastAction:J

.field private lastQuery:J

.field private final main:Landroid/os/Handler;

.field private overlay:Landroid/view/View;

.field private final tick:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 10
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 12
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    .line 17
    new-instance v0, Lcom/rafeeq/almuslim/PrayerLockService$1;

    invoke-direct {v0, p0}, Lcom/rafeeq/almuslim/PrayerLockService$1;-><init>(Lcom/rafeeq/almuslim/PrayerLockService;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->hide:Ljava/lang/Runnable;

    .line 18
    new-instance v0, Lcom/rafeeq/almuslim/PrayerLockService$2;

    invoke-direct {v0, p0}, Lcom/rafeeq/almuslim/PrayerLockService$2;-><init>(Lcom/rafeeq/almuslim/PrayerLockService;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/rafeeq/almuslim/PrayerLockService;)V
    .locals 0

    .prologue
    .line 10
    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->removeOverlay()V

    return-void
.end method

.method static synthetic access$100(Lcom/rafeeq/almuslim/PrayerLockService;)Z
    .locals 1

    .prologue
    .line 10
    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->check()Z

    move-result v0

    return v0
.end method

.method static synthetic access$200(Lcom/rafeeq/almuslim/PrayerLockService;)Landroid/os/Handler;
    .locals 1

    .prologue
    .line 10
    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    return-object v0
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 4

    .prologue
    .line 61
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 62
    if-nez v0, :cond_0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 63
    :cond_0
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "prayer_lock_channel"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v2, 0x7f020000

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x7f050005

    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/PrayerLockService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const v2, 0x7f050006

    .line 64
    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/PrayerLockService;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    const/4 v2, 0x0

    const/high16 v3, 0x4000000

    .line 65
    invoke-static {p0, v2, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 63
    return-object v0
.end method

.method private check()Z
    .locals 10

    .prologue
    const-wide/16 v8, 0x0

    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 26
    invoke-static {}, Lcom/rafeeq/almuslim/LockX;->beat()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 27
    invoke-static {p0}, Lcom/rafeeq/almuslim/LockStore;->isEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0, v6, v7}, Lcom/rafeeq/almuslim/LockX;->activeWindow(Landroid/content/Context;J)Lorg/json/JSONObject;

    move-result-object v0

    move-object v4, v0

    .line 28
    :goto_0
    if-eqz v4, :cond_0

    invoke-static {p0}, Lcom/rafeeq/almuslim/LockPerm;->granted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iput-wide v8, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastQuery:J

    iput-object v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->foreground:Ljava/lang/String;

    const/4 v0, 0x0

    .line 44
    :goto_1
    return v0

    :cond_1
    move-object v4, v2

    .line 27
    goto :goto_0

    .line 29
    :cond_2
    const-string v0, "usagestats"

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/UsageStatsManager;

    .line 30
    iget-wide v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastQuery:J

    cmp-long v2, v2, v8

    if-nez v2, :cond_4

    const-wide/32 v2, 0xa4cb80

    sub-long v2, v6, v2

    :goto_2
    invoke-virtual {v0, v2, v3, v6, v7}, Landroid/app/usage/UsageStatsManager;->queryEvents(JJ)Landroid/app/usage/UsageEvents;

    move-result-object v0

    .line 31
    iput-wide v6, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastQuery:J

    .line 32
    new-instance v2, Landroid/app/usage/UsageEvents$Event;

    invoke-direct {v2}, Landroid/app/usage/UsageEvents$Event;-><init>()V

    .line 33
    :cond_3
    :goto_3
    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/app/usage/UsageEvents;->hasNextEvent()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 34
    invoke-virtual {v0, v2}, Landroid/app/usage/UsageEvents;->getNextEvent(Landroid/app/usage/UsageEvents$Event;)Z

    .line 35
    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getEventType()I

    move-result v3

    if-ne v3, v1, :cond_3

    invoke-virtual {v2}, Landroid/app/usage/UsageEvents$Event;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lcom/rafeeq/almuslim/PrayerLockService;->foreground:Ljava/lang/String;

    goto :goto_3

    .line 30
    :cond_4
    iget-wide v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastQuery:J

    const-wide/16 v8, 0x7d0

    sub-long/2addr v2, v8

    goto :goto_2

    .line 37
    :cond_5
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    if-nez v0, :cond_6

    move v0, v1

    goto :goto_1

    .line 38
    :cond_6
    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->foreground:Ljava/lang/String;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->foreground:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 39
    invoke-static {p0}, Lcom/rafeeq/almuslim/LockStore;->lockedPackages(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    iget-object v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->foreground:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-wide v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastAction:J

    sub-long v2, v6, v2

    const-wide/16 v8, 0x384

    cmp-long v0, v2, v8

    if-ltz v0, :cond_7

    .line 40
    iput-wide v6, p0, Lcom/rafeeq/almuslim/PrayerLockService;->lastAction:J

    .line 41
    const-string v0, "name"

    const-string v2, ""

    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->showOverlay(Ljava/lang/String;)V

    .line 42
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x10000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->startActivity(Landroid/content/Intent;)V

    :cond_7
    move v0, v1

    .line 44
    goto/16 :goto_1
.end method

.method private createChannel()V
    .locals 5

    .prologue
    .line 68
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 69
    if-eqz v0, :cond_0

    const-string v1, "prayer_lock_channel"

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_0

    .line 70
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "prayer_lock_channel"

    const v3, 0x7f050004

    invoke-virtual {p0, v3}, Lcom/rafeeq/almuslim/PrayerLockService;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 71
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 73
    :cond_0
    return-void
.end method

.method private removeOverlay()V
    .locals 2

    .prologue
    .line 57
    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->overlay:Landroid/view/View;

    if-eqz v0, :cond_0

    :try_start_0
    const-string v0, "window"

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/PrayerLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/rafeeq/almuslim/PrayerLockService;->overlay:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->overlay:Landroid/view/View;

    .line 58
    :cond_0
    return-void

    .line 57
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private showOverlay(Ljava/lang/String;)V
    .locals 7

    .prologue
    const/16 v3, 0x28

    const/4 v1, -0x2

    const/16 v4, 0x18

    .line 48
    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->removeOverlay()V

    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lcom/rafeeq/almuslim/PrayerLockService;->hide:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 49
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 50
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0645\u0642\u0641\u0644\u0629 \u0627\u0644\u0622\u0646 \u0644\u0648\u0642\u062a \u0627\u0644\u0635\u0644\u0627\u0629"

    :goto_0
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    const/4 v0, -0x1

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const v0, -0x33dfdfe0    # -4.1975936E7f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    invoke-virtual {v6, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v0, 0x11

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 52
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/16 v3, 0x7f6

    const/4 v5, -0x3

    move v2, v1

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 53
    const/16 v1, 0x31

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/16 v1, 0x5a

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 54
    :try_start_0
    const-string v1, "window"

    invoke-virtual {p0, v1}, Lcom/rafeeq/almuslim/PrayerLockService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    invoke-interface {v1, v6, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v6, p0, Lcom/rafeeq/almuslim/PrayerLockService;->overlay:Landroid/view/View;

    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/rafeeq/almuslim/PrayerLockService;->hide:Ljava/lang/Runnable;

    const-wide/16 v2, 0xa28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    :goto_1
    return-void

    .line 50
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0645\u0642\u0641\u0644\u0629 \u0627\u0644\u0622\u0646 \u0644\u0648\u0642\u062a "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 54
    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public static start(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 74
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static stop(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 75
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/PrayerLockService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 76
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .locals 2

    .prologue
    .line 77
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->createChannel()V

    const/16 v0, 0x1b59

    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->buildNotification()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/rafeeq/almuslim/PrayerLockService;->startForeground(ILandroid/app/Notification;)V

    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lcom/rafeeq/almuslim/PrayerLockService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .prologue
    .line 79
    iget-object v0, p0, Lcom/rafeeq/almuslim/PrayerLockService;->main:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/rafeeq/almuslim/PrayerLockService;->removeOverlay()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 1

    .prologue
    .line 78
    const/4 v0, 0x1

    return v0
.end method
