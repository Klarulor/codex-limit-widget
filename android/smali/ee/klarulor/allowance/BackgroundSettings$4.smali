.class Lee/klarulor/allowance/BackgroundSettings$4;
.super Ljava/lang/Object;
.source "BackgroundSettings.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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


# direct methods
.method constructor <init>(Lee/klarulor/allowance/BackgroundSettings;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$4;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 191
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$4;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lee/klarulor/allowance/BackgroundSettings;->access$4(Lee/klarulor/allowance/BackgroundSettings;Z)V

    .line 192
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$4;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    const/16 p2, 0x5a

    invoke-static {p1, p2}, Lee/klarulor/allowance/BackgroundSettings;->access$3(Lee/klarulor/allowance/BackgroundSettings;I)V

    .line 193
    iget-object p1, p0, Lee/klarulor/allowance/BackgroundSettings$4;->this$0:Lee/klarulor/allowance/BackgroundSettings;

    invoke-static {p1}, Lee/klarulor/allowance/BackgroundSettings;->access$11(Lee/klarulor/allowance/BackgroundSettings;)V

    return-void
.end method
