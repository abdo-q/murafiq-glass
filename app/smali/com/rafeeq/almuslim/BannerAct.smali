.class public Lcom/rafeeq/almuslim/BannerAct;
.super Landroid/app/Activity;
.source "BannerAct.java"


# instance fields
.field final closer:Ljava/lang/Runnable;

.field final h:Landroid/os/Handler;


# direct methods
.method public constructor <init>()V
    .locals 2

    .prologue
    .line 21
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 22
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/BannerAct;->h:Landroid/os/Handler;

    .line 23
    new-instance v0, Lcom/rafeeq/almuslim/BannerAct$1;

    invoke-direct {v0, p0}, Lcom/rafeeq/almuslim/BannerAct$1;-><init>(Lcom/rafeeq/almuslim/BannerAct;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/BannerAct;->closer:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method dp(I)I
    .locals 2

    .prologue
    .line 55
    int-to-float v0, p1

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/BannerAct;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    .line 26
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    :try_start_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/BannerAct;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 30
    const v1, 0x280080

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 31
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1b

    if-lt v1, v2, :cond_0

    .line 34
    const-class v1, Landroid/app/Activity;

    const-string v2, "setShowWhenLocked"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    const-class v1, Landroid/app/Activity;

    const-string v2, "setTurnScreenOn"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    .line 38
    :cond_0
    :goto_0
    const/16 v1, 0x30

    :try_start_2
    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 39
    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 40
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/BannerAct;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/BannerAct;->render(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    .line 42
    :goto_1
    return-void

    .line 41
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/BannerAct;->finish()V

    goto :goto_1

    .line 37
    :catch_1
    move-exception v1

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 51
    iget-object v0, p0, Lcom/rafeeq/almuslim/BannerAct;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/rafeeq/almuslim/BannerAct;->closer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 52
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 53
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 45
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 46
    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/BannerAct;->setIntent(Landroid/content/Intent;)V

    .line 47
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/BannerAct;->render(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 48
    :goto_0
    return-void

    .line 47
    :catch_0
    move-exception v0

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/BannerAct;->finish()V

    goto :goto_0
.end method

.method render(Landroid/content/Intent;)V
    .locals 12

    .prologue
    const/4 v11, 0x4

    const/4 v10, -0x1

    const/16 v5, 0xa

    const/4 v9, 0x1

    const/4 v8, 0x0

    .line 58
    const-string v0, "t"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 59
    const-string v1, "b"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 60
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {p0, v5}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v3

    invoke-virtual {p0, v5}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v4

    invoke-virtual {p0, v5}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v5

    invoke-virtual {p0, v11}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 62
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 63
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 64
    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-virtual {p0, v5}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v5

    const/16 v6, 0x10

    invoke-virtual {p0, v6}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v6

    const/16 v7, 0xe

    invoke-virtual {p0, v7}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 65
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 66
    const-string v5, "#F2262A31"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 67
    const/16 v5, 0x16

    invoke-virtual {p0, v5}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 68
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 69
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x11

    if-lt v4, v5, :cond_0

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 70
    :cond_0
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 71
    if-nez v0, :cond_1

    const-string v0, ""

    :cond_1
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 73
    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 74
    const/4 v0, 0x0

    invoke-virtual {v4, v0, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 75
    const/4 v0, 0x5

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 76
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    .line 78
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 79
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 80
    const-string v1, "#D0D4DA"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 81
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 82
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 83
    invoke-virtual {p0, v11}, Lcom/rafeeq/almuslim/BannerAct;->dp(I)I

    move-result v1

    invoke-virtual {v0, v8, v1, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 84
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 86
    :cond_2
    new-instance v0, Lcom/rafeeq/almuslim/BannerAct$2;

    invoke-direct {v0, p0}, Lcom/rafeeq/almuslim/BannerAct$2;-><init>(Lcom/rafeeq/almuslim/BannerAct;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v10, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/BannerAct;->setContentView(Landroid/view/View;)V

    .line 89
    iget-object v0, p0, Lcom/rafeeq/almuslim/BannerAct;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/rafeeq/almuslim/BannerAct;->closer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 90
    iget-object v0, p0, Lcom/rafeeq/almuslim/BannerAct;->h:Landroid/os/Handler;

    iget-object v1, p0, Lcom/rafeeq/almuslim/BannerAct;->closer:Ljava/lang/Runnable;

    const-wide/16 v2, 0x2328

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 91
    return-void
.end method
