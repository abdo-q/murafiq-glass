.class public Lcom/rafeeq/almuslim/Extras;
.super Ljava/lang/Object;

.method public static handle(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    :try_start
    const-string v0, "battery"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :battery
    const-string v0, "batteryState"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :state
    const-string v0, "appSettings"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :app
    const-string v0, "silence"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :silence
    const-string v0, "pinWidget"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :pin
    const-string v0, "prayedPop"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :pop
    const-string v0, "lockInfo"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :linfo
    const-string v0, "shieldInfo"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :sinfo
    const-string v0, "shieldStart"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :sstart
    const-string v0, "adhanOn"
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :adhanon
    const/4 v0, 0x0
    return-object v0

    :adhanon
    sget-boolean v0, Lcom/rafeeq/almuslim/AdhanService;->playing:Z
    if-eqz v0, :adhanoff
    const-string v0, "{\"on\":true}"
    return-object v0
    :adhanoff
    const-string v0, "{\"on\":false}"
    return-object v0

    :sinfo
    invoke-static {p0}, Lcom/rafeeq/almuslim/ShieldX;->info(Landroid/app/Activity;)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :sstart
    invoke-static {p0}, Lcom/rafeeq/almuslim/ShieldX;->start(Landroid/app/Activity;)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :linfo
    invoke-static {p0}, Lcom/rafeeq/almuslim/LockX;->info(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :pop
    invoke-static {p0}, Lcom/rafeeq/almuslim/Acts;->pop(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :state
    const-string v0, "power"
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/os/PowerManager;
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :no
    goto :yes

    :battery
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "package:"
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    goto :yes

    :app
    new-instance v0, Landroid/content/Intent;
    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "package:"
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    goto :yes

    :silence
    invoke-static {p0}, Lcom/rafeeq/almuslim/Quiet;->start(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :no
    goto :yes

    :pin
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1a
    if-lt v0, v1, :no
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;
    move-result-object v0
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->isRequestPinAppWidgetSupported()Z
    move-result v1
    if-eqz v1, :no
    new-instance v1, Landroid/content/ComponentName;
    const-string v2, "com.rafeeq.almuslim.PrayerWidgetProvider"
    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2, v2}, Landroid/appwidget/AppWidgetManager;->requestPinAppWidget(Landroid/content/ComponentName;Landroid/os/Bundle;Landroid/app/PendingIntent;)Z
    move-result v0
    if-eqz v0, :no

    :yes
    const-string v0, "{\"ok\":true}"
    return-object v0
    :no
    const-string v0, "{\"ok\":false}"
    return-object v0
    :try_end
    .catch Ljava/lang/Exception; {:try_start .. :try_end} :err
    :err
    const-string v0, "{\"ok\":false}"
    return-object v0
.end method
