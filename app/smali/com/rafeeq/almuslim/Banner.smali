.class public Lcom/rafeeq/almuslim/Banner;
.super Ljava/lang/Object;
.source "Banner.java"


# static fields
.field static cur:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static btn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;
    .locals 3

    .prologue
    .line 122
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 123
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 124
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 125
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0xe

    invoke-static {p0, v2}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 126
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 127
    return-object v0
.end method

.method static build(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 12

    .prologue
    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    const/4 v5, 0x4

    const/4 v4, 0x1

    const/4 v9, 0x0

    .line 55
    const-string v0, "window"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/view/WindowManager;

    .line 56
    sget-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    invoke-interface {v6, v0}, Landroid/view/WindowManager;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    sput-object v0, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    .line 57
    :cond_0
    const-string v0, "\u0647\u0644 \u0635\u0644\u064a\u062a"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    .line 59
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 60
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 61
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    .line 62
    const/16 v0, 0x12

    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v0

    const/16 v1, 0xe

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    const/16 v2, 0x12

    invoke-static {p0, v2}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0xe

    invoke-static {p0, v3}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-virtual {v8, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 63
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 64
    const v1, -0x14e3e3dc

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 65
    const/16 v1, 0x18

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 66
    invoke-static {p0, v4}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    const v2, 0x33ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 67
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 69
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 71
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 72
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 73
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 75
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x33000001    # -1.3421772E8f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 77
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 78
    invoke-static {p0, v5}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 79
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 81
    :cond_1
    if-eqz v7, :cond_2

    .line 82
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 83
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 84
    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v9, v1, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 85
    const-string v1, "\u0646\u0639\u0645\u060c \u0635\u0644\u064a\u062a"

    const v2, -0xd152a6

    invoke-static {p0, v1, v2}, Lcom/rafeeq/almuslim/Banner;->btn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v1

    .line 86
    const-string v2, "\u0644\u0627"

    const v3, -0x26babb

    invoke-static {p0, v2, v3}, Lcom/rafeeq/almuslim/Banner;->btn(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/Button;

    move-result-object v2

    .line 87
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x2a

    invoke-static {p0, v4}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v3, v9, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 88
    invoke-static {p0, v5}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {p0, v5}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v3, v4, v9, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 89
    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    new-instance v0, Lcom/rafeeq/almuslim/Banner$3;

    invoke-direct {v0, p0, p1, p3, v8}, Lcom/rafeeq/almuslim/Banner$3;-><init>(Landroid/content/Context;Ljava/lang/String;ILandroid/widget/LinearLayout;)V

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    new-instance v0, Lcom/rafeeq/almuslim/Banner$4;

    invoke-direct {v0, p0, v8}, Lcom/rafeeq/almuslim/Banner$4;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    :cond_2
    new-instance v0, Lcom/rafeeq/almuslim/Banner$5;

    invoke-direct {v0, v7, p0, v8}, Lcom/rafeeq/almuslim/Banner$5;-><init>(ZLandroid/content/Context;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    const/16 v3, 0x7f6

    const/16 v4, 0x208

    const/4 v5, -0x3

    invoke-direct/range {v0 .. v5}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 108
    const/16 v1, 0x30

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 109
    iput v9, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    const/16 v1, 0x24

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 110
    const v1, 0x3cf5c28f    # 0.03f

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->horizontalMargin:F

    .line 111
    invoke-interface {v6, v8, v0}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    sput-object v8, Lcom/rafeeq/almuslim/Banner;->cur:Landroid/view/View;

    .line 113
    const/16 v0, 0xdc

    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 114
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x17c

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/OvershootInterpolator;

    const v2, 0x3f4ccccd    # 0.8f

    invoke-direct {v1, v2}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 115
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 116
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v3, Lcom/rafeeq/almuslim/Banner$6;

    invoke-direct {v3, v8, p0}, Lcom/rafeeq/almuslim/Banner$6;-><init>(Landroid/widget/LinearLayout;Landroid/content/Context;)V

    .line 118
    if-eqz v7, :cond_3

    const-wide/16 v0, 0x4e20

    .line 116
    :goto_1
    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 119
    return-void

    .line 118
    :cond_3
    const-wide/16 v0, 0x1b58

    goto :goto_1

    .line 56
    :catch_0
    move-exception v0

    goto/16 :goto_0
.end method

.method static dp(Landroid/content/Context;I)I
    .locals 2

    .prologue
    .line 32
    int-to-float v0, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public static fromIntent(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    .line 26
    :try_start_0
    const-string v0, "c"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 27
    if-eqz v0, :cond_0

    const-string v1, "adhan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "fajr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 30
    :cond_0
    :goto_0
    return-void

    .line 28
    :cond_1
    const-string v0, "t"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "b"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-static {p0, v0, v1, v2}, Lcom/rafeeq/almuslim/Banner;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 29
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static kill(Landroid/content/Context;Landroid/view/View;)V
    .locals 4

    .prologue
    .line 46
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    neg-int v1, v1

    const/16 v2, 0x28

    invoke-static {p0, v2}, Lcom/rafeeq/almuslim/Banner;->dp(Landroid/content/Context;I)I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x104

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/rafeeq/almuslim/Banner$2;

    invoke-direct {v1, p0, p1}, Lcom/rafeeq/almuslim/Banner$2;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 47
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 50
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 52
    :goto_0
    return-void

    .line 51
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 3

    .prologue
    .line 36
    if-eqz p1, :cond_0

    :try_start_0
    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 42
    :cond_0
    :goto_0
    return-void

    .line 37
    :cond_1
    invoke-static {p0, p1, p2}, Lcom/rafeeq/almuslim/BannerLock;->lock(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 38
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/rafeeq/almuslim/Banner$1;

    invoke-direct {v2, v0, p1, p2, p3}, Lcom/rafeeq/almuslim/Banner$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 41
    :catch_0
    move-exception v0

    goto :goto_0
.end method
