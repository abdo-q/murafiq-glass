.class Lcom/rafeeq/almuslim/AdhanService$1;
.super Ljava/lang/Object;
.source "AdhanService.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/AdhanService;->play(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/AdhanService;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/AdhanService;)V
    .locals 0

    .prologue
    .line 112
    iput-object p1, p0, Lcom/rafeeq/almuslim/AdhanService$1;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 5

    .prologue
    .line 114
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService$1;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    const-class v1, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Lcom/rafeeq/almuslim/AdhanService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v1, 0x1b5b

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService$1;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lcom/rafeeq/almuslim/AdhanService;->access$000(Lcom/rafeeq/almuslim/AdhanService;ZZ)Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 115
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService$1;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/AdhanService;->stopSelf()V

    .line 116
    return-void
.end method
