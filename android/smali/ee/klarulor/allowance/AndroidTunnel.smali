.class final Lee/klarulor/allowance/AndroidTunnel;
.super Ljava/lang/Object;
.source "AndroidTunnel.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lee/klarulor/allowance/AndroidTunnel$Connector;
    }
.end annotation


# static fields
.field static final HOSTS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field final capacity:Ljava/util/concurrent/Semaphore;

.field final clients:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/Socket;",
            ">;"
        }
    .end annotation
.end field

.field volatile closed:Z

.field final connected:Ljava/util/concurrent/atomic/AtomicInteger;

.field final connector:Lee/klarulor/allowance/AndroidTunnel$Connector;

.field final expected:[B

.field final listener:Ljava/net/ServerSocket;

.field final password:Ljava/lang/String;

.field final pool:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 15
    new-instance v0, Ljava/util/HashSet;

    const-string v1, "api.openai.com"

    const-string v2, "ab.chatgpt.com"

    const-string v3, "auth.openai.com"

    const-string v4, "chatgpt.com"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/AndroidTunnel;->HOSTS:Ljava/util/Set;

    return-void
.end method

.method constructor <init>()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    new-instance v0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, v0}, Lee/klarulor/allowance/AndroidTunnel;-><init>(Lee/klarulor/allowance/AndroidTunnel$Connector;)V

    .line 38
    return-void
.end method

.method constructor <init>(Lee/klarulor/allowance/AndroidTunnel$Connector;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda1;-><init>()V

    const/16 v1, 0x8

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->pool:Ljava/util/concurrent/ExecutorService;

    .line 22
    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    .line 23
    invoke-static {}, Ljava/util/concurrent/ConcurrentHashMap;->newKeySet()Ljava/util/concurrent/ConcurrentHashMap$KeySetView;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    .line 24
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->connected:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 40
    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->connector:Lee/klarulor/allowance/AndroidTunnel$Connector;

    .line 41
    const/16 p1, 0x20

    new-array p1, p1, [B

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v0, p1}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 42
    invoke-static {}, Ljava/util/Base64;->getUrlEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Base64$Encoder;->withoutPadding()Ljava/util/Base64$Encoder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Base64$Encoder;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->password:Ljava/lang/String;

    .line 43
    invoke-static {}, Ljava/util/Base64;->getEncoder()Ljava/util/Base64$Encoder;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "codex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/Base64$Encoder;->encode([B)[B

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->expected:[B

    .line 44
    new-instance p1, Ljava/net/ServerSocket;

    invoke-direct {p1}, Ljava/net/ServerSocket;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->listener:Ljava/net/ServerSocket;

    new-instance v0, Ljava/net/InetSocketAddress;

    const-string v2, "127.0.0.1"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p1, v0, v1}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V

    .line 45
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda2;-><init>(Lee/klarulor/allowance/AndroidTunnel;)V

    const-string v1, "codex-network-accept"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 46
    return-void
.end method

.method static copy(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 4

    .line 106
    :try_start_0
    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-virtual {p1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 107
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p1}, Ljava/net/Socket;->shutdownOutput()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 109
    :catch_0
    move-exception p0

    :goto_1
    nop

    .line 110
    return-void
.end method

.method static header(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x200

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v1, 0x0

    move v2, v1

    .line 62
    :goto_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    const/16 v4, 0x1000

    const/4 v5, 0x0

    if-ge v3, v4, :cond_6

    .line 63
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3

    if-gez v3, :cond_0

    return-object v5

    :cond_0
    invoke-virtual {v0, v3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 64
    const/16 v4, 0xd

    if-ne v3, v4, :cond_2

    if-eqz v2, :cond_1

    const/4 v4, 0x2

    if-ne v2, v4, :cond_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 65
    :cond_2
    const/16 v4, 0xa

    if-ne v3, v4, :cond_4

    const/4 v3, 0x1

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-ne v2, v3, :cond_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    const-string p0, "US-ASCII"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :cond_4
    move v2, v1

    .line 67
    :cond_5
    :goto_1
    goto :goto_0

    .line 68
    :cond_6
    return-object v5
.end method

.method static synthetic lambda$handle$3(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 0

    .line 99
    invoke-static {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->copy(Ljava/net/Socket;Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 21
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "codex-network"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static synthetic lambda$new$1(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    new-instance v0, Ljava/io/IOException;

    const-string v1, "OpenAI address unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 30
    invoke-static {p1}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object p1

    .line 31
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    .line 32
    invoke-virtual {v3}, Ljava/net/InetAddress;->isAnyLocalAddress()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/net/InetAddress;->isLoopbackAddress()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/net/InetAddress;->isSiteLocalAddress()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    .line 33
    :cond_0
    :try_start_0
    new-instance p1, Ljava/net/InetSocketAddress;

    const/16 v0, 0x1bb

    invoke-direct {p1, v3, v0}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    const/16 v0, 0xfa0

    invoke-virtual {p0, p1, v0}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 34
    :catch_0
    move-exception p0

    move-object v0, p0

    goto :goto_2

    .line 31
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 36
    :cond_2
    :goto_2
    throw v0
.end method

.method static status(Ljava/net/Socket;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\n\r\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 72
    return-void
.end method


# virtual methods
.method accept()V
    .locals 3

    .line 49
    nop

    :goto_0
    iget-boolean v0, p0, Lee/klarulor/allowance/AndroidTunnel;->closed:Z

    if-nez v0, :cond_2

    .line 51
    :try_start_0
    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->listener:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 52
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->tryAcquire()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    goto :goto_0

    .line 53
    :cond_0
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 54
    iget-boolean v1, p0, Lee/klarulor/allowance/AndroidTunnel;->closed:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    return-void

    .line 55
    :cond_1
    :try_start_1
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;-><init>(Lee/klarulor/allowance/AndroidTunnel;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    .line 56
    :goto_1
    goto :goto_2

    :catch_0
    move-exception v1

    :try_start_2
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/net/Socket;->close()V

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    .line 57
    :goto_2
    goto :goto_0

    :catch_1
    move-exception v0

    return-void

    .line 59
    :cond_2
    return-void
.end method

.method public close()V
    .locals 2

    .line 113
    const/4 v0, 0x1

    iput-boolean v0, p0, Lee/klarulor/allowance/AndroidTunnel;->closed:Z

    :try_start_0
    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->listener:Ljava/net/ServerSocket;

    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 114
    :goto_0
    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/Socket;

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    goto :goto_1

    .line 115
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 116
    return-void
.end method

.method handle(Ljava/net/Socket;)V
    .locals 14

    .line 74
    nop

    .line 76
    const/16 v0, 0xdac

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 77
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/AndroidTunnel;->header(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v0, :cond_0

    .line 102
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 77
    return-void

    .line 78
    :cond_0
    :try_start_1
    const-string v2, "\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v3, v0, v2

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 79
    array-length v4, v3

    const/4 v5, 0x3

    if-ne v4, v5, :cond_8

    aget-object v4, v3, v2

    const-string v5, "CONNECT"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, 0x1

    aget-object v5, v3, v4

    const-string v6, ":443"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/4 v5, 0x2

    aget-object v6, v3, v5

    const-string v7, "HTTP/1.1"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1

    aget-object v5, v3, v5

    const-string v6, "HTTP/1.0"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_3

    .line 80
    :cond_1
    nop

    .line 81
    move v6, v2

    move v5, v4

    :goto_0
    array-length v7, v0

    if-ge v5, v7, :cond_4

    .line 82
    aget-object v7, v0, v5

    const/16 v8, 0x3a

    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 83
    if-ltz v8, :cond_3

    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const-string v10, "Proxy-Authorization"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2

    goto :goto_1

    .line 84
    :cond_2
    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 85
    const/4 v9, 0x1

    const/4 v10, 0x0

    const-string v11, "Basic "

    const/4 v12, 0x0

    const/4 v13, 0x6

    move-object v8, v7

    invoke-virtual/range {v8 .. v13}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 86
    iget-object v6, p0, Lee/klarulor/allowance/AndroidTunnel;->expected:[B

    const/4 v8, 0x6

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v7, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v6, v7}, Ljava/security/MessageDigest;->isEqual([B[B)Z

    move-result v6

    .line 81
    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 89
    :cond_4
    if-nez v6, :cond_5

    const-string v0, "407 Proxy Authentication Required\r\nProxy-Authenticate: Basic realm=\"local-codex\""

    invoke-static {p1, v0}, Lee/klarulor/allowance/AndroidTunnel;->status(Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 102
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 89
    return-void

    .line 90
    :cond_5
    :try_start_2
    aget-object v0, v3, v4

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x4

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 91
    sget-object v2, Lee/klarulor/allowance/AndroidTunnel;->HOSTS:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v0, "403 Forbidden"

    invoke-static {p1, v0}, Lee/klarulor/allowance/AndroidTunnel;->status(Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 102
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 91
    return-void

    .line 92
    :cond_6
    :try_start_3
    new-instance v2, Ljava/net/Socket;

    invoke-direct {v2}, Ljava/net/Socket;-><init>()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_3 .. :try_end_3} :catch_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 93
    iget-boolean v1, p0, Lee/klarulor/allowance/AndroidTunnel;->closed:Z
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v1, :cond_7

    .line 102
    invoke-virtual {p0, v2}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 93
    return-void

    .line 94
    :cond_7
    :try_start_5
    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->connector:Lee/klarulor/allowance/AndroidTunnel$Connector;

    invoke-interface {v1, v2, v0}, Lee/klarulor/allowance/AndroidTunnel$Connector;->connect(Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 95
    nop

    .line 96
    const v0, 0xafc8

    :try_start_6
    invoke-virtual {v2, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 97
    const-string v0, "200 Connection Established"

    invoke-static {p1, v0}, Lee/klarulor/allowance/AndroidTunnel;->status(Ljava/net/Socket;Ljava/lang/String;)V

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->connected:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 98
    nop

    .line 99
    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1, v2}, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;-><init>(Ljava/net/Socket;Ljava/net/Socket;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 100
    :try_start_7
    invoke-static {v2, p1}, Lee/klarulor/allowance/AndroidTunnel;->copy(Ljava/net/Socket;Ljava/net/Socket;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    invoke-interface {v0, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 102
    invoke-virtual {p0, v2}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    goto :goto_6

    .line 100
    :catchall_0
    move-exception v1

    :try_start_9
    invoke-interface {v0, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    throw v1

    .line 95
    :catch_0
    move-exception v0

    const-string v0, "502 Bad Gateway"

    invoke-static {p1, v0}, Lee/klarulor/allowance/AndroidTunnel;->status(Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 102
    invoke-virtual {p0, v2}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 95
    return-void

    .line 102
    :catchall_1
    move-exception v0

    move-object v1, v2

    goto :goto_4

    .line 101
    :catch_1
    move-exception v0

    goto :goto_2

    :catch_2
    move-exception v0

    :goto_2
    move-object v1, v2

    goto :goto_5

    .line 79
    :cond_8
    :goto_3
    :try_start_a
    const-string v0, "400 Bad Request"

    invoke-static {p1, v0}, Lee/klarulor/allowance/AndroidTunnel;->status(Ljava/net/Socket;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_a .. :try_end_a} :catch_3
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 102
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 79
    return-void

    .line 102
    :catchall_2
    move-exception v0

    :goto_4
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    throw v0

    .line 101
    :catch_3
    move-exception v0

    goto :goto_5

    :catch_4
    move-exception v0

    .line 102
    :goto_5
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    :goto_6
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->release(Ljava/net/Socket;)V

    iget-object p1, p0, Lee/klarulor/allowance/AndroidTunnel;->capacity:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 103
    return-void
.end method

.method synthetic lambda$accept$2$ee-klarulor-allowance-AndroidTunnel(Ljava/net/Socket;)V
    .locals 0

    .line 55
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/AndroidTunnel;->handle(Ljava/net/Socket;)V

    return-void
.end method

.method proxy()Ljava/lang/String;
    .locals 2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://codex:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->password:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "@127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel;->listener:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method release(Ljava/net/Socket;)V
    .locals 1

    .line 111
    if-eqz p1, :cond_0

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel;->clients:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :try_start_0
    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    :cond_0
    :goto_0
    return-void
.end method
