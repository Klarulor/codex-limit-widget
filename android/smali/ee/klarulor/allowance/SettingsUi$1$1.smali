.class Lee/klarulor/allowance/SettingsUi$1$1;
.super Ljava/lang/Object;
.source "SettingsUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/SettingsUi$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lee/klarulor/allowance/SettingsUi$1;

.field private final synthetic val$choices:[Ljava/lang/String;

.field private final synthetic val$control:Landroid/widget/Button;

.field private final synthetic val$title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/SettingsUi$1;[Ljava/lang/String;Landroid/widget/Button;Ljava/lang/String;)V
    .locals 0

    .line 168
    iput-object p1, p0, Lee/klarulor/allowance/SettingsUi$1$1;->this$1:Lee/klarulor/allowance/SettingsUi$1;

    iput-object p2, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$choices:[Ljava/lang/String;

    iput-object p3, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$control:Landroid/widget/Button;

    iput-object p4, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$title:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    if-ltz p2, :cond_0

    .line 170
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$choices:[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_0

    .line 171
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1$1;->this$1:Lee/klarulor/allowance/SettingsUi$1;

    invoke-static {v0}, Lee/klarulor/allowance/SettingsUi$1;->access$0(Lee/klarulor/allowance/SettingsUi$1;)Lee/klarulor/allowance/SettingsUi;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/SettingsUi;->access$0(Lee/klarulor/allowance/SettingsUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bar_layout"

    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 172
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$control:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v2, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$title:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lee/klarulor/allowance/SettingsUi$1$1;->val$choices:[Ljava/lang/String;

    aget-object p2, v2, p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 173
    iget-object p2, p0, Lee/klarulor/allowance/SettingsUi$1$1;->this$1:Lee/klarulor/allowance/SettingsUi$1;

    invoke-static {p2}, Lee/klarulor/allowance/SettingsUi$1;->access$0(Lee/klarulor/allowance/SettingsUi$1;)Lee/klarulor/allowance/SettingsUi;

    move-result-object p2

    invoke-static {p2}, Lee/klarulor/allowance/SettingsUi;->access$0(Lee/klarulor/allowance/SettingsUi;)Lee/klarulor/allowance/Main;

    move-result-object p2

    invoke-static {p2}, Lee/klarulor/allowance/Widget;->show(Landroid/content/Context;)V

    .line 175
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
