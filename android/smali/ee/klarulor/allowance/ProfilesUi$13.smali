.class Lee/klarulor/allowance/ProfilesUi$13;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->widgetMode(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$values:Ljava/util/ArrayList;

.field private final synthetic val$widget:I


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;Ljava/util/ArrayList;I)V
    .locals 0

    .line 203
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$13;->val$values:Ljava/util/ArrayList;

    iput p3, p0, Lee/klarulor/allowance/ProfilesUi$13;->val$widget:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 205
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$13;->val$values:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 206
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 207
    invoke-static {p2}, Lee/klarulor/allowance/Profiles;->comparison(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iget v0, p0, Lee/klarulor/allowance/ProfilesUi$13;->val$widget:I

    invoke-static {p1, v0, p2}, Lee/klarulor/allowance/ProfilesUi;->access$9(Lee/klarulor/allowance/ProfilesUi;ILjava/lang/String;)V

    return-void

    .line 208
    :cond_0
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {p1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object p1

    iget v0, p0, Lee/klarulor/allowance/ProfilesUi$13;->val$widget:I

    invoke-static {p1, v0, p2}, Lee/klarulor/allowance/Profiles;->setMode(Landroid/content/Context;ILjava/lang/String;)V

    .line 209
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$5(Lee/klarulor/allowance/ProfilesUi;Z)V

    .line 210
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {p1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object p1

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$13;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const-string v1, "profile_widget_saved"

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/ProfilesUi;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
