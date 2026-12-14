.class Lcom/rafeeq/almuslim/MainActivity$2;
.super Landroid/webkit/WebChromeClient;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/MainActivity;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/MainActivity;)V
    .locals 0

    .prologue
    .line 15
    iput-object p1, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onGeolocationPermissionsShowPrompt(Ljava/lang/String;Landroid/webkit/GeolocationPermissions$Callback;)V
    .locals 6

    .prologue
    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 19
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {v0, v1}, Lcom/rafeeq/almuslim/MainActivity;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2, p1, v4, v3}, Landroid/webkit/GeolocationPermissions$Callback;->invoke(Ljava/lang/String;ZZ)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    iput-object p2, v0, Lcom/rafeeq/almuslim/MainActivity;->geo:Landroid/webkit/GeolocationPermissions$Callback;

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    iput-object p1, v0, Lcom/rafeeq/almuslim/MainActivity;->origin:Ljava/lang/String;

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    new-array v1, v5, [Ljava/lang/String;

    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"

    aput-object v2, v1, v3

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    aput-object v2, v1, v4

    invoke-virtual {v0, v1, v5}, Lcom/rafeeq/almuslim/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0
.end method

.method public onPermissionRequest(Landroid/webkit/PermissionRequest;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 16
    const-string v0, "localhost"

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->getOrigin()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/webkit/PermissionRequest;->deny()V

    .line 17
    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    const-string v1, "android.permission.RECORD_AUDIO"

    invoke-virtual {v0, v1}, Lcom/rafeeq/almuslim/MainActivity;->has(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "android.webkit.resource.AUDIO_CAPTURE"

    aput-object v1, v0, v4

    invoke-virtual {p1, v0}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    iput-object p1, v0, Lcom/rafeeq/almuslim/MainActivity;->mic:Landroid/webkit/PermissionRequest;

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    new-array v1, v3, [Ljava/lang/String;

    const-string v2, "android.permission.RECORD_AUDIO"

    aput-object v2, v1, v4

    invoke-virtual {v0, v1, v3}, Lcom/rafeeq/almuslim/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    goto :goto_0
.end method

.method public onShowFileChooser(Landroid/webkit/WebView;Landroid/webkit/ValueCallback;Landroid/webkit/WebChromeClient$FileChooserParams;)Z
    .locals 1

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity$2;->this$0:Lcom/rafeeq/almuslim/MainActivity;

    invoke-static {v0, p2}, Lcom/rafeeq/almuslim/ModelPack;->choose(Landroid/app/Activity;Landroid/webkit/ValueCallback;)Z

    move-result v0

    return v0
.end method
