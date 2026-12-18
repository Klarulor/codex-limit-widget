.class Lee/klarulor/allowance/ProfilesUi$9$1;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi$9;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lee/klarulor/allowance/ProfilesUi$9;

.field private final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi$9;Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->this$1:Lee/klarulor/allowance/ProfilesUi$9;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lee/klarulor/allowance/ProfilesUi$9$1;)Lee/klarulor/allowance/ProfilesUi$9;
    .locals 0

    .line 119
    iget-object p0, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->this$1:Lee/klarulor/allowance/ProfilesUi$9;

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 122
    :try_start_0
    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->this$1:Lee/klarulor/allowance/ProfilesUi$9;

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi$9;->access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;

    move-result-object v0

    invoke-static {v0}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v0

    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lee/klarulor/allowance/Profiles;->remove(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 125
    :goto_0
    iget-object v1, p0, Lee/klarulor/allowance/ProfilesUi$9$1;->this$1:Lee/klarulor/allowance/ProfilesUi$9;

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi$9;->access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;

    move-result-object v1

    invoke-static {v1}, Lee/klarulor/allowance/ProfilesUi;->access$4(Lee/klarulor/allowance/ProfilesUi;)Lee/klarulor/allowance/Main;

    move-result-object v1

    new-instance v2, Lee/klarulor/allowance/ProfilesUi$9$1$1;

    invoke-direct {v2, p0, v0}, Lee/klarulor/allowance/ProfilesUi$9$1$1;-><init>(Lee/klarulor/allowance/ProfilesUi$9$1;Z)V

    invoke-virtual {v1, v2}, Lee/klarulor/allowance/Main;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
