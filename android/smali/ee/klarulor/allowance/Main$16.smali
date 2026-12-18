.class public final synthetic Lee/klarulor/allowance/Main$16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/Main;

.field public final synthetic f$1:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/Main;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/Main$16;->f$0:Lee/klarulor/allowance/Main;

    iput-object p2, p0, Lee/klarulor/allowance/Main$16;->f$1:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 0
    iget-object v0, p0, Lee/klarulor/allowance/Main$16;->f$0:Lee/klarulor/allowance/Main;

    iget-object v1, p0, Lee/klarulor/allowance/Main$16;->f$1:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1, p1, p2}, Lee/klarulor/allowance/Main;->lambda$onCreate$14$ee-klarulor-allowance-Main(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
