.class public final Lx1/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx1/o;


# instance fields
.field public final g:Ln1/j;

.field public final h:Lx1/i;

.field public final i:Lz1/a;

.field public final j:LB0/e;

.field public final k:Li2/S;


# direct methods
.method public constructor <init>(Ln1/j;Lx1/i;Lz1/a;LB0/e;Li2/S;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lx1/r;->g:Ln1/j;

    .line 5
    .line 6
    iput-object p2, p0, Lx1/r;->h:Lx1/i;

    .line 7
    .line 8
    iput-object p3, p0, Lx1/r;->i:Lz1/a;

    .line 9
    .line 10
    iput-object p4, p0, Lx1/r;->j:LB0/e;

    .line 11
    .line 12
    iput-object p5, p0, Lx1/r;->k:Li2/S;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final a(Landroidx/lifecycle/u;)V
    .locals 1

    .line 1
    const-string v0, "owner"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c(Landroidx/lifecycle/u;)V
    .locals 5

    .line 1
    iget-object p1, p0, Lx1/r;->i:Lz1/a;

    .line 2
    .line 3
    iget-object p1, p1, Lz1/a;->h:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-static {p1}, LB1/f;->c(Landroid/widget/ImageView;)Lx1/t;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    monitor-enter p1

    .line 10
    :try_start_0
    iget-object v0, p1, Lx1/t;->i:Li2/f0;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-static {v0}, Li2/u;->b(Li2/S;)V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    :goto_0
    sget-object v0, Li2/L;->g:Li2/L;

    .line 21
    .line 22
    sget-object v1, Li2/C;->a:Lo2/e;

    .line 23
    .line 24
    sget-object v1, Lm2/n;->a:Lj2/c;

    .line 25
    .line 26
    iget-object v1, v1, Lj2/c;->l:Lj2/c;

    .line 27
    .line 28
    new-instance v2, Lx1/s;

    .line 29
    .line 30
    const/4 v3, 0x0

    .line 31
    invoke-direct {v2, p1, v3}, Lx1/s;-><init>(Lx1/t;LQ1/d;)V

    .line 32
    .line 33
    .line 34
    const/4 v4, 0x2

    .line 35
    invoke-static {v0, v1, v2, v4}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iput-object v0, p1, Lx1/t;->i:Li2/f0;

    .line 40
    .line 41
    iput-object v3, p1, Lx1/t;->h:Lx1/k;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    .line 43
    monitor-exit p1

    .line 44
    return-void

    .line 45
    :goto_1
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    throw v0
.end method

.method public final d(Landroidx/lifecycle/u;)V
    .locals 1

    .line 1
    const-string v0, "owner"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final synthetic h()V
    .locals 0

    .line 1
    return-void
.end method

.method public final synthetic j(Landroidx/lifecycle/u;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final k()V
    .locals 5

    .line 1
    iget-object v0, p0, Lx1/r;->i:Lz1/a;

    .line 2
    .line 3
    iget-object v1, v0, Lz1/a;->h:Landroid/widget/ImageView;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    iget-object v0, v0, Lz1/a;->h:Landroid/widget/ImageView;

    .line 13
    .line 14
    invoke-static {v0}, LB1/f;->c(Landroid/widget/ImageView;)Lx1/t;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iget-object v1, v0, Lx1/t;->j:Lx1/r;

    .line 19
    .line 20
    if-eqz v1, :cond_2

    .line 21
    .line 22
    iget-object v2, v1, Lx1/r;->k:Li2/S;

    .line 23
    .line 24
    invoke-static {v2}, Li2/u;->b(Li2/S;)V

    .line 25
    .line 26
    .line 27
    iget-object v2, v1, Lx1/r;->i:Lz1/a;

    .line 28
    .line 29
    instance-of v3, v2, Landroidx/lifecycle/t;

    .line 30
    .line 31
    iget-object v4, v1, Lx1/r;->j:LB0/e;

    .line 32
    .line 33
    if-eqz v3, :cond_1

    .line 34
    .line 35
    invoke-virtual {v4, v2}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {v4, v1}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 39
    .line 40
    .line 41
    :cond_2
    iput-object p0, v0, Lx1/t;->j:Lx1/r;

    .line 42
    .line 43
    new-instance v0, Ljava/util/concurrent/CancellationException;

    .line 44
    .line 45
    const-string v1, "\'ViewTarget.view\' must be attached to a window."

    .line 46
    .line 47
    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw v0
.end method

.method public final synthetic l(Landroidx/lifecycle/u;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final n(Landroidx/lifecycle/u;)V
    .locals 1

    .line 1
    const-string v0, "owner"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final start()V
    .locals 5

    .line 1
    iget-object v0, p0, Lx1/r;->j:LB0/e;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, LB0/e;->a(Landroidx/lifecycle/t;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lx1/r;->i:Lz1/a;

    .line 7
    .line 8
    instance-of v2, v1, Landroidx/lifecycle/t;

    .line 9
    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, v1}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v1}, LB0/e;->a(Landroidx/lifecycle/t;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object v0, v1, Lz1/a;->h:Landroid/widget/ImageView;

    .line 19
    .line 20
    invoke-static {v0}, LB1/f;->c(Landroid/widget/ImageView;)Lx1/t;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-object v1, v0, Lx1/t;->j:Lx1/r;

    .line 25
    .line 26
    if-eqz v1, :cond_2

    .line 27
    .line 28
    iget-object v2, v1, Lx1/r;->k:Li2/S;

    .line 29
    .line 30
    invoke-static {v2}, Li2/u;->b(Li2/S;)V

    .line 31
    .line 32
    .line 33
    iget-object v2, v1, Lx1/r;->i:Lz1/a;

    .line 34
    .line 35
    instance-of v3, v2, Landroidx/lifecycle/t;

    .line 36
    .line 37
    iget-object v4, v1, Lx1/r;->j:LB0/e;

    .line 38
    .line 39
    if-eqz v3, :cond_1

    .line 40
    .line 41
    invoke-virtual {v4, v2}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    invoke-virtual {v4, v1}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    iput-object p0, v0, Lx1/t;->j:Lx1/r;

    .line 48
    .line 49
    return-void
.end method
