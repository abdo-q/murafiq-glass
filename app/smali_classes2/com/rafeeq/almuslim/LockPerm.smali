.class public final Lcom/rafeeq/almuslim/LockPerm;
.super Ljava/lang/Object;
.source "LockPerm.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static askLocation(Landroid/app/Activity;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 18
    invoke-static {p0}, Lcom/rafeeq/almuslim/LockPerm;->hasLocation(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "{\"granted\":true}"

    .line 30
    :goto_0
    return-object v0

    .line 19
    :cond_0
    new-instance v0, Lcom/rafeeq/almuslim/LockPerm$1;

    invoke-direct {v0, p0}, Lcom/rafeeq/almuslim/LockPerm$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 30
    const-string v0, "{\"granted\":false}"

    goto :goto_0
.end method

.method public static granted(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 11
    invoke-static {p0}, Lcom/rafeeq/almuslim/LockPerm;->usage(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static hasLocation(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 14
    const-string v0, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static usage(Landroid/content/Context;)Z
    .locals 4

    .prologue
    .line 8
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    .line 9
    const-string v1, "android:get_usage_stats"

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AppOpsManager;->checkOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
