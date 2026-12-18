.class public final synthetic Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/net/Socket;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Ljava/net/Socket;Ljava/net/Socket;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;->f$0:Ljava/net/Socket;

    iput-object p2, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;->f$0:Ljava/net/Socket;

    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda4;->f$1:Ljava/net/Socket;

    invoke-static {v0, v1}, Lee/klarulor/allowance/AndroidTunnel;->lambda$handle$3(Ljava/net/Socket;Ljava/net/Socket;)V

    return-void
.end method
