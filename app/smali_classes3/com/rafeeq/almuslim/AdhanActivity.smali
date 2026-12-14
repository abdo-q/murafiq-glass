.class public Lcom/rafeeq/almuslim/AdhanActivity;
.super Landroid/app/Activity;
.source "AdhanActivity.java"


# instance fields
.field private head:Landroid/widget/TextView;

.field private sub:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/rafeeq/almuslim/AdhanActivity;)V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->done()V

    return-void
.end method

.method private done()V
    .locals 2

    .prologue
    .line 62
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/AdhanService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/AdhanActivity;->stopService(Landroid/content/Intent;)Z

    .line 63
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->finish()V

    .line 64
    return-void
.end method

.method private fill(Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 55
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanActivity;->head:Landroid/widget/TextView;

    const-string v1, "t"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanActivity;->sub:Landroid/widget/TextView;

    const-string v1, "b"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 57
    return-void
.end method

.method private text(II)Landroid/widget/TextView;
    .locals 4

    .prologue
    const/16 v3, 0x10

    const/4 v2, 0x0

    .line 46
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 47
    int-to-float v1, p1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 48
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 49
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 50
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 51
    return-object v0
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .prologue
    .line 67
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 68
    const/16 v1, 0x18

    if-eq v0, v1, :cond_0

    const/16 v1, 0x19

    if-eq v0, v1, :cond_0

    const/16 v1, 0xa4

    if-ne v0, v1, :cond_2

    .line 70
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->done()V

    .line 71
    :cond_1
    const/4 v0, 0x1

    .line 73
    :goto_0
    return v0

    :cond_2
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .prologue
    const/16 v7, 0x50

    const/4 v6, -0x2

    const/16 v5, 0x28

    const/4 v2, 0x1

    const/16 v3, 0x3c

    .line 16
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 17
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1b

    if-lt v0, v1, :cond_0

    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/AdhanActivity;->setShowWhenLocked(Z)V

    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/AdhanActivity;->setTurnScreenOn(Z)V

    .line 20
    :goto_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 21
    sput-object p0, Lcom/rafeeq/almuslim/AdhanService;->screen:Lcom/rafeeq/almuslim/AdhanActivity;

    .line 22
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 23
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 24
    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 25
    const/16 v1, 0x8

    const/16 v2, 0x20

    invoke-static {v1, v2, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 26
    invoke-virtual {v0, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 27
    const/16 v1, 0x1e

    const/4 v2, -0x1

    invoke-direct {p0, v1, v2}, Lcom/rafeeq/almuslim/AdhanActivity;->text(II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/rafeeq/almuslim/AdhanActivity;->head:Landroid/widget/TextView;

    .line 28
    const/16 v1, 0x12

    const/16 v2, 0xbe

    const/16 v3, 0xd7

    const/16 v4, 0xdc

    invoke-static {v2, v3, v4}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/rafeeq/almuslim/AdhanActivity;->text(II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/rafeeq/almuslim/AdhanActivity;->sub:Landroid/widget/TextView;

    .line 29
    new-instance v1, Landroid/widget/Button;

    invoke-direct {v1, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 30
    const-string v2, "\u0625\u064a\u0642\u0627\u0641 \u0627\u0644\u0623\u0630\u0627\u0646"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 31
    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 32
    invoke-virtual {v1, v7, v5, v7, v5}, Landroid/widget/Button;->setPadding(IIII)V

    .line 33
    new-instance v2, Lcom/rafeeq/almuslim/AdhanActivity$1;

    invoke-direct {v2, p0}, Lcom/rafeeq/almuslim/AdhanActivity$1;-><init>(Lcom/rafeeq/almuslim/AdhanActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanActivity;->head:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 37
    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanActivity;->sub:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 38
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 39
    const/16 v3, 0x64

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 40
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/AdhanActivity;->setContentView(Landroid/view/View;)V

    .line 42
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/rafeeq/almuslim/AdhanActivity;->fill(Landroid/content/Intent;)V

    .line 43
    return-void

    .line 18
    :cond_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x280000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    goto/16 :goto_0
.end method

.method protected onDestroy()V
    .locals 1

    .prologue
    .line 77
    sget-object v0, Lcom/rafeeq/almuslim/AdhanService;->screen:Lcom/rafeeq/almuslim/AdhanActivity;

    if-ne v0, p0, :cond_0

    const/4 v0, 0x0

    sput-object v0, Lcom/rafeeq/almuslim/AdhanService;->screen:Lcom/rafeeq/almuslim/AdhanActivity;

    .line 78
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 79
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .prologue
    .line 59
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    invoke-direct {p0, p1}, Lcom/rafeeq/almuslim/AdhanActivity;->fill(Landroid/content/Intent;)V

    return-void
.end method
