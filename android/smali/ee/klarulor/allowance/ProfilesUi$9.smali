.class Lee/klarulor/allowance/ProfilesUi$9;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->confirmRemoval(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V
    .locals 0

    .line 117
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$9;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$9;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lee/klarulor/allowance/ProfilesUi$9;)Lee/klarulor/allowance/ProfilesUi;
    .locals 0

    .line 117
    iget-object p0, p0, Lee/klarulor/allowance/ProfilesUi$9;->this$0:Lee/klarulor/allowance/ProfilesUi;

    return-object p0
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 119
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, Lee/klarulor/allowance/ProfilesUi$9$1;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$9;->val$id:Ljava/lang/String;

    invoke-direct {p2, p0, v0}, Lee/klarulor/allowance/ProfilesUi$9$1;-><init>(Lee/klarulor/allowance/ProfilesUi$9;Ljava/lang/String;)V

    .line 132
    const-string v0, "codex-profile-remove"

    .line 119
    invoke-direct {p1, p2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 132
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method
