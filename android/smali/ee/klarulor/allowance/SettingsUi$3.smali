.class Lee/klarulor/allowance/SettingsUi$3;
.super Ljava/lang/Object;
.source "SettingsUi.java"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/SettingsUi;->arrange(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/SettingsUi;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/SettingsUi;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lee/klarulor/allowance/SettingsUi$3;->this$0:Lee/klarulor/allowance/SettingsUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 231
    iget-object v0, p0, Lee/klarulor/allowance/SettingsUi$3;->this$0:Lee/klarulor/allowance/SettingsUi;

    invoke-static {v0, p1, p2}, Lee/klarulor/allowance/SettingsUi;->access$3(Lee/klarulor/allowance/SettingsUi;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object p1

    return-object p1
.end method
