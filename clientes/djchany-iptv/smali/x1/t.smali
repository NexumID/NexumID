.class public final Lx1/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final g:Landroid/widget/ImageView;

.field public h:Lx1/k;

.field public i:Li2/f0;

.field public j:Lx1/r;

.field public k:Z


# direct methods
.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lx1/t;->g:Landroid/widget/ImageView;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lx1/t;->j:Lx1/r;

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lx1/t;->k:Z

    .line 8
    .line 9
    iget-object v0, p1, Lx1/r;->g:Ln1/j;

    .line 10
    .line 11
    iget-object p1, p1, Lx1/r;->h:Lx1/i;

    .line 12
    .line 13
    invoke-virtual {v0, p1}, Ln1/j;->b(Lx1/i;)Lx1/k;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Lx1/t;->j:Lx1/r;

    .line 2
    .line 3
    if-eqz p1, :cond_1

    .line 4
    .line 5
    iget-object v0, p1, Lx1/r;->k:Li2/S;

    .line 6
    .line 7
    invoke-static {v0}, Li2/u;->b(Li2/S;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p1, Lx1/r;->i:Lz1/a;

    .line 11
    .line 12
    instance-of v1, v0, Landroidx/lifecycle/t;

    .line 13
    .line 14
    iget-object v2, p1, Lx1/r;->j:LB0/e;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-virtual {v2, v0}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    invoke-virtual {v2, p1}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 22
    .line 23
    .line 24
    :cond_1
    return-void
.end method
