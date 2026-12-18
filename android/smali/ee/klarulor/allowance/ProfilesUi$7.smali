.class Lee/klarulor/allowance/ProfilesUi$7;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->manage()V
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

    .line 97
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$7;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$7;->val$ids:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 98
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$7;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$7;->val$ids:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$6(Lee/klarulor/allowance/ProfilesUi;Ljava/lang/String;)V

    return-void
.end method
