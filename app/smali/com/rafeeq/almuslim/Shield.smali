.class public Lcom/rafeeq/almuslim/Shield;
.super Landroid/net/VpnService;
.source "Shield.java"


# static fields
.field static final EXTRA:[Ljava/lang/String;

.field static final HJ:[Ljava/lang/String;

.field static final KW:[Ljava/lang/String;

.field static final LK:Ljava/lang/Object;

.field static final UP:[Ljava/lang/String;

.field static volatile blockedCount:I

.field static final cache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field static extra:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile running:Z

.field static volatile set:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static volatile starting:Z


# instance fields
.field pool:Ljava/util/concurrent/ExecutorService;

.field volatile stop:Z

.field th:Ljava/lang/Thread;

.field tun:Landroid/os/ParcelFileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 35
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->LK:Ljava/lang/Object;

    .line 37
    new-array v0, v5, [Ljava/lang/String;

    const-string v1, "1.1.1.3"

    aput-object v1, v0, v3

    const-string v1, "1.0.0.3"

    aput-object v1, v0, v4

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->UP:[Ljava/lang/String;

    .line 38
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "8.8.8.8"

    aput-object v1, v0, v3

    const-string v1, "8.8.4.4"

    aput-object v1, v0, v4

    const-string v1, "1.1.1.1"

    aput-object v1, v0, v5

    const-string v1, "1.0.0.1"

    aput-object v1, v0, v6

    const-string v1, "9.9.9.9"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "149.112.112.112"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "208.67.222.222"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "208.67.220.220"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "94.140.14.14"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "94.140.15.15"

    aput-object v2, v0, v1

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->HJ:[Ljava/lang/String;

    .line 40
    const/16 v0, 0xe

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "porn"

    aput-object v1, v0, v3

    const-string v1, "xvideo"

    aput-object v1, v0, v4

    const-string v1, "xnxx"

    aput-object v1, v0, v5

    const-string v1, "xhamster"

    aput-object v1, v0, v6

    const-string v1, "hentai"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "brazzers"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "onlyfans"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "chaturbate"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "stripchat"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "bongacams"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "livejasmin"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "redtube"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "youporn"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "spankbang"

    aput-object v2, v0, v1

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->KW:[Ljava/lang/String;

    .line 42
    const/16 v0, 0x18

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "xxx"

    aput-object v1, v0, v3

    const-string v1, "porn"

    aput-object v1, v0, v4

    const-string v1, "sex"

    aput-object v1, v0, v5

    const-string v1, "adult"

    aput-object v1, v0, v6

    const-string v1, "dns.google"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "dns64.dns.google"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "cloudflare-dns.com"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "one.one.one.one"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "dns.quad9.net"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "dns.adguard.com"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "dns.adguard-dns.com"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "doh.opendns.com"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "dns.nextdns.io"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "doh.cleanbrowsing.org"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "doh.dns.sb"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "dns.sb"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "use-application-dns.net"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "doh.libredns.gr"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "dns.twnic.tw"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "doh.pub"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "dns.alidns.com"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "doh.360.cn"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "mask.icloud.com"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "mask-h2.icloud.com"

    aput-object v2, v0, v1

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->EXTRA:[Ljava/lang/String;

    .line 47
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcom/rafeeq/almuslim/Shield;->EXTRA:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->extra:Ljava/util/HashSet;

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->cache:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 31
    invoke-direct {p0}, Landroid/net/VpnService;-><init>()V

    return-void
.end method

.method static alert(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 112
    :try_start_0
    const-string v0, "shield_alert"

    const-string v1, "\u062a\u0646\u0628\u064a\u0647 \u0627\u0644\u062f\u0631\u0639"

    const/4 v2, 0x4

    invoke-static {p0, v0, v1, v2}, Lcom/rafeeq/almuslim/Shield;->channel(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 113
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/rafeeq/almuslim/ShieldAct;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 114
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 115
    const/16 v1, 0x1178

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 116
    const-string v1, "shield_alert"

    invoke-static {p0, v1}, Lcom/rafeeq/almuslim/Shield;->nb(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "\u062f\u0631\u0639 \u0627\u0644\u062d\u0645\u0627\u064a\u0629 \u0645\u062a\u0648\u0642\u0641"

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    const-string v2, "\u0627\u0636\u063a\u0637 \u0644\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u062a\u0641\u0639\u064a\u0644 \u0627\u0644\u0622\u0646"

    .line 117
    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v1

    .line 118
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    .line 119
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/16 v2, 0x1178

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    :goto_0
    return-void

    .line 120
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static blocked(Ljava/lang/String;)Z
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 317
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    .line 327
    :goto_0
    return v0

    .line 319
    :cond_0
    sget-object v3, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;

    move-object v0, p0

    .line 321
    :goto_1
    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    sget-object v4, Lcom/rafeeq/almuslim/Shield;->extra:Ljava/util/HashSet;

    invoke-virtual {v4, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    move v0, v2

    goto :goto_0

    .line 322
    :cond_2
    const/16 v4, 0x2e

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 323
    if-gez v4, :cond_3

    .line 326
    sget-object v3, Lcom/rafeeq/almuslim/Shield;->KW:[Ljava/lang/String;

    array-length v4, v3

    move v0, v1

    :goto_2
    if-ge v0, v4, :cond_5

    aget-object v5, v3, v0

    invoke-virtual {p0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_4

    move v0, v2

    goto :goto_0

    .line 324
    :cond_3
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 326
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    move v0, v1

    .line 327
    goto :goto_0
.end method

.method static channel(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    .prologue
    .line 86
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    .line 92
    :goto_0
    return-void

    .line 87
    :cond_0
    const-string v0, "android.app.NotificationChannel"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 88
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Ljava/lang/String;

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-class v3, Ljava/lang/CharSequence;

    aput-object v3, v0, v2

    const/4 v2, 0x2

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v0, v2

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object p2, v2, v3

    const/4 v3, 0x2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 89
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 90
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "createNotificationChannel"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-virtual {v1, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 91
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method static declared-synchronized load(Landroid/content/Context;)V
    .locals 6

    .prologue
    const/16 v5, 0x3e8

    .line 344
    const-class v1, Lcom/rafeeq/almuslim/Shield;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->size()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-le v0, v5, :cond_1

    .line 349
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    .line 345
    :cond_1
    :try_start_1
    new-instance v0, Ljava/util/HashSet;

    const v2, 0x186a0

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 346
    :try_start_2
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "shield.txt.gz"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-static {v2, v0}, Lcom/rafeeq/almuslim/Shield;->parse(Ljava/io/InputStream;Ljava/util/HashSet;)V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 347
    :goto_1
    :try_start_3
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "shield_upd.txt"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v3, v0}, Lcom/rafeeq/almuslim/Shield;->parse(Ljava/io/InputStream;Ljava/util/HashSet;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 348
    :cond_2
    :goto_2
    :try_start_4
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    move-result v2

    if-le v2, v5, :cond_0

    sput-object v0, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 344
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 347
    :catch_0
    move-exception v2

    goto :goto_2

    .line 346
    :catch_1
    move-exception v2

    goto :goto_1
.end method

.method static nb(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .locals 6

    .prologue
    .line 95
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 96
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    const-class v1, Landroid/app/Notification$Builder;

    const-string v2, "setChannelId"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    const-class v5, Ljava/lang/String;

    aput-object v5, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    :cond_0
    :goto_0
    const v1, 0x108002f

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 98
    return-object v0

    .line 96
    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method static parse(Ljava/io/InputStream;Ljava/util/HashSet;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 331
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    invoke-direct {v0, p0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v1, v0}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 333
    :cond_0
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 334
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 335
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-eq v2, v3, :cond_0

    .line 336
    const-string v2, "\\s+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 337
    array-length v2, v0

    if-le v2, v5, :cond_1

    aget-object v0, v0, v5

    .line 338
    :goto_1
    const/16 v2, 0x2e

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    const-string v2, "0.0.0.0"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 337
    :cond_1
    aget-object v0, v0, v4

    goto :goto_1

    .line 340
    :cond_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 341
    return-void
.end method

.method static reply([BII[B)[B
    .locals 7

    .prologue
    const/4 v6, 0x4

    const/4 v4, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 231
    if-eqz p3, :cond_1

    const/16 v0, 0x10

    :goto_0
    add-int/2addr v0, p1

    new-array v3, v0, [B

    .line 232
    invoke-static {p0, v1, v3, v1, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 233
    aget-byte v0, p0, v4

    and-int/lit8 v0, v0, 0x79

    or-int/lit16 v0, v0, 0x80

    int-to-byte v0, v0

    aput-byte v0, v3, v4

    .line 234
    const/4 v0, 0x3

    or-int/lit16 v4, p2, 0x80

    int-to-byte v4, v4

    aput-byte v4, v3, v0

    .line 235
    const/4 v0, 0x6

    aput-byte v1, v3, v0

    const/4 v4, 0x7

    if-eqz p3, :cond_2

    move v0, v2

    :goto_1
    int-to-byte v0, v0

    aput-byte v0, v3, v4

    .line 236
    const/16 v0, 0x8

    aput-byte v1, v3, v0

    const/16 v0, 0x9

    aput-byte v1, v3, v0

    const/16 v0, 0xa

    aput-byte v1, v3, v0

    const/16 v0, 0xb

    aput-byte v1, v3, v0

    .line 237
    if-eqz p3, :cond_0

    .line 239
    add-int/lit8 v0, p1, 0x1

    const/16 v4, -0x40

    aput-byte v4, v3, p1

    add-int/lit8 v4, v0, 0x1

    const/16 v5, 0xc

    aput-byte v5, v3, v0

    .line 240
    add-int/lit8 v0, v4, 0x1

    aput-byte v1, v3, v4

    add-int/lit8 v4, v0, 0x1

    aput-byte v2, v3, v0

    add-int/lit8 v0, v4, 0x1

    aput-byte v1, v3, v4

    add-int/lit8 v4, v0, 0x1

    aput-byte v2, v3, v0

    .line 241
    add-int/lit8 v0, v4, 0x1

    aput-byte v1, v3, v4

    add-int/lit8 v2, v0, 0x1

    aput-byte v1, v3, v0

    add-int/lit8 v0, v2, 0x1

    aput-byte v1, v3, v2

    add-int/lit8 v2, v0, 0x1

    const/16 v4, 0x3c

    aput-byte v4, v3, v0

    .line 242
    add-int/lit8 v0, v2, 0x1

    aput-byte v1, v3, v2

    add-int/lit8 v2, v0, 0x1

    aput-byte v6, v3, v0

    .line 243
    invoke-static {p3, v1, v3, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 245
    :cond_0
    return-object v3

    :cond_1
    move v0, v1

    .line 231
    goto :goto_0

    :cond_2
    move v0, v1

    .line 235
    goto :goto_1
.end method

.method static safe(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .prologue
    .line 307
    const-string v0, "^(www\\.)?google\\.(com?\\.)?[a-z]{2,3}$"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "forcesafesearch.google.com"

    .line 313
    :goto_0
    return-object v0

    .line 308
    :cond_0
    const-string v0, "bing.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "www.bing.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const-string v0, "strict.bing.com"

    goto :goto_0

    .line 309
    :cond_2
    const-string v0, "duckduckgo.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "www.duckduckgo.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    const-string v0, "safe.duckduckgo.com"

    goto :goto_0

    .line 310
    :cond_4
    const-string v0, "youtube.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "www.youtube.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "m.youtube.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "youtubei.googleapis.com"

    .line 311
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "youtube.googleapis.com"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "www.youtube-nocookie.com"

    .line 312
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    const-string v0, "restrict.youtube.com"

    goto :goto_0

    .line 313
    :cond_6
    const/4 v0, 0x0

    goto :goto_0
.end method

.method static skipName([BI)I
    .locals 2

    .prologue
    .line 267
    :goto_0
    array-length v0, p0

    if-ge p1, v0, :cond_2

    .line 268
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    .line 269
    if-nez v0, :cond_0

    add-int/lit8 v0, p1, 0x1

    .line 273
    :goto_1
    return v0

    .line 270
    :cond_0
    const/16 v1, 0xc0

    if-lt v0, v1, :cond_1

    add-int/lit8 v0, p1, 0x2

    goto :goto_1

    .line 271
    :cond_1
    add-int/lit8 v0, v0, 0x1

    add-int/2addr p1, v0

    .line 272
    goto :goto_0

    .line 273
    :cond_2
    array-length v0, p0

    goto :goto_1
.end method

.method static u16([BI)I
    .locals 2

    .prologue
    .line 169
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method answer([BLjava/io/FileOutputStream;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .prologue
    const/16 v10, 0x11

    const/16 v9, 0x10

    const/16 v8, 0xc

    const/4 v7, 0x4

    const/4 v2, 0x0

    .line 172
    aget-byte v0, p1, v2

    and-int/lit8 v0, v0, 0xf

    mul-int/lit8 v3, v0, 0x4

    .line 173
    add-int/lit8 v0, v3, 0x4

    invoke-static {p1, v0}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v0

    .line 174
    add-int/lit8 v1, v3, 0x8

    .line 175
    add-int/lit8 v0, v0, -0x8

    array-length v4, p1

    sub-int/2addr v4, v1

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 176
    if-ge v0, v10, :cond_1

    .line 195
    :cond_0
    :goto_0
    return-void

    .line 177
    :cond_1
    add-int/2addr v0, v1

    invoke-static {p1, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 178
    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/Shield;->resolve([B)[B

    move-result-object v4

    .line 179
    if-eqz v4, :cond_0

    .line 180
    array-length v0, v4

    add-int/lit8 v0, v0, 0x1c

    .line 181
    new-array v5, v0, [B

    .line 182
    const/16 v1, 0x45

    aput-byte v1, v5, v2

    const/4 v1, 0x2

    shr-int/lit8 v6, v0, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v1

    const/4 v1, 0x3

    int-to-byte v0, v0

    aput-byte v0, v5, v1

    const/4 v0, 0x6

    const/16 v1, 0x40

    aput-byte v1, v5, v0

    const/16 v0, 0x8

    const/16 v1, 0x40

    aput-byte v1, v5, v0

    const/16 v0, 0x9

    aput-byte v10, v5, v0

    .line 183
    invoke-static {p1, v9, v5, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 184
    invoke-static {p1, v8, v5, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move v1, v2

    move v0, v2

    .line 186
    :goto_1
    const/16 v6, 0x14

    if-ge v1, v6, :cond_2

    aget-byte v6, v5, v1

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v7, v1, 0x1

    aget-byte v7, v5, v7

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    add-int/2addr v0, v6

    add-int/lit8 v1, v1, 0x2

    goto :goto_1

    .line 187
    :cond_2
    :goto_2
    shr-int/lit8 v1, v0, 0x10

    if-eqz v1, :cond_3

    const v1, 0xffff

    and-int/2addr v1, v0

    shr-int/lit8 v0, v0, 0x10

    add-int/2addr v0, v1

    goto :goto_2

    .line 188
    :cond_3
    xor-int/lit8 v0, v0, -0x1

    const v1, 0xffff

    and-int/2addr v0, v1

    .line 189
    const/16 v1, 0xa

    shr-int/lit8 v6, v0, 0x8

    int-to-byte v6, v6

    aput-byte v6, v5, v1

    const/16 v1, 0xb

    int-to-byte v0, v0

    aput-byte v0, v5, v1

    .line 190
    const/16 v0, 0x15

    const/16 v1, 0x35

    aput-byte v1, v5, v0

    const/16 v0, 0x16

    aget-byte v1, p1, v3

    aput-byte v1, v5, v0

    const/16 v0, 0x17

    add-int/lit8 v1, v3, 0x1

    aget-byte v1, p1, v1

    aput-byte v1, v5, v0

    .line 191
    array-length v0, v4

    add-int/lit8 v0, v0, 0x8

    .line 192
    const/16 v1, 0x18

    shr-int/lit8 v3, v0, 0x8

    int-to-byte v3, v3

    aput-byte v3, v5, v1

    const/16 v1, 0x19

    int-to-byte v0, v0

    aput-byte v0, v5, v1

    .line 193
    const/16 v0, 0x1c

    array-length v1, v4

    invoke-static {v4, v2, v5, v0, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 194
    sget-object v1, Lcom/rafeeq/almuslim/Shield;->LK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-virtual {p2, v5}, Ljava/io/FileOutputStream;->write([B)V

    monitor-exit v1

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method declared-synchronized begin()V
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 124
    monitor-enter p0

    :try_start_0
    sget-boolean v1, Lcom/rafeeq/almuslim/Shield;->running:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 143
    :cond_0
    :goto_0
    monitor-exit p0

    return-void

    .line 126
    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/rafeeq/almuslim/Shield;->load(Landroid/content/Context;)V

    .line 127
    new-instance v1, Landroid/net/VpnService$Builder;

    invoke-direct {v1, p0}, Landroid/net/VpnService$Builder;-><init>(Landroid/net/VpnService;)V

    .line 128
    const-string v2, "Shield"

    invoke-virtual {v1, v2}, Landroid/net/VpnService$Builder;->setSession(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 129
    const-string v2, "10.99.0.1"

    const/16 v3, 0x18

    invoke-virtual {v1, v2, v3}, Landroid/net/VpnService$Builder;->addAddress(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 130
    const-string v2, "10.99.0.2"

    invoke-virtual {v1, v2}, Landroid/net/VpnService$Builder;->addDnsServer(Ljava/lang/String;)Landroid/net/VpnService$Builder;

    .line 131
    const-string v2, "10.99.0.2"

    const/16 v3, 0x20

    invoke-virtual {v1, v2, v3}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    .line 132
    sget-object v2, Lcom/rafeeq/almuslim/Shield;->HJ:[Ljava/lang/String;

    array-length v3, v2

    :goto_1
    if-ge v0, v3, :cond_2

    aget-object v4, v2, v0

    const/16 v5, 0x20

    invoke-virtual {v1, v4, v5}, Landroid/net/VpnService$Builder;->addRoute(Ljava/lang/String;I)Landroid/net/VpnService$Builder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 133
    :cond_2
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroid/net/VpnService$Builder;->setBlocking(Z)Landroid/net/VpnService$Builder;

    .line 134
    invoke-virtual {v1}, Landroid/net/VpnService$Builder;->establish()Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    iput-object v0, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    .line 135
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_0

    .line 136
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z

    .line 137
    const/4 v0, 0x6

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/rafeeq/almuslim/Shield;->pool:Ljava/util/concurrent/ExecutorService;

    .line 138
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rafeeq/almuslim/Shield$2;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/Shield$2;-><init>(Lcom/rafeeq/almuslim/Shield;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/rafeeq/almuslim/Shield;->th:Ljava/lang/Thread;

    .line 139
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield;->th:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 140
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rafeeq/almuslim/Shield$3;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/Shield$3;-><init>(Lcom/rafeeq/almuslim/Shield;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 141
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 142
    :catch_0
    move-exception v0

    const/4 v0, 0x0

    :try_start_2
    sput-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 124
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method fg()V
    .locals 3

    .prologue
    .line 102
    const-string v0, "shield"

    const-string v1, "\u062f\u0631\u0639 \u0627\u0644\u062d\u0645\u0627\u064a\u0629"

    const/4 v2, 0x2

    invoke-static {p0, v0, v1, v2}, Lcom/rafeeq/almuslim/Shield;->channel(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 103
    const-string v0, "shield"

    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/Shield;->nb(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "\u062f\u0631\u0639 \u0627\u0644\u062d\u0645\u0627\u064a\u0629 \u0641\u0639\u0651\u0627\u0644"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "\u062d\u0638\u0631 \u0627\u0644\u0645\u0648\u0627\u0642\u0639 \u0627\u0644\u0625\u0628\u0627\u062d\u064a\u0629 \u0641\u064a \u0643\u0644 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a"

    .line 104
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 105
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 106
    const/16 v1, 0x1177

    invoke-virtual {p0, v1, v0}, Lcom/rafeeq/almuslim/Shield;->startForeground(ILandroid/app/Notification;)V

    .line 107
    return-void
.end method

.method fwd([B)[B
    .locals 9

    .prologue
    const/4 v0, 0x0

    .line 249
    sget-object v3, Lcom/rafeeq/almuslim/Shield;->UP:[Ljava/lang/String;

    array-length v4, v3

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v4, :cond_0

    aget-object v5, v3, v2

    .line 252
    :try_start_0
    new-instance v1, Ljava/net/DatagramSocket;

    invoke-direct {v1}, Ljava/net/DatagramSocket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    :try_start_1
    invoke-virtual {p0, v1}, Lcom/rafeeq/almuslim/Shield;->protect(Ljava/net/DatagramSocket;)Z

    .line 254
    const/16 v6, 0x9c4

    invoke-virtual {v1, v6}, Ljava/net/DatagramSocket;->setSoTimeout(I)V

    .line 255
    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, p1

    invoke-static {v5}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v5

    const/16 v8, 0x35

    invoke-direct {v6, p1, v7, v5, v8}, Ljava/net/DatagramPacket;-><init>([BILjava/net/InetAddress;I)V

    invoke-virtual {v1, v6}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 256
    const/16 v5, 0x1000

    new-array v5, v5, [B

    .line 257
    new-instance v6, Ljava/net/DatagramPacket;

    array-length v7, v5

    invoke-direct {v6, v5, v7}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 258
    invoke-virtual {v1, v6}, Ljava/net/DatagramSocket;->receive(Ljava/net/DatagramPacket;)V

    .line 259
    invoke-virtual {v6}, Ljava/net/DatagramPacket;->getLength()I

    move-result v6

    invoke-static {v5, v6}, Ljava/util/Arrays;->copyOf([BI)[B
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v0

    .line 261
    if-eqz v1, :cond_0

    :try_start_2
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 263
    :cond_0
    :goto_1
    return-object v0

    .line 260
    :catch_0
    move-exception v1

    move-object v1, v0

    .line 261
    :goto_2
    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/net/DatagramSocket;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_2

    .line 249
    :cond_1
    :goto_3
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_0

    .line 261
    :catchall_0
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_4
    if-eqz v3, :cond_2

    :try_start_4
    invoke-virtual {v3}, Ljava/net/DatagramSocket;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3

    :cond_2
    :goto_5
    throw v2

    :catch_1
    move-exception v1

    goto :goto_1

    :catch_2
    move-exception v1

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_4

    .line 260
    :catch_4
    move-exception v5

    goto :goto_2
.end method

.method lookupA(Ljava/lang/String;)[B
    .locals 12

    .prologue
    const/4 v2, 0x0

    const/16 v11, 0xc

    const/4 v10, 0x1

    const/4 v3, 0x0

    .line 277
    sget-object v4, Lcom/rafeeq/almuslim/Shield;->cache:Ljava/util/HashMap;

    monitor-enter v4

    .line 278
    :try_start_0
    sget-object v0, Lcom/rafeeq/almuslim/Shield;->cache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    .line 279
    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v1, 0x1

    aget-object v1, v0, v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long/2addr v6, v8

    const-wide/32 v8, 0x493e0

    cmp-long v1, v6, v8

    if-gez v1, :cond_0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    check-cast v0, [B

    monitor-exit v4

    .line 303
    :goto_0
    return-object v0

    .line 280
    :cond_0
    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 283
    const/16 v0, 0xc

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 284
    const-string v0, "\\."

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    move v0, v3

    :goto_1
    if-ge v0, v5, :cond_1

    aget-object v6, v4, v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v1, v7}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const-string v7, "ISO-8859-1"

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 280
    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 285
    :cond_1
    const/4 v0, 0x5

    :try_start_3
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    invoke-virtual {v1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 286
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B

    move-result-object v4

    .line 287
    if-eqz v4, :cond_2

    array-length v0, v4

    if-ge v0, v11, :cond_3

    :cond_2
    move-object v0, v2

    goto :goto_0

    .line 288
    :cond_3
    const/4 v0, 0x6

    invoke-static {v4, v0}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v5

    .line 289
    const/16 v0, 0xc

    invoke-static {v4, v0}, Lcom/rafeeq/almuslim/Shield;->skipName([BI)I

    move-result v0

    add-int/lit8 v1, v0, 0x4

    move v0, v3

    .line 290
    :goto_2
    if-ge v0, v5, :cond_4

    add-int/lit8 v3, v1, 0xa

    array-length v6, v4

    if-gt v3, v6, :cond_4

    .line 291
    invoke-static {v4, v1}, Lcom/rafeeq/almuslim/Shield;->skipName([BI)I

    move-result v1

    .line 292
    invoke-static {v4, v1}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v3

    .line 293
    add-int/lit8 v6, v1, 0x8

    invoke-static {v4, v6}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v6

    .line 294
    add-int/lit8 v1, v1, 0xa

    .line 295
    if-ne v3, v10, :cond_5

    const/4 v3, 0x4

    if-ne v6, v3, :cond_5

    add-int/lit8 v3, v1, 0x4

    array-length v7, v4

    if-gt v3, v7, :cond_5

    .line 296
    add-int/lit8 v0, v1, 0x4

    invoke-static {v4, v1, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    .line 297
    sget-object v1, Lcom/rafeeq/almuslim/Shield;->cache:Ljava/util/HashMap;

    monitor-enter v1
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    :try_start_4
    sget-object v3, Lcom/rafeeq/almuslim/Shield;->cache:Ljava/util/HashMap;

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v5, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v3, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    goto/16 :goto_0

    :catchall_1
    move-exception v0

    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v0
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_0

    .line 302
    :catch_0
    move-exception v0

    :cond_4
    move-object v0, v2

    .line 303
    goto/16 :goto_0

    .line 300
    :cond_5
    add-int/2addr v1, v6

    .line 290
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 283
    :array_0
    .array-data 1
        0x12t
        0x34t
        0x1t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data

    .line 285
    :array_1
    .array-data 1
        0x0t
        0x0t
        0x1t
        0x0t
        0x1t
    .end array-data
.end method

.method loop()V
    .locals 8

    .prologue
    const/4 v1, 0x0

    .line 147
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 148
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    .line 149
    const/16 v3, 0x7fff

    new-array v3, v3, [B

    .line 150
    :cond_0
    :goto_0
    iget-boolean v4, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    if-nez v4, :cond_1

    .line 151
    invoke-virtual {v0, v3}, Ljava/io/FileInputStream;->read([B)I
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v4

    .line 152
    if-gez v4, :cond_4

    .line 163
    :cond_1
    :goto_1
    iget-boolean v0, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    if-nez v0, :cond_5

    const/4 v0, 0x1

    .line 164
    :goto_2
    sput-boolean v1, Lcom/rafeeq/almuslim/Shield;->running:Z

    .line 165
    :try_start_1
    iget-object v1, p0, Lcom/rafeeq/almuslim/Shield;->pool:Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/rafeeq/almuslim/Shield;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_2

    .line 166
    :cond_2
    :goto_3
    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/rafeeq/almuslim/Shield;->alert(Landroid/content/Context;)V

    :try_start_2
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Shield;->stopSelf()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_1

    .line 167
    :cond_3
    :goto_4
    return-void

    .line 153
    :cond_4
    const/16 v5, 0x1d

    if-lt v4, v5, :cond_0

    .line 154
    const/4 v5, 0x0

    :try_start_3
    aget-byte v5, v3, v5

    shr-int/lit8 v5, v5, 0x4

    const/4 v6, 0x4

    if-ne v5, v6, :cond_0

    .line 155
    const/4 v5, 0x0

    aget-byte v5, v3, v5

    and-int/lit8 v5, v5, 0xf

    mul-int/lit8 v5, v5, 0x4

    .line 156
    const/16 v6, 0x9

    aget-byte v6, v3, v6

    const/16 v7, 0x11

    if-ne v6, v7, :cond_0

    add-int/lit8 v6, v5, 0x9

    if-lt v4, v6, :cond_0

    .line 157
    add-int/lit8 v6, v5, 0x2

    aget-byte v6, v3, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    add-int/lit8 v5, v5, 0x3

    aget-byte v5, v3, v5

    and-int/lit16 v5, v5, 0xff

    or-int/2addr v5, v6

    .line 158
    const/16 v6, 0x35

    if-ne v5, v6, :cond_0

    .line 159
    invoke-static {v3, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v4

    .line 160
    iget-object v5, p0, Lcom/rafeeq/almuslim/Shield;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lcom/rafeeq/almuslim/Shield$4;

    invoke-direct {v6, p0, v4, v2}, Lcom/rafeeq/almuslim/Shield$4;-><init>(Lcom/rafeeq/almuslim/Shield;[BLjava/io/FileOutputStream;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    .line 162
    :catch_0
    move-exception v0

    goto :goto_1

    :cond_5
    move v0, v1

    .line 163
    goto :goto_2

    .line 166
    :catch_1
    move-exception v0

    goto :goto_4

    .line 165
    :catch_2
    move-exception v1

    goto :goto_3
.end method

.method public onDestroy()V
    .locals 3

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 77
    sget-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    if-nez v0, :cond_2

    move v0, v1

    .line 78
    :goto_0
    iput-boolean v1, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    sput-boolean v2, Lcom/rafeeq/almuslim/Shield;->running:Z

    .line 79
    :try_start_0
    iget-object v1, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    :cond_0
    :goto_1
    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/rafeeq/almuslim/Shield;->alert(Landroid/content/Context;)V

    .line 81
    :cond_1
    invoke-super {p0}, Landroid/net/VpnService;->onDestroy()V

    .line 82
    return-void

    :cond_2
    move v0, v2

    .line 77
    goto :goto_0

    .line 79
    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public onRevoke()V
    .locals 1

    .prologue
    .line 70
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/rafeeq/almuslim/Shield;->tun:Landroid/os/ParcelFileDescriptor;

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_1

    .line 72
    :cond_0
    :goto_0
    invoke-static {p0}, Lcom/rafeeq/almuslim/Shield;->alert(Landroid/content/Context;)V

    .line 73
    :try_start_1
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Shield;->stopSelf()V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_0

    .line 74
    :goto_1
    return-void

    .line 73
    :catch_0
    move-exception v0

    goto :goto_1

    .line 71
    :catch_1
    move-exception v0

    goto :goto_0
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 56
    :try_start_0
    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Shield;->fg()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    :goto_0
    sget-boolean v0, Lcom/rafeeq/almuslim/Shield;->running:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/rafeeq/almuslim/Shield;->starting:Z

    if-nez v0, :cond_0

    .line 58
    sput-boolean v2, Lcom/rafeeq/almuslim/Shield;->starting:Z

    .line 60
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rafeeq/almuslim/Shield$1;

    invoke-direct {v1, p0}, Lcom/rafeeq/almuslim/Shield$1;-><init>(Lcom/rafeeq/almuslim/Shield;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 64
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 66
    :cond_0
    return v2

    .line 56
    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method refresh()V
    .locals 7

    .prologue
    .line 352
    :goto_0
    iget-boolean v0, p0, Lcom/rafeeq/almuslim/Shield;->stop:Z

    if-nez v0, :cond_2

    .line 354
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Shield;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "shield_upd.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 355
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x5265c00

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    .line 356
    :cond_0
    new-instance v0, Ljava/net/URL;

    const-string v2, "https://raw.githubusercontent.com/StevenBlack/hosts/master/alternates/porn-only/hosts"

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 357
    const/16 v2, 0x3a98

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x7530

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 358
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v3, 0xc8

    if-ne v2, v3, :cond_1

    .line 359
    new-instance v2, Ljava/util/HashSet;

    const v3, 0x186a0

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(I)V

    .line 360
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/rafeeq/almuslim/Shield;->parse(Ljava/io/InputStream;Ljava/util/HashSet;)V

    .line 361
    invoke-virtual {v2}, Ljava/util/HashSet;->size()I

    move-result v0

    const/16 v3, 0x4e20

    if-le v0, v3, :cond_1

    .line 362
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Lcom/rafeeq/almuslim/Shield;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v4, "shield_upd.tmp"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 363
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 364
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\n"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "UTF-8"

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 373
    :catch_0
    move-exception v0

    .line 374
    :cond_1
    :goto_2
    const-wide/32 v0, 0x1499700

    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_0

    :catch_1
    move-exception v0

    .line 376
    :cond_2
    return-void

    .line 365
    :cond_3
    :try_start_2
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    .line 366
    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 367
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 368
    invoke-virtual {v0, v2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 369
    sput-object v0, Lcom/rafeeq/almuslim/Shield;->set:Ljava/util/HashSet;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2
.end method

.method resolve([B)[B
    .locals 7

    .prologue
    const/4 v6, 0x1

    const/4 v0, 0x0

    .line 199
    const/4 v1, 0x2

    :try_start_0
    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_0

    .line 227
    :goto_0
    return-object v0

    .line 200
    :cond_0
    const/4 v1, 0x4

    invoke-static {p1, v1}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v1

    if-eq v1, v6, :cond_1

    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B

    move-result-object v0

    goto :goto_0

    .line 201
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 202
    const/16 v1, 0xc

    .line 204
    :goto_1
    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    .line 205
    if-nez v3, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 213
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 214
    add-int/lit8 v3, v1, 0x4

    array-length v4, p1

    if-le v3, v4, :cond_6

    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B

    move-result-object v0

    goto :goto_0

    .line 206
    :cond_2
    const/16 v4, 0xc0

    if-lt v3, v4, :cond_3

    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B

    move-result-object v0

    goto :goto_0

    .line 207
    :cond_3
    add-int/lit8 v1, v1, 0x1

    .line 208
    add-int v4, v1, v3

    array-length v5, p1

    if-le v4, v5, :cond_4

    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B

    move-result-object v0

    goto :goto_0

    .line 209
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_5

    const/16 v4, 0x2e

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 210
    :cond_5
    new-instance v4, Ljava/lang/String;

    const-string v5, "ISO-8859-1"

    invoke-direct {v4, p1, v1, v3, v5}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    add-int/2addr v1, v3

    .line 212
    goto :goto_1

    .line 215
    :cond_6
    invoke-static {p1, v1}, Lcom/rafeeq/almuslim/Shield;->u16([BI)I

    move-result v3

    .line 216
    add-int/lit8 v1, v1, 0x4

    .line 217
    invoke-static {v2}, Lcom/rafeeq/almuslim/Shield;->blocked(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    sget v2, Lcom/rafeeq/almuslim/Shield;->blockedCount:I

    add-int/lit8 v2, v2, 0x1

    sput v2, Lcom/rafeeq/almuslim/Shield;->blockedCount:I

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3}, Lcom/rafeeq/almuslim/Shield;->reply([BII[B)[B

    move-result-object v0

    goto :goto_0

    .line 218
    :cond_7
    invoke-static {v2}, Lcom/rafeeq/almuslim/Shield;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 219
    if-eqz v2, :cond_b

    .line 220
    if-ne v3, v6, :cond_9

    .line 221
    invoke-virtual {p0, v2}, Lcom/rafeeq/almuslim/Shield;->lookupA(Ljava/lang/String;)[B

    move-result-object v2

    .line 222
    if-eqz v2, :cond_8

    const/4 v3, 0x0

    invoke-static {p1, v1, v3, v2}, Lcom/rafeeq/almuslim/Shield;->reply([BII[B)[B

    move-result-object v0

    goto/16 :goto_0

    :cond_8
    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3}, Lcom/rafeeq/almuslim/Shield;->reply([BII[B)[B

    move-result-object v0

    goto/16 :goto_0

    .line 224
    :cond_9
    const/16 v2, 0x1c

    if-eq v3, v2, :cond_a

    const/16 v2, 0x41

    if-ne v3, v2, :cond_b

    :cond_a
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3}, Lcom/rafeeq/almuslim/Shield;->reply([BII[B)[B

    move-result-object v0

    goto/16 :goto_0

    .line 226
    :cond_b
    invoke-virtual {p0, p1}, Lcom/rafeeq/almuslim/Shield;->fwd([B)[B
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto/16 :goto_0

    .line 227
    :catch_0
    move-exception v1

    goto/16 :goto_0
.end method
