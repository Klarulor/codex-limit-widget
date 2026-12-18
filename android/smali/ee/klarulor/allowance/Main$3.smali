.class public final synthetic Lee/klarulor/allowance/Main$3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/Main;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/Main;Ljava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/Main$3;->f$0:Lee/klarulor/allowance/Main;

    iput-object p2, p0, Lee/klarulor/allowance/Main$3;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lee/klarulor/allowance/Main$3;->f$0:Lee/klarulor/allowance/Main;

    iget-object v1, p0, Lee/klarulor/allowance/Main$3;->f$1:Ljava/lang/Exception;

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/Main;->lambda$m18activityAction$reload$2$eeklarulorallowanceMain$2$ee-klarulor-allowance-Main(Ljava/lang/Exception;)V

    return-void
.end method
