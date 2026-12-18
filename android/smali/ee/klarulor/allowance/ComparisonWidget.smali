.class final Lee/klarulor/allowance/ComparisonWidget;
.super Ljava/lang/Object;
.source "ComparisonWidget.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lee/klarulor/allowance/ComparisonWidget$NewCollections;,
        Lee/klarulor/allowance/ComparisonWidget$Sample;
    }
.end annotation


# static fields
.field private static final BAR:I = 0x7f030013

.field private static final BG:I = 0x7f030004

.field private static final EMPTY:I = 0x7f030015

.field private static final GROUP_GREEN:I = 0x7f030010

.field private static final GROUP_PURPLE:I = 0x7f030011

.field private static final HEADING:I = 0x7f04000c

.field private static final LABEL:I = 0x7f030012

.field private static final LIST:I = 0x7f03000e

.field private static final PERCENT:I = 0x7f030014

.field private static final REFRESH:I = 0x7f03000a

.field private static final ROOT:I = 0x7f03000b

.field private static final ROW_GREEN:I = 0x7f04000a

.field private static final ROW_PURPLE:I = 0x7f04000b

.field private static final SEGMENTED:I = 0x7f040009

.field private static final SEG_GREEN:I = 0x7f04000d

.field private static final SEG_PURPLE:I = 0x7f04000e

.field private static final STACK:I = 0x7f040008

.field private static final STATIC_LIST:I = 0x7f03000f

.field private static final TITLE:I = 0x7f03000d

.field private static final TOOLBAR:I = 0x7f030016


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static contextInk(Landroid/content/Context;Z)I
    .locals 3

    const/high16 v0, 0x7f010000

    .line 109
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result v0

    .line 110
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz p1, :cond_2

    .line 111
    const-string p1, "widget_bg_color"

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 112
    :cond_0
    const-string p0, "widget_bg_opacity"

    const/16 v2, 0x5a

    invoke-interface {v1, p0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 113
    invoke-interface {v1, p1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1, p0, v0}, Lee/klarulor/allowance/BackgroundPalette;->lightInk(III)Z

    move-result p0

    if-eqz p0, :cond_1

    const p0, -0x70501

    goto :goto_0

    :cond_1
    const p0, -0xece8e0

    :goto_0
    return p0

    :cond_2
    :goto_1
    const p1, 0x7f010001

    .line 111
    invoke-virtual {p0, p1}, Landroid/content/Context;->getColor(I)I

    move-result p0

    return p0
.end method

.method private static heading(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/RemoteViews;
    .locals 2

    .line 118
    new-instance v0, Landroid/widget/RemoteViews;

    const v1, 0x7f04000c

    invoke-direct {v0, p0, v1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const p0, 0x7f030012

    .line 119
    invoke-virtual {v0, p0, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 120
    invoke-virtual {v0, p0, p2}, Landroid/widget/RemoteViews;->setTextColor(II)V

    return-object v0
.end method

.method private static item(Ljava/lang/String;Lee/klarulor/allowance/ComparisonWidget$Sample;ZZI)Landroid/widget/RemoteViews;
    .locals 3

    .line 125
    new-instance v0, Landroid/widget/RemoteViews;

    if-eqz p3, :cond_1

    if-eqz p2, :cond_0

    const v1, 0x7f04000e

    goto :goto_0

    :cond_0
    const v1, 0x7f04000d

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    const v1, 0x7f04000b

    goto :goto_0

    :cond_2
    const v1, 0x7f04000a

    :goto_0
    invoke-direct {v0, p0, v1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 126
    invoke-virtual {p1, p2}, Lee/klarulor/allowance/ComparisonWidget$Sample;->percent(Z)I

    move-result p0

    if-gez p0, :cond_3

    .line 127
    const-string p2, "\u2014"

    goto :goto_1

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "%"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_1
    if-eqz p3, :cond_4

    .line 128
    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p1, Lee/klarulor/allowance/ComparisonWidget$Sample;->name:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    iget-object v1, p1, Lee/klarulor/allowance/ComparisonWidget$Sample;->name:Ljava/lang/String;

    :goto_2
    const v2, 0x7f030012

    invoke-virtual {v0, v2, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 129
    invoke-virtual {v0, v2, p4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    if-nez p3, :cond_5

    const p3, 0x7f030014

    .line 131
    invoke-virtual {v0, p3, p2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 132
    invoke-virtual {v0, p3, p4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    :cond_5
    const/16 p3, 0x64

    const/4 p4, 0x0

    .line 134
    invoke-static {p4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const v1, 0x7f030013

    invoke-virtual {v0, v1, p3, p0, p4}, Landroid/widget/RemoteViews;->setProgressBar(IIIZ)V

    .line 135
    new-instance p0, Ljava/lang/StringBuilder;

    iget-object p1, p1, Lee/klarulor/allowance/ComparisonWidget$Sample;->name:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p1, " \u00b7 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    return-object v0
.end method

.method static render(Landroid/content/Context;FF)Landroid/widget/RemoteViews;
    .locals 11

    .line 49
    invoke-static {p0}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    .line 50
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->widgetId(Landroid/content/Context;)I

    move-result v1

    .line 51
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 52
    const-string v3, "segments"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 53
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 54
    sget-object v4, Lee/klarulor/allowance/Widget;->shapes:[I

    invoke-static {p0}, Lee/klarulor/allowance/Widget;->shape(Landroid/content/Context;)I

    move-result v5

    aget v4, v4, v5

    .line 55
    new-instance v5, Landroid/widget/RemoteViews;

    if-eqz v2, :cond_0

    const v6, 0x7f040009

    goto :goto_0

    :cond_0
    const v6, 0x7f040008

    :goto_0
    invoke-direct {v5, v3, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const/4 v6, 0x0

    if-nez v4, :cond_1

    const/4 v7, 0x4

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    const v8, 0x7f030004

    .line 56
    invoke-virtual {v5, v8, v7}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 57
    invoke-static {p0, v5, v4, p1, p2}, Lee/klarulor/allowance/WidgetBackground;->paint(Landroid/content/Context;Landroid/widget/RemoteViews;IFF)V

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    const/16 v7, 0x8

    if-lez p1, :cond_2

    const/high16 p1, 0x428c0000    # 70.0f

    cmpg-float p1, p2, p1

    if-gez p1, :cond_2

    move p1, v7

    goto :goto_2

    :cond_2
    move p1, v6

    :goto_2
    const p2, 0x7f030016

    .line 58
    invoke-virtual {v5, p2, p1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 59
    const-string p1, "profile_compare"

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const p2, 0x7f03000d

    invoke-virtual {v5, p2, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const/4 p1, 0x1

    if-eqz v4, :cond_3

    move v8, p1

    goto :goto_3

    :cond_3
    move v8, v6

    .line 60
    :goto_3
    invoke-static {p0, v8}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result v8

    invoke-virtual {v5, p2, v8}, Landroid/widget/RemoteViews;->setTextColor(II)V

    if-eqz v4, :cond_4

    move p2, p1

    goto :goto_4

    :cond_4
    move p2, v6

    .line 61
    :goto_4
    invoke-static {p0, p2}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result p2

    const v8, 0x7f03000a

    invoke-virtual {v5, v8, p2}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 62
    new-instance p2, Landroid/content/Intent;

    const-class v9, Lee/klarulor/allowance/Widget;

    invoke-direct {p2, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v9, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {p2, v9}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 63
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "codexlimitwidget://refresh/"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {p2, v9}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p2

    .line 64
    const-string v9, "appWidgetId"

    invoke-virtual {p2, v9, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p2

    const/high16 v9, 0xc000000

    .line 65
    invoke-static {p0, v1, p2, v9}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p2

    const v9, 0x7f03000b

    .line 67
    invoke-virtual {v5, v9, p2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 68
    invoke-virtual {v5, v8, p2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 69
    const-string p2, "refresh_now"

    invoke-static {v0, p2}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v5, v8, p2}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 71
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 72
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_11

    .line 75
    const-string v1, "profile_compare_empty"

    invoke-static {v0, v1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v8, 0x7f030015

    invoke-virtual {v5, v8, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    if-eqz v4, :cond_5

    move v1, p1

    goto :goto_6

    :cond_5
    move v1, v6

    .line 76
    :goto_6
    invoke-static {p0, v1}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result v1

    invoke-virtual {v5, v8, v1}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 77
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    move v1, v6

    goto :goto_7

    :cond_6
    move v1, v7

    :goto_7
    invoke-virtual {v5, v8, v1}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    if-eqz v2, :cond_a

    const v1, 0x7f030010

    .line 79
    invoke-virtual {v5, v1}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v2, 0x7f030011

    .line 80
    invoke-virtual {v5, v2}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    .line 81
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_7

    goto/16 :goto_10

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lee/klarulor/allowance/ComparisonWidget$Sample;

    if-eqz v4, :cond_8

    move v0, p1

    goto :goto_9

    :cond_8
    move v0, v6

    .line 82
    :goto_9
    invoke-static {p0, v0}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result v0

    invoke-static {v3, p2, v6, p1, v0}, Lee/klarulor/allowance/ComparisonWidget;->item(Ljava/lang/String;Lee/klarulor/allowance/ComparisonWidget$Sample;ZZI)Landroid/widget/RemoteViews;

    move-result-object v0

    invoke-virtual {v5, v1, v0}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    if-eqz v4, :cond_9

    move v0, p1

    goto :goto_a

    :cond_9
    move v0, v6

    .line 83
    :goto_a
    invoke-static {p0, v0}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result v0

    invoke-static {v3, p2, p1, p1, v0}, Lee/klarulor/allowance/ComparisonWidget;->item(Ljava/lang/String;Lee/klarulor/allowance/ComparisonWidget$Sample;ZZI)Landroid/widget/RemoteViews;

    move-result-object p2

    invoke-virtual {v5, v2, p2}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    goto :goto_8

    .line 86
    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz v4, :cond_b

    move v2, p1

    goto :goto_b

    :cond_b
    move v2, v6

    .line 87
    :goto_b
    invoke-static {p0, v2}, Lee/klarulor/allowance/ComparisonWidget;->contextInk(Landroid/content/Context;Z)I

    move-result p0

    .line 88
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e

    .line 89
    const-string v2, "five_hours"

    invoke-static {v0, v2}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, p0}, Lee/klarulor/allowance/ComparisonWidget;->heading(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_d

    .line 91
    const-string v2, "week"

    invoke-static {v0, v2}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, p0}, Lee/klarulor/allowance/ComparisonWidget;->heading(Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/RemoteViews;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 92
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-nez p2, :cond_c

    goto :goto_e

    :cond_c
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lee/klarulor/allowance/ComparisonWidget$Sample;

    invoke-static {v3, p2, p1, v6, p0}, Lee/klarulor/allowance/ComparisonWidget;->item(Ljava/lang/String;Lee/klarulor/allowance/ComparisonWidget$Sample;ZZI)Landroid/widget/RemoteViews;

    move-result-object p2

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 90
    :cond_d
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lee/klarulor/allowance/ComparisonWidget$Sample;

    invoke-static {v3, v4, v6, v6, p0}, Lee/klarulor/allowance/ComparisonWidget;->item(Ljava/lang/String;Lee/klarulor/allowance/ComparisonWidget$Sample;ZZI)Landroid/widget/RemoteViews;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 94
    :cond_e
    :goto_e
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x1f

    const p2, 0x7f03000e

    const v8, 0x7f03000f

    if-lt p0, p1, :cond_f

    .line 95
    invoke-virtual {v5, p2, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 96
    invoke-virtual {v5, v8, v7}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 97
    invoke-static {v5, v1}, Lee/klarulor/allowance/ComparisonWidget$NewCollections;->apply(Landroid/widget/RemoteViews;Ljava/util/List;)V

    goto :goto_10

    .line 99
    :cond_f
    invoke-virtual {v5, p2, v7}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 100
    invoke-virtual {v5, v8, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 101
    invoke-virtual {v5, v8}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    .line 102
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_f
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result p0

    if-nez p0, :cond_10

    :goto_10
    return-object v5

    :cond_10
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/RemoteViews;

    invoke-virtual {v5, v8, p0}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    goto :goto_f

    .line 72
    :cond_11
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 73
    new-instance v9, Lee/klarulor/allowance/ComparisonWidget$Sample;

    invoke-static {v0, v8}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {p0, v8}, Lee/klarulor/allowance/Profiles;->forProfile(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;

    move-result-object v8

    invoke-static {v8}, Lee/klarulor/allowance/Data;->load(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-direct {v9, v10, v8}, Lee/klarulor/allowance/ComparisonWidget$Sample;-><init>(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-interface {p2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5
.end method
