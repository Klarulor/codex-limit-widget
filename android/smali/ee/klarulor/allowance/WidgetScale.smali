.class final Lee/klarulor/allowance/WidgetScale;
.super Ljava/lang/Object;
.source "WidgetScale.java"


# static fields
.field static final DEFAULT_MAX:I = 0xd2

.field static final DEFAULT_MIN:I = 0x64

.field private static final HEIGHT:[F

.field static final HIGH:I = 0xe6

.field static final LOW:I = 0x4b

.field private static final WIDTH:[F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 6
    const/16 v0, 0x8

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    sput-object v1, Lee/klarulor/allowance/WidgetScale;->WIDTH:[F

    .line 7
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    sput-object v0, Lee/klarulor/allowance/WidgetScale;->HEIGHT:[F

    return-void

    :array_0
    .array-data 4
        0x42800000    # 64.0f
        0x43110000    # 145.0f
        0x43110000    # 145.0f
        0x43430000    # 195.0f
        0x43898000    # 275.0f
        0x43480000    # 200.0f
        0x43200000    # 160.0f
        0x42c80000    # 100.0f
    .end array-data

    :array_1
    .array-data 4
        0x42800000    # 64.0f
        0x429c0000    # 78.0f
        0x431e0000    # 158.0f
        0x430f0000    # 143.0f
        0x43110000    # 145.0f
        0x43570000    # 215.0f
        0x42400000    # 48.0f
        0x42300000    # 44.0f
    .end array-data
.end method

.method constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static factor(IFFII)F
    .locals 2

    .line 9
    const/16 v0, 0xe6

    invoke-static {v0, p4}, Ljava/lang/Math;->min(II)I

    move-result p4

    const/16 v0, 0x4b

    invoke-static {v0, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    .line 10
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    .line 11
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-lez v1, :cond_0

    cmpg-float v0, p2, v0

    if-lez v0, :cond_0

    .line 12
    sget-object v0, Lee/klarulor/allowance/WidgetScale;->WIDTH:[F

    aget v0, v0, p0

    div-float/2addr p1, v0

    sget-object v0, Lee/klarulor/allowance/WidgetScale;->HEIGHT:[F

    aget p0, v0, p0

    div-float/2addr p2, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 13
    int-to-float p1, p3

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    int-to-float p3, p4

    div-float/2addr p3, p2

    const p2, 0x3f947ae1    # 1.16f

    mul-float/2addr p2, p0

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 15
    const p2, 0x3fa3d70a    # 1.28f

    mul-float/2addr p0, p2

    const p2, 0x3f2e147b    # 0.68f

    invoke-static {p2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    .line 11
    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method
