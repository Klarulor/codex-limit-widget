.class Lee/klarulor/allowance/ProfilesUi$6;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->editName(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$dialog:Landroid/app/AlertDialog;

.field private final synthetic val$id:Ljava/lang/String;

.field private final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;Landroid/widget/EditText;Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$id:Ljava/lang/String;

    iput-object p4, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 81
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$input:Landroid/widget/EditText;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const-string v1, "profile_name_error"

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 83
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$id:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 84
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v1

    invoke-static {v1, p1}, Lee/klarulor/allowance/Profiles;->create(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lee/klarulor/allowance/Profiles;->setActive(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_0

    .line 86
    :cond_1
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$id:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lee/klarulor/allowance/Profiles;->rename(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    .line 88
    :goto_0
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$6;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 89
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$6;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lee/klarulor/allowance/ProfilesUi;->access$5(Lee/klarulor/allowance/ProfilesUi;Z)V

    return-void
.end method
