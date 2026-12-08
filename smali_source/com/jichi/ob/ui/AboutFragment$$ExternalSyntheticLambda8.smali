.class public final synthetic Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "AboutFragment.kt"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/jichi/ob/ui/AboutFragment;


# direct methods
.method public constructor <init>(Lcom/jichi/ob/ui/AboutFragment;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda8;->f$0:Lcom/jichi/ob/ui/AboutFragment;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda8;->f$0:Lcom/jichi/ob/ui/AboutFragment;

    invoke-static {v0}, Lcom/jichi/ob/ui/AboutFragment;->$r8$lambda$openTrialMail(Lcom/jichi/ob/ui/AboutFragment;)Lkotlin/Unit;

    return-void
.end method
