.class public final Lcom/rafeeq/almuslim/ModelPack;
.super Ljava/lang/Object;
.source "ModelPack.java"


# static fields
.field private static final NAME:Ljava/lang/String; = "murafiq-tarteel.mqpack"

.field private static final WASM_SHA:Ljava/lang/String; = "c46655e8a94afc45338d4cb2b840475f88e5012d524509916e505079c00bfa39"

.field private static kind:Ljava/lang/String;

.field private static md:Ljava/security/MessageDigest;

.field private static out:Ljava/io/OutputStream;

.field private static part:Ljava/io/File;

.field private static picker:Landroid/webkit/ValueCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/webkit/ValueCallback",
            "<[",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private static uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static choose(Landroid/app/Activity;Landroid/webkit/ValueCallback;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Landroid/webkit/ValueCallback",
            "<[",
            "Landroid/net/Uri;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v2, 0x0

    .line 66
    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    invoke-interface {v0, v2}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 67
    :cond_0
    sput-object p1, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    .line 68
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v1, 0x4d

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    const/4 v0, 0x1

    :goto_0
    return v0

    .line 69
    :catch_0
    move-exception v0

    sput-object v2, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static close(Landroid/app/Activity;Z)Z
    .locals 9

    .prologue
    const/4 v0, 0x0

    const/4 v8, 0x0

    .line 49
    sget-object v1, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;

    if-nez v1, :cond_0

    .line 62
    :goto_0
    return v0

    .line 50
    :cond_0
    :try_start_0
    sget-object v1, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    :goto_1
    sput-object v8, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;

    .line 52
    const-string v1, "wasm"

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->kind:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 53
    if-eqz p1, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/rafeeq/almuslim/ModelPack;->md:Ljava/security/MessageDigest;

    invoke-virtual {v1}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v3

    array-length v4, v3

    move v1, v0

    :goto_2
    if-ge v1, v4, :cond_1

    aget-byte v5, v3, v1

    const-string v6, "%02x"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Object;

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v7, v0

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 50
    :catch_0
    move-exception v1

    move p1, v0

    goto :goto_1

    .line 53
    :cond_1
    const-string v0, "c46655e8a94afc45338d4cb2b840475f88e5012d524509916e505079c00bfa39"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    .line 54
    :cond_2
    if-eqz p1, :cond_3

    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->part:Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "ort-3.8.1.wasm"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    .line 55
    :cond_3
    if-nez p1, :cond_4

    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->part:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 56
    :cond_4
    sput-object v8, Lcom/rafeeq/almuslim/ModelPack;->md:Ljava/security/MessageDigest;

    :cond_5
    :goto_3
    move v0, p1

    .line 62
    goto :goto_0

    .line 57
    :cond_6
    sget-object v1, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    if-eqz v1, :cond_5

    .line 58
    if-eqz p1, :cond_7

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "is_pending"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v2, v1, v8, v8}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 60
    :goto_4
    sput-object v8, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    goto :goto_3

    .line 59
    :cond_7
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v1, v8, v8}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_4
.end method

.method public static declared-synchronized handle(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .prologue
    .line 21
    const-class v1, Lcom/rafeeq/almuslim/ModelPack;

    monitor-enter v1

    :try_start_0
    const-string v0, "pack"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 45
    :goto_0
    monitor-exit v1

    return-object v0

    .line 23
    :cond_0
    :try_start_1
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 24
    const-string v2, "packBegin"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 25
    const/4 v2, 0x0

    invoke-static {p0, v2}, Lcom/rafeeq/almuslim/ModelPack;->close(Landroid/app/Activity;Z)Z

    const-string v2, "kind"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/rafeeq/almuslim/ModelPack;->kind:Ljava/lang/String;

    .line 26
    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->kind:Ljava/lang/String;

    const-string v2, "wasm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "ort-3.8.1.wasm.part"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lcom/rafeeq/almuslim/ModelPack;->part:Ljava/io/File;

    new-instance v0, Ljava/io/FileOutputStream;

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->part:Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sput-object v0, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;

    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    sput-object v0, Lcom/rafeeq/almuslim/ModelPack;->md:Ljava/security/MessageDigest;

    .line 37
    :goto_1
    const-string v0, "{\"ok\":true}"

    goto :goto_0

    .line 28
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-ge v0, v2, :cond_2

    const-string v0, "{\"ok\":false}"

    goto :goto_0

    .line 29
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-object v0

    .line 30
    :try_start_2
    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v3, "_display_name=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "murafiq-tarteel.mqpack"

    aput-object v6, v4, v5

    invoke-virtual {v0, v2, v3, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 31
    :goto_2
    :try_start_3
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 32
    const-string v3, "_display_name"

    const-string v4, "murafiq-tarteel.mqpack"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    const-string v3, "mime_type"

    const-string v4, "application/octet-stream"

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    const-string v3, "is_pending"

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 35
    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0, v3, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v2

    sput-object v2, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->uri:Landroid/net/Uri;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    sput-object v0, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 44
    :catch_0
    move-exception v0

    const/4 v0, 0x0

    :try_start_4
    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/ModelPack;->close(Landroid/app/Activity;Z)Z

    .line 45
    :cond_3
    const-string v0, "{\"ok\":false}"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_0

    .line 39
    :cond_4
    :try_start_5
    const-string v2, "packChunk"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 40
    const-string v2, "d"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->out:Ljava/io/OutputStream;

    invoke-virtual {v2, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->md:Ljava/security/MessageDigest;

    if-eqz v2, :cond_5

    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->md:Ljava/security/MessageDigest;

    invoke-virtual {v2, v0}, Ljava/security/MessageDigest;->update([B)V

    .line 41
    :cond_5
    const-string v0, "{\"ok\":true}"

    goto/16 :goto_0

    .line 43
    :cond_6
    const-string v2, "packEnd"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "{\"ok\":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "ok"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    invoke-static {p0, v0}, Lcom/rafeeq/almuslim/ModelPack;->close(Landroid/app/Activity;Z)Z

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "}"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-result-object v0

    goto/16 :goto_0

    .line 21
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    .line 30
    :catch_1
    move-exception v2

    goto/16 :goto_2
.end method

.method public static result(IILandroid/content/Intent;)V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 73
    const/16 v0, 0x4d

    if-ne p0, v0, :cond_0

    sget-object v0, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    if-nez v0, :cond_1

    .line 76
    :cond_0
    :goto_0
    return-void

    .line 74
    :cond_1
    sget-object v2, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    const/4 v0, -0x1

    if-ne p1, v0, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/net/Uri;

    const/4 v3, 0x0

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    aput-object v4, v0, v3

    :goto_1
    invoke-interface {v2, v0}, Landroid/webkit/ValueCallback;->onReceiveValue(Ljava/lang/Object;)V

    .line 75
    sput-object v1, Lcom/rafeeq/almuslim/ModelPack;->picker:Landroid/webkit/ValueCallback;

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 74
    goto :goto_1
.end method
