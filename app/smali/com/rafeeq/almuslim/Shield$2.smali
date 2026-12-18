.class Lcom/rafeeq/almuslim/Shield$2;
.super Ljava/lang/Object;
.source "Shield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Shield;->begin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/Shield;


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/Shield;)V
    .locals 0

    .prologue
    .line 131
    iput-object p1, p0, Lcom/rafeeq/almuslim/Shield$2;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .prologue
    .line 131
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield$2;->this$0:Lcom/rafeeq/almuslim/Shield;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/Shield;->refresh()V

    return-void
.end method
