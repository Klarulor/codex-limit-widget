.class Lee/klarulor/allowance/BackgroundSettings$2;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/BackgroundSettings;->control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/BackgroundSettings;

.field private final synthetic val$k:I


# direct methods
.method constructor <init>(Lee/klarulor/allowance/BackgroundSettings;I)V
    .locals 0

    .line 106
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    iput p2, p0, Lee/klarulor/allowance/BackgroundSettings$2;->val$k:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    if-eqz p3, :cond_3

    .line 108
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$2(Lee/klarulor/allowance/BackgroundSettings;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_2

    .line 109
    :cond_0
    iget p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->val$k:I

    const/4 p3, 0x3

    if-ne p1, p3, :cond_1

    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1, p2}, Lee/klarulor/allowance/BackgroundSettings;->access$3(Lee/klarulor/allowance/BackgroundSettings;I)V

    goto :goto_1

    .line 111
    :cond_1
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    const/4 p3, 0x1

    invoke-static {p1, p3}, Lee/klarulor/allowance/BackgroundSettings;->access$4(Lee/klarulor/allowance/BackgroundSettings;Z)V

    .line 112
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$5(Lee/klarulor/allowance/BackgroundSettings;)[F

    move-result-object p1

    iget p3, p0, Lee/klarulor/allowance/BackgroundSettings$2;->val$k:I

    int-to-float p2, p2

    if-nez p3, :cond_2

    goto :goto_0

    :cond_2
    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    :goto_0
    aput p2, p1, p3

    .line 114
    :goto_1
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$2;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$6(Lee/klarulor/allowance/BackgroundSettings;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
