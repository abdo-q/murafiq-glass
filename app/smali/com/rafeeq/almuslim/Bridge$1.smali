.class Lcom/rafeeq/almuslim/Bridge$1;
.super Ljava/lang/Object;
.source "Bridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Bridge;->call(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/Bridge;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/Bridge;)V
    .locals 0

    .prologue
    .line 16
    iput-object p1, p0, Lcom/rafeeq/almuslim/Bridge$1;->this$0:Lcom/rafeeq/almuslim/Bridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .prologue
    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge$1;->this$0:Lcom/rafeeq/almuslim/Bridge;

    iget-object v0, v0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/rafeeq/almuslim/MainActivity;->requestPermissions([Ljava/lang/String;I)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Bridge$1;->this$0:Lcom/rafeeq/almuslim/Bridge;

    iget-object v0, v0, Lcom/rafeeq/almuslim/Bridge;->a:Lcom/rafeeq/almuslim/MainActivity;

    iget-object v0, v0, Lcom/rafeeq/almuslim/MainActivity;->web:Landroid/webkit/WebView;

    const-string v1, "window.__perm&&__perm()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0
.end method
