.class final Lee/klarulor/allowance/WidgetBackground;
.super Ljava/lang/Object;
.source "WidgetBackground.java"


# static fields
.field private static final BACKGROUND:I = 0x7f030004

.field static final CARD:I = 0x7f010000

.field private static final DETAILS:[I

.field private static final LABELS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0x7f03000d

    const v1, 0x7f030007

    const v2, 0x7f030001

    .line 14
    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/WidgetBackground;->LABELS:[I

    const v0, 0x7f030009

    const v1, 0x7f03000c

    const v2, 0x7f030003

    const v3, 0x7f030005

    .line 15
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/WidgetBackground;->DETAILS:[I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static paint(Landroid/content/Context;Landroid/widget/RemoteViews;IFF)V
    .locals 11

    .line 24
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 25
    const-string v1, "widget_bg_opacity"

    const/16 v2, 0x5a

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lee/klarulor/allowance/BackgroundPalette;->limit(I)I

    move-result v1

    .line 26
    const-string v2, "widget_bg_color"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p2, :cond_0

    if-eqz v1, :cond_0

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    const/high16 v6, 0x7f010000

    .line 27
    invoke-virtual {p0, v6}, Landroid/content/Context;->getColor(I)I

    move-result v6

    if-eqz v5, :cond_1

    .line 28
    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    if-eqz p2, :cond_3

    .line 30
    invoke-virtual {p0, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 31
    invoke-static {v0, v1}, Lee/klarulor/allowance/BackgroundPalette;->argb(II)I

    move-result v2

    ushr-int/lit8 v2, v2, 0x18

    if-eqz v5, :cond_2

    const/high16 v7, -0x1000000

    or-int/2addr v7, v0

    .line 32
    invoke-virtual {p2, v7}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    .line 33
    :cond_2
    invoke-virtual {p2, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 34
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 35
    invoke-static {p3}, Lee/klarulor/allowance/WidgetBackground;->safeSize(F)F

    move-result p3

    mul-float/2addr p3, v2

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {v4, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 36
    invoke-static {p4}, Lee/klarulor/allowance/WidgetBackground;->safeSize(F)F

    move-result p4

    mul-float/2addr p4, v2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-static {v4, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 37
    invoke-static {p3, p4}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    const/high16 v7, 0x43100000    # 144.0f

    div-float/2addr v7, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v7}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v7, p3

    mul-float v8, v7, v2

    .line 38
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v4, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v9, p4

    mul-float/2addr v2, v9

    .line 39
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 40
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 41
    invoke-virtual {v4, v3}, Landroid/graphics/Bitmap;->setDensity(I)V

    .line 42
    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v8, v8

    div-float/2addr v8, v7

    int-to-float v2, v2

    div-float/2addr v2, v9

    .line 43
    invoke-virtual {v10, v8, v2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 44
    invoke-virtual {p2, v3, v3, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 45
    invoke-virtual {p2, v10}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    const p2, 0x7f030004

    .line 46
    invoke-virtual {p1, p2, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 50
    :cond_3
    invoke-static {v0, v1, v6}, Lee/klarulor/allowance/BackgroundPalette;->lightInk(III)Z

    move-result p2

    if-eqz v5, :cond_5

    if-eqz p2, :cond_4

    const p2, -0x70501

    goto :goto_2

    :cond_4
    const p2, -0xece8e0

    goto :goto_2

    :cond_5
    const p2, 0x7f010001

    .line 51
    invoke-virtual {p0, p2}, Landroid/content/Context;->getColor(I)I

    move-result p2

    :goto_2
    if-eqz v5, :cond_6

    move p3, p2

    goto :goto_3

    :cond_6
    const p3, 0x7f010003

    .line 52
    invoke-virtual {p0, p3}, Landroid/content/Context;->getColor(I)I

    move-result p3

    :goto_3
    if-eqz v5, :cond_7

    move p4, p2

    goto :goto_4

    :cond_7
    const p4, 0x7f010002

    .line 53
    invoke-virtual {p0, p4}, Landroid/content/Context;->getColor(I)I

    move-result p4

    :goto_4
    if-eqz v5, :cond_8

    move p0, p2

    goto :goto_5

    :cond_8
    const v0, 0x7f010005

    .line 54
    invoke-virtual {p0, v0}, Landroid/content/Context;->getColor(I)I

    move-result p0

    .line 55
    :goto_5
    sget-object v0, Lee/klarulor/allowance/WidgetBackground;->LABELS:[I

    array-length v1, v0

    move v2, v3

    :goto_6
    if-lt v2, v1, :cond_a

    .line 56
    sget-object v4, Lee/klarulor/allowance/WidgetBackground;->DETAILS:[I

    array-length v5, v4

    :goto_7
    if-lt v3, v5, :cond_9

    const p2, 0x7f030002

    .line 57
    invoke-virtual {p1, p2, p4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    const p2, 0x7f03000a

    .line 58
    invoke-virtual {p1, p2, p4}, Landroid/widget/RemoteViews;->setTextColor(II)V

    const p2, 0x7f030008

    .line 59
    invoke-virtual {p1, p2, p0}, Landroid/widget/RemoteViews;->setTextColor(II)V

    return-void

    .line 56
    :cond_9
    aget p2, v4, v3

    invoke-virtual {p1, p2, p3}, Landroid/widget/RemoteViews;->setTextColor(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    .line 55
    :cond_a
    aget v4, v0, v2

    invoke-virtual {p1, v4, p2}, Landroid/widget/RemoteViews;->setTextColor(II)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6
.end method

.method private static safeSize(F)F
    .locals 1

    .line 20
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x44200000    # 640.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    goto :goto_1

    :cond_1
    :goto_0
    const/high16 p0, 0x42f00000    # 120.0f

    :goto_1
    return p0
.end method
