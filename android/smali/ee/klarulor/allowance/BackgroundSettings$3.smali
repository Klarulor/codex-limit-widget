.class Lee/klarulor/allowance/BackgroundSettings$3;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/BackgroundSettings;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/BackgroundSettings;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 1

    .line 171
    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p2}, Lee/klarulor/allowance/BackgroundSettings;->access$2(Lee/klarulor/allowance/BackgroundSettings;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 172
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundPalette;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 174
    :cond_1
    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    const/4 p3, 0x1

    invoke-static {p2, p3}, Lee/klarulor/allowance/BackgroundSettings;->access$4(Lee/klarulor/allowance/BackgroundSettings;Z)V

    .line 175
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p2}, Lee/klarulor/allowance/BackgroundSettings;->access$5(Lee/klarulor/allowance/BackgroundSettings;)[F

    move-result-object p2

    invoke-static {p1, p2}, Landroid/graphics/Color;->colorToHSV(I[F)V

    .line 176
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1, p3}, Lee/klarulor/allowance/BackgroundSettings;->access$7(Lee/klarulor/allowance/BackgroundSettings;Z)V

    .line 177
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$8(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p2}, Lee/klarulor/allowance/BackgroundSettings;->access$5(Lee/klarulor/allowance/BackgroundSettings;)[F

    move-result-object p2

    const/4 p4, 0x0

    aget p2, p2, p4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    rem-int/lit16 p2, p2, 0x168

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 178
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$9(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p2}, Lee/klarulor/allowance/BackgroundSettings;->access$5(Lee/klarulor/allowance/BackgroundSettings;)[F

    move-result-object p2

    aget p2, p2, p3

    const/high16 p3, 0x42c80000    # 100.0f

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 179
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$10(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;

    move-result-object p1

    iget-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p2}, Lee/klarulor/allowance/BackgroundSettings;->access$5(Lee/klarulor/allowance/BackgroundSettings;)[F

    move-result-object p2

    const/4 v0, 0x2

    aget p2, p2, v0

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 180
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$6(Lee/klarulor/allowance/BackgroundSettings;)V

    .line 181
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$3;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1, p4}, Lee/klarulor/allowance/BackgroundSettings;->access$7(Lee/klarulor/allowance/BackgroundSettings;Z)V

    return-void
.end method
