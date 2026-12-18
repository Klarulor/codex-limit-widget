.class Lee/klarulor/allowance/ProfilesUi$8;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->actions(Ljava/lang/String;)V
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

    .line 106
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$8;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$8;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 108
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$8;->this$0:Lee/klarulor/allowance/ProfilesUi;

    if-nez p2, :cond_0

    iget-object p2, p0, Lee/klarulor/allowance/ProfilesUi$8;->val$id:Ljava/lang/String;

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$1(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lee/klarulor/allowance/ProfilesUi$8;->val$id:Ljava/lang/String;

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$7(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V

    :goto_0
    return-void
.end method
