.class Lcom/rafeeq/almuslim/Shield$3;
.super Ljava/lang/Object;
.source "Shield.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/rafeeq/almuslim/Shield;->loop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/rafeeq/almuslim/Shield;

.field final synthetic val$out:Ljava/io/FileOutputStream;

.field final synthetic val$pk:[B


# direct methods
.method constructor <init>(Lcom/rafeeq/almuslim/Shield;[BLjava/io/FileOutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .prologue
    .line 151
    iput-object p1, p0, Lcom/rafeeq/almuslim/Shield$3;->this$0:Lcom/rafeeq/almuslim/Shield;

    iput-object p2, p0, Lcom/rafeeq/almuslim/Shield$3;->val$pk:[B

    iput-object p3, p0, Lcom/rafeeq/almuslim/Shield$3;->val$out:Ljava/io/FileOutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 151
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield$3;->this$0:Lcom/rafeeq/almuslim/Shield;

    iget-object v1, p0, Lcom/rafeeq/almuslim/Shield$3;->val$pk:[B

    iget-object v2, p0, Lcom/rafeeq/almuslim/Shield$3;->val$out:Ljava/io/FileOutputStream;

    invoke-virtual {v0, v1, v2}, Lcom/rafeeq/almuslim/Shield;->answer([BLjava/io/FileOutputStream;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
