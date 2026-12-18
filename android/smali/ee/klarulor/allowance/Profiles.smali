.class final Lee/klarulor/allowance/Profiles;
.super Ljava/lang/Object;
.source "Profiles.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lee/klarulor/allowance/Profiles$Scope;
    }
.end annotation


# static fields
.field static final ACTION_NEXT:Ljava/lang/String; = "ee.klarulor.allowance.PROFILE_NEXT"

.field static final ACTION_REFRESH:Ljava/lang/String; = "ee.klarulor.allowance.WIDGET_REFRESH"

.field static final CYCLE:Ljava/lang/String; = "cycle"

.field static final DEFAULT:Ljava/lang/String; = "default"

.field static final FOLLOW:Ljava/lang/String; = "follow"

.field static final ID:Ljava/lang/String; = "appWidgetId"

.field static final NONE:Ljava/lang/String; = "none"

.field static final PIN:Ljava/lang/String; = "pin:"

.field static final SEGMENTS:Ljava/lang/String; = "segments"

.field static final STACK:Ljava/lang/String; = "stack"

.field private static volatile nextSlot:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static active(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 103
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "active"

    const-string v2, "default"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move-object v2, v0

    :cond_0
    return-object v2
.end method

.method static allowed(Landroid/content/Context;)Z
    .locals 1

    .line 120
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static anySource(Landroid/content/Context;)Z
    .locals 5

    .line 375
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->visible(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, v1, v2}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {v3}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x1

    return p0
.end method

.method private static app(Landroid/content/Context;)Landroid/content/Context;
    .locals 1

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method private static binding(Landroid/content/Context;)Lee/klarulor/allowance/Profiles$Scope;
    .locals 1

    .line 53
    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-nez v0, :cond_0

    goto :goto_1

    .line 54
    :cond_0
    instance-of v0, p0, Lee/klarulor/allowance/Profiles$Scope;

    if-eqz v0, :cond_1

    check-cast p0, Lee/klarulor/allowance/Profiles$Scope;

    return-object p0

    .line 55
    :cond_1
    move-object v0, p0

    check-cast v0, Landroid/content/ContextWrapper;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_3

    if-ne v0, p0, :cond_2

    goto :goto_1

    :cond_2
    move-object p0, v0

    goto :goto_0

    :cond_3
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method static codexRoot(Landroid/content/Context;)Ljava/io/File;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 138
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    return-object p0

    .line 139
    :cond_0
    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->validId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->allowed(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 140
    invoke-static {p0, v0}, Lee/klarulor/allowance/Profiles;->profileParent(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    .line 141
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 142
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Could not open private Codex folder"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    return-object p0

    .line 139
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Unknown Codex profile"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static comparison(Ljava/lang/String;)Z
    .locals 1

    .line 255
    const-string v0, "stack"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "segments"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static declared-synchronized comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 265
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 266
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 268
    :try_start_1
    new-instance v3, Lorg/json/JSONArray;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "compare_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v4, "[]"

    invoke-interface {p0, p1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v3, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 269
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lt p0, p1, :cond_0

    goto :goto_1

    .line 270
    :cond_0
    invoke-virtual {v3, p0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 274
    :catch_0
    :goto_1
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static comparisonWidget(Landroid/content/Context;)Z
    .locals 1

    .line 262
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->widgetId(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0, v0}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static declared-synchronized create(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 166
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 167
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "-"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 168
    invoke-virtual {v1, v2, p1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->write(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 170
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static decorate(Landroid/content/Context;Landroid/widget/RemoteViews;Z)V
    .locals 11

    .line 332
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->binding(Landroid/content/Context;)Lee/klarulor/allowance/Profiles$Scope;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    .line 333
    :cond_0
    iget v0, v0, Lee/klarulor/allowance/Profiles$Scope;->widget:I

    .line 334
    :goto_0
    invoke-static {p0, v0}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v2

    .line 335
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 336
    invoke-static {p0}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 337
    invoke-static {v4, v3}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 338
    const-string v6, "default"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v6, "cycle"

    if-eqz v3, :cond_1

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    const/4 v7, 0x1

    if-gt v3, v7, :cond_1

    const-string v3, "follow"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    .line 340
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "  \u21c4"

    goto :goto_1

    :cond_2
    const-string v7, ""

    :goto_1
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v7, 0x7f03000d

    invoke-virtual {p1, v7, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 341
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "5h \u00b7 "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v7, 0x7f030001

    invoke-virtual {p1, v7, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 344
    :goto_2
    new-instance v3, Landroid/content/Intent;

    const-class v7, Lee/klarulor/allowance/Main;

    invoke-direct {v3, p0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v7, 0xc000000

    .line 345
    invoke-static {p0, v1, v3, v7}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 346
    new-instance v3, Landroid/content/Intent;

    const-class v8, Lee/klarulor/allowance/Widget;

    invoke-direct {v3, p0, v8}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v8, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {v3, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const-string v8, "appWidgetId"

    invoke-virtual {v3, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v3

    .line 347
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "codexlimitwidget://refresh/"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v3

    .line 348
    invoke-static {p0, v0, v3, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    if-eqz p2, :cond_3

    .line 349
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_3

    move-object v1, v3

    .line 350
    :cond_3
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    .line 351
    new-instance v1, Landroid/content/Intent;

    const-class v9, Lee/klarulor/allowance/Widget;

    invoke-direct {v1, p0, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v9, "ee.klarulor.allowance.PROFILE_NEXT"

    invoke-virtual {v1, v9}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 352
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "codexlimitwidget://next/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object v1

    .line 353
    invoke-static {p0, v0, v1, v7}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    :cond_4
    const p0, 0x7f03000b

    .line 355
    invoke-virtual {p1, p0, v1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 356
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "profile_tap_next"

    invoke-static {v4, v1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_5
    invoke-virtual {p1, p0, v5}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    if-nez p2, :cond_6

    .line 358
    const-string p0, "refresh_now"

    invoke-static {v4, p0}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const p2, 0x7f03000a

    invoke-virtual {p1, p2, p0}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 359
    invoke-virtual {p1, p2, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    :cond_6
    return-void
.end method

.method private static erase(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->exists(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 183
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    sget-object v1, Ljava/nio/file/LinkOption;->NOFOLLOW_LINKS:Ljava/nio/file/LinkOption;

    filled-new-array {v1}, [Ljava/nio/file/LinkOption;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/nio/file/Files;->isDirectory(Ljava/nio/file/Path;[Ljava/nio/file/LinkOption;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 184
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 186
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, v1, :cond_1

    goto :goto_1

    :cond_1
    aget-object v3, v0, v2

    invoke-static {v3}, Lee/klarulor/allowance/Profiles;->erase(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 185
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Could not read local profile folder"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_3
    :goto_1
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->deleteIfExists(Ljava/nio/file/Path;)Z

    return-void
.end method

.method static forProfile(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Context;
    .locals 2

    .line 288
    new-instance v0, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "none"

    :goto_0
    const/4 p0, 0x0

    invoke-direct {v0, v1, p1, p0}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-object v0
.end method

.method static forRefresh(Landroid/content/Context;Landroid/content/Intent;)Landroid/content/Context;
    .locals 3

    .line 296
    const-string v0, "appWidgetId"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_0

    .line 297
    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->scopedApp(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 298
    :cond_0
    invoke-static {p0, v2}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v2}, Lee/klarulor/allowance/Profiles;->forWidget(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_1
    new-instance p1, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "none"

    invoke-direct {p1, p0, v0, v1}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    move-object p0, p1

    :goto_0
    return-object p0
.end method

.method static forWidget(Landroid/content/Context;I)Landroid/content/Context;
    .locals 2

    .line 292
    new-instance v0, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->widgetProfile(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-object v0
.end method

.method static declared-synchronized handleCycle(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 9

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 302
    :try_start_0
    const-string v1, "appWidgetId"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 303
    const-string v3, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 304
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    .line 306
    :try_start_1
    new-instance p1, Landroid/os/PersistableBundle;

    invoke-direct {p1}, Landroid/os/PersistableBundle;-><init>()V

    .line 307
    const-string v2, "compare_widget"

    invoke-virtual {p1, v2, v1}, Landroid/os/PersistableBundle;->putInt(Ljava/lang/String;I)V

    .line 308
    const-class v1, Landroid/app/job/JobScheduler;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/job/JobScheduler;

    if-eqz v1, :cond_0

    .line 309
    new-instance v2, Landroid/app/job/JobInfo$Builder;

    new-instance v3, Landroid/content/ComponentName;

    const-class v5, Lee/klarulor/allowance/RefreshJob;

    invoke-direct {v3, p0, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 p0, 0x141

    invoke-direct {v2, p0, v3}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    const-wide/16 v5, 0x0

    .line 310
    invoke-virtual {v2, v5, v6}, Landroid/app/job/JobInfo$Builder;->setOverrideDeadline(J)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/app/job/JobInfo$Builder;->setExtras(Landroid/os/PersistableBundle;)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object p0

    .line 309
    invoke-virtual {v1, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 312
    :catch_0
    :cond_0
    monitor-exit v0

    return v4

    .line 314
    :cond_1
    :try_start_2
    const-string v1, "ee.klarulor.allowance.PROFILE_NEXT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v1, :cond_2

    monitor-exit v0

    return v2

    .line 315
    :cond_2
    :try_start_3
    const-string v1, "appWidgetId"

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 316
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "cycle"

    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_0

    .line 317
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 318
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->widgetProfile(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 319
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "shown_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/2addr v5, v4

    .line 320
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    rem-int/2addr v5, v8

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 319
    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 320
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 321
    :cond_4
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 322
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    .line 324
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->forWidget(Landroid/content/Context;I)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 325
    const-string p0, "ee.klarulor.allowance.WIDGET_REFRESH"

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 326
    monitor-exit v0

    return v2

    .line 328
    :cond_5
    monitor-exit v0

    return v4

    .line 316
    :cond_6
    :goto_0
    monitor-exit v0

    return v4

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method static declared-synchronized list(Landroid/content/Context;)Ljava/util/LinkedHashMap;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 80
    :try_start_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 81
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 82
    const-string v2, "default"

    const-string v3, "default_name"

    const-string v4, ""

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 84
    :try_start_1
    new-instance v2, Lorg/json/JSONArray;

    const-string v3, "profiles"

    const-string v4, "[]"

    invoke-interface {p0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p0, 0x0

    .line 85
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lt p0, v3, :cond_0

    goto :goto_2

    .line 86
    :cond_0
    invoke-virtual {v2, p0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 88
    :cond_1
    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 89
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 90
    invoke-static {v4}, Lee/klarulor/allowance/Profiles;->validId(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v1, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :goto_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 93
    :catch_0
    :goto_2
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static mode(Landroid/content/Context;I)Ljava/lang/String;
    .locals 2

    .line 224
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mode_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "follow"

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 97
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    .line 98
    const-string p1, "profile_none"

    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 99
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "profile_personal"

    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    return-object p1
.end method

.method private static ownsWidget(Landroid/content/Context;I)Z
    .locals 4

    .line 219
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->widgetIds(Landroid/content/Context;)[I

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-lt v2, v0, :cond_0

    return v1

    :cond_0
    aget v3, p0, v2

    if-ne v3, p1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method static profile(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 108
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->binding(Landroid/content/Context;)Lee/klarulor/allowance/Profiles$Scope;

    move-result-object v0

    if-nez v0, :cond_0

    .line 109
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lee/klarulor/allowance/Profiles$Scope;->profile:Ljava/lang/String;

    :goto_0
    return-object p0
.end method

.method private static profileParent(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 133
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "codex-profiles"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method static refreshForJob(Landroid/content/Context;Landroid/app/job/JobParameters;)V
    .locals 2

    .line 380
    invoke-virtual {p1}, Landroid/app/job/JobParameters;->getExtras()Landroid/os/PersistableBundle;

    move-result-object p1

    const-string v0, "compare_widget"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-eqz p1, :cond_1

    .line 381
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    if-nez p1, :cond_2

    .line 382
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->visible(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p1

    :goto_0
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->refreshList(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method private static refreshList(Landroid/content/Context;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 388
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 389
    :cond_0
    sget v0, Lee/klarulor/allowance/Profiles;->nextSlot:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    .line 390
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    const-wide/16 v3, 0x7530

    add-long/2addr v1, v3

    const/4 v3, 0x0

    move v4, v3

    .line 391
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v5

    if-nez v5, :cond_4

    .line 392
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    cmp-long v5, v5, v1

    if-ltz v5, :cond_1

    goto :goto_2

    .line 393
    :cond_1
    new-instance v5, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v6

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v5, v6, v7, v3}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    add-int/lit8 v0, v0, 0x1

    .line 394
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    rem-int/2addr v0, v6

    .line 395
    invoke-static {v5}, Lee/klarulor/allowance/Profiles;->allowed(Landroid/content/Context;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v5}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    .line 396
    :cond_2
    :try_start_0
    invoke-static {v5}, Lee/klarulor/allowance/RefreshJob;->refresh(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 399
    :cond_4
    :goto_2
    sput v0, Lee/klarulor/allowance/Profiles;->nextSlot:I

    return-void
.end method

.method static refreshVisible(Landroid/content/Context;)V
    .locals 1

    .line 385
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->visible(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lee/klarulor/allowance/Profiles;->refreshList(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method private static registry(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 68
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-string v0, "codex_profiles_v1"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized remove(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 192
    :try_start_0
    invoke-static {p1}, Lee/klarulor/allowance/Profiles;->validId(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    monitor-exit v0

    return v2

    .line 193
    :cond_0
    :try_start_1
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 194
    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    sget-object v3, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v3, :cond_1

    goto/16 :goto_1

    .line 196
    :cond_1
    :try_start_2
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->profileParent(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3}, Lee/klarulor/allowance/Profiles;->erase(Ljava/io/File;)V

    .line 197
    new-instance v3, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5, p1, v2}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    .line 198
    invoke-static {v3}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 199
    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->write(Landroid/content/Context;Ljava/util/Map;)V

    .line 201
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 202
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 203
    const-string v5, "active"

    const-string v6, "default"

    invoke-interface {v1, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const-string v5, "active"

    const-string v6, "default"

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 204
    :cond_2
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->widgetIds(Landroid/content/Context;)[I

    move-result-object v5

    array-length v6, v5

    move v7, v2

    :goto_0
    if-lt v7, v6, :cond_3

    .line 208
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 210
    :try_start_3
    sget-object p0, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 209
    monitor-exit v0

    return v4

    .line 204
    :cond_3
    :try_start_4
    aget v8, v5, v7

    .line 205
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "pin:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {p0, v8}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "mode_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, "none"

    invoke-interface {v3, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 206
    :cond_4
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "shown_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v10, ""

    invoke-interface {v1, v9, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "shown_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v3, v8}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 198
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not clear local profile storage"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception p0

    .line 210
    :try_start_5
    sget-object p1, Lee/klarulor/allowance/LocalCodex;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 194
    :cond_7
    :goto_1
    monitor-exit v0

    return v2

    :catchall_1
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static removeWidgets(Landroid/content/Context;[I)V
    .locals 6

    .line 235
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 236
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-lt v1, v0, :cond_0

    .line 237
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 236
    :cond_0
    aget v2, p1, v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mode_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "shown_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "compare_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method static declared-synchronized rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 174
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 175
    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 176
    :cond_0
    :try_start_1
    invoke-virtual {v1, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    invoke-static {p0, v1}, Lee/klarulor/allowance/Profiles;->write(Landroid/content/Context;Ljava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 178
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized saveSnapshot(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 129
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->allowed(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "snapshot"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static scopedApp(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 117
    new-instance v0, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    invoke-direct {v0, v1, p0, v2}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-object v0
.end method

.method static screen(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 113
    new-instance v0, Lee/klarulor/allowance/Profiles$Scope;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lee/klarulor/allowance/Profiles$Scope;-><init>(Landroid/content/Context;Ljava/lang/String;I)V

    return-object v0
.end method

.method static declared-synchronized setActive(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 160
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    const/4 p0, 0x0

    return p0

    .line 161
    :cond_0
    :try_start_1
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "active"

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 162
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized setComparison(Landroid/content/Context;ILjava/lang/String;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 278
    :try_start_0
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p2}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 279
    :cond_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 280
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    .line 281
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1
    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_3

    .line 282
    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p3, :cond_2

    monitor-exit v0

    return-void

    .line 283
    :cond_2
    :try_start_1
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "mode_"

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p0, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 284
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "compare_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3, v2}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p3}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p0, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "shown_"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 285
    monitor-exit v0

    return-void

    .line 281
    :cond_3
    :try_start_2
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 278
    :cond_4
    :goto_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static declared-synchronized setMode(Landroid/content/Context;ILjava/lang/String;)V
    .locals 3

    const-class v0, Lee/klarulor/allowance/Profiles;

    monitor-enter v0

    .line 228
    :try_start_0
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->ownsWidget(Landroid/content/Context;I)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    .line 229
    :cond_0
    :try_start_1
    const-string v1, "follow"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "cycle"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "none"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 230
    const-string v1, "pin:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p2, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_2

    :cond_1
    monitor-exit v0

    return-void

    .line 231
    :cond_2
    :try_start_2
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mode_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "shown_"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 232
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 3

    .line 123
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 124
    const-string v1, "default"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "limits"

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "codex_source_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 125
    :goto_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->app(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static validId(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 77
    const-string v0, "[a-f0-9]{32}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static visible(Landroid/content/Context;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 364
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 365
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->widgetIds(Landroid/content/Context;)[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-lt v3, v2, :cond_1

    .line 369
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 370
    :cond_0
    const-string p0, "none"

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z

    .line 371
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    .line 365
    :cond_1
    aget v4, v1, v3

    .line 366
    invoke-static {p0, v4}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {p0, v4}, Lee/klarulor/allowance/Profiles;->comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 367
    :cond_2
    invoke-static {p0, v4}, Lee/klarulor/allowance/Profiles;->widgetProfile(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method static widgetId(Landroid/content/Context;)I
    .locals 0

    .line 258
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->binding(Landroid/content/Context;)Lee/klarulor/allowance/Profiles$Scope;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 259
    :cond_0
    iget p0, p0, Lee/klarulor/allowance/Profiles$Scope;->widget:I

    :goto_0
    return p0
.end method

.method static widgetIds(Landroid/content/Context;)[I
    .locals 3

    .line 214
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    .line 215
    new-array p0, p0, [I

    goto :goto_0

    :cond_0
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lee/klarulor/allowance/Widget;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method static widgetProfile(Landroid/content/Context;I)Ljava/lang/String;
    .locals 4

    .line 241
    invoke-static {p0, p1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 242
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    .line 243
    const-string v2, "pin:"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "none"

    if-eqz v2, :cond_1

    const/4 p0, 0x4

    .line 244
    invoke-virtual {v0, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 245
    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    move-object v3, p0

    :cond_0
    return-object v3

    .line 247
    :cond_1
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v3

    .line 248
    :cond_2
    const-string v2, "cycle"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 249
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "shown_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, ""

    invoke-interface {v0, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 250
    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-object p1

    .line 252
    :cond_3
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->active(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static write(Landroid/content/Context;Ljava/util/Map;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 148
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 149
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "default"

    if-nez v2, :cond_0

    .line 155
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->registry(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "profiles"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 156
    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "default_name"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    .line 149
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 150
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 152
    :cond_1
    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "id"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "name"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 153
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method
