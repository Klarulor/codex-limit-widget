.class final Lee/klarulor/allowance/LocalCodex;
.super Ljava/lang/Object;
.source "LocalCodex.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lee/klarulor/allowance/LocalCodex$Problem;,
        Lee/klarulor/allowance/LocalCodex$Code;
    }
.end annotation


# static fields
.field static final MODE:Ljava/lang/String; = "local_codex"

.field static final VERIFY:Ljava/lang/String; = "https://auth.openai.com/codex/device"

.field static final busy:Ljava/util/concurrent/atomic/AtomicBoolean;


# instance fields
.field final input:Ljava/util/concurrent/ExecutorService;

.field next:I

.field final process:Ljava/lang/Process;

.field final reader:Ljava/io/BufferedReader;

.field final tunnel:Lee/klarulor/allowance/AndroidTunnel;

.field final writer:Ljava/io/BufferedWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/LocalCodex;->input:Ljava/util/concurrent/ExecutorService;

    .line 27
    const/4 v0, 0x0

    iput v0, p0, Lee/klarulor/allowance/LocalCodex;->next:I

    .line 54
    invoke-static {p1}, Lee/klarulor/allowance/LocalCodex;->home(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 55
    new-instance v2, Ljava/lang/ProcessBuilder;

    new-instance v3, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v5, "libcodex_local.so"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "--listen"

    const-string v5, "stdio://"

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/ProcessBuilder;->directory(Ljava/io/File;)Ljava/lang/ProcessBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    const-string v4, "/dev/null"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3}, Ljava/lang/ProcessBuilder$Redirect;->to(Ljava/io/File;)Ljava/lang/ProcessBuilder$Redirect;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/ProcessBuilder;->redirectError(Ljava/lang/ProcessBuilder$Redirect;)Ljava/lang/ProcessBuilder;

    move-result-object v2

    .line 56
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v3

    const-string v4, "HOME"

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v3

    const-string v4, "CODEX_HOME"

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "TMPDIR"

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    invoke-static {p1}, Lee/klarulor/allowance/LocalCodex;->caBundle(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    .line 59
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v1

    const-string v3, "CODEX_CA_CERTIFICATE"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v1

    const-string v3, "SSL_CERT_FILE"

    invoke-interface {v1, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    new-instance p1, Lee/klarulor/allowance/AndroidTunnel;

    invoke-direct {p1}, Lee/klarulor/allowance/AndroidTunnel;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/LocalCodex;->tunnel:Lee/klarulor/allowance/AndroidTunnel;

    .line 62
    const/4 p1, 0x6

    :try_start_0
    new-array v1, p1, [Ljava/lang/String;

    const-string v3, "HTTP_PROXY"

    aput-object v3, v1, v0

    const-string v3, "HTTPS_PROXY"

    const/4 v4, 0x1

    aput-object v3, v1, v4

    const-string v3, "ALL_PROXY"

    const/4 v4, 0x2

    aput-object v3, v1, v4

    const-string v3, "http_proxy"

    const/4 v4, 0x3

    aput-object v3, v1, v4

    const-string v3, "https_proxy"

    const/4 v4, 0x4

    aput-object v3, v1, v4

    const-string v3, "all_proxy"

    const/4 v4, 0x5

    aput-object v3, v1, v4

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v3, v1, v0

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object v4

    iget-object v5, p0, Lee/klarulor/allowance/LocalCodex;->tunnel:Lee/klarulor/allowance/AndroidTunnel;

    invoke-virtual {v5}, Lee/klarulor/allowance/AndroidTunnel;->proxy()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 63
    :cond_0
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object p1

    const-string v0, "NO_PROXY"

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->environment()Ljava/util/Map;

    move-result-object p1

    const-string v0, "no_proxy"

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/LocalCodex;->process:Ljava/lang/Process;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    nop

    .line 66
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    invoke-virtual {p1}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lee/klarulor/allowance/LocalCodex;->writer:Ljava/io/BufferedWriter;

    .line 67
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lee/klarulor/allowance/LocalCodex;->reader:Ljava/io/BufferedReader;

    .line 68
    return-void

    .line 65
    :catch_0
    move-exception p1

    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->tunnel:Lee/klarulor/allowance/AndroidTunnel;

    invoke-virtual {v0}, Lee/klarulor/allowance/AndroidTunnel;->close()V

    throw p1
.end method

.method static active(Landroid/content/Context;)Z
    .locals 2

    .line 19
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "local_codex"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static androidCheck()Ljava/lang/String;
    .locals 4

    .line 115
    nop

    .line 117
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://auth.openai.com/codex/device"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_0
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_7
    .catch Ljavax/net/ssl/SSLException; {:try_start_0 .. :try_end_0} :catch_6
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_5
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 118
    const/16 v0, 0xdac

    :try_start_1
    invoke-virtual {v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    invoke-virtual {v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Android \u2192 auth.openai.com: HTTP "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/net/UnknownHostException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljavax/net/ssl/SSLException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 124
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 119
    :cond_0
    return-object v0

    .line 124
    :catchall_0
    move-exception v0

    goto :goto_4

    .line 123
    :catch_0
    move-exception v0

    move-object v0, v1

    goto :goto_0

    .line 122
    :catch_1
    move-exception v0

    move-object v0, v1

    goto :goto_1

    .line 121
    :catch_2
    move-exception v0

    move-object v0, v1

    goto :goto_2

    .line 120
    :catch_3
    move-exception v0

    move-object v0, v1

    goto :goto_3

    .line 124
    :catchall_1
    move-exception v1

    move-object v3, v1

    move-object v1, v0

    move-object v0, v3

    goto :goto_4

    .line 123
    :catch_4
    move-exception v1

    :goto_0
    :try_start_2
    const-string v1, "Android \u2192 auth.openai.com: connection failed"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 124
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 123
    :cond_1
    return-object v1

    .line 122
    :catch_5
    move-exception v1

    :goto_1
    :try_start_3
    const-string v1, "Android \u2192 auth.openai.com: timeout"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 124
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 122
    :cond_2
    return-object v1

    .line 121
    :catch_6
    move-exception v1

    :goto_2
    :try_start_4
    const-string v1, "Android \u2192 auth.openai.com: TLS failed"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 124
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 121
    :cond_3
    return-object v1

    .line 120
    :catch_7
    move-exception v1

    :goto_3
    :try_start_5
    const-string v1, "Android \u2192 auth.openai.com: DNS failed"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 124
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 120
    :cond_4
    return-object v1

    .line 124
    :goto_4
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    :cond_5
    throw v0
.end method

.method static available(Landroid/content/Context;)Z
    .locals 2

    .line 18
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->nativeLibraryDir:Ljava/lang/String;

    const-string v1, "libcodex_local.so"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->canExecute()Z

    move-result p0

    return p0
.end method

.method static caBundle(Landroid/content/Context;)Ljava/io/File;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "codex-ca.pem"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 35
    const-string v1, ".pem"

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "codex-ca-"

    invoke-static {v2, v1, p0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    .line 37
    :try_start_0
    const-string v1, "AndroidCAStore"

    invoke-static {v1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 38
    invoke-virtual {v1}, Ljava/security/KeyStore;->aliases()Ljava/util/Enumeration;

    move-result-object v2

    .line 39
    new-instance v3, Ljava/io/BufferedWriter;

    new-instance v4, Ljava/io/OutputStreamWriter;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v4, v5, v6}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v4, 0x0

    move v5, v4

    .line 40
    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 41
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-string v7, "system:"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    invoke-virtual {v1, v6}, Ljava/security/KeyStore;->getCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_0

    .line 43
    :cond_1
    const-string v7, "-----BEGIN CERTIFICATE-----\n"

    invoke-virtual {v3, v7}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 44
    invoke-virtual {v6}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v6

    const/4 v7, 0x2

    invoke-static {v6, v7}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v6

    .line 45
    move v7, v4

    :goto_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v7

    const/16 v9, 0x40

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;II)V

    invoke-virtual {v3}, Ljava/io/BufferedWriter;->newLine()V

    add-int/lit8 v7, v7, 0x40

    goto :goto_1

    .line 46
    :cond_2
    const-string v6, "-----END CERTIFICATE-----\n"

    invoke-virtual {v3, v6}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v5, v5, 0x1

    .line 47
    goto :goto_0

    .line 48
    :cond_3
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V

    .line 49
    if-eqz v5, :cond_4

    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v1, :cond_4

    .line 50
    nop

    .line 51
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 50
    return-object v0

    .line 49
    :cond_4
    :try_start_3
    new-instance v0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v1, "Android system certificates unavailable"

    invoke-direct {v0, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 39
    :catchall_0
    move-exception v0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/BufferedWriter;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 51
    :catchall_2
    move-exception v0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    throw v0
.end method

.method static declared-synchronized home(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lee/klarulor/allowance/LocalCodex;

    monitor-enter v0

    .line 29
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->codexRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    const-string v2, "local-codex"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 30
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdir()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v1, "Could not create private Codex storage"

    invoke-direct {p0, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    :cond_1
    :goto_0
    monitor-exit v0

    return-object v1

    .line 28
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static in(J)J
    .locals 2

    .line 126
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    add-long/2addr v0, p0

    return-wide v0
.end method

.method static reason(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 95
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 96
    const-string v0, "(?s).*\\b(400|401|403|404|429|500|502|503|504)\\b.*"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    const-string v0, "\\b(400|401|403|404|429|500|502|503|504)\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :cond_0
    const-string v0, "not enabled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "not allowed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "disabled"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_7

    .line 101
    :cond_1
    const-string v0, "dns"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "resolve"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "name or service"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_6

    .line 102
    :cond_2
    const-string v0, "certificate"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "tls"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "unknownissuer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_5

    .line 103
    :cond_3
    const-string v0, "error sending request"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "failed to send request"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "connection refused"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    const-string v0, "connect error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto/16 :goto_4

    .line 104
    :cond_4
    const-string v0, "timeout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    const-string v0, "timed out"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    .line 105
    :cond_5
    const-string v0, "unauthorized"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "not logged"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, "chatgpt authentication"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_2

    .line 106
    :cond_6
    const-string v0, "parse"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "decode"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "invalid json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_1

    .line 107
    :cond_7
    const-string v0, "permission denied"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "keyring"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "storage"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "file"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_8

    goto :goto_0

    .line 108
    :cond_8
    const-string p0, "unspecified failure"

    return-object p0

    .line 107
    :cond_9
    :goto_0
    const-string p0, "local login configuration or storage error"

    return-object p0

    .line 106
    :cond_a
    :goto_1
    const-string p0, "unexpected response format"

    return-object p0

    .line 105
    :cond_b
    :goto_2
    const-string p0, "ChatGPT sign-in required"

    return-object p0

    .line 104
    :cond_c
    :goto_3
    const-string p0, "network timeout"

    return-object p0

    .line 103
    :cond_d
    :goto_4
    const-string p0, "network request failed"

    return-object p0

    .line 102
    :cond_e
    :goto_5
    const-string p0, "TLS certificate or handshake failed"

    return-object p0

    .line 101
    :cond_f
    :goto_6
    const-string p0, "DNS lookup failed"

    return-object p0

    .line 100
    :cond_10
    :goto_7
    const-string p0, "device authorization disabled"

    return-object p0
.end method

.method static refresh(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    sget-object v0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 156
    :try_start_0
    new-instance v1, Lee/klarulor/allowance/LocalCodex;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/LocalCodex;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 157
    const-wide/16 v3, 0x1ce8

    :try_start_1
    invoke-static {v3, v4}, Lee/klarulor/allowance/LocalCodex;->in(J)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lee/klarulor/allowance/LocalCodex;->initialize(J)V

    .line 158
    const-string v5, "account/rateLimits/read"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v3, v4}, Lee/klarulor/allowance/LocalCodex;->call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    move-result-object v3

    invoke-static {p0, v3}, Lee/klarulor/allowance/LocalCodex;->store(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    :try_start_2
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 160
    return-void

    .line 156
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 159
    :catchall_2
    move-exception p0

    sget-object v0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0

    .line 155
    :cond_0
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v0, "Codex is already refreshing"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static rpcError(Ljava/lang/String;Lorg/json/JSONObject;)Lee/klarulor/allowance/LocalCodex$Problem;
    .locals 3

    .line 111
    const-string v0, ""

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "data"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 112
    :goto_0
    new-instance v1, Lee/klarulor/allowance/LocalCodex$Problem;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " \u00b7 "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v0}, Lee/klarulor/allowance/LocalCodex;->reason(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " (RPC "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-nez p1, :cond_1

    const-string p1, "?"

    goto :goto_1

    :cond_1
    const-string v0, "code"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method static signIn(Landroid/content/Context;Lee/klarulor/allowance/LocalCodex$Code;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 132
    const-string v0, "loginId"

    sget-object v1, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 133
    :try_start_0
    new-instance v1, Lee/klarulor/allowance/LocalCodex;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/LocalCodex;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 134
    const-wide/16 v4, 0x61a8

    :try_start_1
    invoke-static {v4, v5}, Lee/klarulor/allowance/LocalCodex;->in(J)J

    move-result-wide v4

    .line 135
    invoke-virtual {v1, v4, v5}, Lee/klarulor/allowance/LocalCodex;->initialize(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 137
    :try_start_2
    const-string v6, "account/login/start"

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "type"

    const-string v9, "chatgptDeviceCode"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v1, v6, v7, v4, v5}, Lee/klarulor/allowance/LocalCodex;->call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_2
    .catch Lee/klarulor/allowance/LocalCodex$Problem; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 138
    nop

    .line 139
    :try_start_3
    const-string v5, "userCode"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 140
    new-instance v7, Ljava/net/URI;

    const-string v8, "verificationUrl"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 141
    const-string v4, "https://auth.openai.com/codex/device"

    invoke-virtual {v7}, Ljava/net/URI;->toASCIIString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "[A-Z0-9-]{4,24}"

    invoke-virtual {v5, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 142
    invoke-interface {p1, v5}, Lee/klarulor/allowance/LocalCodex$Code;->show(Ljava/lang/String;)V

    .line 143
    const-wide/32 v4, 0x927c0

    invoke-static {v4, v5}, Lee/klarulor/allowance/LocalCodex;->in(J)J

    move-result-wide v4

    .line 145
    :cond_0
    :goto_0
    invoke-virtual {v1, v4, v5}, Lee/klarulor/allowance/LocalCodex;->read(J)Lorg/json/JSONObject;

    move-result-object p1

    const-string v7, "params"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 146
    const-string v8, "account/login/completed"

    const-string v9, "method"

    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz v7, :cond_0

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 147
    :cond_1
    const-string p1, "success"

    invoke-virtual {v7, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 150
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "local_codex"

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "snapshot"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 151
    const-string p1, "account/rateLimits/read"

    const-wide/16 v3, 0x4650

    invoke-static {v3, v4}, Lee/klarulor/allowance/LocalCodex;->in(J)J

    move-result-wide v3

    const/4 v0, 0x0

    invoke-virtual {v1, p1, v0, v3, v4}, Lee/klarulor/allowance/LocalCodex;->call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Lee/klarulor/allowance/LocalCodex;->store(Landroid/content/Context;Lorg/json/JSONObject;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 152
    :try_start_4
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    sget-object p0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 153
    return-void

    .line 147
    :cond_2
    :try_start_5
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string p1, "OpenAI did not complete device sign-in"

    invoke-direct {p0, p1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0

    .line 141
    :cond_3
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string p1, "Unexpected OpenAI verification link or code"

    invoke-direct {p0, p1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0

    .line 138
    :catch_0
    move-exception p0

    new-instance p1, Lee/klarulor/allowance/LocalCodex$Problem;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lee/klarulor/allowance/LocalCodex$Problem;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\nAndroid transport: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v0, v1, Lee/klarulor/allowance/LocalCodex;->tunnel:Lee/klarulor/allowance/AndroidTunnel;

    iget-object v0, v0, Lee/klarulor/allowance/AndroidTunnel;->connected:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " connected\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {}, Lee/klarulor/allowance/LocalCodex;->androidCheck()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 133
    :catchall_0
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 152
    :catchall_2
    move-exception p0

    sget-object p1, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0

    .line 132
    :cond_4
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string p1, "Codex is busy; try again"

    invoke-direct {p0, p1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static signOut(Landroid/content/Context;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 162
    sget-object v0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 163
    :try_start_0
    new-instance v1, Lee/klarulor/allowance/LocalCodex;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/LocalCodex;-><init>(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 164
    const-wide/16 v3, 0x2ee0

    :try_start_1
    invoke-static {v3, v4}, Lee/klarulor/allowance/LocalCodex;->in(J)J

    move-result-wide v3

    .line 165
    invoke-virtual {v1, v3, v4}, Lee/klarulor/allowance/LocalCodex;->initialize(J)V

    const-string v5, "account/logout"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6, v3, v4}, Lee/klarulor/allowance/LocalCodex;->call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    .line 166
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "local_codex"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v3, "snapshot"

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 167
    :try_start_2
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 168
    return-void

    .line 163
    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v1}, Lee/klarulor/allowance/LocalCodex;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 167
    :catchall_2
    move-exception p0

    sget-object v0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0

    .line 162
    :cond_0
    new-instance p0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v0, "Codex is busy; try again"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static store(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    move-object/from16 v0, p1

    const-string v1, "rateLimitsByLimitId"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const-string v2, "codex"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 171
    :goto_0
    if-nez v1, :cond_1

    const-string v1, "rateLimits"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 172
    :cond_1
    if-eqz v1, :cond_e

    .line 173
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 174
    const-string v3, "primary"

    const-string v4, "secondary"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_1
    const/4 v8, 0x2

    if-ge v5, v8, :cond_a

    aget-object v8, v3, v5

    .line 175
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_2

    move/from16 v16, v5

    goto/16 :goto_6

    .line 176
    :cond_2
    const-string v9, "windowDurationMins"

    invoke-virtual {v8, v9, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v10, "usedPercent"

    const-wide/high16 v11, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    .line 177
    const/16 v12, 0x12c

    if-eq v9, v12, :cond_4

    const/16 v13, 0x2760

    if-ne v9, v13, :cond_3

    goto :goto_3

    :cond_3
    :goto_2
    move/from16 v16, v5

    goto :goto_6

    :cond_4
    :goto_3
    invoke-static {v10, v11}, Ljava/lang/Double;->isFinite(D)Z

    move-result v13

    if-eqz v13, :cond_9

    const-wide/16 v13, 0x0

    cmpg-double v13, v10, v13

    if-ltz v13, :cond_9

    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    cmpl-double v15, v10, v13

    if-gtz v15, :cond_9

    if-ne v9, v12, :cond_5

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_5
    if-eqz v6, :cond_6

    goto :goto_2

    .line 178
    :cond_6
    const/4 v15, 0x1

    if-ne v9, v12, :cond_7

    move v7, v15

    goto :goto_4

    :cond_7
    move v6, v15

    .line 179
    :goto_4
    const-string v12, "resetsAt"

    move/from16 v16, v5

    const-wide/16 v4, 0x0

    invoke-virtual {v8, v12, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v17

    .line 180
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    const-string v15, "minutes"

    invoke-virtual {v8, v15, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v8

    sub-double/2addr v13, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v9

    const-string v11, "remaining"

    invoke-virtual {v8, v11, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v8

    cmp-long v4, v17, v4

    if-lez v4, :cond_8

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    goto :goto_5

    :cond_8
    sget-object v4, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :goto_5
    invoke-virtual {v8, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_6

    .line 177
    :cond_9
    move/from16 v16, v5

    .line 174
    :goto_6
    add-int/lit8 v5, v16, 0x1

    const/4 v4, 0x0

    goto/16 :goto_1

    .line 182
    :cond_a
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-eqz v1, :cond_d

    .line 183
    const-string v1, "rateLimitResetCredits"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_b

    goto :goto_7

    :cond_b
    const-string v3, "availableCount"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 184
    :goto_7
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v3, "capturedAt"

    invoke-static {}, Lee/klarulor/allowance/Data;->now()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "windows"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    if-gez v1, :cond_c

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_8

    :cond_c
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_8
    const-string v2, "bankedResets"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lee/klarulor/allowance/Data;->save(Landroid/content/Context;Ljava/lang/String;)V

    .line 185
    return-void

    .line 182
    :cond_d
    new-instance v0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v1, "Codex did not return 5-hour or weekly windows"

    invoke-direct {v0, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw v0

    .line 172
    :cond_e
    new-instance v0, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string v1, "Codex did not return quota data"

    invoke-direct {v0, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    iget v0, p0, Lee/klarulor/allowance/LocalCodex;->next:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lee/klarulor/allowance/LocalCodex;->next:I

    .line 84
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "id"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "method"

    invoke-virtual {v1, v3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 85
    if-eqz p2, :cond_0

    const-string v4, "params"

    invoke-virtual {v1, v4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 86
    :cond_0
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/LocalCodex;->send(Lorg/json/JSONObject;)V

    .line 88
    :cond_1
    :goto_0
    invoke-virtual {p0, p3, p4}, Lee/klarulor/allowance/LocalCodex;->read(J)Lorg/json/JSONObject;

    move-result-object p2

    .line 89
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, -0x1

    invoke-virtual {p2, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    if-eq v1, v0, :cond_2

    goto :goto_0

    .line 90
    :cond_2
    const-string p3, "error"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_3

    .line 91
    const-string p1, "result"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    return-object p1

    .line 90
    :cond_3
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-static {p1, p2}, Lee/klarulor/allowance/LocalCodex;->rpcError(Ljava/lang/String;Lorg/json/JSONObject;)Lee/klarulor/allowance/LocalCodex$Problem;

    move-result-object p1

    throw p1
.end method

.method public close()V
    .locals 1

    .line 186
    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->tunnel:Lee/klarulor/allowance/AndroidTunnel;

    invoke-virtual {v0}, Lee/klarulor/allowance/AndroidTunnel;->close()V

    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->input:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :try_start_0
    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    return-void
.end method

.method initialize(J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "name"

    const-string v3, "klarulor_allowance_widget"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "title"

    const-string v3, "Codex Limits Widget"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "version"

    const-string v3, "1.0.0-beta.7"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "clientInfo"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "initialize"

    invoke-virtual {p0, v1, v0, p1, p2}, Lee/klarulor/allowance/LocalCodex;->call(Ljava/lang/String;Lorg/json/JSONObject;J)Lorg/json/JSONObject;

    .line 129
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    const-string p2, "method"

    const-string v0, "initialized"

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/LocalCodex;->send(Lorg/json/JSONObject;)V

    .line 130
    return-void
.end method

.method synthetic lambda$read$0$ee-klarulor-allowance-LocalCodex()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->reader:Ljava/io/BufferedReader;

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method read(J)Lorg/json/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_3

    .line 72
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr p1, v0

    .line 73
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const-string v1, "Codex did not respond in time"

    if-lez v0, :cond_2

    .line 74
    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->input:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lee/klarulor/allowance/LocalCodex$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/LocalCodex$$ExternalSyntheticLambda0;-><init>(Lee/klarulor/allowance/LocalCodex;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v0

    .line 76
    :try_start_0
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v0, p1, p2, v2}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    nop

    .line 78
    if-eqz p1, :cond_1

    .line 79
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const v0, 0x7d000

    if-gt p2, v0, :cond_0

    .line 80
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    return-object p2

    .line 79
    :cond_0
    new-instance p1, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string p2, "Unexpected Codex response"

    invoke-direct {p1, p2}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p1

    .line 78
    :cond_1
    new-instance p1, Lee/klarulor/allowance/LocalCodex$Problem;

    const-string p2, "Local Codex runtime stopped"

    invoke-direct {p1, p2}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p1

    .line 77
    :catch_0
    move-exception p1

    const/4 p1, 0x1

    invoke-interface {v0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    new-instance p1, Lee/klarulor/allowance/LocalCodex$Problem;

    invoke-direct {p1, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p1

    .line 73
    :cond_2
    new-instance p1, Lee/klarulor/allowance/LocalCodex$Problem;

    invoke-direct {p1, v1}, Lee/klarulor/allowance/LocalCodex$Problem;-><init>(Ljava/lang/String;)V

    throw p1

    .line 71
    :cond_3
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1}, Ljava/lang/InterruptedException;-><init>()V

    throw p1
.end method

.method send(Lorg/json/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lee/klarulor/allowance/LocalCodex;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    iget-object p1, p0, Lee/klarulor/allowance/LocalCodex;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->newLine()V

    iget-object p1, p0, Lee/klarulor/allowance/LocalCodex;->writer:Ljava/io/BufferedWriter;

    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V

    return-void
.end method
