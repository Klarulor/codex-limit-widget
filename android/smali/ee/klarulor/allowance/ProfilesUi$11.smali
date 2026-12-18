.class Lee/klarulor/allowance/ProfilesUi$11;
.super Ljava/lang/Object;
.source "ProfilesUi.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/ProfilesUi;->comparisonProfiles(ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/ProfilesUi;

.field private final synthetic val$selected:[Z


# direct methods
.method constructor <init>(Lee/klarulor/allowance/ProfilesUi;[Z)V
    .locals 0

    .line 168
    iput-object p1, p0, Lee/klarulor/allowance/ProfilesUi$11;->this$0:Lee/klarulor/allowance/ProfilesUi;

    iput-object p2, p0, Lee/klarulor/allowance/ProfilesUi$11;->val$selected:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .locals 0

    .line 170
    iget-object p1, p0, Lee/klarulor/allowance/ProfilesUi$11;->val$selected:[Z

    aput-boolean p3, p1, p2

    return-void
.end method
