.class Lee/klarulor/allowance/Main$1;
.super Ljava/lang/Object;
.source "Main.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lee/klarulor/allowance/Main;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/Main;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/Main;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lee/klarulor/allowance/Main$1;->this$0:Lee/klarulor/allowance/Main;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 46
    iget-object v0, p0, Lee/klarulor/allowance/Main$1;->this$0:Lee/klarulor/allowance/Main;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/Main;->reload(Z)V

    .line 47
    iget-object v0, p0, Lee/klarulor/allowance/Main$1;->this$0:Lee/klarulor/allowance/Main;

    invoke-virtual {v0}, Lee/klarulor/allowance/Main;->arm()V

    .line 48
    return-void
.end method
