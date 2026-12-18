.class Lee/klarulor/allowance/Profiles$Scope;
.super Landroid/content/ContextWrapper;
.source "Profiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lee/klarulor/allowance/Profiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Scope"
.end annotation


# instance fields
.field final profile:Ljava/lang/String;

.field final widget:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    .line 47
    iput-object p2, p0, Lee/klarulor/allowance/Profiles$Scope;->profile:Ljava/lang/String;

    .line 48
    iput p3, p0, Lee/klarulor/allowance/Profiles$Scope;->widget:I

    return-void
.end method
