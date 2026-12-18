.class public Lcom/rafeeq/almuslim/ShieldAct;
.super Landroid/app/Activity;
.source "ShieldAct.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 8
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .prologue
    .line 19
    const/4 v0, -0x1

    if-ne p2, v0, :cond_0

    invoke-static {p0}, Lcom/rafeeq/almuslim/ShieldX;->begin(Landroid/content/Context;)V

    .line 20
    :cond_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/ShieldAct;->finish()V

    .line 21
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 10
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 12
    :try_start_0
    invoke-static {p0}, Landroid/net/VpnService;->prepare(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    const/16 v1, 0x4d

    invoke-virtual {p0, v0, v1}, Lcom/rafeeq/almuslim/ShieldAct;->startActivityForResult(Landroid/content/Intent;I)V

    .line 16
    :goto_0
    return-void

    .line 14
    :cond_0
    invoke-static {p0}, Lcom/rafeeq/almuslim/ShieldX;->begin(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/ShieldAct;->finish()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 15
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/ShieldAct;->finish()V

    goto :goto_0
.end method
