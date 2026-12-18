.class public final Lee/klarulor/allowance/Main;
.super Landroid/app/Activity;
.source "Main.java"


# instance fields
.field box:Landroid/widget/LinearLayout;

.field final clock:Landroid/os/Handler;

.field info:Landroid/widget/TextView;

.field key:Landroid/widget/EditText;

.field localLogin:Landroid/widget/Button;

.field localLogout:Landroid/widget/Button;

.field localState:Landroid/widget/TextView;

.field loginDialog:Landroid/app/AlertDialog;

.field loginThread:Ljava/lang/Thread;

.field periodButton:Landroid/widget/Button;

.field final periodTick:Ljava/lang/Runnable;

.field snapshot:Landroid/widget/EditText;

.field url:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 42
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lee/klarulor/allowance/Main;->clock:Landroid/os/Handler;

    .line 43
    new-instance v0, Lee/klarulor/allowance/Main$1;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/Main$1;-><init>(Lee/klarulor/allowance/Main;)V

    iput-object v0, p0, Lee/klarulor/allowance/Main;->periodTick:Ljava/lang/Runnable;

    return-void
.end method

.method static activityAction$button$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 177
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 178
    return-void
.end method

.method static activityAction$onCreate$19(I)[Ljava/lang/String;
    .locals 0

    .line 484
    new-array p0, p0, [Ljava/lang/String;

    return-object p0
.end method

.method static synthetic lambda$button$4(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 184
    invoke-static {p0, p1}, Lee/klarulor/allowance/Main;->activityAction$button$4(Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method

.method static synthetic lambda$m8activityAction$onCreate$21$eeklarulorallowanceMain$23(I)[Ljava/lang/String;
    .locals 0

    .line 480
    invoke-static {p0}, Lee/klarulor/allowance/Main;->activityAction$onCreate$19(I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$onCreate$15(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 396
    sub-int/2addr p3, p1

    sub-int/2addr p7, p5

    if-eq p3, p7, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->requestApplyInsets()V

    .line 397
    :cond_0
    return-void
.end method

.method static synthetic lambda$onCreate$17()V
    .locals 0

    .line 407
    return-void
.end method

.method static synthetic lambda$onCreate$20(Landroid/widget/LinearLayout;)V
    .locals 1

    .line 427
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x8

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method arm()V
    .locals 7

    .line 52
    iget-object v0, p0, Lee/klarulor/allowance/Main;->clock:Landroid/os/Handler;

    iget-object v1, p0, Lee/klarulor/allowance/Main;->periodTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 53
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->interval(Landroid/content/Context;)I

    move-result v0

    .line 54
    const/16 v1, 0xf

    if-ge v0, v1, :cond_0

    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 57
    iget-object v1, p0, Lee/klarulor/allowance/Main;->clock:Landroid/os/Handler;

    iget-object v2, p0, Lee/klarulor/allowance/Main;->periodTick:Ljava/lang/Runnable;

    int-to-long v3, v0

    const-wide/32 v5, 0xea60

    mul-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    nop

    .line 58
    return-void

    .line 55
    :cond_0
    return-void
.end method

.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 368
    invoke-static {p1}, Lee/klarulor/allowance/Language;->wrap(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lee/klarulor/allowance/Profiles;->screen(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 369
    return-void
.end method

.method button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;
    .locals 1

    .line 181
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 182
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 183
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 184
    new-instance p1, Lee/klarulor/allowance/Main$6;

    invoke-direct {p1, p2}, Lee/klarulor/allowance/Main$6;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 185
    iget-object p1, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    return-object v0
.end method

.method dp(I)I
    .locals 1

    .line 166
    int-to-float p1, p1

    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method input(Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 1

    .line 190
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 191
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 192
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 193
    iget-object p1, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 194
    return-object v0
.end method

.method label(Ljava/lang/String;I)V
    .locals 1

    .line 170
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 173
    iget-object p1, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    return-void
.end method

.method synthetic lambda$m18activityAction$reload$2$eeklarulorallowanceMain$1$ee-klarulor-allowance-Main(Z)V
    .locals 0

    .line 96
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m16activityAction$reload$0$eeklarulorallowanceMain(Z)V

    return-void
.end method

.method synthetic lambda$m18activityAction$reload$2$eeklarulorallowanceMain$2$ee-klarulor-allowance-Main(Ljava/lang/Exception;)V
    .locals 0

    .line 99
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m17activityAction$reload$1$eeklarulorallowanceMain(Ljava/lang/Exception;)V

    return-void
.end method

.method synthetic lambda$m24activityAction$signInLocal$6$eeklarulorallowanceMain$7$ee-klarulor-allowance-Main(Ljava/lang/String;)V
    .locals 0

    .line 247
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m23activityAction$signInLocal$5$eeklarulorallowanceMain(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$m26activityAction$signInLocal$8$eeklarulorallowanceMain$6$ee-klarulor-allowance-Main(Ljava/lang/String;)V
    .locals 0

    .line 237
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m25activityAction$signInLocal$7$eeklarulorallowanceMain(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$m28activityAction$signOutLocal$14$eeklarulorallowanceMain$13$ee-klarulor-allowance-Main(Ljava/lang/String;)V
    .locals 0

    .line 333
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m27activityAction$signOutLocal$13$eeklarulorallowanceMain(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$m5activityAction$onCreate$17$eeklarulorallowanceMain$21$ee-klarulor-allowance-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 454
    invoke-virtual {p0, p1, p2}, Lee/klarulor/allowance/Main;->m4activityAction$onCreate$16$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method synthetic lambda$m8activityAction$onCreate$21$eeklarulorallowanceMain$22$ee-klarulor-allowance-Main(I)Ljava/lang/String;
    .locals 0

    .line 480
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$m8activityAction$onCreate$21$eeklarulorallowanceMain$24$ee-klarulor-allowance-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 480
    invoke-virtual {p0, p1, p2}, Lee/klarulor/allowance/Main;->m7activityAction$onCreate$20$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method synthetic lambda$onCreate$14$ee-klarulor-allowance-Main(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 390
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-virtual {p3, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 391
    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    const/16 v2, 0x26c

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v2

    sub-int/2addr p2, v2

    div-int/lit8 p2, p2, 0x2

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 392
    iget v1, v0, Landroid/graphics/Insets;->left:I

    add-int/2addr v1, p2

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v2

    iget v3, v0, Landroid/graphics/Insets;->top:I

    add-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Insets;->right:I

    add-int/2addr p2, v3

    const/16 v3, 0x18

    invoke-virtual {p0, v3}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v3

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v3, v0

    invoke-virtual {p1, v1, v2, p2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 393
    return-object p3
.end method

.method synthetic lambda$onCreate$16$ee-klarulor-allowance-Main()V
    .locals 1

    .line 405
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->reload(Z)V

    return-void
.end method

.method synthetic lambda$onCreate$18$ee-klarulor-allowance-Main(Landroid/widget/Button;)V
    .locals 1

    .line 408
    invoke-static {p0}, Lee/klarulor/allowance/Appearance;->summary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$onCreate$19$ee-klarulor-allowance-Main(Landroid/widget/Button;Landroid/view/View;)V
    .locals 0

    .line 408
    new-instance p2, Lee/klarulor/allowance/Main$7;

    invoke-direct {p2, p0, p1}, Lee/klarulor/allowance/Main$7;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    invoke-static {p0, p2}, Lee/klarulor/allowance/Appearance;->show(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$pickPeriod$3$ee-klarulor-allowance-Main([ILandroid/content/DialogInterface;I)V
    .locals 0

    .line 123
    invoke-virtual {p0, p1, p2, p3}, Lee/klarulor/allowance/Main;->m15activityAction$pickPeriod$3$eeklarulorallowanceMain([ILandroid/content/DialogInterface;I)V

    return-void
.end method

.method synthetic lambda$reload$0$ee-klarulor-allowance-Main(Z)V
    .locals 0

    .line 77
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m18activityAction$reload$2$eeklarulorallowanceMain(Z)V

    return-void
.end method

.method synthetic lambda$showDeviceCode$10$ee-klarulor-allowance-Main(Landroid/content/DialogInterface;)V
    .locals 0

    .line 279
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m20activityAction$showDeviceCode$11$eeklarulorallowanceMain(Landroid/content/DialogInterface;)V

    return-void
.end method

.method synthetic lambda$showDeviceCode$11$ee-klarulor-allowance-Main(Landroid/view/View;)V
    .locals 0

    .line 281
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->m21activityAction$showDeviceCode$12$eeklarulorallowanceMain(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showDeviceCode$8$ee-klarulor-allowance-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 277
    invoke-virtual {p0, p1, p2}, Lee/klarulor/allowance/Main;->m22activityAction$showDeviceCode$9$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method synthetic lambda$showDeviceCode$9$ee-klarulor-allowance-Main(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 277
    invoke-virtual {p0, p1, p2}, Lee/klarulor/allowance/Main;->m19activityAction$showDeviceCode$10$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method synthetic lambda$signInLocal$5$ee-klarulor-allowance-Main()V
    .locals 0

    .line 221
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->m26activityAction$signInLocal$8$eeklarulorallowanceMain()V

    return-void
.end method

.method synthetic lambda$signOutLocal$12$ee-klarulor-allowance-Main()V
    .locals 0

    .line 321
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->m28activityAction$signOutLocal$14$eeklarulorallowanceMain()V

    return-void
.end method

.method localStatus()V
    .locals 3

    .line 207
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    if-nez v0, :cond_0

    .line 208
    return-void

    .line 210
    :cond_0
    invoke-static {p0}, Lee/klarulor/allowance/LocalCodex;->active(Landroid/content/Context;)Z

    move-result v0

    .line 211
    iget-object v1, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const v2, 0x7f050011

    goto :goto_0

    :cond_1
    const v2, 0x7f050016

    :goto_0
    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v1, p0, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/Button;->setVisibility(I)V

    .line 213
    return-void
.end method

.method m10activityAction$onCreate$23$eeklarulorallowanceMain()V
    .locals 2

    .line 502
    :try_start_0
    iget-object v0, p0, Lee/klarulor/allowance/Main;->snapshot:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lee/klarulor/allowance/Data;->save(Landroid/content/Context;Ljava/lang/String;)V

    .line 503
    iget-object v0, p0, Lee/klarulor/allowance/Main;->snapshot:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 504
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 505
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->status()V

    .line 506
    const v0, 0x7f050030

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 509
    goto :goto_0

    .line 507
    :catch_0
    move-exception v0

    .line 508
    const v0, 0x7f05002f

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 510
    :goto_0
    return-void
.end method

.method m11activityAction$onCreate$24$eeklarulorallowanceMain()V
    .locals 2

    .line 514
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lee/klarulor/allowance/FastSync;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->stopService(Landroid/content/Intent;)Z

    nop

    .line 515
    return-void
.end method

.method m12activityAction$onCreate$25$eeklarulorallowanceMain()V
    .locals 1

    .line 519
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->reload(Z)V

    .line 520
    return-void
.end method

.method m13activityAction$onCreate$26$eeklarulorallowanceMain()V
    .locals 4

    .line 524
    invoke-static {p0}, Lee/klarulor/allowance/LocalCodex;->active(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 525
    const v0, 0x7f050015

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 526
    return-void

    .line 528
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/Main;->url:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 529
    iget-object v1, p0, Lee/klarulor/allowance/Main;->key:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 531
    :try_start_0
    invoke-static {v0, v1}, Lee/klarulor/allowance/RefreshJob;->validate(Ljava/lang/String;Ljava/lang/String;)Ljava/net/URI;

    nop

    .line 532
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "url"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "key"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 533
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    .line 534
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 535
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->reload(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 538
    goto :goto_0

    .line 536
    :catch_0
    move-exception v0

    .line 537
    const v0, 0x7f050007

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 539
    :goto_0
    return-void
.end method

.method m14activityAction$onCreate$27$eeklarulorallowanceMain()V
    .locals 2

    .line 543
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "url"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 544
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->cancel(Landroid/content/Context;)V

    .line 545
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lee/klarulor/allowance/FastSync;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->stopService(Landroid/content/Intent;)Z

    nop

    .line 546
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 547
    iget-object v0, p0, Lee/klarulor/allowance/Main;->url:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 548
    iget-object v0, p0, Lee/klarulor/allowance/Main;->key:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 549
    const v0, 0x7f050035

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 550
    return-void
.end method

.method m15activityAction$pickPeriod$3$eeklarulorallowanceMain([ILandroid/content/DialogInterface;I)V
    .locals 1

    .line 128
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 129
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "refresh_minutes"

    aget p1, p1, p3

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 130
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lee/klarulor/allowance/FastSync;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->stopService(Landroid/content/Intent;)Z

    nop

    .line 131
    iget-object p1, p0, Lee/klarulor/allowance/Main;->periodButton:Landroid/widget/Button;

    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->periodText()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 132
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    .line 133
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 134
    return-void
.end method

.method m16activityAction$reload$0$eeklarulorallowanceMain(Z)V
    .locals 0

    .line 85
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 86
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->status()V

    .line 87
    if-eqz p1, :cond_0

    .line 88
    const p1, 0x7f050038

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 90
    :cond_0
    return-void
.end method

.method m17activityAction$reload$1$eeklarulorallowanceMain(Ljava/lang/Exception;)V
    .locals 1

    .line 106
    instance-of v0, p1, Lee/klarulor/allowance/LocalCodex$Problem;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p1, 0x7f050021

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 107
    return-void
.end method

.method m18activityAction$reload$2$eeklarulorallowanceMain(Z)V
    .locals 1

    .line 95
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->refresh(Landroid/content/Context;)V

    .line 96
    new-instance v0, Lee/klarulor/allowance/Main$2;

    invoke-direct {v0, p0, p1}, Lee/klarulor/allowance/Main$2;-><init>(Lee/klarulor/allowance/Main;Z)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    goto :goto_0

    .line 97
    :catch_0
    move-exception v0

    .line 98
    if-eqz p1, :cond_0

    .line 99
    new-instance p1, Lee/klarulor/allowance/Main$3;

    invoke-direct {p1, p0, v0}, Lee/klarulor/allowance/Main$3;-><init>(Lee/klarulor/allowance/Main;Ljava/lang/Exception;)V

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 102
    :cond_0
    :goto_0
    return-void
.end method

.method m19activityAction$showDeviceCode$10$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 295
    iget-object p1, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    .line 296
    if-eqz p1, :cond_0

    .line 297
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 299
    :cond_0
    return-void
.end method

.method m20activityAction$showDeviceCode$11$eeklarulorallowanceMain(Landroid/content/DialogInterface;)V
    .locals 0

    .line 303
    iget-object p1, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    .line 304
    if-eqz p1, :cond_0

    .line 305
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 307
    :cond_0
    return-void
.end method

.method m21activityAction$showDeviceCode$12$eeklarulorallowanceMain(Landroid/view/View;)V
    .locals 2

    .line 312
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "https://auth.openai.com/codex/device"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "android.intent.category.BROWSABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 315
    goto :goto_0

    .line 313
    :catch_0
    move-exception p1

    .line 314
    const p1, 0x7f050014

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 316
    :goto_0
    return-void
.end method

.method m22activityAction$showDeviceCode$9$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 287
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.VIEW"

    const-string v0, "https://auth.openai.com/codex/device"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p2, "android.intent.category.BROWSABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 290
    goto :goto_0

    .line 288
    :catch_0
    move-exception p1

    .line 289
    const p1, 0x7f050014

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 291
    :goto_0
    return-void
.end method

.method m23activityAction$signInLocal$5$eeklarulorallowanceMain(Ljava/lang/String;)V
    .locals 0

    .line 242
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->showDeviceCode(Ljava/lang/String;)V

    .line 243
    return-void
.end method

.method m24activityAction$signInLocal$6$eeklarulorallowanceMain(Ljava/lang/String;)V
    .locals 1

    .line 247
    new-instance v0, Lee/klarulor/allowance/Main$8;

    invoke-direct {v0, p0, p1}, Lee/klarulor/allowance/Main$8;-><init>(Lee/klarulor/allowance/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 248
    return-void
.end method

.method m25activityAction$signInLocal$7$eeklarulorallowanceMain(Ljava/lang/String;)V
    .locals 2

    .line 252
    const/4 v0, 0x0

    iput-object v0, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    .line 253
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isDestroyed()Z

    move-result v1

    if-nez v1, :cond_2

    .line 256
    iget-object v1, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    .line 257
    if-eqz v1, :cond_0

    .line 258
    invoke-virtual {v1}, Landroid/app/AlertDialog;->dismiss()V

    .line 259
    iput-object v0, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    .line 261
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 262
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->localStatus()V

    .line 263
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->status()V

    .line 264
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 265
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    .line 266
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 267
    if-eqz p1, :cond_1

    .line 268
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    :cond_1
    return-void

    .line 254
    :cond_2
    return-void
.end method

.method m26activityAction$signInLocal$8$eeklarulorallowanceMain()V
    .locals 2

    .line 228
    nop

    .line 230
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->scopedApp(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lee/klarulor/allowance/Main$13;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$13;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-static {v0, v1}, Lee/klarulor/allowance/LocalCodex;->signIn(Landroid/content/Context;Lee/klarulor/allowance/LocalCodex$Code;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 233
    :catch_0
    move-exception v0

    .line 234
    instance-of v1, v0, Lee/klarulor/allowance/LocalCodex$Problem;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_0
    const v0, 0x7f050014

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 231
    :catch_1
    move-exception v0

    .line 232
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 235
    :goto_0
    nop

    .line 236
    const/4 v0, 0x0

    :goto_1
    nop

    .line 237
    new-instance v1, Lee/klarulor/allowance/Main$14;

    invoke-direct {v1, p0, v0}, Lee/klarulor/allowance/Main$14;-><init>(Lee/klarulor/allowance/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 238
    return-void
.end method

.method m27activityAction$signOutLocal$13$eeklarulorallowanceMain(Ljava/lang/String;)V
    .locals 2

    .line 338
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    .line 341
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 342
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 343
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->localStatus()V

    .line 344
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->status()V

    .line 345
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 346
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->schedule(Landroid/content/Context;)V

    .line 347
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 348
    if-eqz p1, :cond_0

    .line 349
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 351
    :cond_0
    return-void

    .line 339
    :cond_1
    return-void
.end method

.method m28activityAction$signOutLocal$14$eeklarulorallowanceMain()V
    .locals 2

    .line 326
    nop

    .line 328
    :try_start_0
    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->scopedApp(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/LocalCodex;->signOut(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 331
    const/4 v0, 0x0

    goto :goto_0

    .line 329
    :catch_0
    move-exception v0

    .line 330
    instance-of v1, v0, Lee/klarulor/allowance/LocalCodex$Problem;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const v0, 0x7f050014

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 332
    :goto_0
    nop

    .line 333
    new-instance v1, Lee/klarulor/allowance/Main$34;

    invoke-direct {v1, p0, v0}, Lee/klarulor/allowance/Main$34;-><init>(Lee/klarulor/allowance/Main;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 334
    return-void
.end method

.method m4activityAction$onCreate$16$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 459
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 460
    invoke-static {p0}, Lee/klarulor/allowance/Language;->current(Landroid/content/Context;)I

    move-result p1

    if-ne p2, p1, :cond_0

    .line 461
    return-void

    .line 463
    :cond_0
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    sget-object v0, Lee/klarulor/allowance/Language;->CODES:[Ljava/lang/String;

    aget-object p2, v0, p2

    const-string v0, "locale"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 464
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 465
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->recreate()V

    .line 466
    return-void
.end method

.method m5activityAction$onCreate$17$eeklarulorallowanceMain()V
    .locals 4

    .line 454
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f050010

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v1, Lee/klarulor/allowance/Language;->NAMES:[Ljava/lang/String;

    invoke-static {p0}, Lee/klarulor/allowance/Language;->current(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lee/klarulor/allowance/Main$9;

    invoke-direct {v3, p0}, Lee/klarulor/allowance/Main$9;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    nop

    .line 455
    return-void
.end method

.method m6activityAction$onCreate$18$eeklarulorallowanceMain()V
    .locals 3

    .line 470
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 471
    invoke-virtual {v0}, Landroid/appwidget/AppWidgetManager;->isRequestPinAppWidgetSupported()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 472
    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lee/klarulor/allowance/Widget;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Landroid/appwidget/AppWidgetManager;->requestPinAppWidget(Landroid/content/ComponentName;Landroid/os/Bundle;Landroid/app/PendingIntent;)Z

    goto :goto_0

    .line 474
    :cond_0
    const v0, 0x7f05001e

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 476
    :goto_0
    return-void
.end method

.method m7activityAction$onCreate$20$eeklarulorallowanceMain(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 489
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "shape"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 490
    invoke-static {p0}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 491
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 492
    return-void
.end method

.method m8activityAction$onCreate$21$eeklarulorallowanceMain()V
    .locals 4

    .line 480
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f05003a

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v1, Lee/klarulor/allowance/Widget;->shapeLabels:[I

    invoke-static {v1}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v1

    new-instance v2, Lee/klarulor/allowance/Main$10;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$10;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-interface {v1, v2}, Ljava/util/stream/IntStream;->mapToObj(Ljava/util/function/IntFunction;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lee/klarulor/allowance/Main$11;

    invoke-direct {v2}, Lee/klarulor/allowance/Main$11;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->toArray(Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    invoke-static {p0}, Lee/klarulor/allowance/Widget;->shape(Landroid/content/Context;)I

    move-result v2

    new-instance v3, Lee/klarulor/allowance/Main$12;

    invoke-direct {v3, p0}, Lee/klarulor/allowance/Main$12;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    nop

    .line 481
    return-void
.end method

.method m9activityAction$onCreate$22$eeklarulorallowanceMain()V
    .locals 3

    .line 496
    new-instance v0, Landroid/content/Intent;

    const-string v1, "https://chatgpt.com/settings/usage"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->startActivity(Landroid/content/Intent;)V

    .line 497
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 381
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 382
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 383
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 384
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 385
    iput-object v0, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    .line 386
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 387
    const/16 v2, 0x14

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v3

    const/16 v4, 0x18

    invoke-virtual {p0, v4}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v2

    const/16 v5, 0x1c

    invoke-virtual {p0, v5}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 388
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 389
    new-instance v2, Lee/klarulor/allowance/Main$16;

    invoke-direct {v2, p0, v0}, Lee/klarulor/allowance/Main$16;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/LinearLayout;)V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 395
    new-instance v2, Lee/klarulor/allowance/Main$25;

    invoke-direct {v2}, Lee/klarulor/allowance/Main$25;-><init>()V

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 399
    :cond_0
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 400
    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->setContentView(Landroid/view/View;)V

    .line 401
    const p1, 0x7f050002

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x19

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->label(Ljava/lang/String;I)V

    .line 402
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lee/klarulor/allowance/Main;->info:Landroid/widget/TextView;

    .line 403
    iget-object p1, p0, Lee/klarulor/allowance/Main;->info:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 404
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->status()V

    .line 405
    const p1, 0x7f050023

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$26;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$26;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 406
    const p1, 0x7f050043

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 407
    invoke-static {p0}, Lee/klarulor/allowance/Appearance;->summary(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$27;

    invoke-direct {v2}, Lee/klarulor/allowance/Main$27;-><init>()V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    .line 408
    new-instance v2, Lee/klarulor/allowance/Main$28;

    invoke-direct {v2, p0, p1}, Lee/klarulor/allowance/Main$28;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V

    invoke-virtual {p1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 409
    const p1, 0x7f05003a

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$29;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$29;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 410
    const/high16 p1, 0x7f050000

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$30;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$30;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 411
    invoke-static {p0}, Lee/klarulor/allowance/LocalCodex;->available(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 412
    const p1, 0x7f05001a

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 413
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    .line 414
    iget-object p1, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 415
    const p1, 0x7f050018

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$31;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$31;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    .line 416
    const p1, 0x7f050019

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$32;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$32;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    .line 417
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->localStatus()V

    .line 419
    :cond_1
    const p1, 0x7f050041

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 420
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const v2, 0x7f050010

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " \u00b7 "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v2, Lee/klarulor/allowance/Language;->NAMES:[Ljava/lang/String;

    invoke-static {p0}, Lee/klarulor/allowance/Language;->current(Landroid/content/Context;)I

    move-result v3

    aget-object v2, v2, v3

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$33;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$33;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 421
    const p1, 0x7f050042

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 422
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->periodText()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$17;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$17;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->periodButton:Landroid/widget/Button;

    .line 423
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 424
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 425
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.SEND"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 426
    if-eqz v1, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    const/16 v2, 0x8

    :goto_0
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 427
    const v2, 0x7f050040

    invoke-virtual {p0, v2}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lee/klarulor/allowance/Main$18;

    invoke-direct {v3, p1}, Lee/klarulor/allowance/Main$18;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, v2, v3}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 428
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 429
    iput-object p1, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    .line 430
    const p1, 0x7f05001f

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lee/klarulor/allowance/Main$19;

    invoke-direct {v2, p0}, Lee/klarulor/allowance/Main$19;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 431
    const p1, 0x7f050004

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 432
    const p1, 0x7f050020

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    const v2, 0x20001

    invoke-virtual {p0, p1, v2}, Lee/klarulor/allowance/Main;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->snapshot:Landroid/widget/EditText;

    .line 433
    iget-object p1, p0, Lee/klarulor/allowance/Main;->snapshot:Landroid/widget/EditText;

    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 434
    if-eqz v1, :cond_3

    .line 435
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getCharSequenceExtra(Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object p1

    .line 436
    if-eqz p1, :cond_3

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v2, 0x3e80

    if-gt v1, v2, :cond_3

    iget-object v1, p0, Lee/klarulor/allowance/Main;->snapshot:Landroid/widget/EditText;

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 438
    :cond_3
    const p1, 0x7f05000f

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lee/klarulor/allowance/Main$20;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$20;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 439
    const p1, 0x7f050034

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->section(I)V

    .line 440
    const p1, 0x7f050033

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0xd

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->label(Ljava/lang/String;I)V

    .line 441
    const p1, 0x7f05000b

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lee/klarulor/allowance/Main$21;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$21;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 442
    const p1, 0x7f05000c

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lee/klarulor/allowance/Main$22;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$22;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 443
    const p1, 0x7f050008

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x11

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->url:Landroid/widget/EditText;

    .line 444
    const p1, 0x7f050037

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x81

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->input(Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object p1

    iput-object p1, p0, Lee/klarulor/allowance/Main;->key:Landroid/widget/EditText;

    .line 445
    iget-object p1, p0, Lee/klarulor/allowance/Main;->url:Landroid/widget/EditText;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "url"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 446
    iget-object p1, p0, Lee/klarulor/allowance/Main;->key:Landroid/widget/EditText;

    invoke-static {p0}, Lee/klarulor/allowance/Profiles;->sourcePrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "key"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 447
    const p1, 0x7f050027

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lee/klarulor/allowance/Main$23;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$23;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 448
    const p1, 0x7f050006

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lee/klarulor/allowance/Main$24;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$24;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p0, p1, v1}, Lee/klarulor/allowance/Main;->button(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/Button;

    nop

    .line 449
    iput-object v0, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    invoke-static {p0, v0}, Lee/klarulor/allowance/SettingsUi;->apply(Lee/klarulor/allowance/Main;Landroid/widget/LinearLayout;)V

    .line 450
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 355
    iget-object v0, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    .line 356
    if-eqz v0, :cond_0

    .line 357
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 359
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    .line 360
    if-eqz v0, :cond_1

    .line 361
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 363
    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 364
    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 68
    iget-object v0, p0, Lee/klarulor/allowance/Main;->clock:Landroid/os/Handler;

    iget-object v1, p0, Lee/klarulor/allowance/Main;->periodTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 69
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 70
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 158
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 159
    const/16 p2, 0x2d

    if-ne p1, p2, :cond_0

    array-length p1, p3

    if-lez p1, :cond_0

    const/4 p1, 0x0

    aget p1, p3, p1

    if-nez p1, :cond_0

    .line 162
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->startFast()V

    .line 163
    return-void

    .line 160
    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 62
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 63
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->arm()V

    .line 64
    return-void
.end method

.method periodText()Ljava/lang/String;
    .locals 3

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const v1, 0x7f050022

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->interval(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f05001b

    invoke-virtual {p0, v2, v1}, Lee/klarulor/allowance/Main;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method pickPeriod()V
    .locals 7

    .line 114
    sget-object v0, Lee/klarulor/allowance/RefreshJob;->PERIODS:[I

    .line 115
    array-length v1, v0

    new-array v2, v1, [Ljava/lang/String;

    .line 116
    nop

    .line 117
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v3, v1, :cond_1

    .line 118
    aget v5, v0, v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const v6, 0x7f05001b

    invoke-virtual {p0, v6, v5}, Lee/klarulor/allowance/Main;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v2, v3

    .line 119
    aget v5, v0, v3

    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->interval(Landroid/content/Context;)I

    move-result v6

    if-ne v5, v6, :cond_0

    .line 120
    move v4, v3

    .line 117
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 123
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f050022

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lee/klarulor/allowance/Main$4;

    invoke-direct {v3, p0, v0}, Lee/klarulor/allowance/Main$4;-><init>(Lee/klarulor/allowance/Main;[I)V

    invoke-virtual {v1, v2, v4, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    nop

    .line 124
    return-void
.end method

.method reload(Z)V
    .locals 2

    .line 73
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 74
    if-eqz p1, :cond_0

    .line 75
    const v0, 0x7f050003

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 77
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lee/klarulor/allowance/Main$5;

    invoke-direct {v1, p0, p1}, Lee/klarulor/allowance/Main$5;-><init>(Lee/klarulor/allowance/Main;Z)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 78
    :cond_1
    if-eqz p1, :cond_2

    .line 79
    const p1, 0x7f050005

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 81
    :cond_2
    :goto_0
    return-void
.end method

.method section(I)V
    .locals 3

    .line 372
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 373
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 374
    const/high16 p1, 0x41980000    # 19.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 375
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 376
    const/16 p1, 0x16

    invoke-virtual {p0, p1}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result p1

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Lee/klarulor/allowance/Main;->dp(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 377
    iget-object p1, p0, Lee/klarulor/allowance/Main;->box:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 378
    return-void
.end method

.method showDeviceCode(Ljava/lang/String;)V
    .locals 2

    .line 274
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_0

    .line 277
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f050018

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f050012

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lee/klarulor/allowance/Main;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lee/klarulor/allowance/Main$35;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/Main$35;-><init>(Lee/klarulor/allowance/Main;)V

    const v1, 0x7f050017

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lee/klarulor/allowance/Main$36;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/Main$36;-><init>(Lee/klarulor/allowance/Main;)V

    const/high16 v1, 0x1040000

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 278
    iput-object p1, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    .line 279
    new-instance v0, Lee/klarulor/allowance/Main$37;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/Main$37;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    .line 280
    iget-object p1, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    .line 281
    iget-object p1, p0, Lee/klarulor/allowance/Main;->loginDialog:Landroid/app/AlertDialog;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    new-instance v0, Lee/klarulor/allowance/Main$38;

    invoke-direct {v0, p0}, Lee/klarulor/allowance/Main$38;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    return-void

    .line 275
    :cond_0
    return-void
.end method

.method signInLocal()V
    .locals 3

    .line 216
    iget-object v0, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 217
    return-void

    .line 219
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 220
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localState:Landroid/widget/TextView;

    const v1, 0x7f050013

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 221
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lee/klarulor/allowance/Main$15;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$15;-><init>(Lee/klarulor/allowance/Main;)V

    const-string v2, "codex-login"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 222
    iput-object v0, p0, Lee/klarulor/allowance/Main;->loginThread:Ljava/lang/Thread;

    .line 223
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 224
    return-void
.end method

.method signOutLocal()V
    .locals 2

    .line 319
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogin:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 320
    iget-object v0, p0, Lee/klarulor/allowance/Main;->localLogout:Landroid/widget/Button;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 321
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lee/klarulor/allowance/Main$0;

    invoke-direct {v1, p0}, Lee/klarulor/allowance/Main$0;-><init>(Lee/klarulor/allowance/Main;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 322
    return-void
.end method

.method startFast()V
    .locals 2

    .line 137
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->hasSource(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 138
    const v0, 0x7f050005

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 139
    return-void

    .line 141
    :cond_0
    invoke-static {p0}, Lee/klarulor/allowance/RefreshJob;->interval(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0xf

    if-lt v0, v1, :cond_1

    .line 142
    invoke-virtual {p0}, Lee/klarulor/allowance/Main;->pickPeriod()V

    .line 143
    return-void

    .line 145
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_2

    .line 146
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2d

    invoke-virtual {p0, v0, v1}, Lee/klarulor/allowance/Main;->requestPermissions([Ljava/lang/String;I)V

    .line 147
    return-void

    .line 150
    :cond_2
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lee/klarulor/allowance/FastSync;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    .line 153
    goto :goto_0

    .line 151
    :catch_0
    move-exception v0

    .line 152
    const v0, 0x7f05000d

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->toast(Ljava/lang/String;)V

    .line 154
    :goto_0
    return-void
.end method

.method status()V
    .locals 5

    .line 202
    invoke-static {p0}, Lee/klarulor/allowance/Data;->load(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "capturedAt"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 203
    iget-object v4, p0, Lee/klarulor/allowance/Main;->info:Landroid/widget/TextView;

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    invoke-static {v0, v1}, Lee/klarulor/allowance/Data;->stamp(J)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const v1, 0x7f050031

    invoke-virtual {p0, v1, v0}, Lee/klarulor/allowance/Main;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const v0, 0x7f05001d

    invoke-virtual {p0, v0}, Lee/klarulor/allowance/Main;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    return-void
.end method

.method toast(Ljava/lang/String;)V
    .locals 1

    .line 198
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 199
    return-void
.end method
