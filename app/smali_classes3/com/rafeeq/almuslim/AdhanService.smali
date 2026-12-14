.class public Lcom/rafeeq/almuslim/AdhanService;
.super Landroid/app/Service;
.source "AdhanService.java"


# static fields
.field static final CH:Ljava/lang/String; = "adhan_player"

.field static final STOP:Ljava/lang/String; = "com.rafeeq.almuslim.STOP_ADHAN"

.field static playing:Z

.field static screen:Lcom/rafeeq/almuslim/AdhanActivity;


# instance fields
.field private body:Ljava/lang/String;

.field private player:Landroid/media/MediaPlayer;

.field private playingAyah:Z

.field private session:Landroid/media/session/MediaSession;

.field private title:Ljava/lang/String;

.field private usage:I

.field private volume:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 13
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 22
    const-string v0, ""

    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->title:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/rafeeq/almuslim/AdhanService;ZZ)Landroid/app/Notification;
    .locals 1

    .prologue
    .line 13
    invoke-direct {p0, p1, p2}, Lcom/rafeeq/almuslim/AdhanService;->note(ZZ)Landroid/app/Notification;

    move-result-object v0

    return-object v0
.end method

.method public static askBattery(Landroid/app/Activity;)V
    .locals 4

    .prologue
    .line 40
    :try_start_0
    const-string v0, "adhan"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 41
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 42
    const-string v2, "asked"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 47
    :cond_0
    :goto_0
    return-void

    .line 43
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "asked"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 45
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 44
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 46
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static handle(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 26
    const-string v1, "c"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 27
    if-eqz v1, :cond_0

    const-string v2, "adhan_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "fajr_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 33
    :cond_0
    :goto_0
    return v0

    .line 29
    :cond_1
    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lcom/rafeeq/almuslim/AdhanService;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "c"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "t"

    const-string v3, "t"

    .line 30
    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "b"

    const-string v3, "b"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 29
    invoke-virtual {p0, v1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 31
    const/4 v0, 0x1

    goto :goto_0

    .line 32
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private note(ZZ)Landroid/app/Notification;
    .locals 8

    .prologue
    const/4 v7, 0x1

    .line 52
    new-instance v1, Landroid/content/Intent;

    if-eqz p2, :cond_1

    const-class v0, Lcom/rafeeq/almuslim/MainActivity;

    :goto_0
    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "t"

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->title:Ljava/lang/String;

    .line 53
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "b"

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 54
    if-eqz p2, :cond_2

    const/16 v0, 0x47

    :goto_1
    const/high16 v2, 0xc000000

    invoke-static {p0, v0, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 56
    new-instance v1, Landroid/app/Notification$Builder;

    const-string v2, "adhan_player"

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v2, 0x7f020000

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->title:Ljava/lang/String;

    .line 57
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    new-instance v2, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v2}, Landroid/app/Notification$BigTextStyle;-><init>()V

    iget-object v3, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 58
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    move-result-object v1

    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 59
    if-eqz p1, :cond_3

    .line 60
    const/16 v2, 0x49

    new-instance v3, Landroid/content/Intent;

    const-class v4, Lcom/rafeeq/almuslim/AdhanService;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "com.rafeeq.almuslim.STOP_ADHAN"

    .line 61
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const/high16 v4, 0x4000000

    .line 60
    invoke-static {p0, v2, v3, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 62
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v3

    const-string v4, "alarm"

    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v4, Landroid/app/Notification$Action$Builder;

    const/4 v5, 0x0

    const-string v6, "\u0625\u064a\u0642\u0627\u0641"

    invoke-direct {v4, v5, v6, v2}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    .line 63
    invoke-virtual {v4}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 64
    if-nez p2, :cond_0

    invoke-virtual {v1, v0, v7}, Landroid/app/Notification$Builder;->setFullScreenIntent(Landroid/app/PendingIntent;Z)Landroid/app/Notification$Builder;

    .line 66
    :cond_0
    :goto_2
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0

    .line 52
    :cond_1
    const-class v0, Lcom/rafeeq/almuslim/AdhanActivity;

    goto/16 :goto_0

    .line 54
    :cond_2
    const/16 v0, 0x48

    goto :goto_1

    .line 65
    :cond_3
    invoke-virtual {v1, v7}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    goto :goto_2
.end method

.method private play(Ljava/lang/String;)Z
    .locals 8

    .prologue
    const/4 v6, 0x1

    .line 105
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 106
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    iget v2, p0, Lcom/rafeeq/almuslim/AdhanService;->usage:I

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    const/4 v2, 0x2

    .line 107
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 106
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 108
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v7

    .line 109
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getStartOffset()J

    move-result-wide v2

    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->getLength()J

    move-result-wide v4

    invoke-virtual/range {v0 .. v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/io/FileDescriptor;JJ)V

    .line 110
    invoke-virtual {v7}, Landroid/content/res/AssetFileDescriptor;->close()V

    .line 111
    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 112
    new-instance v1, Lcom/rafeeq/almuslim/AdhanService$1;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/AdhanService$1;-><init>(Lcom/rafeeq/almuslim/AdhanService;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 118
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 119
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 120
    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->player:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move v0, v6

    .line 123
    :goto_0
    return v0

    .line 122
    :catch_0
    move-exception v0

    .line 123
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private release()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 149
    const/4 v0, 0x0

    sput-boolean v0, Lcom/rafeeq/almuslim/AdhanService;->playing:Z

    .line 150
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 151
    :cond_0
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    invoke-virtual {v0}, Landroid/media/session/MediaSession;->release()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 152
    :cond_1
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/AdhanService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 153
    :cond_2
    :goto_2
    iput-object v1, p0, Lcom/rafeeq/almuslim/AdhanService;->player:Landroid/media/MediaPlayer;

    .line 154
    iput-object v1, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    .line 155
    iput-object v1, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    .line 156
    return-void

    .line 152
    :catch_0
    move-exception v0

    goto :goto_2

    .line 151
    :catch_1
    move-exception v0

    goto :goto_1

    .line 150
    :catch_2
    move-exception v0

    goto :goto_0
.end method

.method private watchVolume()V
    .locals 8

    .prologue
    const/4 v7, 0x2

    const/4 v6, 0x1

    .line 128
    new-instance v0, Landroid/media/session/MediaSession;

    const-string v1, "adhan"

    invoke-direct {v0, p0, v1}, Landroid/media/session/MediaSession;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    .line 129
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    new-instance v1, Landroid/media/session/PlaybackState$Builder;

    invoke-direct {v1}, Landroid/media/session/PlaybackState$Builder;-><init>()V

    const/4 v2, 0x3

    const-wide/16 v4, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 130
    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/media/session/PlaybackState$Builder;->setState(IJF)Landroid/media/session/PlaybackState$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/session/PlaybackState$Builder;->build()Landroid/media/session/PlaybackState;

    move-result-object v1

    .line 129
    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setPlaybackState(Landroid/media/session/PlaybackState;)V

    .line 131
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    new-instance v1, Lcom/rafeeq/almuslim/AdhanService$2;

    invoke-direct {v1, p0, v6, v7, v6}, Lcom/rafeeq/almuslim/AdhanService$2;-><init>(Lcom/rafeeq/almuslim/AdhanService;III)V

    invoke-virtual {v0, v1}, Landroid/media/session/MediaSession;->setPlaybackToRemote(Landroid/media/VolumeProvider;)V

    .line 134
    iget-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->session:Landroid/media/session/MediaSession;

    invoke-virtual {v0, v6}, Landroid/media/session/MediaSession;->setActive(Z)V

    .line 135
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 136
    new-instance v2, Lcom/rafeeq/almuslim/AdhanService$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/rafeeq/almuslim/AdhanService$3;-><init>(Lcom/rafeeq/almuslim/AdhanService;J)V

    iput-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    .line 143
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 144
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x21

    if-lt v1, v2, :cond_0

    iget-object v1, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0, v7}, Lcom/rafeeq/almuslim/AdhanService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 146
    :goto_0
    return-void

    .line 145
    :cond_0
    iget-object v1, p0, Lcom/rafeeq/almuslim/AdhanService;->volume:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/rafeeq/almuslim/AdhanService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .prologue
    .line 49
    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .locals 1

    .prologue
    .line 159
    invoke-direct {p0}, Lcom/rafeeq/almuslim/AdhanService;->release()V

    .line 160
    sget-object v0, Lcom/rafeeq/almuslim/AdhanService;->screen:Lcom/rafeeq/almuslim/AdhanActivity;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/rafeeq/almuslim/AdhanService;->screen:Lcom/rafeeq/almuslim/AdhanActivity;

    invoke-virtual {v0}, Lcom/rafeeq/almuslim/AdhanActivity;->finish()V

    .line 161
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 162
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 11

    .prologue
    const/4 v10, 0x0

    const/16 v9, 0x1b5a

    const/4 v1, 0x4

    const/4 v8, 0x1

    const/4 v7, 0x2

    .line 70
    if-eqz p1, :cond_0

    const-string v0, "com.rafeeq.almuslim.STOP_ADHAN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanService;->stopSelf()V

    .line 100
    :cond_1
    :goto_0
    return v7

    .line 71
    :cond_2
    const-string v0, "c"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 72
    const-string v0, "adhan_ayah"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 73
    sget-boolean v0, Lcom/rafeeq/almuslim/AdhanService;->playing:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/rafeeq/almuslim/AdhanService;->playingAyah:Z

    if-eqz v0, :cond_3

    if-nez v3, :cond_3

    invoke-direct {p0}, Lcom/rafeeq/almuslim/AdhanService;->release()V

    .line 74
    :cond_3
    sget-boolean v0, Lcom/rafeeq/almuslim/AdhanService;->playing:Z

    if-nez v0, :cond_4

    .line 75
    const-string v0, "t"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->title:Ljava/lang/String;

    .line 76
    const-string v0, "b"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    .line 78
    :cond_4
    const-class v0, Landroid/app/NotificationManager;

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/AdhanService;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 79
    new-instance v4, Landroid/app/NotificationChannel;

    const-string v5, "adhan_player"

    const-string v6, "\u062a\u0634\u063a\u064a\u0644 \u0627\u0644\u0623\u0630\u0627\u0646"

    invoke-direct {v4, v5, v6, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 80
    invoke-virtual {v4, v10, v10}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    .line 81
    invoke-virtual {v0, v4}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 82
    invoke-direct {p0, v8, v3}, Lcom/rafeeq/almuslim/AdhanService;->note(ZZ)Landroid/app/Notification;

    move-result-object v0

    .line 83
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-lt v4, v5, :cond_5

    invoke-virtual {p0, v9, v0, v7}, Lcom/rafeeq/almuslim/AdhanService;->startForeground(ILandroid/app/Notification;I)V

    .line 85
    :goto_1
    sget-boolean v0, Lcom/rafeeq/almuslim/AdhanService;->playing:Z

    if-nez v0, :cond_1

    .line 86
    iput-boolean v3, p0, Lcom/rafeeq/almuslim/AdhanService;->playingAyah:Z

    .line 88
    if-eqz v3, :cond_6

    const/4 v0, 0x5

    :goto_2
    iput v0, p0, Lcom/rafeeq/almuslim/AdhanService;->usage:I

    .line 89
    const/16 v0, 0x5f

    invoke-virtual {v2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 90
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "audio/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".mp3"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/rafeeq/almuslim/AdhanService;->play(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "audio/adhan/makki.mp3"

    .line 91
    invoke-direct {p0, v0}, Lcom/rafeeq/almuslim/AdhanService;->play(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/AdhanService;->stopSelf()V

    goto/16 :goto_0

    .line 84
    :cond_5
    invoke-virtual {p0, v9, v0}, Lcom/rafeeq/almuslim/AdhanService;->startForeground(ILandroid/app/Notification;)V

    goto :goto_1

    :cond_6
    move v0, v1

    .line 88
    goto :goto_2

    .line 92
    :cond_7
    sput-boolean v8, Lcom/rafeeq/almuslim/AdhanService;->playing:Z

    .line 93
    invoke-direct {p0}, Lcom/rafeeq/almuslim/AdhanService;->watchVolume()V

    .line 94
    if-nez v3, :cond_1

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 96
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/AdhanActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "t"

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->title:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "b"

    iget-object v2, p0, Lcom/rafeeq/almuslim/AdhanService;->body:Ljava/lang/String;

    .line 97
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    .line 96
    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/AdhanService;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    .line 98
    :catch_0
    move-exception v0

    goto/16 :goto_0
.end method
