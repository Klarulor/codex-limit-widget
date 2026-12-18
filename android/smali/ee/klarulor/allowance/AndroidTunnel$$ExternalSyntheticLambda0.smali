.class public final synthetic Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lee/klarulor/allowance/AndroidTunnel;

.field public final synthetic f$1:Ljava/net/Socket;


# direct methods
.method public synthetic constructor <init>(Lee/klarulor/allowance/AndroidTunnel;Ljava/net/Socket;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;->f$0:Lee/klarulor/allowance/AndroidTunnel;

    iput-object p2, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;->f$0:Lee/klarulor/allowance/AndroidTunnel;

    iget-object v1, p0, Lee/klarulor/allowance/AndroidTunnel$$ExternalSyntheticLambda0;->f$1:Ljava/net/Socket;

    invoke-virtual {v0, v1}, Lee/klarulor/allowance/AndroidTunnel;->lambda$accept$2$ee-klarulor-allowance-AndroidTunnel(Ljava/net/Socket;)V

    return-void
.end method
