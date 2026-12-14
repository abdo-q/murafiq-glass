.class public Lcom/rafeeq/almuslim/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# instance fields
.field geo:Landroid/webkit/GeolocationPermissions$Callback;

.field mic:Landroid/webkit/PermissionRequest;

.field origin:Ljava/lang/String;

.field web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 5
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method has(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 7
    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/MainActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    invoke-static {p1, p2, p3}, Lcom/rafeeq/almuslim/ModelPack;->result(IILandroid/content/Intent;)V

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 34
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/MainActivity;->moveTaskToBack(Z)Z

    goto :goto_0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 8
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/MainActivity;->setContentView(Landroid/view/View;)V

    .line 9
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setGeolocationEnabled(Z)V

    .line 10
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/rafeeq/almuslim/Bridge;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/Bridge;-><init>(Lcom/rafeeq/almuslim/MainActivity;)V

    const-string v2, "AndroidBridge"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/rafeeq/almuslim/MainActivity$1;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/MainActivity$1;-><init>(Lcom/rafeeq/almuslim/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 15
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    new-instance v1, Lcom/rafeeq/almuslim/MainActivity$2;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/MainActivity$2;-><init>(Lcom/rafeeq/almuslim/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 20
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "https://localhost/index.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/rafeeq/almuslim/AdhanService;->askBattery(Landroid/app/Activity;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 30
    array-length v0, p3

    if-lez v0, :cond_3

    aget v0, p3, v2

    if-nez v0, :cond_3

    move v0, v1

    .line 31
    :goto_0
    if-ne p1, v1, :cond_0

    iget-object v3, p0, Lcom/rafeeq/almuslim/MainActivity;->mic:Landroid/webkit/PermissionRequest;

    if-eqz v3, :cond_0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->mic:Landroid/webkit/PermissionRequest;

    new-array v1, v1, [Ljava/lang/String;

    const-string v3, "android.webkit.resource.AUDIO_CAPTURE"

    aput-object v3, v1, v2

    invoke-virtual {v0, v1}, Landroid/webkit/PermissionRequest;->grant([Ljava/lang/String;)V

    :goto_1
    iput-object v4, p0, Lcom/rafeeq/almuslim/MainActivity;->mic:Landroid/webkit/PermissionRequest;

    .line 32
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->geo:Landroid/webkit/GeolocationPermissions$Callback;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->geo:Landroid/webkit/GeolocationPermissions$Callback;

    iget-object v1, p0, Lcom/rafeeq/almuslim/MainActivity;->origin:Ljava/lang/String;

    const-string v3, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-virtual {p0, v3}, Lcom/rafeeq/almuslim/MainActivity;->has(Ljava/lang/String;)Z

    move-result v3

    invoke-interface {v0, v1, v3, v2}, Landroid/webkit/GeolocationPermissions$Callback;->invoke(Ljava/lang/String;ZZ)V

    iput-object v4, p0, Lcom/rafeeq/almuslim/MainActivity;->geo:Landroid/webkit/GeolocationPermissions$Callback;

    .line 33
    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "window.__perm&&__perm()"

    invoke-virtual {v0, v1, v4}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    :cond_2
    return-void

    :cond_3
    move v0, v2

    .line 30
    goto :goto_0

    .line 31
    :cond_4
    iget-object v0, p0, Lcom/rafeeq/almuslim/MainActivity;->mic:Landroid/webkit/PermissionRequest;

    invoke-virtual {v0}, Landroid/webkit/PermissionRequest;->deny()V

    goto :goto_1
.end method

.method serve(Landroid/net/Uri;)Landroid/webkit/WebResourceResponse;
    .locals 8

    .prologue
    const/4 v2, 0x0

    .line 21
    const-string v0, "localhost"

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 29
    :goto_0
    return-object v2

    .line 22
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 23
    :try_start_0
    const-string v0, ".wasm"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v4, "ort-3.8.1.wasm"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 24
    monitor-enter p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://cdn.jsdelivr.net/npm/@huggingface/transformers@3.8.1/dist/"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/rafeeq/almuslim/Adhan;->fetch(Ljava/lang/String;Ljava/io/File;)V

    :cond_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 27
    :goto_1
    const-string v3, ".html"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v1, "text/html"

    .line 28
    :goto_2
    if-nez v0, :cond_7

    new-instance v0, Landroid/webkit/WebResourceResponse;

    const/16 v3, 0x194

    const-string v4, "Not Found"

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v7, 0x0

    new-array v7, v7, [B

    invoke-direct {v6, v7}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    move-object v2, v0

    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 25
    :catch_0
    move-exception v0

    .line 26
    const-string v0, "audio/ayat/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    :try_start_5
    new-instance v0, Ljava/net/URL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "https://everyayah.com/data/Minshawy_Murattal_128kbps/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xb

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    move-result-object v0

    goto :goto_1

    .line 25
    :cond_2
    :try_start_6
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    move-result-object v0

    goto :goto_1

    .line 26
    :catch_1
    move-exception v0

    move-object v0, v2

    goto :goto_1

    .line 27
    :cond_3
    const-string v3, "js"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v1, "text/javascript"

    goto :goto_2

    :cond_4
    const-string v3, ".wasm"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v1, "application/wasm"

    goto :goto_2

    :cond_5
    const-string v3, ".mp3"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "audio/mpeg"

    goto :goto_2

    :cond_6
    const-string v1, "application/octet-stream"

    goto :goto_2

    .line 29
    :cond_7
    new-instance v3, Landroid/webkit/WebResourceResponse;

    const-string v4, "text"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    const-string v2, "UTF-8"

    :cond_8
    invoke-direct {v3, v1, v2, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    move-object v2, v3

    goto/16 :goto_0

    :cond_9
    move-object v0, v2

    goto/16 :goto_1
.end method
