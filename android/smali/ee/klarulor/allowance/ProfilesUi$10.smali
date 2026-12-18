.class Lee/klarulor/allowance/ProfilesUi$10;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->widgetList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$ids:[I


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;[I)V
    .locals 0

    .line 157
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$10;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$10;->val$ids:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 158
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$10;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iget-object v0, p0, Lee/klarulor/allowance/ProfilesUi$10;->val$ids:[I

    aget p2, v0, p2

    invoke-static {p1, p2}, Lee/klarulor/allowance/ProfilesUi;->access$8(Lee/klarulor/allowance/ProfilesUi;I)V

    return-void
.end method
