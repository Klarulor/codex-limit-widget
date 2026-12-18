.class final Lee/klarulor/allowance/Appearance;
.super Ljava/lang/Object;
.source "Appearance.java"


# static fields
.field static final MAX:Ljava/lang/String; = "widget_scale_max"

.field static final MIN:Ljava/lang/String; = "widget_scale_min"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$saveDialog$3(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 65
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$saveDialog$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 67
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$show$0(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/SeekBar;Landroid/widget/TextView;)V
    .locals 2

    .line 37
    invoke-static {p2}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f05003e

    invoke-virtual {p1, v1, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 38
    invoke-static {p4}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f05003d

    invoke-virtual {p1, v1, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 39
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p4, p0}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 40
    invoke-static {p2}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result p0

    invoke-static {p4}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result p1

    const/4 p2, 0x5

    const/high16 p3, 0x43d20000    # 420.0f

    const/high16 p4, 0x439b0000    # 310.0f

    invoke-static {p2, p3, p4, p0, p1}, Lee/klarulor/allowance/WidgetScale;->factor(IFFII)F

    move-result p0

    .line 41
    const/high16 p1, 0x41700000    # 15.0f

    mul-float/2addr p0, p1

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 42
    return-void
.end method

.method static synthetic lambda$show$1(Landroid/content/SharedPreferences;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 1

    .line 55
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "widget_scale_min"

    invoke-static {p1}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "widget_scale_max"

    invoke-static {p2}, Lee/klarulor/allowance/Appearance;->value(Landroid/widget/SeekBar;)I

    move-result p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 56
    invoke-static {p3}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 57
    return-void
.end method

.method static synthetic lambda$show$2(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V
    .locals 1

    .line 58
    const/16 v0, 0x64

    invoke-static {v0}, Lee/klarulor/allowance/Appearance;->step(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    const/16 p0, 0xd2

    invoke-static {p0}, Lee/klarulor/allowance/Appearance;->step(I)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 59
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 60
    return-void
.end method

.method private static saveDialog(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    .line 63
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 64
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p0, 0x7f050044

    invoke-virtual {p1, p0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance p1, Lee/klarulor/allowance/Appearance$0;

    invoke-direct {p1, p2}, Lee/klarulor/allowance/Appearance$0;-><init>(Ljava/lang/Runnable;)V

    .line 65
    const p2, 0x104000a

    invoke-virtual {p0, p2, p1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 66
    const p1, 0x7f05003b

    invoke-virtual {p0, p1, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    .line 67
    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    const/4 p1, -0x3

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p0

    new-instance p1, Lee/klarulor/allowance/Appearance$2;

    invoke-direct {p1, p3}, Lee/klarulor/allowance/Appearance$2;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    return-void
.end method

.method static show(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 14

    .line 18
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 19
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 20
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 22
    div-int/lit8 v2, v0, 0x2

    invoke-virtual {v6, v0, v2, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 23
    const/16 v0, 0xe

    invoke-static {p0, v6, v0}, Lee/klarulor/allowance/Appearance;->text(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x16

    invoke-static {p0, v6, v4}, Lee/klarulor/allowance/Appearance;->text(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Landroid/widget/TextView;

    move-result-object v13

    .line 24
    const v4, 0x7f05003c

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 25
    const/16 v3, 0x11

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 26
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f05000e

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  72%   \u2022   "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f050039

    invoke-virtual {p0, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "  48%"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    const/4 v3, 0x0

    invoke-virtual {v13, v3, v2, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 28
    invoke-static {p0, v6, v0}, Lee/klarulor/allowance/Appearance;->text(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Landroid/widget/TextView;

    move-result-object v8

    .line 29
    new-instance v2, Landroid/widget/SeekBar;

    invoke-direct {v2, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 30
    invoke-static {p0, v6, v0}, Lee/klarulor/allowance/Appearance;->text(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Landroid/widget/TextView;

    move-result-object v11

    .line 31
    new-instance v3, Landroid/widget/SeekBar;

    invoke-direct {v3, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 32
    const/16 v0, 0x1f

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 33
    invoke-virtual {v2}, Landroid/widget/SeekBar;->getMax()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/SeekBar;->setMax(I)V

    .line 34
    const-string v0, "widget_scale_min"

    const/16 v4, 0x64

    invoke-interface {v1, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lee/klarulor/allowance/Appearance;->step(I)I

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 35
    invoke-virtual {v2}, Landroid/widget/SeekBar;->getProgress()I

    move-result v0

    const-string v4, "widget_scale_max"

    const/16 v5, 0xd2

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4}, Lee/klarulor/allowance/Appearance;->step(I)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 36
    new-instance v7, Lee/klarulor/allowance/Appearance$3;

    move-object v9, p0

    move-object v10, v2

    move-object v12, v3

    invoke-direct/range {v7 .. v13}, Lee/klarulor/allowance/Appearance$3;-><init>(Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/SeekBar;Landroid/widget/TextView;Landroid/widget/SeekBar;Landroid/widget/TextView;)V

    .line 43
    move-object v4, v9

    new-instance p0, Lee/klarulor/allowance/Appearance$1;

    invoke-direct {p0, v2, v3, v7}, Lee/klarulor/allowance/Appearance$1;-><init>(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V

    .line 52
    invoke-virtual {v2, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    invoke-virtual {v3, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 53
    invoke-interface {v7}, Ljava/lang/Runnable;->run()V

    .line 54
    new-instance v0, Lee/klarulor/allowance/Appearance$4;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lee/klarulor/allowance/Appearance$4;-><init>(Landroid/content/SharedPreferences;Landroid/widget/SeekBar;Landroid/widget/SeekBar;Landroid/app/Activity;Ljava/lang/Runnable;)V

    new-instance p0, Lee/klarulor/allowance/Appearance$5;

    invoke-direct {p0, v2, v3, v7}, Lee/klarulor/allowance/Appearance$5;-><init>(Landroid/widget/SeekBar;Landroid/widget/SeekBar;Ljava/lang/Runnable;)V

    invoke-static {v4, v6, v0, p0}, Lee/klarulor/allowance/Appearance;->saveDialog(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 61
    return-void
.end method

.method private static step(I)I
    .locals 1

    .line 70
    add-int/lit8 p0, p0, -0x4b

    div-int/lit8 p0, p0, 0x5

    const/16 v0, 0x1f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method static summary(Landroid/app/Activity;)Ljava/lang/String;
    .locals 4

    .line 14
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 15
    const-string v1, "widget_scale_min"

    const/16 v2, 0x64

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "widget_scale_max"

    const/16 v3, 0xd2

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f05003f

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static text(Landroid/app/Activity;Landroid/widget/LinearLayout;I)Landroid/widget/TextView;
    .locals 1

    .line 71
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private static value(Landroid/widget/SeekBar;)I
    .locals 0

    .line 69
    invoke-virtual {p0}, Landroid/widget/SeekBar;->getProgress()I

    move-result p0

    mul-int/lit8 p0, p0, 0x5

    add-int/lit8 p0, p0, 0x4b

    return p0
.end method
