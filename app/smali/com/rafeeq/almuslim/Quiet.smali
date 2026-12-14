.class public Lcom/rafeeq/almuslim/Quiet;
.super Landroid/content/BroadcastReceiver;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

# silence for 30 minutes, then restore
.method public static start(Landroid/content/Context;)Z
    .locals 7
    const-string v0, "notification"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    invoke-virtual {v0}, Landroid/app/NotificationManager;->isNotificationPolicyAccessGranted()Z
    move-result v1
    if-nez v1, :granted
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.NOTIFICATION_POLICY_ACCESS_SETTINGS"
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const/high16 v1, 0x10000000
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    const/4 v0, 0x0
    return v0

    :granted
    # leave it alone if the user already has Do Not Disturb on
    invoke-virtual {v0}, Landroid/app/NotificationManager;->getCurrentInterruptionFilter()I
    move-result v1
    const/4 v2, 0x1
    if-ne v1, v2, :done

    new-instance v1, Landroid/content/Intent;
    const-class v2, Lcom/rafeeq/almuslim/Quiet;
    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/16 v2, 0x1d9
    const/high16 v3, 0xc000000
    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v6
    const-string v1, "alarm"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/AlarmManager;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    const-wide/32 v4, 0x1b7740
    add-long/2addr v2, v4
    const/4 v4, 0x0
    invoke-virtual {v1, v4, v2, v3, v6}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    const/4 v1, 0x3
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->setInterruptionFilter(I)V

    :done
    const/4 v0, 0x1
    return v0
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2
    const-string v0, "notification"
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    invoke-virtual {v0}, Landroid/app/NotificationManager;->isNotificationPolicyAccessGranted()Z
    move-result v1
    if-eqz v1, :end
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->setInterruptionFilter(I)V
    :end
    return-void
.end method
