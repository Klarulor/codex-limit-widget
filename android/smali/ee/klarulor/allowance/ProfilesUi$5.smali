.class Lee/klarulor/allowance/ProfilesUi$5;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->select()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$ids:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;Ljava/util/ArrayList;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$5;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$5;->val$ids:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 55
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 56
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$5;->val$ids:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$5;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/Profiles;->profile(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$5;->this$0:Lee/klarulor/allowance/ProfilesUi;

    invoke-static {p1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object p1

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$5;->val$ids:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lee/klarulor/allowance/Profiles;->setActive(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$5;->this$0:Lee/klarulor/allowance/ProfilesUi;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$5(Lee/klarulor/allowance/ProfilesUi;Z)V

    :cond_0
    return-void
.end method
