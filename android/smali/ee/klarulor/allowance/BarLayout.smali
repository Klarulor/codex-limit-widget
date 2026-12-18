.class final Lee/klarulor/allowance/BarLayout;
.super Ljava/lang/Object;
.source "BarLayout.java"


# static fields
.field static final AUTO:I = 0x0

.field static final PREFERENCE:Ljava/lang/String; = "bar_layout"

.field static final SIDE_BY_SIDE:I = 0x1

.field static final STACKED:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choose(IFFI)I
    .locals 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const/high16 p0, 0x43340000    # 180.0f

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_0

    const/high16 p0, 0x42f00000    # 120.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_0

    :cond_0
    const/4 p0, 0x6

    :goto_0
    return p0

    :cond_1
    const/4 v1, 0x2

    if-ne p0, v1, :cond_6

    const/high16 p0, 0x425c0000    # 55.0f

    cmpl-float p0, p2, p0

    if-gez p0, :cond_2

    const/4 p0, 0x7

    return p0

    :cond_2
    const/high16 p0, 0x42d00000    # 104.0f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_3

    return v0

    :cond_3
    const/high16 p0, 0x431b0000    # 155.0f

    cmpl-float p0, p1, p0

    if-gez p0, :cond_4

    return v1

    :cond_4
    const/high16 p0, 0x43380000    # 184.0f

    cmpl-float p0, p2, p0

    if-ltz p0, :cond_5

    const/4 p0, 0x5

    goto :goto_1

    :cond_5
    const/4 p0, 0x3

    :goto_1
    return p0

    :cond_6
    return p3
.end method
