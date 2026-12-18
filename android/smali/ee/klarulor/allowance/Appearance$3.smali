.class public final synthetic Lee/klarulor/allowance/Appearance$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/widget/SeekBar;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/SeekBar;

.field public final synthetic f$5:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/Appearance$3;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lee/klarulor/allowance/Appearance$3;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lee/klarulor/allowance/Appearance$3;->f$2:Landroid/widget/SeekBar;

    iput-object p4, p0, Lee/klarulor/allowance/Appearance$3;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lee/klarulor/allowance/Appearance$3;->f$4:Landroid/widget/SeekBar;

    iput-object p6, p0, Lee/klarulor/allowance/Appearance$3;->f$5:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lee/klarulor/allowance/Appearance$3;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lee/klarulor/allowance/Appearance$3;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lee/klarulor/allowance/Appearance$3;->f$2:Landroid/widget/SeekBar;

    iget-object v3, p0, Lee/klarulor/allowance/Appearance$3;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lee/klarulor/allowance/Appearance$3;->f$4:Landroid/widget/SeekBar;

    iget-object v5, p0, Lee/klarulor/allowance/Appearance$3;->f$5:Landroid/widget/TextView;

    invoke-static/range {v0 .. v5}, Lee/klarulor/allowance/Appearance;->lambda$show$0(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    return-void
.end method
