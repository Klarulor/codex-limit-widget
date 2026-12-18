.class public final synthetic Lee/klarulor/allowance/Main$10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# annotations


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/Main;


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/Main;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/Main$10;->f$0:Lee/klarulor/allowance/Main;

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lee/klarulor/allowance/Main$10;->f$0:Lee/klarulor/allowance/Main;

    invoke-virtual {v0, p1}, Lee/klarulor/allowance/Main;->lambda$m8activityAction$onCreate$21$eeklarulorallowanceMain$22$ee-klarulor-allowance-Main(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
