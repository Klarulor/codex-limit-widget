.class final Lee/klarulor/allowance/BackgroundSettings;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"


# instance fields
.field private final a:Lee/klarulor/allowance/Main;

.field private alpha:I

.field private alphaLabel:Landroid/widget/TextView;

.field private busy:Z

.field private custom:Z

.field private hex:Landroid/widget/EditText;

.field private final hsv:[F

.field private hue:Landroid/widget/SeekBar;

.field private final p:Landroid/content/SharedPreferences;

.field private preview:Landroid/widget/TextView;

.field private final row:Landroid/widget/Button;

.field private saturation:Landroid/widget/SeekBar;

.field private final theme:I

.field private value:Landroid/widget/SeekBar;


# direct methods
.method private constructor <init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V
    .locals 4

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 26
    new-array v0, v0, [F

    iput-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    .line 34
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    .line 35
    iput-object p2, p0, Lee/klarulor/allowance/BackgroundSettings;->row:Landroid/widget/Button;

    .line 36
    invoke-static {p1}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lee/klarulor/allowance/BackgroundSettings;->p:Landroid/content/SharedPreferences;

    const/high16 v1, 0x7f010000

    .line 37
    invoke-virtual {p1, v1}, Lee/klarulor/allowance/Main;->getColor(I)I

    move-result p1

    iput p1, p0, Lee/klarulor/allowance/BackgroundSettings;->theme:I

    .line 38
    const-string v1, "widget_bg_color"

    invoke-interface {p2, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lee/klarulor/allowance/BackgroundSettings;->custom:Z

    .line 39
    const-string v2, "widget_bg_opacity"

    const/16 v3, 0x5a

    invoke-interface {p2, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v2}, Lee/klarulor/allowance/BackgroundPalette;->limit(I)I

    move-result v2

    iput v2, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    .line 40
    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    return-void
.end method

.method synthetic constructor <init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lee/klarulor/allowance/BackgroundSettings;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    return-void
.end method

.method static synthetic access$1(Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 130
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->show()V

    return-void
.end method

.method static synthetic access$10(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;
    .locals 0

    .line 31
    iget-object p0, p0, Lee/klarulor/allowance/BackgroundSettings;->value:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$11(Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 122
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->commit()V

    return-void
.end method

.method static synthetic access$12(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/EditText;
    .locals 0

    .line 30
    iget-object p0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$13(Lee/klarulor/allowance/BackgroundSettings;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2(Lee/klarulor/allowance/BackgroundSettings;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lee/klarulor/allowance/BackgroundSettings;->busy:Z

    return p0
.end method

.method static synthetic access$3(Lee/klarulor/allowance/BackgroundSettings;I)V
    .locals 0

    .line 28
    iput p1, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    return-void
.end method

.method static synthetic access$4(Lee/klarulor/allowance/BackgroundSettings;Z)V
    .locals 0

    .line 27
    iput-boolean p1, p0, Lee/klarulor/allowance/BackgroundSettings;->custom:Z

    return-void
.end method

.method static synthetic access$5(Lee/klarulor/allowance/BackgroundSettings;)[F
    .locals 0

    .line 26
    iget-object p0, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    return-object p0
.end method

.method static synthetic access$6(Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->render()V

    return-void
.end method

.method static synthetic access$7(Lee/klarulor/allowance/BackgroundSettings;Z)V
    .locals 0

    .line 27
    iput-boolean p1, p0, Lee/klarulor/allowance/BackgroundSettings;->busy:Z

    return-void
.end method

.method static synthetic access$8(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;
    .locals 0

    .line 31
    iget-object p0, p0, Lee/klarulor/allowance/BackgroundSettings;->hue:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$9(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/SeekBar;
    .locals 0

    .line 31
    iget-object p0, p0, Lee/klarulor/allowance/BackgroundSettings;->saturation:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static bind(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V
    .locals 1

    .line 44
    new-instance v0, Lee/klarulor/allowance/BackgroundSettings;

    invoke-direct {v0, p0, p1}, Lee/klarulor/allowance/BackgroundSettings;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    invoke-direct {v0}, Lee/klarulor/allowance/BackgroundSettings;->updateRow()V

    .line 45
    new-instance v0, Lee/klarulor/allowance/BackgroundSettings$1;

    invoke-direct {v0, p0, p1}, Lee/klarulor/allowance/BackgroundSettings$1;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private chip(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 67
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 68
    invoke-direct {p0, p2}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method private commit()V
    .locals 3

    .line 123
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->p:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "widget_bg_opacity"

    iget v2, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 124
    iget-boolean v1, p0, Lee/klarulor/allowance/BackgroundSettings;->custom:Z

    const-string v2, "widget_bg_color"

    if-eqz v1, :cond_0

    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->rgb()I

    move-result v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_0
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 125
    :goto_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 126
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->updateRow()V

    .line 127
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    return-void
.end method

.method private control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;
    .locals 2

    .line 102
    new-instance v0, Landroid/widget/SeekBar;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v0, p3}, Landroid/widget/SeekBar;->setMax(I)V

    invoke-virtual {v0, p4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 104
    invoke-virtual {v0, p5}, Landroid/widget/SeekBar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 105
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p4, 0x27

    invoke-direct {p0, p4}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result p4

    const/4 p5, -0x1

    invoke-direct {p3, p5, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance p1, Lee/klarulor/allowance/BackgroundSettings$2;

    invoke-direct {p1, p0, p2}, Lee/klarulor/allowance/BackgroundSettings$2;-><init>(Lee/klarulor/allowance/BackgroundSettings;I)V

    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    return-object v0
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 58
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private group()Landroid/widget/LinearLayout;
    .locals 2

    .line 73
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 74
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 79
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 80
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p2, 0x7

    invoke-direct {p0, p2}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p2, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 81
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private render()V
    .locals 4

    .line 86
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->rgb()I

    move-result v0

    .line 87
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    iget v2, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    invoke-static {v0, v2}, Lee/klarulor/allowance/BackgroundPalette;->argb(II)I

    move-result v2

    const/16 v3, 0x10

    invoke-direct {p0, v2, v3}, Lee/klarulor/allowance/BackgroundSettings;->chip(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    iget v2, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    iget v3, p0, Lee/klarulor/allowance/BackgroundSettings;->theme:I

    invoke-static {v0, v2, v3}, Lee/klarulor/allowance/BackgroundPalette;->lightInk(III)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    const v2, -0xece8e0

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 89
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->alphaLabel:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ui_opacity"

    invoke-direct {p0, v3}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    iget-boolean v1, p0, Lee/klarulor/allowance/BackgroundSettings;->busy:Z

    if-nez v1, :cond_2

    const/4 v1, 0x1

    .line 91
    iput-boolean v1, p0, Lee/klarulor/allowance/BackgroundSettings;->busy:Z

    .line 92
    invoke-static {v0}, Lee/klarulor/allowance/BackgroundPalette;->hex(I)Ljava/lang/String;

    move-result-object v0

    .line 93
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 94
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 95
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    const/4 v0, 0x0

    .line 97
    iput-boolean v0, p0, Lee/klarulor/allowance/BackgroundSettings;->busy:Z

    :cond_2
    return-void
.end method

.method private rgb()I
    .locals 1

    .line 59
    iget-boolean v0, p0, Lee/klarulor/allowance/BackgroundSettings;->custom:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lee/klarulor/allowance/BackgroundSettings;->theme:I

    :goto_0
    return v0
.end method

.method private s(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 54
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v1}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {p1, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private show()V
    .locals 11

    .line 131
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->group()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v0, 0x14

    .line 132
    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-direct {p0, v2}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v2

    invoke-virtual {v6, v1, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 133
    new-instance v7, Landroid/widget/ScrollView;

    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v7, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 134
    invoke-virtual {v7, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 136
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->group()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 137
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0x8a7965

    const v4, -0x385330

    const v5, -0x5b462f

    .line 138
    filled-new-array {v5, v3, v4}, [I

    move-result-object v3

    .line 137
    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/16 v2, 0x12

    .line 139
    invoke-direct {p0, v2}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 140
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0xa

    .line 141
    invoke-direct {p0, v1}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v2

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v1

    invoke-direct {p0, v3}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 142
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    .line 144
    const-string v2, "5h  82%   \u00b7   7d  64%"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    const-string v2, "ui_background_preview"

    invoke-direct {p0, v2}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 146
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 147
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 148
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->preview:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x2f

    invoke-direct {p0, v3}, Lee/klarulor/allowance/BackgroundSettings;->dp(I)I

    move-result v3

    const/4 v8, -0x1

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    const-string v0, "ui_background_hint"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 151
    const-string v0, "ui_hex_color"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v6, v0}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 152
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    const/4 v9, 0x1

    .line 153
    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    const/16 v1, 0x1001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 154
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    new-array v1, v9, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/4 v3, 0x7

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 155
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 156
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 158
    const-string v0, "ui_hue"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v6, v1}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 159
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    aget v1, v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    rem-int/lit16 v4, v1, 0x168

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x0

    const/16 v3, 0x167

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lee/klarulor/allowance/BackgroundSettings;->control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hue:Landroid/widget/SeekBar;

    .line 160
    const-string v0, "ui_saturation"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v6, v1}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 161
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    aget v1, v1, v9

    const/high16 v10, 0x42c80000    # 100.0f

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x1

    const/16 v3, 0x64

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lee/klarulor/allowance/BackgroundSettings;->control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->saturation:Landroid/widget/SeekBar;

    .line 162
    const-string v0, "ui_value"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v6, v1}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 163
    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->hsv:[F

    const/4 v2, 0x2

    aget v1, v1, v2

    mul-float/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lee/klarulor/allowance/BackgroundSettings;->control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;

    move-result-object v0

    iput-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->value:Landroid/widget/SeekBar;

    .line 164
    const-string v0, "ui_opacity"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v6, v1}, Lee/klarulor/allowance/BackgroundSettings;->label(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->alphaLabel:Landroid/widget/TextView;

    .line 165
    iget v4, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    invoke-direct {p0, v0}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v2, 0x3

    move-object v0, p0

    move-object v1, v6

    invoke-direct/range {v0 .. v5}, Lee/klarulor/allowance/BackgroundSettings;->control(Landroid/widget/LinearLayout;IIILjava/lang/String;)Landroid/widget/SeekBar;

    .line 166
    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->render()V

    .line 168
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->hex:Landroid/widget/EditText;

    new-instance v1, Lee/klarulor/allowance/BackgroundSettings$3;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/BackgroundSettings$3;-><init>(Lee/klarulor/allowance/BackgroundSettings;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 185
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 186
    invoke-virtual {v6}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 187
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "ui_background"

    invoke-direct {p0, v1}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 188
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 189
    const-string v1, "ui_background_reset"

    invoke-direct {p0, v1}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lee/klarulor/allowance/BackgroundSettings$4;

    invoke-direct {v3, p0}, Lee/klarulor/allowance/BackgroundSettings$4;-><init>(Lee/klarulor/allowance/BackgroundSettings;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 196
    const-string v1, "ui_background_apply"

    invoke-direct {p0, v1}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 197
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 198
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 199
    invoke-virtual {v0, v8}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lee/klarulor/allowance/BackgroundSettings$5;

    invoke-direct {v2, p0, v0}, Lee/klarulor/allowance/BackgroundSettings$5;-><init>(Lee/klarulor/allowance/BackgroundSettings;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private updateRow()V
    .locals 4

    .line 62
    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings;->row:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ui_background"

    invoke-direct {p0, v2}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lee/klarulor/allowance/BackgroundSettings;->custom:Z

    if-eqz v3, :cond_0

    invoke-direct {p0}, Lee/klarulor/allowance/BackgroundSettings;->rgb()I

    move-result v3

    invoke-static {v3}, Lee/klarulor/allowance/BackgroundPalette;->hex(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "ui_background_auto"

    invoke-direct {p0, v3}, Lee/klarulor/allowance/BackgroundSettings;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lee/klarulor/allowance/BackgroundSettings;->alpha:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 62
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
