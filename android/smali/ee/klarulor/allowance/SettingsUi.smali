.class final Lee/klarulor/allowance/SettingsUi;
.super Ljava/lang/Object;
.source "SettingsUi.java"


# instance fields
.field private final a:Lee/klarulor/allowance/Main;

.field private final accent:I

.field private final chip:I

.field private final dark:Z

.field private final muted:I

.field private final onPrimary:I

.field private final page:I

.field private final primary:I

.field private final raised:I

.field private final ripple:I

.field private final surface:I

.field private final text:I


# direct methods
.method private constructor <init>(Lee/klarulor/allowance/Main;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    .line 31
    invoke-virtual {p1}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p1, p1, 0x30

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lee/klarulor/allowance/SettingsUi;->dark:Z

    if-eqz p1, :cond_1

    const v0, -0xefeeeb

    goto :goto_1

    :cond_1
    const v0, -0xc0b08

    .line 33
    :goto_1
    iput v0, p0, Lee/klarulor/allowance/SettingsUi;->page:I

    const/4 v0, -0x1

    if-eqz p1, :cond_2

    const v1, -0xe2e1dc

    goto :goto_2

    :cond_2
    move v1, v0

    .line 34
    :goto_2
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->surface:I

    if-eqz p1, :cond_3

    const v1, -0xd6d4ca

    goto :goto_3

    :cond_3
    const v1, -0xd0b06

    .line 35
    :goto_3
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->raised:I

    if-eqz p1, :cond_4

    const v1, -0xf0f0a

    goto :goto_4

    :cond_4
    const v1, -0xe5e4da

    .line 36
    :goto_4
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->text:I

    if-eqz p1, :cond_5

    const v1, -0x3d3c30

    goto :goto_5

    :cond_5
    const v1, -0xaaa595

    .line 37
    :goto_5
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->muted:I

    if-eqz p1, :cond_6

    const v1, -0x422f01

    goto :goto_6

    :cond_6
    const v1, -0xe1b052

    .line 38
    :goto_6
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->accent:I

    if-eqz p1, :cond_7

    const v1, -0x483301

    goto :goto_7

    :cond_7
    const v1, -0xdba83f

    .line 39
    :goto_7
    iput v1, p0, Lee/klarulor/allowance/SettingsUi;->primary:I

    if-eqz p1, :cond_8

    const v0, -0xebd6a8

    .line 40
    :cond_8
    iput v0, p0, Lee/klarulor/allowance/SettingsUi;->onPrimary:I

    if-eqz p1, :cond_9

    const v0, -0xd1c4a0

    goto :goto_8

    :cond_9
    const v0, -0x191101

    .line 41
    :goto_8
    iput v0, p0, Lee/klarulor/allowance/SettingsUi;->chip:I

    if-eqz p1, :cond_a

    const p1, 0x24ffffff

    goto :goto_9

    :cond_a
    const p1, 0x221f52b8

    .line 42
    :goto_9
    iput p1, p0, Lee/klarulor/allowance/SettingsUi;->ripple:I

    return-void
.end method

.method static synthetic access$0(Lee/klarulor/allowance/SettingsUi;)Lee/klarulor/allowance/Main;
    .locals 0

    .line 25
    iget-object p0, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    return-object p0
.end method

.method static synthetic access$1(Lee/klarulor/allowance/SettingsUi;)I
    .locals 0

    .line 155
    invoke-direct {p0}, Lee/klarulor/allowance/SettingsUi;->barLayoutMode()I

    move-result p0

    return p0
.end method

.method static synthetic access$2(Lee/klarulor/allowance/SettingsUi;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 327
    invoke-direct/range {p0 .. p9}, Lee/klarulor/allowance/SettingsUi;->sizeChanged(Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method static synthetic access$3(Lee/klarulor/allowance/SettingsUi;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 315
    invoke-direct {p0, p1, p2}, Lee/klarulor/allowance/SettingsUi;->insets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p0

    return-object p0
.end method

.method private add(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .locals 3

    if-nez p2, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 87
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p3, p3

    .line 88
    invoke-direct {p0, p3}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 89
    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static apply(Lee/klarulor/allowance/Main;Landroid/widget/LinearLayout;)V
    .locals 1

    .line 46
    new-instance v0, Lee/klarulor/allowance/SettingsUi;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/SettingsUi;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-direct {v0, p1}, Lee/klarulor/allowance/SettingsUi;->arrange(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private arrange(Landroid/widget/LinearLayout;)V
    .locals 22

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    .line 188
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/ScrollView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 189
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/widget/ScrollView;

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    if-nez v1, :cond_1

    return-void

    .line 193
    :cond_1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 194
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    move-object v12, v2

    move-object v13, v12

    move-object v14, v13

    move v3, v11

    move v4, v3

    .line 196
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    const-string v15, "settings_general"

    const-string v7, "widget_appearance"

    if-lt v3, v5, :cond_16

    if-eqz v12, :cond_15

    .line 212
    iget-object v3, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v3, v3, Lee/klarulor/allowance/Main;->periodButton:Landroid/widget/Button;

    if-eqz v3, :cond_15

    if-nez v13, :cond_2

    goto/16 :goto_f

    .line 213
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 214
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 215
    invoke-virtual {v0, v11, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 216
    invoke-direct/range {p0 .. p0}, Lee/klarulor/allowance/SettingsUi;->column()Landroid/widget/LinearLayout;

    move-result-object v5

    const/high16 v2, 0x41800000    # 16.0f

    .line 217
    invoke-direct {v8, v2}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v3

    const/high16 v4, 0x41c00000    # 24.0f

    invoke-direct {v8, v4}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v4

    invoke-direct {v8, v2}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v2

    const/high16 v6, 0x42000000    # 32.0f

    invoke-direct {v8, v6}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v6

    invoke-virtual {v5, v3, v4, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 218
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x31

    .line 219
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 220
    iget v0, v8, Lee/klarulor/allowance/SettingsUi;->page:I

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 221
    invoke-virtual {v1, v11}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 222
    invoke-virtual {v1, v11}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    .line 223
    new-instance v0, Lee/klarulor/allowance/SettingsUi$2;

    invoke-direct {v0, v8}, Lee/klarulor/allowance/SettingsUi$2;-><init>(Lee/klarulor/allowance/SettingsUi;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 229
    new-instance v0, Lee/klarulor/allowance/SettingsUi$3;

    invoke-direct {v0, v8}, Lee/klarulor/allowance/SettingsUi$3;-><init>(Lee/klarulor/allowance/SettingsUi;)V

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 234
    invoke-virtual {v1}, Landroid/widget/ScrollView;->requestApplyInsets()V

    .line 235
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-ge v0, v1, :cond_3

    .line 236
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, v8, Lee/klarulor/allowance/SettingsUi;->page:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 237
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v1, v8, Lee/klarulor/allowance/SettingsUi;->page:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 239
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_5

    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 242
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    iget-boolean v1, v8, Lee/klarulor/allowance/SettingsUi;->dark:Z

    const/16 v2, 0x18

    if-eqz v1, :cond_4

    move v1, v11

    goto :goto_2

    :cond_4
    move v1, v2

    :goto_2
    invoke-interface {v0, v1, v2}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    goto :goto_4

    .line 244
    :cond_5
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-boolean v1, v8, Lee/klarulor/allowance/SettingsUi;->dark:Z

    if-eqz v1, :cond_6

    move v1, v11

    goto :goto_3

    :cond_6
    const/16 v1, 0x2010

    :goto_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    :goto_4
    const/high16 v0, 0x41f80000    # 31.0f

    .line 247
    iget v1, v8, Lee/klarulor/allowance/SettingsUi;->text:I

    const-string v2, "Codex Limit Widget"

    const/4 v3, 0x1

    invoke-direct {v8, v2, v0, v1, v3}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 248
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_7

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    :cond_7
    const/4 v1, 0x6

    .line 249
    invoke-direct {v8, v5, v0, v1}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 250
    const-string v0, "ui_tagline"

    invoke-direct {v8, v0}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41700000    # 15.0f

    iget v3, v8, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-direct {v8, v0, v2, v3, v11}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v6, 0x7

    invoke-direct {v8, v5, v0, v6}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 252
    const-string v0, "profile_section"

    const/16 v2, 0x19

    invoke-direct {v8, v5, v0, v2}, Lee/klarulor/allowance/SettingsUi;->section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 253
    invoke-direct {v8, v5}, Lee/klarulor/allowance/SettingsUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 254
    new-instance v2, Landroid/widget/Button;

    iget-object v3, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v2, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 255
    new-instance v3, Landroid/widget/Button;

    iget-object v4, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v3, v4}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 256
    new-instance v4, Landroid/widget/Button;

    iget-object v6, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v4, v6}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 257
    new-instance v6, Landroid/widget/Button;

    iget-object v1, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v6, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 258
    new-instance v1, Lee/klarulor/allowance/ProfilesUi;

    iget-object v11, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v11}, Lee/klarulor/allowance/ProfilesUi;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {v1, v2, v3, v4, v6}, Lee/klarulor/allowance/ProfilesUi;->bind(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V

    const/4 v1, 0x1

    const/4 v11, 0x0

    .line 259
    invoke-direct {v8, v0, v2, v1, v11}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    const/4 v1, 0x6

    .line 260
    invoke-direct {v8, v0, v3, v11, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 261
    invoke-direct {v8, v0, v4, v11, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 262
    invoke-direct {v8, v0, v6, v11, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 263
    const-string v1, "profile_help"

    invoke-direct {v8, v1}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41500000    # 13.0f

    iget v3, v8, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-direct {v8, v1, v2, v3, v11}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v6, 0x7

    invoke-direct {v8, v0, v1, v6}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 265
    const-string v0, "ui_get_started"

    const/16 v11, 0x16

    invoke-direct {v8, v5, v0, v11}, Lee/klarulor/allowance/SettingsUi;->section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 266
    invoke-direct {v8, v5}, Lee/klarulor/allowance/SettingsUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v16

    .line 267
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v0, v0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    if-eqz v0, :cond_8

    .line 268
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v4, v0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v3, v0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    const/16 v17, 0x1

    const/4 v2, 0x1

    const-string v18, "ui_sign_in"

    const-string v19, "ui_sign_in_detail"

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object/from16 v20, v3

    move-object/from16 v3, v18

    move-object/from16 v18, v4

    move-object/from16 v4, v19

    move-object/from16 v21, v5

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v18, v13

    move-object v13, v7

    move/from16 v7, v17

    invoke-direct/range {v0 .. v7}, Lee/klarulor/allowance/SettingsUi;->step(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/Button;Z)V

    goto :goto_5

    :cond_8
    move-object/from16 v21, v5

    move-object/from16 v18, v13

    move-object v13, v7

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x1

    .line 270
    const-string v3, "ui_sign_in"

    const-string v4, "ui_no_runtime"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    invoke-direct/range {v0 .. v7}, Lee/klarulor/allowance/SettingsUi;->step(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/Button;Z)V

    .line 272
    :goto_5
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v5, v0, Lee/klarulor/allowance/Main;->info:Landroid/widget/TextView;

    const/4 v7, 0x0

    const/4 v2, 0x2

    const-string v3, "refresh_now"

    const-string v4, "ui_refresh_detail"

    move-object/from16 v0, p0

    move-object/from16 v1, v16

    move-object v6, v12

    invoke-direct/range {v0 .. v7}, Lee/klarulor/allowance/SettingsUi;->step(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/Button;Z)V

    .line 273
    iget-object v0, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v6, v0, Lee/klarulor/allowance/Main;->periodButton:Landroid/widget/Button;

    const/4 v2, 0x3

    const-string v3, "refresh_interval"

    const-string v4, "ui_interval_detail"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lee/klarulor/allowance/SettingsUi;->step(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/Button;Z)V

    .line 275
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x5

    const/16 v2, 0x8

    if-nez v0, :cond_a

    move-object/from16 v0, v21

    .line 276
    invoke-direct {v8, v0, v13, v11}, Lee/klarulor/allowance/SettingsUi;->section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 277
    invoke-direct {v8, v0}, Lee/klarulor/allowance/SettingsUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 278
    invoke-direct {v8, v3}, Lee/klarulor/allowance/SettingsUi;->barLayout(Landroid/widget/LinearLayout;)V

    .line 279
    new-instance v4, Landroid/widget/Button;

    iget-object v5, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v4, v5}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 280
    iget-object v5, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v5, v4}, Lee/klarulor/allowance/BackgroundSettings;->bind(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    const/4 v5, 0x0

    .line 281
    invoke-direct {v8, v3, v4, v5, v2}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 282
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_9

    goto :goto_7

    :cond_9
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    invoke-direct {v8, v3, v6, v5, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    goto :goto_6

    :cond_a
    move-object/from16 v0, v21

    .line 284
    :goto_7
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v3, v3, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    if-eqz v3, :cond_b

    goto :goto_8

    :cond_b
    const/4 v5, 0x0

    goto :goto_a

    .line 285
    :cond_c
    :goto_8
    invoke-direct {v8, v0, v15, v11}, Lee/klarulor/allowance/SettingsUi;->section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 286
    invoke-direct {v8, v0}, Lee/klarulor/allowance/SettingsUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 287
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_14

    .line 288
    iget-object v4, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v4, v4, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    const/4 v5, 0x0

    invoke-direct {v8, v3, v4, v5, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    :goto_a
    if-eqz v14, :cond_13

    .line 292
    const-string v1, "ui_advanced"

    invoke-direct {v8, v0, v1, v11}, Lee/klarulor/allowance/SettingsUi;->section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V

    .line 293
    invoke-direct {v8, v0}, Lee/klarulor/allowance/SettingsUi;->card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 294
    invoke-direct {v8, v0, v14, v5, v5}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 295
    invoke-virtual {v14}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_d

    .line 296
    const-string v1, "ui_advanced_action"

    invoke-direct {v8, v1}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 298
    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v11, 0x0

    .line 299
    :goto_b
    invoke-virtual/range {v18 .. v18}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-lt v11, v3, :cond_12

    .line 300
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    move-object/from16 v5, v18

    if-nez v1, :cond_e

    .line 311
    invoke-direct {v8, v0, v5, v2}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_e

    .line 300
    :cond_e
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 301
    instance-of v4, v1, Landroid/widget/Button;

    if-eqz v4, :cond_10

    check-cast v1, Landroid/widget/Button;

    const/4 v4, 0x0

    const/4 v6, 0x7

    invoke-direct {v8, v5, v1, v4, v6}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    :cond_f
    :goto_d
    move-object/from16 v18, v5

    goto :goto_c

    :cond_10
    const/4 v6, 0x7

    .line 302
    instance-of v4, v1, Landroid/widget/EditText;

    if-eqz v4, :cond_11

    .line 303
    check-cast v1, Landroid/widget/EditText;

    .line 304
    iget v4, v8, Lee/klarulor/allowance/SettingsUi;->text:I

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 305
    iget v4, v8, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 306
    iget v4, v8, Lee/klarulor/allowance/SettingsUi;->raised:I

    const/16 v7, 0xc

    invoke-direct {v8, v4, v7}, Lee/klarulor/allowance/SettingsUi;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 307
    invoke-direct {v8, v4}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v7

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v8, v9}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v10

    invoke-direct {v8, v4}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v4

    invoke-direct {v8, v9}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v9

    invoke-virtual {v1, v7, v10, v4, v9}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 308
    invoke-direct {v8, v5, v1, v2}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    goto :goto_d

    .line 309
    :cond_11
    instance-of v4, v1, Landroid/widget/TextView;

    if-eqz v4, :cond_f

    check-cast v1, Landroid/widget/TextView;

    invoke-direct {v8, v5, v1}, Lee/klarulor/allowance/SettingsUi;->status(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    goto :goto_d

    :cond_12
    move-object/from16 v5, v18

    const/4 v6, 0x7

    .line 299
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    :cond_13
    :goto_e
    return-void

    :cond_14
    move-object/from16 v5, v18

    const/4 v6, 0x7

    .line 287
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/widget/Button;

    const/4 v9, 0x0

    invoke-direct {v8, v3, v7, v9, v1}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    goto/16 :goto_9

    :cond_15
    :goto_f
    return-void

    :cond_16
    move v6, v11

    move-object v5, v13

    move-object v13, v7

    .line 197
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    .line 198
    instance-of v11, v7, Landroid/widget/Button;

    if-eqz v11, :cond_1b

    .line 199
    move-object v11, v7

    check-cast v11, Landroid/widget/Button;

    .line 200
    iget-object v13, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v13, v13, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    if-eq v11, v13, :cond_1e

    iget-object v13, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v13, v13, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    if-eq v11, v13, :cond_1e

    iget-object v13, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v13, v13, Lee/klarulor/allowance/Main;->periodButton:Landroid/widget/Button;

    if-ne v11, v13, :cond_17

    goto :goto_10

    .line 201
    :cond_17
    const-string v13, "refresh_now"

    invoke-direct {v8, v7, v13}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_18

    move-object v13, v5

    move-object v12, v11

    goto :goto_12

    .line 202
    :cond_18
    const-string v13, "settings_advanced"

    invoke-direct {v8, v7, v13}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_19

    move-object v13, v5

    move-object v14, v11

    goto :goto_12

    :cond_19
    const/4 v7, 0x1

    if-ne v4, v7, :cond_1a

    .line 203
    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 204
    :cond_1a
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_1b
    const/4 v11, 0x1

    .line 205
    instance-of v2, v7, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_1c

    .line 206
    move-object v13, v7

    check-cast v13, Landroid/widget/LinearLayout;

    goto :goto_12

    .line 207
    :cond_1c
    invoke-direct {v8, v7, v13}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1d

    move-object v13, v5

    move v4, v11

    goto :goto_12

    .line 208
    :cond_1d
    iget-object v2, v8, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    iget-object v2, v2, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    if-eq v7, v2, :cond_1f

    const-string v2, "local_title"

    invoke-direct {v8, v7, v2}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f

    .line 209
    invoke-direct {v8, v7, v15}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f

    const-string v2, "settings_updates"

    invoke-direct {v8, v7, v2}, Lee/klarulor/allowance/SettingsUi;->matches(Landroid/view/View;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    goto :goto_11

    :cond_1e
    :goto_10
    move-object v13, v5

    goto :goto_12

    :cond_1f
    :goto_11
    const/4 v4, 0x2

    goto :goto_10

    :goto_12
    add-int/lit8 v3, v3, 0x1

    move v11, v6

    const/4 v2, 0x0

    goto/16 :goto_1
.end method

.method private barLayout(Landroid/widget/LinearLayout;)V
    .locals 5

    .line 161
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 162
    const-string v1, "ui_bar_auto"

    invoke-direct {p0, v1}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "ui_bar_horizontal"

    invoke-direct {p0, v2}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ui_bar_vertical"

    invoke-direct {p0, v3}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/String;

    move-result-object v1

    .line 163
    const-string v2, "ui_bar_layout"

    invoke-direct {p0, v2}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 164
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lee/klarulor/allowance/SettingsUi;->barLayoutMode()I

    move-result v4

    aget-object v4, v1, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 165
    new-instance v3, Lee/klarulor/allowance/SettingsUi$1;

    invoke-direct {v3, p0, v2, v1, v0}, Lee/klarulor/allowance/SettingsUi$1;-><init>(Lee/klarulor/allowance/SettingsUi;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/Button;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x0

    const/4 v2, 0x5

    .line 181
    invoke-direct {p0, p1, v0, v1, v2}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    .line 182
    const-string v0, "ui_bar_hint"

    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41500000    # 13.0f

    iget v4, p0, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-direct {p0, v0, v3, v4, v1}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v3, 0x40c00000    # 6.0f

    .line 183
    invoke-direct {p0, v3}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v3

    invoke-virtual {v0, v4, v1, v3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 184
    invoke-direct {p0, p1, v0, v2}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private barLayoutMode()I
    .locals 3

    .line 156
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "bar_layout"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 v1, 0x2

    if-gt v0, v1, :cond_0

    move v2, v0

    :cond_0
    return v2
.end method

.method private button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 94
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41700000    # 15.0f

    .line 95
    invoke-virtual {p2, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 96
    const-string v1, "sans-serif-medium"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_1

    .line 97
    iget v0, p0, Lee/klarulor/allowance/SettingsUi;->onPrimary:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lee/klarulor/allowance/SettingsUi;->text:I

    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setTextColor(I)V

    if-eqz p3, :cond_2

    const/16 v0, 0x11

    goto :goto_1

    :cond_2
    const v0, 0x800013

    .line 98
    :goto_1
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 99
    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v3

    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v0

    invoke-direct {p0, v2}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v2

    invoke-virtual {p2, v1, v3, v0, v2}, Landroid/widget/Button;->setPadding(IIII)V

    const/high16 v0, 0x42480000    # 50.0f

    .line 100
    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 101
    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setMinimumHeight(I)V

    const/4 v0, 0x0

    .line 102
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 103
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    iget v1, p0, Lee/klarulor/allowance/SettingsUi;->ripple:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    if-eqz p3, :cond_3

    .line 104
    iget p3, p0, Lee/klarulor/allowance/SettingsUi;->primary:I

    goto :goto_2

    :cond_3
    iget p3, p0, Lee/klarulor/allowance/SettingsUi;->raised:I

    :goto_2
    const/16 v2, 0xf

    invoke-direct {p0, p3, v2}, Lee/klarulor/allowance/SettingsUi;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    const/4 v3, -0x1

    invoke-direct {p0, v3, v2}, Lee/klarulor/allowance/SettingsUi;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-direct {v0, v1, p3, v2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 103
    invoke-virtual {p2, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    invoke-direct {p0, p1, p2, p4}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private card(Landroid/widget/LinearLayout;)Landroid/widget/LinearLayout;
    .locals 5

    .line 117
    invoke-direct {p0}, Lee/klarulor/allowance/SettingsUi;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 118
    iget v1, p0, Lee/klarulor/allowance/SettingsUi;->surface:I

    const/16 v2, 0x18

    invoke-direct {p0, v1, v2}, Lee/klarulor/allowance/SettingsUi;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41800000    # 16.0f

    .line 119
    invoke-direct {p0, v1}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v2

    const/high16 v3, 0x41700000    # 15.0f

    invoke-direct {p0, v3}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/16 v1, 0xa

    .line 120
    invoke-direct {p0, p1, v0, v1}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-object v0
.end method

.method private column()Landroid/widget/LinearLayout;
    .locals 2

    .line 63
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 64
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 50
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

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

.method private insets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 316
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 317
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    .line 318
    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 317
    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 319
    iget v1, v0, Landroid/graphics/Insets;->left:I

    iget v2, v0, Landroid/graphics/Insets;->top:I

    iget v3, v0, Landroid/graphics/Insets;->right:I

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_0

    .line 321
    :cond_0
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    move-result v0

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v1

    .line 322
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    move-result v2

    invoke-virtual {p2}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result v3

    .line 321
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    :goto_0
    return-object p2
.end method

.method private matches(Landroid/view/View;Ljava/lang/String;)Z
    .locals 1

    .line 59
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private rounded(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 69
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    int-to-float p2, p2

    .line 70
    invoke-direct {p0, p2}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 71
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    return-object v0
.end method

.method private s(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 54
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v1}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f050023

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourcePackageName(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_0

    .line 55
    const-string p1, ""

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;I)V
    .locals 3

    .line 125
    invoke-direct {p0, p2}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget v0, p0, Lee/klarulor/allowance/SettingsUi;->text:I

    const/high16 v1, 0x41900000    # 18.0f

    const/4 v2, 0x1

    invoke-direct {p0, p2, v1, v0, v2}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 126
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    :cond_0
    const/high16 v0, 0x40a00000    # 5.0f

    .line 127
    invoke-direct {p0, v0}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 128
    invoke-direct {p0, p1, p2, p3}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private sizeChanged(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 329
    move-object p3, p1

    check-cast p3, Landroid/widget/ScrollView;

    const/4 p5, 0x0

    .line 330
    invoke-virtual {p3, p5}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/LinearLayout;

    .line 331
    invoke-virtual {p3, p5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    sub-int/2addr p4, p2

    .line 333
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    sub-int/2addr p4, p2

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result p1

    sub-int/2addr p4, p1

    const/4 p1, 0x1

    if-ge p4, p1, :cond_1

    return-void

    :cond_1
    const p1, 0x44188000    # 610.0f

    .line 335
    invoke-direct {p0, p1}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 336
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    iget p2, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-eq p2, p1, :cond_2

    .line 337
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout$LayoutParams;

    .line 338
    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->width:I

    .line 339
    invoke-virtual {p3, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method private status(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 110
    :cond_0
    iget v0, p0, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 111
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, 0x0

    .line 112
    invoke-virtual {p2, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v0, 0x6

    .line 113
    invoke-direct {p0, p1, p2, v0}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private step(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/Button;Z)V
    .locals 8

    .line 133
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x30

    .line 134
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v1, 0x0

    .line 135
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Lee/klarulor/allowance/SettingsUi;->accent:I

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v5, 0x1

    invoke-direct {p0, v2, v4, v3, v5}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    .line 137
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    iget v3, p0, Lee/klarulor/allowance/SettingsUi;->chip:I

    const/16 v6, 0x12

    invoke-direct {p0, v3, v6}, Lee/klarulor/allowance/SettingsUi;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x2

    .line 139
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 140
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42000000    # 32.0f

    invoke-direct {p0, v6}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v6

    invoke-direct {v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    invoke-direct {p0}, Lee/klarulor/allowance/SettingsUi;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 142
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x41400000    # 12.0f

    .line 143
    invoke-direct {p0, v6}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v6

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 144
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-direct {p0, p3}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/high16 v3, 0x41880000    # 17.0f

    iget v6, p0, Lee/klarulor/allowance/SettingsUi;->text:I

    invoke-direct {p0, p3, v3, v6, v5}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p3

    const/high16 v3, 0x40800000    # 4.0f

    .line 146
    invoke-direct {p0, v3}, Lee/klarulor/allowance/SettingsUi;->dp(F)I

    move-result v3

    invoke-virtual {p3, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 147
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1c

    if-lt v3, v6, :cond_0

    invoke-virtual {p3, v5}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    .line 148
    :cond_0
    invoke-direct {p0, v2, p3, v1}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 149
    invoke-direct {p0, p4}, Lee/klarulor/allowance/SettingsUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iget p4, p0, Lee/klarulor/allowance/SettingsUi;->muted:I

    invoke-direct {p0, p3, v4, p4, v1}, Lee/klarulor/allowance/SettingsUi;->words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;

    move-result-object p3

    const/4 p4, 0x4

    invoke-direct {p0, v2, p3, p4}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 150
    invoke-direct {p0, v2, p5}, Lee/klarulor/allowance/SettingsUi;->status(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    const/16 p3, 0x9

    .line 151
    invoke-direct {p0, v2, p6, p7, p3}, Lee/klarulor/allowance/SettingsUi;->button(Landroid/widget/LinearLayout;Landroid/widget/Button;ZI)V

    if-ne p2, v5, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x10

    .line 152
    :goto_0
    invoke-direct {p0, p1, v0, v1}, Lee/klarulor/allowance/SettingsUi;->add(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    return-void
.end method

.method private words(Ljava/lang/CharSequence;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 76
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 79
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p4, :cond_0

    .line 80
    const-string p1, "sans-serif-medium"

    goto :goto_0

    :cond_0
    const-string p1, "sans-serif"

    :goto_0
    const/4 p2, 0x0

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method
