.class final Lee/klarulor/allowance/Adaptive;
.super Ljava/lang/Object;
.source "Adaptive.java"


# static fields
.field static final COLUMN:I = 0x2

.field static final MICRO:I = 0x0

.field static final STANDARD:I = 0x3

.field static final STRIP:I = 0x1

.field static final TALL:I = 0x5

.field static final WIDE:I = 0x4


# direct methods
.method constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static choose(FF)I
    .locals 2

    .line 6
    const/high16 v0, 0x42a60000    # 83.0f

    cmpg-float v0, p0, v0

    const/4 v1, 0x2

    if-gez v0, :cond_1

    const/high16 p0, 0x42d80000    # 108.0f

    cmpg-float p0, p1, p0

    if-gez p0, :cond_0

    const/4 v1, 0x0

    :cond_0
    return v1

    .line 7
    :cond_1
    const/high16 v0, 0x42d00000    # 104.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2

    const/4 p0, 0x1

    return p0

    .line 8
    :cond_2
    const/high16 v0, 0x431b0000    # 155.0f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_3

    return v1

    .line 9
    :cond_3
    const/high16 v0, 0x43660000    # 230.0f

    cmpl-float v0, p0, v0

    if-ltz v0, :cond_4

    const v0, 0x3fdc28f6    # 1.72f

    mul-float/2addr v0, p1

    cmpl-float p0, p0, v0

    if-ltz p0, :cond_4

    const/4 p0, 0x4

    return p0

    .line 10
    :cond_4
    const/high16 p0, 0x43380000    # 184.0f

    cmpl-float p0, p1, p0

    if-ltz p0, :cond_5

    const/4 p0, 0x5

    return p0

    .line 11
    :cond_5
    const/4 p0, 0x3

    return p0
.end method
