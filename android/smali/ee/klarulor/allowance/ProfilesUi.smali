.class final Lee/klarulor/allowance/ProfilesUi;
.super Ljava/lang/Object;
.source "ProfilesUi.java"


# instance fields
.field private final a:Lee/klarulor/allowance/Main;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/Main;)V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    return-void
.end method

.method static synthetic access$0(Lee/klarulor/allowance/ProfilesUi;)V
    .locals 0

    .line 50
    invoke-direct {p0}, Lee/klarulor/allowance/ProfilesUi;->select()V

    return-void
.end method

.method static synthetic access$1(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->editName(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2(Lee/klarulor/allowance/ProfilesUi;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Lee/klarulor/allowance/ProfilesUi;->manage()V

    return-void
.end method

.method static synthetic access$3(Lee/klarulor/allowance/ProfilesUi;)V
    .locals 0

    .line 147
    invoke-direct {p0}, Lee/klarulor/allowance/ProfilesUi;->widgetList()V

    return-void
.end method

.method static synthetic access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;
    .locals 0

    .line 15
    iget-object p0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    return-object p0
.end method

.method static synthetic access$5(Lee/klarulor/allowance/ProfilesUi;Z)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->changed(Z)V

    return-void
.end method

.method static synthetic access$6(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->actions(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$7(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V
    .locals 0

    .line 113
    invoke-direct {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->confirmRemoval(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$8(Lee/klarulor/allowance/ProfilesUi;I)V
    .locals 0

    .line 189
    invoke-direct {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->widgetMode(I)V

    return-void
.end method

.method static synthetic access$9(Lee/klarulor/allowance/ProfilesUi;ILjava/lang/String;)V
    .locals 0

    .line 162
    invoke-direct {p0, p1, p2}, Lee/klarulor/allowance/ProfilesUi;->comparisonProfiles(ILjava/lang/String;)V

    return-void
.end method

.method private actions(Ljava/lang/String;)V
    .locals 4

    .line 103
    const-string v0, "default"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "profile_rename"

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    new-array v0, v1, [Ljava/lang/String;

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 104
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    const-string v2, "profile_remove"

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 105
    :goto_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v2, p1}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 106
    new-instance v2, Lee/klarulor/allowance/ProfilesUi$8;

    invoke-direct {v2, p0, p1}, Lee/klarulor/allowance/ProfilesUi$8;-><init>(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 110
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private changed(Z)V
    .locals 1

    .line 39
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 40
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    if-eqz p1, :cond_0

    .line 41
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {p1}, Lee/klarulor/allowance/Main;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {p1}, Lee/klarulor/allowance/Main;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {p1}, Lee/klarulor/allowance/Main;->recreate()V

    :cond_0
    return-void
.end method

.method private comparisonProfiles(ILjava/lang/String;)V
    .locals 9

    .line 163
    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 164
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object v0

    .line 165
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v2, v1, [Z

    const/4 v1, 0x0

    move v4, v1

    .line 166
    :goto_0
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-lt v4, v5, :cond_0

    .line 167
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "profile_compare_select"

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 168
    invoke-direct {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->names(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lee/klarulor/allowance/ProfilesUi$11;

    invoke-direct {v4, p0, v2}, Lee/klarulor/allowance/ProfilesUi$11;-><init>(Lee/klarulor/allowance/ProfilesUi;[Z)V

    invoke-virtual {v0, v1, v2, v4}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    const/4 v4, 0x0

    .line 172
    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v6

    .line 173
    invoke-virtual {v6}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 174
    invoke-virtual {v6, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v7

    new-instance v8, Lee/klarulor/allowance/ProfilesUi$12;

    move-object v0, v8

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lee/klarulor/allowance/ProfilesUi$12;-><init>(Lee/klarulor/allowance/ProfilesUi;[ZLjava/util/ArrayList;ILjava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v7, v8}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 166
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    const/4 v5, 0x1

    :goto_1
    aput-boolean v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method private confirmRemoval(Ljava/lang/String;)V
    .locals 4

    .line 114
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "profile_remove"

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 115
    new-instance v2, Ljava/lang/StringBuilder;

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v3, p1}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "profile_remove_detail"

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    .line 116
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 117
    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lee/klarulor/allowance/ProfilesUi$9;

    invoke-direct {v2, p0, p1}, Lee/klarulor/allowance/ProfilesUi$9;-><init>(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private editName(Ljava/lang/String;)V
    .locals 5

    .line 62
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 63
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 64
    const-string v2, "profile_name"

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 65
    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0x3c

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    if-eqz p1, :cond_0

    .line 67
    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v1, p1}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 68
    invoke-virtual {v0}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 70
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {v2}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v4, 0x41a00000    # 20.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 72
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 73
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 74
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-nez p1, :cond_1

    .line 75
    const-string v3, "profile_add"

    goto :goto_0

    :cond_1
    const-string v3, "profile_rename"

    :goto_0
    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    .line 76
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x104000a

    .line 77
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 78
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 79
    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lee/klarulor/allowance/ProfilesUi$6;

    invoke-direct {v3, p0, v0, p1, v1}, Lee/klarulor/allowance/ProfilesUi$6;-><init>(Lee/klarulor/allowance/ProfilesUi;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private manage()V
    .locals 4

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v1}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 96
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "profile_manage"

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 97
    invoke-direct {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->names(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lee/klarulor/allowance/ProfilesUi$7;

    invoke-direct {v3, p0, v0}, Lee/klarulor/allowance/ProfilesUi$7;-><init>(Lee/klarulor/allowance/ProfilesUi;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 99
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private modeTitle(I)Ljava/lang/String;
    .locals 4

    .line 138
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    .line 139
    const-string v1, "follow"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p1, "profile_follow"

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 140
    :cond_0
    const-string v1, "cycle"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, " \u00b7 "

    if-eqz v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "profile_cycle"

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v1, p1}, Lee/klarulor/allowance/Profiles;->widgetProfile(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 141
    :cond_1
    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "stack"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "profile_stack"

    goto :goto_0

    :cond_2
    const-string v0, "profile_segments"

    :goto_0
    invoke-virtual {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->comparisonIds(Landroid/content/Context;I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 143
    :cond_3
    const-string v1, "pin:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->widgetProfile(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 144
    :cond_4
    const-string p1, "profile_none"

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private names(Ljava/util/ArrayList;)[Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 45
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 46
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lt v1, v2, :cond_0

    return-object v0

    :cond_0
    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private select()V
    .locals 5

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v1}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 52
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "profile_select"

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 53
    invoke-direct {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->names(Ljava/util/ArrayList;)[Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v3}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    new-instance v4, Lee/klarulor/allowance/ProfilesUi$5;

    invoke-direct {v4, p0, v0}, Lee/klarulor/allowance/ProfilesUi$5;-><init>(Lee/klarulor/allowance/ProfilesUi;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 58
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private widgetList()V
    .locals 7

    .line 148
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->widgetIds(Landroid/content/Context;)[I

    move-result-object v0

    .line 149
    array-length v1, v0

    const/4 v2, 0x0

    const-string v3, "profile_widgets"

    if-nez v1, :cond_0

    .line 150
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "profile_no_widgets"

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    .line 151
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 154
    :cond_0
    array-length v1, v0

    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    .line 155
    :goto_0
    array-length v5, v0

    if-lt v4, v5, :cond_1

    .line 156
    new-instance v4, Landroid/app/AlertDialog$Builder;

    iget-object v5, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 157
    new-instance v4, Lee/klarulor/allowance/ProfilesUi$10;

    invoke-direct {v4, p0, v0}, Lee/klarulor/allowance/ProfilesUi$10;-><init>(Lee/klarulor/allowance/ProfilesUi;[I)V

    invoke-virtual {v3, v1, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    .line 159
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 155
    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "profile_widget"

    invoke-virtual {p0, v6}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v6, " #"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v0, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v6, v0, v4

    invoke-direct {p0, v6}, Lee/klarulor/allowance/ProfilesUi;->modeTitle(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0
.end method

.method private widgetMode(I)V
    .locals 6

    .line 190
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->list(Landroid/content/Context;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 191
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 192
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 193
    const-string v3, "follow"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "profile_follow"

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 194
    const-string v3, "cycle"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "profile_cycle"

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 195
    const-string v3, "stack"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "profile_stack"

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 196
    const-string v3, "segments"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v3, "profile_segments"

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 197
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_0

    .line 201
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-direct {v0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "profile_widget"

    invoke-virtual {p0, v4}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, " #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x0

    .line 202
    new-array v3, v3, [Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v3, p1}, Lee/klarulor/allowance/Profiles;->mode(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 203
    new-instance v4, Lee/klarulor/allowance/ProfilesUi$13;

    invoke-direct {v4, p0, v1, p1}, Lee/klarulor/allowance/ProfilesUi$13;-><init>(Lee/klarulor/allowance/ProfilesUi;Ljava/util/ArrayList;I)V

    .line 202
    invoke-virtual {v0, v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 212
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 197
    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 198
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "pin:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 199
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "profile_pin"

    invoke-virtual {p0, v5}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v5, v3}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0
.end method


# virtual methods
.method bind(Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/Button;)V
    .locals 3

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "profile_current"

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v1}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lee/klarulor/allowance/Profiles;->name(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 21
    const-string v0, "profile_add"

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 22
    const-string v0, "profile_manage"

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 23
    const-string v0, "profile_widgets"

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 24
    new-instance v0, Lee/klarulor/allowance/ProfilesUi$1;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/ProfilesUi$1;-><init>(Lee/klarulor/allowance/ProfilesUi;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 27
    new-instance p1, Lee/klarulor/allowance/ProfilesUi$2;

    invoke-direct {p1, p0}, Lee/klarulor/allowance/ProfilesUi$2;-><init>(Lee/klarulor/allowance/ProfilesUi;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 30
    new-instance p1, Lee/klarulor/allowance/ProfilesUi$3;

    invoke-direct {p1, p0}, Lee/klarulor/allowance/ProfilesUi$3;-><init>(Lee/klarulor/allowance/ProfilesUi;)V

    invoke-virtual {p3, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    new-instance p1, Lee/klarulor/allowance/ProfilesUi$4;

    invoke-direct {p1, p0}, Lee/klarulor/allowance/ProfilesUi$4;-><init>(Lee/klarulor/allowance/ProfilesUi;)V

    invoke-virtual {p4, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method s(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi;->a:Lee/klarulor/allowance/Main;

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->label(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
