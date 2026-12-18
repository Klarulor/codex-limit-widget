.class public final Lee/klarulor/allowance/Widget;
.super Landroid/appwidget/AppWidgetProvider;
.source "Widget.java"


# static fields
.field static final REFRESH:Ljava/lang/String; = "ee.klarulor.allowance.WIDGET_REFRESH"

.field private static final inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

.field static final layouts:[I

.field static final shapeLabels:[I

.field static final shapes:[I

.field private static final tapWorker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 11
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/Widget;->tapWorker:Ljava/util/concurrent/ExecutorService;

    .line 12
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lee/klarulor/allowance/Widget;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 28
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lee/klarulor/allowance/Widget;->layouts:[I

    .line 29
    const/4 v0, 0x6

    new-array v1, v0, [I

    fill-array-data v1, :array_1

    sput-object v1, Lee/klarulor/allowance/Widget;->shapeLabels:[I

    .line 30
    new-array v0, v0, [I

    fill-array-data v0, :array_2

    sput-object v0, Lee/klarulor/allowance/Widget;->shapes:[I

    return-void

    :array_0
    .array-data 4
        0x7f040002
        0x7f040003
        0x7f040001
        0x7f040000
        0x7f040005
        0x7f040004
        0x7f040006
        0x7f040007
    .end array-data

    :array_1
    .array-data 4
        0x7f05002d
        0x7f05002c
        0x7f05002b
        0x7f05002a
        0x7f050028
        0x7f050029
    .end array-data

    :array_2
    .array-data 4
        0x7f020000
        0x7f020004
        0x7f020003
        0x7f020001
        0x7f020002
        0x0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method static font(Landroid/widget/RemoteViews;IIF)V
    .locals 0

    .line 85
    int-to-float p2, p2

    mul-float/2addr p2, p3

    const/4 p3, 0x2

    invoke-virtual {p0, p1, p3, p2}, Landroid/widget/RemoteViews;->setTextViewTextSize(IIF)V

    .line 86
    return-void
.end method

.method static synthetic lambda$onReceive$0(Landroid/content/Context;Landroid/content/Context;)V
    .locals 1

    .line 17
    const v0, 0x7f050005

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$onReceive$1(Landroid/content/Context;Landroid/content/Context;)V
    .locals 1

    .line 24
    const v0, 0x7f050021

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$onReceive$2(Landroid/content/Context;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V
    .locals 3

    .line 23
    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->refresh(Landroid/content/Context;)V

    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 24
    :catch_0
    move-exception v1

    :try_start_1
    new-instance v1, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lee/klarulor/allowance/Widget$2;

    invoke-direct {v2, p0, p1}, Lee/klarulor/allowance/Widget$2;-><init>(Landroid/content/Context;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    .line 25
    :goto_0
    sget-object p0, Lee/klarulor/allowance/Widget;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 26
    return-void

    .line 25
    :catchall_0
    move-exception p0

    sget-object p1, Lee/klarulor/allowance/Widget;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p2}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method

.method static render(Landroid/content/Context;Lorg/json/JSONObject;FF)Landroid/widget/RemoteViews;
    .locals 21

    .line 52
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {p2 .. p3}, Lee/klarulor/allowance/Adaptive;->choose(FF)I

    move-result v2

    invoke-static {v0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "bar_layout"

    const/4 v7, 0x0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    move/from16 v6, p2

    move/from16 v7, p3

    invoke-static {v5, v6, v7, v2}, Lee/klarulor/allowance/BarLayout;->choose(IFFI)I

    move-result v2

    # The tiny layouts have no separate refresh button: tap the widget itself.
    const/4 v8, 0x6

    if-lt v2, v8, :compact_tap_off

    const/4 v8, 0x1

    goto :compact_tap_set

    :compact_tap_off
    const/4 v8, 0x0

    :compact_tap_set
    move/from16 v20, v8

    .line 53
    invoke-static {v0}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    .line 54
    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lee/klarulor/allowance/Widget;->layouts:[I

    aget v6, v6, v2

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 55
    sget-object v5, Lee/klarulor/allowance/Widget;->shapes:[I

    invoke-static {v0}, Lee/klarulor/allowance/Widget;->shape(Landroid/content/Context;)I

    move-result v6

    aget v5, v5, v6

    .line 56
    const/4 v6, 0x4

    const v7, 0x7f030004

    if-nez v5, :cond_0

    invoke-virtual {v4, v7, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    goto :goto_0

    :cond_0
    # The launcher can reuse a RemoteViews root previously made invisible.
    const/4 v8, 0x0

    invoke-virtual {v4, v7, v8}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 57
    :goto_0
    move/from16 v8, p2

    move/from16 v9, p3

    invoke-static {v0, v4, v5, v8, v9}, Lee/klarulor/allowance/WidgetBackground;->paint(Landroid/content/Context;Landroid/widget/RemoteViews;IFF)V

    const/4 v12, 0x1

    if-nez v2, :cond_1

    move v13, v12

    goto :goto_1

    :cond_1
    const/4 v13, 0x0

    :goto_1
    if-nez v13, :cond_2

    if-eq v2, v12, :cond_2

    const/4 v8, 0x6

    if-ge v2, v8, :cond_2

    const/4 v14, 0x0

    goto :goto_2

    :cond_2
    move v14, v12

    .line 58
    :goto_2
    invoke-static {v0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 59
    const-string v7, "widget_scale_min"

    const/16 v8, 0x64

    invoke-interface {v5, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    .line 60
    const-string v8, "widget_scale_max"

    const/16 v9, 0xd2

    invoke-interface {v5, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 59
    move/from16 v8, p2

    move/from16 v9, p3

    invoke-static {v2, v8, v9, v7, v5}, Lee/klarulor/allowance/WidgetScale;->factor(IFFII)F

    move-result v5

    .line 61
    const/16 v8, 0xa

    if-eqz v14, :cond_3

    move v9, v8

    goto :goto_3

    :cond_3
    const/16 v9, 0xc

    :goto_3
    const v10, 0x7f030001

    invoke-static {v4, v10, v9, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    if-eqz v14, :cond_4

    move v9, v8

    goto :goto_4

    :cond_4
    const/16 v9, 0xc

    :goto_4
    const v15, 0x7f030007

    invoke-static {v4, v15, v9, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    .line 62
    if-eqz v14, :cond_5

    const/16 v7, 0xc

    goto :goto_5

    :cond_5
    const/16 v7, 0xf

    :goto_5
    const v9, 0x7f030002

    invoke-static {v4, v9, v7, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    if-eqz v14, :cond_6

    const/16 v9, 0xc

    goto :goto_6

    :cond_6
    const/16 v9, 0xf

    :goto_6
    const v7, 0x7f030008

    invoke-static {v4, v7, v9, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    .line 63
    const v7, 0x7f03000c

    const v9, 0x7f030005

    if-nez v14, :cond_c

    .line 64
    const/4 v11, 0x5

    const/4 v12, 0x2

    if-ne v2, v11, :cond_7

    const/16 v6, 0xe

    goto :goto_7

    :cond_7
    if-ne v2, v6, :cond_8

    const/16 v6, 0xd

    goto :goto_7

    :cond_8
    if-ne v2, v12, :cond_9

    move v6, v8

    goto :goto_7

    :cond_9
    const/16 v6, 0xc

    :goto_7
    const v11, 0x7f03000d

    invoke-static {v4, v11, v6, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    .line 65
    const v6, 0x7f030003

    invoke-static {v4, v6, v8, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    const v6, 0x7f030009

    invoke-static {v4, v6, v8, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    .line 66
    if-ne v2, v12, :cond_a

    const/16 v6, 0x9

    goto :goto_8

    :cond_a
    move v6, v8

    :goto_8
    invoke-static {v4, v9, v6, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    if-ne v2, v12, :cond_b

    const/16 v8, 0x9

    :cond_b
    invoke-static {v4, v7, v8, v5}, Lee/klarulor/allowance/Widget;->font(Landroid/widget/RemoteViews;IIF)V

    .line 68
    :cond_c
    if-eqz v13, :cond_d

    const-string v2, "5h"

    goto :goto_9

    :cond_d
    const v2, 0x7f05000e

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_9
    invoke-virtual {v4, v10, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 69
    if-eqz v13, :cond_e

    const-string v2, "7d"

    goto :goto_a

    :cond_e
    const v2, 0x7f050039

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_a
    invoke-virtual {v4, v15, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 70
    const/16 v2, 0x12c

    invoke-static {v1, v2}, Lee/klarulor/allowance/Data;->window(Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object v5

    move v2, v9

    xor-int/lit8 v9, v13, 0x1

    xor-int/lit8 v10, v14, 0x1

    const v6, 0x7f030002

    move v8, v7

    const/high16 v7, 0x7f030000

    move v11, v8

    const v8, 0x7f030003

    invoke-static/range {v3 .. v10}, Lee/klarulor/allowance/Widget;->set(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;IIIZZ)V

    .line 71
    const/16 v5, 0x2760

    invoke-static {v1, v5}, Lee/klarulor/allowance/Data;->window(Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object v5

    xor-int/lit8 v9, v13, 0x1

    xor-int/lit8 v10, v14, 0x1

    const v6, 0x7f030008

    const v7, 0x7f030006

    const v8, 0x7f030009

    invoke-static/range {v3 .. v10}, Lee/klarulor/allowance/Widget;->set(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;IIIZZ)V

    .line 72
    const-string v5, "capturedAt"

    const-wide/16 v6, 0x0

    invoke-virtual {v1, v5, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    .line 73
    invoke-static {}, Lee/klarulor/allowance/Data;->now()J

    move-result-wide v16

    sub-long v16, v16, v8

    const-wide/16 v18, 0xe10

    cmp-long v5, v16, v18

    if-lez v5, :cond_f

    const/4 v12, 0x1

    goto :goto_b

    :cond_f
    const/4 v12, 0x0

    .line 74
    :goto_b
    if-nez v14, :cond_14

    .line 75
    const-string v5, "bankedResets"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_10

    const-string v1, "\u2014"

    goto :goto_d

    :cond_10
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v12, :cond_11

    const-string v14, "~"

    goto :goto_c

    :cond_11
    const-string v14, ""

    :goto_c
    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_d
    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v5, 0x7f050025

    invoke-virtual {v3, v5, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v2, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 76
    cmp-long v1, v8, v6

    if-nez v1, :cond_12

    const v1, 0x7f05001d

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    :cond_12
    if-eqz v12, :cond_13

    const v1, 0x7f050032

    goto :goto_e

    :cond_13
    const v1, 0x7f05002e

    :goto_e
    invoke-static {v8, v9}, Lee/klarulor/allowance/Data;->stamp(J)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_f
    invoke-virtual {v4, v11, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 78
    :cond_14
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lee/klarulor/allowance/Widget;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0xc000000

    const/16 v5, 0x9

    invoke-static {v0, v5, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 79
    new-instance v5, Landroid/content/Intent;

    const-class v6, Lee/klarulor/allowance/Main;

    invoke-direct {v5, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v6, 0x0

    invoke-static {v0, v6, v5, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 80
    move/from16 v5, v20

    or-int v5, v5, v13

    if-eqz v5, :cond_15

    invoke-static {v0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    move-object v2, v1

    :cond_15
    const v0, 0x7f03000b

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 81
    if-nez v5, :cond_16

    const v0, 0x7f050023

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f03000a

    invoke-virtual {v4, v2, v0}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    invoke-virtual {v4, v2, v1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 82
    :cond_16
    return-object v4
.end method

.method static set(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;IIIZZ)V
    .locals 7

    .line 88
    const-wide/16 v0, 0x0

    if-nez p2, :cond_0

    move-wide v2, v0

    goto :goto_0

    :cond_0
    const-string v2, "resetsAt"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    :goto_0
    cmp-long v0, v2, v0

    const/4 v1, 0x0

    if-lez v0, :cond_1

    invoke-static {}, Lee/klarulor/allowance/Data;->now()J

    move-result-wide v4

    cmp-long v4, v2, v4

    if-gtz v4, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    move v4, v1

    .line 89
    :goto_1
    const/4 v5, -0x1

    if-eqz p2, :cond_2

    if-nez v4, :cond_2

    const-string v6, "remaining"

    invoke-virtual {p2, v6, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    .line 90
    :cond_2
    if-gez v5, :cond_3

    const-string p2, "\u2014"

    goto :goto_2

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v6, "%"

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-virtual {p1, p3, p2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 91
    if-eqz p6, :cond_4

    const/16 p2, 0x64

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-virtual {p1, p4, p2, p3, v1}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 92
    :cond_4
    if-eqz p7, :cond_7

    if-eqz v4, :cond_5

    const p2, 0x7f050009

    goto :goto_3

    :cond_5
    if-lez v0, :cond_6

    invoke-static {v2, v3}, Lee/klarulor/allowance/Data;->stamp(J)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const p3, 0x7f050024

    invoke-virtual {p0, p3, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_6
    const p2, 0x7f05001c

    :goto_3
    invoke-virtual {p0, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_4
    invoke-virtual {p1, p5, p0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 93
    :cond_7
    return-void
.end method

.method static shape(Landroid/content/Context;)I
    .locals 2

    .line 31
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "shape"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_0

    sget-object v0, Lee/klarulor/allowance/Widget;->shapes:[I

    array-length v0, v0

    if-ge p0, v0, :cond_0

    move v1, p0

    :cond_0
    return v1
.end method

.method static show(Landroid/content/Context;)V
    .locals 12

    .line 33
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 34
    invoke-static {p0}, Lee/klarulor/allowance/Data;->load(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 35
    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lee/klarulor/allowance/Widget;

    invoke-direct {v2, p0, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_4

    aget v5, v2, v4

    .line 36
    invoke-virtual {v0, v5}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    .line 37
    move-result-object v6

    .line 38
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x1f

    if-lt v7, v8, :cond_2

    .line 39
    const-string v7, "appWidgetSizes"

    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    .line 40
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/16 v9, 0x10

    if-gt v8, v9, :cond_2

    .line 41
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    .line 42
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/SizeF;

    invoke-virtual {v9}, Landroid/util/SizeF;->getWidth()F

    move-result v10

    const/4 v11, 0x0

    cmpl-float v10, v10, v11

    if-lez v10, :cond_0

    invoke-virtual {v9}, Landroid/util/SizeF;->getHeight()F

    move-result v10

    cmpl-float v10, v10, v11

    if-lez v10, :cond_0

    .line 43
    invoke-virtual {v9}, Landroid/util/SizeF;->getWidth()F

    move-result v10

    invoke-virtual {v9}, Landroid/util/SizeF;->getHeight()F

    move-result v11

    invoke-static {p0, v1, v10, v11}, Lee/klarulor/allowance/Widget;->render(Landroid/content/Context;Lorg/json/JSONObject;FF)Landroid/widget/RemoteViews;

    move-result-object v10

    invoke-interface {v8, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    nop

    .line 42
    :cond_0
    goto :goto_1

    .line 44
    :cond_1
    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    new-instance v7, Landroid/widget/RemoteViews;

    invoke-direct {v7, v8}, Landroid/widget/RemoteViews;-><init>(Ljava/util/Map;)V

    goto :goto_2

    .line 47
    :cond_2
    const/4 v7, 0x0

    :goto_2
    if-nez v7, :cond_3

    const-string v7, "appWidgetMinWidth"

    const/16 v8, 0xeb

    invoke-virtual {v6, v7, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    int-to-float v7, v7

    const-string v8, "appWidgetMinHeight"

    const/16 v9, 0x78

    invoke-virtual {v6, v8, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    int-to-float v6, v6

    invoke-static {p0, v1, v7, v6}, Lee/klarulor/allowance/Widget;->render(Landroid/content/Context;Lorg/json/JSONObject;FF)Landroid/widget/RemoteViews;

    move-result-object v7

    .line 48
    :cond_3
    invoke-virtual {v0, v5, v7}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    .line 35
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 50
    :cond_4
    return-void
.end method


# virtual methods
.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 0

    .line 96
    invoke-static {p1}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    invoke-static {p1}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    return-void
.end method

.method public onDisabled(Landroid/content/Context;)V
    .locals 0

    .line 97
    invoke-static {p1}, Lee/klarulor/allowance/RefreshJob;->cancel(Landroid/content/Context;)V

    return-void
.end method

.method public onEnabled(Landroid/content/Context;)V
    .locals 0

    .line 94
    invoke-static {p1}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .line 14
    const-string v0, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetProvider;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    .line 15
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    .line 16
    invoke-static {p1}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 17
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lee/klarulor/allowance/Widget$0;

    invoke-direct {v1, p1, p2}, Lee/klarulor/allowance/Widget$0;-><init>(Landroid/content/Context;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    nop

    .line 18
    return-void

    .line 20
    :cond_1
    sget-object v0, Lee/klarulor/allowance/Widget;->inFlight:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 21
    :cond_2
    invoke-virtual {p0}, Lee/klarulor/allowance/Widget;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    .line 22
    sget-object v1, Lee/klarulor/allowance/Widget;->tapWorker:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lee/klarulor/allowance/Widget$1;

    invoke-direct {v2, p1, p2, v0}, Lee/klarulor/allowance/Widget$1;-><init>(Landroid/content/Context;Landroid/content/Context;Landroid/content/BroadcastReceiver$PendingResult;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 27
    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 0

    .line 95
    invoke-static {p1}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    return-void
.end method
