.class public final Lp2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li2/e;
.implements Li2/n0;


# instance fields
.field public final g:Li2/g;

.field public final synthetic h:Lp2/d;


# direct methods
.method public constructor <init>(Lp2/d;Li2/g;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lp2/c;->h:Lp2/d;

    .line 5
    .line 6
    iput-object p2, p0, Lp2/c;->g:Li2/g;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Lp2/l;I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lp2/c;->g:Li2/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Li2/g;->a(Lp2/l;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c(LY1/q;)LF1/e;
    .locals 3

    .line 1
    new-instance p1, Lp2/b;

    .line 2
    .line 3
    iget-object v0, p0, Lp2/c;->h:Lp2/d;

    .line 4
    .line 5
    invoke-direct {p1, v0, p0}, Lp2/b;-><init>(Lp2/d;Lp2/c;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lp2/c;->g:Li2/g;

    .line 9
    .line 10
    invoke-virtual {v1, p1}, Li2/g;->c(LY1/q;)LF1/e;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    sget-object v1, Lp2/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    return-object p1
.end method

.method public final g()LQ1/i;
    .locals 1

    .line 1
    iget-object v0, p0, Lp2/c;->g:Li2/g;

    .line 2
    .line 3
    iget-object v0, v0, Li2/g;->k:LQ1/i;

    .line 4
    .line 5
    return-object v0
.end method

.method public final i(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lp2/c;->g:Li2/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Li2/g;->i(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final j(Li2/f;)V
    .locals 5

    .line 1
    sget-object p1, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    sget-object v0, Lp2/d;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    iget-object v2, p0, Lp2/c;->h:Lp2/d;

    .line 7
    .line 8
    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    new-instance v0, LE1/h0;

    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    invoke-direct {v0, v2, v1, p0}, LE1/h0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iget-object v1, p0, Lp2/c;->g:Li2/g;

    .line 18
    .line 19
    iget v2, v1, Li2/B;->i:I

    .line 20
    .line 21
    new-instance v3, Li2/f;

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    invoke-direct {v3, v4, v0}, Li2/f;-><init>(ILjava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1, p1, v2, v3}, Li2/g;->D(Ljava/lang/Object;ILY1/q;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final m(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lp2/c;->g:Li2/g;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Li2/g;->m(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
