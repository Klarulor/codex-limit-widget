.class Lee/klarulor/allowance/ComparisonWidget$Sample;
.super Ljava/lang/Object;
.source "ComparisonWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lee/klarulor/allowance/ComparisonWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Sample"
.end annotation


# instance fields
.field final data:Lorg/json/JSONObject;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/ComparisonWidget$Sample;->name:Ljava/lang/String;

    iput-object p2, p0, Lee/klarulor/allowance/ComparisonWidget$Sample;->data:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method percent(Z)I
    .locals 3

    .line 30
    iget-object v0, p0, Lee/klarulor/allowance/ComparisonWidget$Sample;->data:Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const/16 p1, 0x2760

    goto :goto_0

    :cond_0
    const/16 p1, 0x12c

    :goto_0
    invoke-static {v0, p1}, Lee/klarulor/allowance/Data;->window(Lorg/json/JSONObject;I)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 31
    const-string v0, "remaining"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x64

    const/4 v2, 0x0

    .line 32
    invoke-virtual {p1, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    :cond_2
    :goto_1
    const/4 p1, -0x1

    return p1
.end method
