.class public final Lee/klarulor/allowance/FastSync;
.super Landroid/app/Service;
.source "FastSync.java"


# static fields
.field static final STOP:Ljava/lang/String; = "ee.klarulor.allowance.STOP_FAST"


# instance fields
.field private final executor:Ljava/util/concurrent/ScheduledExecutorService;

.field private run:Ljava/util/concurrent/ScheduledFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 8
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 10
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor()Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/FastSync;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ee-klarulor-allowance-FastSync()V
    .locals 1

    .line 29
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->anySource(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lee/klarulor/allowance/FastSync;->stopSelf()V

    return-void

    .line 30
    :cond_0
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->refreshVisible(Landroid/content/Context;)V

    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 31
    :goto_0
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 12
    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 35
    iget-object v0, p0, Lee/klarulor/allowance/FastSync;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 18

    .line 14
    move-object/from16 v1, p0

    const-string v0, "ee.klarulor.allowance.STOP_FAST"

    const/4 v2, 0x2

    if-eqz p1, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual/range {p0 .. p0}, Lee/klarulor/allowance/FastSync;->stopSelf()V

    return v2

    .line 15
    :cond_0
    invoke-static/range {p0 .. p0}, Lee/klarulor/allowance/RefreshJob;->interval(Landroid/content/Context;)I

    move-result v3

    .line 16
    invoke-static/range {p0 .. p0}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 17
    const-class v5, Landroid/app/NotificationManager;

    invoke-virtual {v1, v5}, Lee/klarulor/allowance/FastSync;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/NotificationManager;

    .line 18
    new-instance v6, Landroid/app/NotificationChannel;

    const v7, 0x7f050022

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, "fast-sync"

    invoke-direct {v6, v8, v7, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v5, v6}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 19
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lee/klarulor/allowance/Main;

    invoke-direct {v5, v1, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v6, 0x7

    const/high16 v7, 0xc000000

    invoke-static {v1, v6, v5, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 20
    new-instance v6, Landroid/content/Intent;

    const-class v9, Lee/klarulor/allowance/FastSync;

    invoke-direct {v6, v1, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v6, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v6, 0x8

    invoke-static {v1, v6, v0, v7}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 22
    :try_start_0
    new-instance v6, Landroid/app/Notification$Builder;

    invoke-direct {v6, v1, v8}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v7, 0x108007c

    invoke-virtual {v6, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v6

    .line 23
    const v7, 0x7f050001

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v6

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/Object;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const v9, 0x7f05000a

    invoke-virtual {v4, v9, v8}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v6

    .line 24
    invoke-virtual {v6, v5}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v5

    const v6, 0x7f05000c

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v10, v4, v0}, Landroid/app/Notification$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 22
    const/16 v4, 0x141

    invoke-virtual {v1, v4, v0}, Lee/klarulor/allowance/FastSync;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 25
    nop

    .line 26
    const/16 v0, 0xf

    if-ge v3, v0, :cond_3

    invoke-static/range {p0 .. p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 27
    :cond_1
    iget-object v0, v1, Lee/klarulor/allowance/FastSync;->run:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_2

    invoke-interface {v0, v10}, Ljava/util/concurrent/ScheduledFuture;->cancel(Z)Z

    .line 28
    :cond_2
    iget-object v11, v1, Lee/klarulor/allowance/FastSync;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v12, Lee/klarulor/allowance/FastSync$$ExternalSyntheticLambda0;

    invoke-direct {v12, v1}, Lee/klarulor/allowance/FastSync$$ExternalSyntheticLambda0;-><init>(Lee/klarulor/allowance/FastSync;)V

    const-wide/16 v13, 0x0

    int-to-long v3, v3

    sget-object v17, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    move-wide v15, v3

    invoke-interface/range {v11 .. v17}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, v1, Lee/klarulor/allowance/FastSync;->run:Ljava/util/concurrent/ScheduledFuture;

    .line 32
    return v2

    .line 26
    :cond_3
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lee/klarulor/allowance/FastSync;->stopSelf()V

    return v2

    .line 25
    :catch_0
    move-exception v0

    invoke-virtual/range {p0 .. p0}, Lee/klarulor/allowance/FastSync;->stopSelf()V

    return v2
.end method

.method public onTimeout(II)V
    .locals 0

    .line 34
    invoke-virtual {p0}, Lee/klarulor/allowance/FastSync;->stopSelf()V

    return-void
.end method
