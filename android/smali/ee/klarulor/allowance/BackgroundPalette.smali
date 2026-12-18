.class final Lee/klarulor/allowance/BackgroundPalette;
.super Ljava/lang/Object;
.source "BackgroundPalette.java"


# static fields
.field static final COLOR:Ljava/lang/String; = "widget_bg_color"

.field static final DEFAULT_OPACITY:I = 0x5a

.field static final OPACITY:Ljava/lang/String; = "widget_bg_opacity"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static argb(II)I
    .locals 1

    .line 15
    invoke-static {p1}, Lee/klarulor/allowance/BackgroundPalette;->limit(I)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr p1, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static channel(D)D
    .locals 2

    const-wide v0, 0x406fe00000000000L    # 255.0

    div-double/2addr p0, v0

    const-wide v0, 0x3fa4b5dcc63f1412L    # 0.04045

    cmpg-double v0, p0, v0

    if-gtz v0, :cond_0

    const-wide v0, 0x4029d70a3d70a3d7L    # 12.92

    div-double/2addr p0, v0

    goto :goto_0

    :cond_0
    const-wide v0, 0x3fac28f5c28f5c29L    # 0.055

    add-double/2addr p0, v0

    const-wide v0, 0x3ff0e147ae147ae1L    # 1.055

    div-double/2addr p0, v0

    const-wide v0, 0x4003333333333333L    # 2.4

    .line 31
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    :goto_0
    return-wide p0
.end method

.method static hex(I)Ljava/lang/String;
    .locals 2

    .line 19
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const v1, 0xffffff

    and-int/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "#%06X"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static lightInk(III)Z
    .locals 10

    .line 35
    invoke-static {p1}, Lee/klarulor/allowance/BackgroundPalette;->limit(I)I

    move-result p1

    int-to-double v0, p1

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    shr-int/lit8 p1, p0, 0x10

    and-int/lit16 p1, p1, 0xff

    int-to-double v2, p1

    mul-double/2addr v2, v0

    shr-int/lit8 p1, p2, 0x10

    and-int/lit16 p1, p1, 0xff

    int-to-double v4, p1

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v6, v0

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    shr-int/lit8 p1, p0, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-double v4, p1

    mul-double/2addr v4, v0

    shr-int/lit8 p1, p2, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-double v8, p1

    mul-double/2addr v8, v6

    add-double/2addr v4, v8

    and-int/lit16 p0, p0, 0xff

    int-to-double p0, p0

    mul-double/2addr p0, v0

    and-int/lit16 p2, p2, 0xff

    int-to-double v0, p2

    mul-double/2addr v0, v6

    add-double/2addr p0, v0

    const-wide v0, 0x3fcb367a0f9096bcL    # 0.2126

    .line 39
    invoke-static {v2, v3}, Lee/klarulor/allowance/BackgroundPalette;->channel(D)D

    move-result-wide v2

    mul-double/2addr v2, v0

    const-wide v0, 0x3fe6e2eb1c432ca5L    # 0.7152

    invoke-static {v4, v5}, Lee/klarulor/allowance/BackgroundPalette;->channel(D)D

    move-result-wide v4

    mul-double/2addr v4, v0

    add-double/2addr v2, v4

    const-wide v0, 0x3fb27bb2fec56d5dL    # 0.0722

    invoke-static {p0, p1}, Lee/klarulor/allowance/BackgroundPalette;->channel(D)D

    move-result-wide p0

    mul-double/2addr p0, v0

    add-double/2addr v2, p0

    const-wide p0, 0x3fc6e978d4fdf3b6L    # 0.179

    cmpg-double p0, v2, p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static limit(I)I
    .locals 1

    const/4 v0, 0x0

    .line 12
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0
.end method

.method static parse(Ljava/lang/String;)Ljava/lang/Integer;
    .locals 1

    .line 23
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 24
    const-string v0, "#"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 25
    :cond_0
    const-string v0, "[0-9A-Fa-f]{6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p0, 0x0

    return-object p0

    :cond_1
    const/16 v0, 0x10

    .line 26
    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0

    const/high16 v0, -0x1000000

    or-int/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
