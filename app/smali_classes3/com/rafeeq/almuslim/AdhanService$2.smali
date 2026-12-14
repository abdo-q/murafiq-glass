.class Lcom/rafeeq/almuslim/AdhanService$2;
.super Landroid/media/VolumeProvider;
.source "AdhanService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/AdhanService;->watchVolume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/AdhanService;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/AdhanService;III)V
    .locals 0

    .prologue
    .line 131
    iput-object p1, p0, Lcom/rafeeq/almuslim/AdhanService$2;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    invoke-direct {p0, p2, p3, p4}, Landroid/media/VolumeProvider;-><init>(III)V

    return-void
.end method


# virtual methods
.method public onAdjustVolume(I)V
    .locals 1

    .prologue
    .line 132
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService$2;->this$0:Lcom/rafeeq/almuslim/AdhanService;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/AdhanService;->stopSelf()V

    :cond_0
    return-void
.end method
