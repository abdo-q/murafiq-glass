.class public Lcom/rafeeq/almuslim/Bridge;
.super Ljava/lang/Object;
.source "Bridge.java"


# instance fields
.field final a:Lcom/rafeeq/almuslim/MainActivity;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/MainActivity;)V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    return-void
.end method


# virtual methods
.method apps()Lorg/json/JSONArray;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .prologue
    const/4 v10, 0x0

    const/16 v9, 0x24

    .line 28
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 29
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v2, v0, v10}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    .line 30
    iget-object v4, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-virtual {v5}, Lcom/rafeeq/almuslim/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    .line 31
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v9, v9, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v0, v2}, Landroid/content/pm/ResolveInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v6, v10, v10, v9, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 32
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    sget-object v7, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v8, 0x5a

    invoke-virtual {v5, v7, v8, v6}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 33
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "id"

    invoke-virtual {v5, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "name"

    invoke-virtual {v0, v2}, Landroid/content/pm/ResolveInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v4, "icon"

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v5, v6}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 34
    :cond_1
    return-object v1
.end method

.method public call(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .prologue
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;
    invoke-static {v0, p1}, Lcom/rafeeq/almuslim/Extras;->handle(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :skip_extras
    return-object v0
    :skip_extras
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/rafeeq/almuslim/ModelPack;->handle(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/rafeeq/almuslim/ImgSave;->handle(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0, p1, p2}, Lcom/rafeeq/almuslim/WidgetData;->handle(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_wd

    return-object v0

    :cond_wd
    const-string v0, "askLocation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/LockPerm;->askLocation(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v0, "hasLocation"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/LockPerm;->hasLocation(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 8
    :try_start_0
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    const-class v3, Landroid/app/NotificationManager;

    invoke-virtual {v0, v3}, Lcom/rafeeq/almuslim/MainActivity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 9
    const/4 v3, -0x1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_0

    :cond_4
    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 25
    :cond_5
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 26
    :goto_2
    return-object v0

    .line 9
    :sswitch_0
    const-string v6, "update"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v3, v2

    goto :goto_0

    :sswitch_1
    const-string v6, "status"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    move v3, v1

    goto :goto_0

    :sswitch_2
    const-string v6, "openSettings"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x2

    goto :goto_0

    :sswitch_3
    const-string v6, "getApps"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x3

    goto :goto_0

    :sswitch_4
    const-string v6, "checkPermissions"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x4

    goto :goto_0

    :sswitch_5
    const-string v6, "requestPermissions"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x5

    goto :goto_0

    :sswitch_6
    const-string v6, "checkExactNotificationSetting"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x6

    goto :goto_0

    :sswitch_7
    const-string v6, "changeExactNotificationSetting"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/4 v3, 0x7

    goto :goto_0

    :sswitch_8
    const-string v6, "createChannel"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v3, 0x8

    goto :goto_0

    :sswitch_9
    const-string v6, "getPending"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v3, 0x9

    goto :goto_0

    :sswitch_a
    const-string v6, "cancel"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v3, 0xa

    goto :goto_0

    :sswitch_b
    const-string v6, "schedule"

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v3, 0xb

    goto/16 :goto_0

    .line 10
    :pswitch_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0, v4}, Lcom/rafeeq/almuslim/LockStore;->save(Landroid/content/Context;Lorg/json/JSONObject;)V

    const-string v0, "enabled"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/PrayerLockService;->start(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_1

    .line 26
    :catch_0
    move-exception v0

    const-string v0, "{}"

    goto/16 :goto_2

    .line 10
    :cond_6
    :try_start_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/PrayerLockService;->stop(Landroid/content/Context;)V

    goto/16 :goto_1

    .line 11
    :pswitch_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/LockPerm;->granted(Landroid/content/Context;)Z

    move-result v0

    const-string v3, "granted"

    invoke-virtual {v5, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    const-string v0, "overlay"

    iget-object v1, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v1}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 13
    :pswitch_2
    iget-object v1, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_7

    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-virtual {v4}, Lcom/rafeeq/almuslim/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    :goto_3
    invoke-virtual {v1, v0}, Lcom/rafeeq/almuslim/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    :cond_7
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.USAGE_ACCESS_SETTINGS"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    goto :goto_3

    .line 14
    :pswitch_3
    const-string v0, "apps"

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Bridge;->apps()Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 15
    :pswitch_4
    const-string v1, "display"

    invoke-virtual {v0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "granted"

    :goto_4
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    :cond_8
    const-string v0, "prompt"

    goto :goto_4

    .line 16
    :pswitch_5
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    new-instance v1, Lcom/rafeeq/almuslim/Bridge$1;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/Bridge$1;-><init>(Lcom/rafeeq/almuslim/Bridge;)V

    invoke-virtual {v0, v1}, Lcom/rafeeq/almuslim/MainActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto/16 :goto_1

    .line 18
    :pswitch_6
    const-string v1, "exact_alarm"

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/Alarms;->exact(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "granted"

    :goto_5
    invoke-virtual {v5, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    :cond_9
    const-string v0, "denied"

    goto :goto_5

    .line 19
    :pswitch_7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_5

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-virtual {v4}, Lcom/rafeeq/almuslim/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Lcom/rafeeq/almuslim/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 20
    :pswitch_8
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    const-string v1, "id"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/rafeeq/almuslim/Alarms;->channel(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 21
    :pswitch_9
    const-string v0, "notifications"

    iget-object v1, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v1}, Lcom/rafeeq/almuslim/Alarms;->list(Landroid/content/Context;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto/16 :goto_1

    .line 22
    :pswitch_a
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/Alarms;->cancelAll(Landroid/content/Context;)V

    goto/16 :goto_1

    .line 23
    :pswitch_b
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    const-string v1, "notifications"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/rafeeq/almuslim/Alarms;->save(Landroid/content/Context;Lorg/json/JSONArray;)V

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0}, Lcom/rafeeq/almuslim/Alarms;->arm(Landroid/content/Context;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_1

    nop

    .line 9
    :sswitch_data_0
    .sparse-switch
        -0x5185d186 -> :sswitch_a
        -0x4e0d5f99 -> :sswitch_8
        -0x3532300e -> :sswitch_1
        -0x31ffc737 -> :sswitch_0
        -0x29996d69 -> :sswitch_b
        -0x1d097972 -> :sswitch_6
        -0x162ca373 -> :sswitch_2
        -0xc0b3da4 -> :sswitch_4
        -0x482cd18 -> :sswitch_3
        0x151dc561 -> :sswitch_9
        0x50b23d36 -> :sswitch_7
        0x637dca75 -> :sswitch_5
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
    .end packed-switch
.end method
