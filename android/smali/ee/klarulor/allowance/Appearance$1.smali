.class Lee/klarulor/allowance/Appearance$1;
.super Ljava/lang/Object;
.source "Appearance.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/Appearance;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$hi:Landroid/widget/SeekBar;

.field final synthetic val$lo:Landroid/widget/SeekBar;

.field final synthetic val$preview:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lee/klarulor/allowance/Appearance$1;->val$lo:Landroid/widget/SeekBar;

    iput-object p2, p0, Lee/klarulor/allowance/Appearance$1;->val$hi:Landroid/widget/SeekBar;

    iput-object p3, p0, Lee/klarulor/allowance/Appearance$1;->val$preview:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    .line 47
    iget-object p3, p0, Lee/klarulor/allowance/Appearance$1;->val$lo:Landroid/widget/SeekBar;

    if-ne p1, p3, :cond_0

    iget-object p3, p0, Lee/klarulor/allowance/Appearance$1;->val$hi:Landroid/widget/SeekBar;

    invoke-virtual {p3}, Landroid/widget/SeekBar;->getProgress()I

    move-result p3

    if-le p2, p3, :cond_0

    iget-object p3, p0, Lee/klarulor/allowance/Appearance$1;->val$hi:Landroid/widget/SeekBar;

    invoke-virtual {p3, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 48
    :cond_0
    iget-object p3, p0, Lee/klarulor/allowance/Appearance$1;->val$hi:Landroid/widget/SeekBar;

    if-ne p1, p3, :cond_1

    iget-object p1, p0, Lee/klarulor/allowance/Appearance$1;->val$lo:Landroid/widget/SeekBar;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    if-ge p2, p1, :cond_1

    iget-object p1, p0, Lee/klarulor/allowance/Appearance$1;->val$lo:Landroid/widget/SeekBar;

    invoke-virtual {p1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 49
    :cond_1
    iget-object p1, p0, Lee/klarulor/allowance/Appearance$1;->val$preview:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 50
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 44
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 45
    return-void
.end method
