.class public final synthetic Lee/klarulor/allowance/Main$2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# annotations


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/Main;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/Main;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/Main$2;->f$0:Lee/klarulor/allowance/Main;

    iput-boolean p2, p0, Lee/klarulor/allowance/Main$2;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lee/klarulor/allowance/Main$2;->f$0:Lee/klarulor/allowance/Main;

    iget-boolean v1, p0, Lee/klarulor/allowance/Main$2;->f$1:Z

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/Main;->lambda$m18activityAction$reload$2$eeklarulorallowanceMain$1$ee-klarulor-allowance-Main(Z)V

    return-void
.end method
