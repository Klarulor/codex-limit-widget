.class Lee/klarulor/allowance/ProfilesUi$9$1$1;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi$9$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lee/klarulor/allowance/ProfilesUi$9$1;

.field private final synthetic val$removed:Z


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi$9$1;Z)V
    .locals 0

    .line 125
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->this$2:Lee/klarulor/allowance/ProfilesUi$9$1;

    iput-boolean p2, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->val$removed:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 127
    iget-boolean v0, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->val$removed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->this$2:Lee/klarulor/allowance/ProfilesUi$9$1;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi$9$1;->access$0(Lee/klarulor/allowance/ProfilesUi$9$1;)Lee/klarulor/allowance/ProfilesUi$9;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi$9;->access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lee/klarulor/allowance/ProfilesUi;->access$5(Lee/klarulor/allowance/ProfilesUi;Z)V

    goto :goto_0

    .line 128
    :cond_0
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->this$2:Lee/klarulor/allowance/ProfilesUi$9$1;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi$9$1;->access$0(Lee/klarulor/allowance/ProfilesUi$9$1;)Lee/klarulor/allowance/ProfilesUi$9;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi$9;->access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$9$1$1;->this$2:Lee/klarulor/allowance/ProfilesUi$9$1;

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi$9$1;->access$0(Lee/klarulor/allowance/ProfilesUi$9$1;)Lee/klarulor/allowance/ProfilesUi$9;

    move-result-object v1

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi$9;->access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;

    move-result-object v1

    const-string v2, "profile_remove_error"

    invoke-virtual {v1, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
