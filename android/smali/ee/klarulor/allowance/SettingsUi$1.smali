.class Lee/klarulor/allowance/SettingsUi$1;
.super Ljava/lang/Object;
.source "SettingsUi.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lee/klarulor/allowance/SettingsUi;->arrange(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lee/klarulor/allowance/SettingsUi;


# direct methods
.method constructor <init>(Lee/klarulor/allowance/SettingsUi;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 11

    move-object v0, p0

    .line 192
    iget-object v1, v0, Lee/klarulor/allowance/SettingsUi$1;->this$0:Lee/klarulor/allowance/SettingsUi;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    invoke-static/range {v1 .. v10}, Lee/klarulor/allowance/SettingsUi;->access$0(Lee/klarulor/allowance/SettingsUi;Landroid/view/View;IIIIIIII)V

    return-void
.end method
