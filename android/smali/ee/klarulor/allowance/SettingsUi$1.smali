.class Lee/klarulor/allowance/SettingsUi$1;
.super Ljava/lang/Object;
.source "SettingsUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/SettingsUi;->barLayout(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/SettingsUi;

.field private final synthetic val$choices:[Ljava/lang/String;

.field private final synthetic val$control:Landroid/widget/Button;

.field private final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/SettingsUi;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/Button;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    iput-object p2, p0, Lee/klarulor/allowance/SettingsUi$1;->val$title:Ljava/lang/String;

    iput-object p3, p0, Lee/klarulor/allowance/SettingsUi$1;->val$choices:[Ljava/lang/String;

    iput-object p4, p0, Lee/klarulor/allowance/SettingsUi$1;->val$control:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lee/klarulor/allowance/SettingsUi$1;)Lee/klarulor/allowance/SettingsUi;
    .locals 0

    .line 165
    iget-object p0, p0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 167
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    invoke-static {v0}, Lee/klarulor/allowance/SettingsUi;->access$0(Lee/klarulor/allowance/SettingsUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1;->val$title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 168
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1;->val$choices:[Ljava/lang/String;

    iget-object v1, p0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    invoke-static {v1}, Lee/klarulor/allowance/SettingsUi;->access$1(Lee/klarulor/allowance/SettingsUi;)I

    move-result v1

    new-instance v2, Lee/klarulor/allowance/SettingsUi$1$1;

    iget-object v3, p0, Lee/klarulor/allowance/SettingsUi$1;->val$choices:[Ljava/lang/String;

    iget-object v4, p0, Lee/klarulor/allowance/SettingsUi$1;->val$control:Landroid/widget/Button;

    iget-object v5, p0, Lee/klarulor/allowance/SettingsUi$1;->val$title:Ljava/lang/String;

    invoke-direct {v2, p0, v3, v4, v5}, Lee/klarulor/allowance/SettingsUi$1$1;-><init>(Lee/klarulor/allowance/SettingsUi$1;[Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;)V

    invoke-virtual {p1, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    .line 178
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
