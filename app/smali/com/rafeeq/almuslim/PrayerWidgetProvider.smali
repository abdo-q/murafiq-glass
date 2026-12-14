.class public Lcom/rafeeq/almuslim/PrayerWidgetProvider;
.super Landroid/appwidget/AppWidgetProvider;
.source "PrayerWidgetProvider.java"


# static fields
.field static final ALPHA:Ljava/lang/String; = "com.rafeeq.almuslim.WIDGET_ALPHA"

.field static final ALPHAS:[I

.field static final BG:[Ljava/lang/String;

.field static final COLOR:Ljava/lang/String; = "com.rafeeq.almuslim.WIDGET_COLOR"

.field static final COLORS:[Ljava/lang/String;

.field static final IDX:[I

.field static final NAMES:[Ljava/lang/String;

.field static final TICK:Ljava/lang/String; = "com.rafeeq.almuslim.WIDGET_TICK"


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    const/4 v4, 0x5

    const/4 v3, 0x3

    .line 16
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "\u0627\u0644\u0641\u062c\u0631"

    aput-object v1, v0, v5

    const-string v1, "\u0627\u0644\u0638\u0647\u0631"

    aput-object v1, v0, v6

    const-string v1, "\u0627\u0644\u0639\u0635\u0631"

    aput-object v1, v0, v7

    const-string v1, "\u0627\u0644\u0645\u063a\u0631\u0628"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u0627\u0644\u0639\u0634\u0627\u0621"

    aput-object v2, v0, v1

    sput-object v0, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->NAMES:[Ljava/lang/String;

    .line 17
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u062a\u0644\u0642\u0627\u0626\u064a"

    aput-object v1, v0, v5

    const-string v1, "\u0623\u0628\u064a\u0636"

    aput-object v1, v0, v6

    const-string v1, "\u0623\u0633\u0648\u062f"

    aput-object v1, v0, v7

    const-string v1, "\u0623\u0632\u0631\u0642"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "\u063a\u0631\u0648\u0628"

    aput-object v2, v0, v1

    const-string v1, "\u0623\u062e\u0636\u0631"

    aput-object v1, v0, v4

    sput-object v0, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->COLORS:[Ljava/lang/String;

    .line 18
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ""

    aput-object v1, v0, v5

    const-string v1, "white"

    aput-object v1, v0, v6

    const-string v1, "black"

    aput-object v1, v0, v7

    const-string v1, "blue"

    aput-object v1, v0, v3

    const/4 v1, 0x4

    const-string v2, "sunset"

    aput-object v2, v0, v1

    const-string v1, "green"

    aput-object v1, v0, v4

    sput-object v0, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->BG:[Ljava/lang/String;

    .line 19
    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->ALPHAS:[I

    .line 20
    new-array v0, v4, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->IDX:[I

    return-void

    .line 19
    nop

    :array_0
    .array-data 4
        0xe1
        0xb4
        0xff
    .end array-data

    .line 20
    :array_1
    .array-data 4
        0x0
        0x2
        0x3
        0x4
        0x5
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 12
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method static build(Landroid/content/Context;)Landroid/widget/RemoteViews;
    .locals 22

    .prologue
    .line 43
    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "widget_prayer"

    const-string v7, "layout"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 44
    invoke-static/range {p0 .. p0}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v13

    .line 46
    :try_start_0
    new-instance v5, Lorg/json/JSONObject;

    const-string v6, "w"

    const-string v7, "{}"

    invoke-interface {v13, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v12, v5

    .line 47
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 50
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 51
    const-wide/16 v8, 0x0

    .line 52
    const-string v5, "p"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v18

    .line 53
    const/4 v5, 0x0

    move v6, v5

    :goto_1
    if-eqz v18, :cond_1

    invoke-virtual/range {v18 .. v18}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v6, v5, :cond_1

    .line 54
    move-object/from16 v0, v18

    invoke-virtual {v0, v6}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v7

    .line 55
    const/4 v5, 0x0

    :goto_2
    const/4 v10, 0x5

    if-ge v5, v10, :cond_0

    const/4 v10, 0x2

    new-array v10, v10, [J

    const/4 v11, 0x0

    sget-object v14, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->IDX:[I

    aget v14, v14, v5

    invoke-virtual {v7, v14}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v20

    aput-wide v20, v10, v11

    const/4 v11, 0x1

    int-to-long v0, v5

    move-wide/from16 v20, v0

    aput-wide v20, v10, v11

    invoke-virtual {v15, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 46
    :catch_0
    move-exception v5

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    move-object v12, v5

    goto :goto_0

    .line 53
    :cond_0
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    goto :goto_1

    .line 57
    :cond_1
    const/4 v7, -0x1

    .line 58
    const/4 v5, 0x0

    move v6, v5

    :goto_3
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v6, v5, :cond_1d

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    const/4 v10, 0x0

    aget-wide v10, v5, v10

    cmp-long v5, v10, v16

    if-lez v5, :cond_3

    move v11, v6

    .line 59
    :goto_4
    if-lez v11, :cond_4

    const/4 v5, 0x1

    move v10, v5

    .line 60
    :goto_5
    if-eqz v10, :cond_5

    add-int/lit8 v5, v11, -0x1

    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    const/4 v6, 0x1

    aget-wide v6, v5, v6

    long-to-int v5, v6

    move v14, v5

    .line 61
    :goto_6
    const/4 v5, 0x0

    .line 62
    if-eqz v10, :cond_1c

    .line 63
    add-int/lit8 v5, v11, -0x1

    div-int/lit8 v5, v5, 0x5

    move-object/from16 v0, v18

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    .line 64
    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v6

    .line 67
    :goto_7
    const-string v8, "wc"

    const/4 v9, 0x0

    invoke-interface {v13, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v18

    .line 68
    sget-object v8, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->BG:[Ljava/lang/String;

    aget-object v8, v8, v18

    .line 69
    if-nez v18, :cond_1b

    .line 70
    if-nez v10, :cond_6

    const-string v6, "white"

    .line 74
    :goto_8
    const-string v7, "black"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "sunset"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "green"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9

    :cond_2
    const/4 v7, 0x1

    move v9, v7

    .line 75
    :goto_9
    if-eqz v9, :cond_a

    const/4 v7, -0x1

    .line 76
    :goto_a
    const-string v8, "wg_bg"

    const-string v19, "id"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-static {v0, v8, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    new-instance v19, Ljava/lang/StringBuilder;

    invoke-direct/range {v19 .. v19}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "wg_bg_"

    invoke-virtual/range {v19 .. v20}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v19

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v19, "drawable"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-static {v0, v6, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v8, v6}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 77
    const-string v6, "wg_bg"

    const-string v8, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v8}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v8, "setImageAlpha"

    sget-object v19, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->ALPHAS:[I

    const-string v20, "wa"

    const/16 v21, 0x0

    move-object/from16 v0, v20

    move/from16 v1, v21

    invoke-interface {v13, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v13

    aget v13, v19, v13

    invoke-virtual {v4, v6, v8, v13}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 78
    const-string v6, "wg_strip"

    const-string v8, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v8}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    const-string v13, "setBackgroundResource"

    if-eqz v9, :cond_b

    const-string v6, "wg_strip_d"

    :goto_b
    const-string v19, "drawable"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    invoke-static {v0, v6, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v8, v13, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 79
    const/4 v6, 0x6

    new-array v8, v6, [Ljava/lang/String;

    const/4 v6, 0x0

    const-string v13, "wg_title"

    aput-object v13, v8, v6

    const/4 v6, 0x1

    const-string v13, "wg_time"

    aput-object v13, v8, v6

    const/4 v6, 0x2

    const-string v13, "wg_next"

    aput-object v13, v8, v6

    const/4 v6, 0x3

    const-string v13, "wg_left"

    aput-object v13, v8, v6

    const/4 v6, 0x4

    const-string v13, "wg_foot"

    aput-object v13, v8, v6

    const/4 v6, 0x5

    const-string v13, "widget_num1"

    aput-object v13, v8, v6

    array-length v13, v8

    const/4 v6, 0x0

    :goto_c
    if-ge v6, v13, :cond_c

    aget-object v19, v8, v6

    .line 80
    const-string v20, "id"

    move-object/from16 v0, p0

    move-object/from16 v1, v19

    move-object/from16 v2, v20

    invoke-static {v0, v1, v2}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v19

    move/from16 v0, v19

    invoke-virtual {v4, v0, v7}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 79
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    .line 58
    :cond_3
    add-int/lit8 v5, v6, 0x1

    move v6, v5

    goto/16 :goto_3

    .line 59
    :cond_4
    const/4 v5, 0x0

    move v10, v5

    goto/16 :goto_5

    .line 60
    :cond_5
    const/4 v5, 0x1

    move v14, v5

    goto/16 :goto_6

    .line 71
    :cond_6
    if-nez v14, :cond_8

    cmp-long v6, v16, v6

    if-gez v6, :cond_7

    const-string v6, "blue"

    goto/16 :goto_8

    :cond_7
    const-string v6, "white"

    goto/16 :goto_8

    .line 72
    :cond_8
    const/4 v6, 0x5

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, ""

    aput-object v8, v6, v7

    const/4 v7, 0x1

    const-string v8, "white"

    aput-object v8, v6, v7

    const/4 v7, 0x2

    const-string v8, "blue"

    aput-object v8, v6, v7

    const/4 v7, 0x3

    const-string v8, "sunset"

    aput-object v8, v6, v7

    const/4 v7, 0x4

    const-string v8, "black"

    aput-object v8, v6, v7

    aget-object v6, v6, v14

    goto/16 :goto_8

    .line 74
    :cond_9
    const/4 v7, 0x0

    move v9, v7

    goto/16 :goto_9

    .line 75
    :cond_a
    const v7, -0xededec

    goto/16 :goto_a

    .line 78
    :cond_b
    const-string v6, "wg_strip_l"

    goto/16 :goto_b

    .line 81
    :cond_c
    const-string v6, "wg_color"

    const-string v8, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v8}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v8, "setColorFilter"

    invoke-virtual {v4, v6, v8, v7}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 82
    const-string v6, "wg_alpha"

    const-string v8, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v8}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v8, "setColorFilter"

    invoke-virtual {v4, v6, v8, v7}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 84
    new-instance v19, Ljava/text/SimpleDateFormat;

    const-string v6, "h:mm a"

    new-instance v8, Ljava/util/Locale;

    const-string v13, "ar"

    invoke-direct {v8, v13}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, v19

    invoke-direct {v0, v6, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 85
    const-string v6, "tz"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 86
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_d

    invoke-static {v6}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v6

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/text/SimpleDateFormat;->setTimeZone(Ljava/util/TimeZone;)V

    .line 88
    :cond_d
    const/4 v6, 0x0

    move v8, v6

    :goto_d
    const/4 v6, 0x5

    if-ge v8, v6, :cond_13

    .line 89
    if-eqz v10, :cond_f

    if-ne v8, v14, :cond_f

    const/4 v6, 0x1

    .line 90
    :goto_e
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "wg_c"

    move-object/from16 v0, v20

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v20, "id"

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-static {v0, v13, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v13

    const-string v20, "setBackgroundResource"

    .line 91
    if-eqz v6, :cond_11

    if-eqz v9, :cond_10

    const-string v6, "wg_sel_d"

    :goto_f
    const-string v21, "drawable"

    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-static {v0, v6, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    .line 90
    :goto_10
    move-object/from16 v0, v20

    invoke-virtual {v4, v13, v0, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 92
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "wg_i"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v13, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v13}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v13, "setColorFilter"

    invoke-virtual {v4, v6, v13, v7}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 93
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "wg_n"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v13, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v13}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6, v7}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 94
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "wg_t"

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v13, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v13}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6, v7}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 95
    if-eqz v5, :cond_e

    .line 96
    new-instance v6, Ljava/util/Date;

    sget-object v13, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->IDX:[I

    aget v13, v13, v8

    invoke-virtual {v5, v13}, Lorg/json/JSONArray;->optLong(I)J

    move-result-wide v20

    move-wide/from16 v0, v20

    invoke-direct {v6, v0, v1}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v6}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v13

    .line 97
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v20, "wg_t"

    move-object/from16 v0, v20

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v20, "id"

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    invoke-static {v0, v6, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v20

    const/16 v21, 0x0

    const/16 v6, 0x20

    invoke-virtual {v13, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-lez v6, :cond_12

    const/16 v6, 0x20

    invoke-virtual {v13, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    :goto_11
    move/from16 v0, v21

    invoke-virtual {v13, v0, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    move/from16 v0, v20

    invoke-virtual {v4, v0, v6}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 88
    :cond_e
    add-int/lit8 v6, v8, 0x1

    move v8, v6

    goto/16 :goto_d

    .line 89
    :cond_f
    const/4 v6, 0x0

    goto/16 :goto_e

    .line 91
    :cond_10
    const-string v6, "wg_sel_l"

    goto/16 :goto_f

    :cond_11
    const/4 v6, 0x0

    goto/16 :goto_10

    .line 97
    :cond_12
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v6

    goto :goto_11

    .line 101
    :cond_13
    const-string v5, "wg_left"

    const-string v6, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v5, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 102
    if-eqz v10, :cond_14

    .line 103
    add-int/lit8 v6, v11, -0x1

    invoke-virtual {v15, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v10, v6

    check-cast v10, [J

    invoke-virtual {v15, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, [J

    .line 104
    const/4 v6, 0x0

    aget-wide v6, v10, v6

    sub-long v6, v16, v6

    const-wide/32 v8, 0x927c0

    cmp-long v6, v6, v8

    if-gez v6, :cond_16

    const/4 v6, 0x1

    move v13, v6

    .line 105
    :goto_12
    const-string v6, "wg_title"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0635\u0644\u0627\u0629 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->NAMES:[Ljava/lang/String;

    aget-object v8, v8, v14

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 106
    const-string v6, "wg_time"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    new-instance v7, Ljava/util/Date;

    const/4 v8, 0x0

    aget-wide v8, v10, v8

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 107
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->NAMES:[Ljava/lang/String;

    const/4 v8, 0x1

    aget-wide v8, v11, v8

    long-to-int v8, v8

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/util/Date;

    const/4 v8, 0x0

    aget-wide v8, v11, v8

    invoke-direct {v7, v8, v9}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v0, v19

    invoke-virtual {v0, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 108
    const-string v6, "wg_next"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    .line 109
    if-eqz v13, :cond_17

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u062d\u0627\u0646 \u0627\u0644\u0622\u0646 \u0645\u0648\u0639\u062f \u0623\u0630\u0627\u0646 "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v9, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->NAMES:[Ljava/lang/String;

    aget-object v9, v9, v14

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 108
    :goto_13
    invoke-virtual {v4, v7, v6}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 110
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const/4 v9, 0x0

    aget-wide v14, v11, v9

    add-long/2addr v6, v14

    sub-long v6, v6, v16

    .line 111
    if-eqz v13, :cond_18

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "\u0627\u0644\u0642\u0627\u062f\u0645: "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " - \u0628\u0627\u0642\u064a %s"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_14
    const/4 v9, 0x1

    .line 110
    invoke-virtual/range {v4 .. v9}, Landroid/widget/RemoteViews;->setChronometer(IJLjava/lang/String;Z)V

    .line 112
    const-string v6, "setCountDown"

    const/4 v7, 0x1

    invoke-virtual {v4, v5, v6, v7}, Landroid/widget/RemoteViews;->setBoolean(ILjava/lang/String;Z)V

    .line 113
    if-eqz v13, :cond_19

    const/4 v5, 0x0

    aget-wide v6, v10, v5

    const-wide/32 v8, 0x927c0

    add-long/2addr v6, v8

    :goto_15
    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->schedule(Landroid/content/Context;J)V

    .line 116
    :cond_14
    const-string v5, "dd"

    invoke-virtual {v12, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/text/SimpleDateFormat;

    const-string v7, "EEE MMM dd yyyy"

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v6, v7, v8}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v7, Ljava/util/Date;

    invoke-direct {v7}, Ljava/util/Date;-><init>()V

    invoke-virtual {v6, v7}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 117
    const-string v5, "d"

    const-string v6, "\u0660/\u0665"

    invoke-virtual {v12, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 118
    :goto_16
    const-string v6, "widget_num1"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const-string v7, "s"

    const-string v8, "\u0660"

    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 119
    const-string v6, "wg_foot"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0635\u0644\u0648\u0627\u062a \u0627\u0644\u064a\u0648\u0645 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "  \u2022  \u0623\u0641\u0636\u0644 \u0633\u0644\u0633\u0644\u0629 "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "b"

    const-string v8, "\u0660"

    invoke-virtual {v12, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "  \u2022  \u0627\u0644\u0644\u0648\u0646: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v7, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->COLORS:[Ljava/lang/String;

    aget-object v7, v7, v18

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 121
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "wg_flame_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "t"

    const-string v7, "fr"

    invoke-virtual {v12, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "drawable"

    move-object/from16 v0, p0

    invoke-static {v0, v5, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 122
    if-eqz v5, :cond_15

    const-string v6, "widget_flame"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v6, v5}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 124
    :cond_15
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lcom/rafeeq/almuslim/MainActivity;

    move-object/from16 v0, p0

    invoke-direct {v5, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v6, 0x10000000

    invoke-virtual {v5, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v5

    .line 125
    const-string v6, "widget_root"

    const-string v7, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v6, v7}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0xc000000

    move-object/from16 v0, p0

    invoke-static {v0, v7, v5, v8}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 126
    const-string v5, "wg_color"

    const-string v6, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v5, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    const-string v6, "com.rafeeq.almuslim.WIDGET_COLOR"

    move-object/from16 v0, p0

    invoke-static {v0, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->tap(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 127
    const-string v5, "wg_alpha"

    const-string v6, "id"

    move-object/from16 v0, p0

    invoke-static {v0, v5, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    const-string v6, "com.rafeeq.almuslim.WIDGET_ALPHA"

    move-object/from16 v0, p0

    invoke-static {v0, v6}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->tap(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 128
    return-object v4

    .line 104
    :cond_16
    const/4 v6, 0x0

    move v13, v6

    goto/16 :goto_12

    .line 109
    :cond_17
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0627\u0644\u0623\u0630\u0627\u0646 \u0627\u0644\u0642\u0627\u062f\u0645: "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto/16 :goto_13

    .line 111
    :cond_18
    const-string v8, "\u0628\u0627\u0642\u064a %s"

    goto/16 :goto_14

    .line 113
    :cond_19
    const/4 v5, 0x0

    aget-wide v6, v11, v5

    const-wide/16 v8, 0x3e8

    add-long/2addr v6, v8

    goto/16 :goto_15

    .line 117
    :cond_1a
    const-string v5, "\u0660/\u0665"

    goto/16 :goto_16

    :cond_1b
    move-object v6, v8

    goto/16 :goto_8

    :cond_1c
    move-wide v6, v8

    goto/16 :goto_7

    :cond_1d
    move v11, v7

    goto/16 :goto_4
.end method

.method static id(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 2

    .prologue
    .line 23
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .prologue
    .line 27
    const-string v0, "alarms"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method public static refreshAll(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 36
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 37
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lcom/rafeeq/almuslim/PrayerWidgetProvider;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v1

    .line 38
    array-length v2, v1

    if-nez v2, :cond_0

    .line 40
    :goto_0
    return-void

    .line 39
    :cond_0
    invoke-static {p0}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->build(Landroid/content/Context;)Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget([ILandroid/widget/RemoteViews;)V

    goto :goto_0
.end method

.method static schedule(Landroid/content/Context;J)V
    .locals 5

    .prologue
    const/4 v3, 0x1

    .line 132
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    .line 133
    const/4 v1, 0x1

    :try_start_0
    const-string v2, "com.rafeeq.almuslim.WIDGET_TICK"

    invoke-static {p0, v2}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->tap(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    invoke-virtual {v0, v1, p1, p2, v2}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    :goto_0
    return-void

    .line 134
    :catch_0
    move-exception v1

    const-string v1, "com.rafeeq.almuslim.WIDGET_TICK"

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->tap(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v3, p1, p2, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_0
.end method

.method static tap(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 3

    .prologue
    .line 31
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/PrayerWidgetProvider;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 32
    const/4 v1, 0x0

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 142
    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    .line 143
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 144
    invoke-static {p1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 145
    const-string v2, "com.rafeeq.almuslim.WIDGET_COLOR"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "wc"

    const-string v3, "wc"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    sget-object v3, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->COLORS:[Ljava/lang/String;

    array-length v3, v3

    rem-int/2addr v1, v3

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 148
    :cond_0
    :goto_0
    invoke-static {p1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->refreshAll(Landroid/content/Context;)V

    .line 149
    :goto_1
    return-void

    .line 146
    :cond_1
    const-string v2, "com.rafeeq.almuslim.WIDGET_ALPHA"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "wa"

    const-string v3, "wa"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    sget-object v3, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->ALPHAS:[I

    array-length v3, v3

    rem-int/2addr v1, v3

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 147
    :cond_2
    const-string v1, "com.rafeeq.almuslim.WIDGET_TICK"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    .prologue
    .line 138
    invoke-static {p1}, Lcom/rafeeq/almuslim/PrayerWidgetProvider;->refreshAll(Landroid/content/Context;)V

    .line 139
    return-void
.end method
