.class Lee/klarulor/allowance/BackgroundSettings$1;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/BackgroundSettings;->bind(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$a:Lee/klarulor/allowance/Main;

.field private final synthetic val$button:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$1;->val$a:Lee/klarulor/allowance/Main;

    iput-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$1;->val$button:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 47
    new-instance p1, Lee/klarulor/allowance/BackgroundSettings;

    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings$1;->val$a:Lee/klarulor/allowance/Main;

    iget-object v1, p0, Lee/klarulor/allowance/BackgroundSettings$1;->val$button:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, v2}, Lee/klarulor/allowance/BackgroundSettings;-><init>(Lee/klarulor/allowance/Main;Landroid/widget/Button;Lee/klarulor/allowance/BackgroundSettings;)V

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$1(Lee/klarulor/allowance/BackgroundSettings;)V

    return-void
.end method
