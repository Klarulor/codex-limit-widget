.class public final synthetic Lee/klarulor/allowance/RefreshJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/RefreshJob;

.field public final synthetic f$1:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/RefreshJob;Landroid/app/job/JobParameters;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/RefreshJob$$ExternalSyntheticLambda0;->f$0:Lee/klarulor/allowance/RefreshJob;

    iput-object p2, p0, Lee/klarulor/allowance/RefreshJob$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lee/klarulor/allowance/RefreshJob$$ExternalSyntheticLambda0;->f$0:Lee/klarulor/allowance/RefreshJob;

    iget-object v1, p0, Lee/klarulor/allowance/RefreshJob$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/RefreshJob;->lambda$onStartJob$1$ee-klarulor-allowance-RefreshJob(Landroid/app/job/JobParameters;)V

    return-void
.end method
