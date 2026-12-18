.class Lee/klarulor/allowance/BackgroundSettings$5;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/BackgroundSettings;->show()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/BackgroundSettings;

.field private final synthetic val$dialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/BackgroundSettings;Landroid/app/AlertDialog;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$5;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    iput-object p2, p0, Lee/klarulor/allowance/BackgroundSettings$5;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 201
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$5;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$12(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundPalette;->parse(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_0

    .line 202
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$5;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$12(Lee/klarulor/allowance/BackgroundSettings;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lee/klarulor/allowance/BackgroundSettings$5;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    const-string v1, "ui_hex_error"

    invoke-static {v0, v1}, Lee/klarulor/allowance/BackgroundSettings;->access$13(Lee/klarulor/allowance/BackgroundSettings;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 205
    :cond_0
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$5;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$11(Lee/klarulor/allowance/BackgroundSettings;)V

    .line 206
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$5;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void
.end method
