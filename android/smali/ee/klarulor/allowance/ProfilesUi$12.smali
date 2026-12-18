.class Lee/klarulor/allowance/ProfilesUi$12;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->comparisonProfiles(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$dialog:Landroid/app/AlertDialog;

.field private final synthetic val$ids:Ljava/util/ArrayList;

.field private final synthetic val$mode:Ljava/lang/String;

.field private final synthetic val$selected:[Z

.field private final synthetic val$widget:I


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;[ZLjava/util/ArrayList;ILjava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$12;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$selected:[Z

    iput-object p3, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$ids:Ljava/util/ArrayList;

    iput p4, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$widget:I

    iput-object p5, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$mode:Ljava/lang/String;

    iput-object p6, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 176
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 177
    :goto_0
    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$selected:[Z

    array-length v3, v2

    if-lt v1, v3, :cond_1

    .line 178
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 179
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$12;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {p1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object p1

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$12;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const-string v2, "profile_compare_empty"

    invoke-virtual {v1, v2}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 182
    :cond_0
    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$12;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v1

    iget v2, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$widget:I

    iget-object v3, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$mode:Ljava/lang/String;

    invoke-static {v1, v2, v3, p1}, Lee/klarulor/allowance/Profiles;->setComparison(Landroid/content/Context;ILjava/lang/String;Ljava/util/List;)V

    .line 183
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 184
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$12;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {p1, v0}, Lee/klarulor/allowance/ProfilesUi;->access$5(Lee/klarulor/allowance/ProfilesUi;Z)V

    return-void

    .line 177
    :cond_1
    aget-boolean v2, v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lee/klarulor/allowance/ProfilesUi$12;->val$ids:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method
