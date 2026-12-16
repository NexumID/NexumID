.class public final Lx1/s;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic k:Lx1/t;


# direct methods
.method public constructor <init>(Lx1/t;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lx1/s;->k:Lx1/t;

    .line 2
    .line 3
    const/4 p1, 0x2

    .line 4
    invoke-direct {p0, p1, p2}, LS1/h;-><init>(ILQ1/d;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, Lx1/s;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lx1/s;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, Lx1/s;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-object p2
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 1

    .line 1
    new-instance p2, Lx1/s;

    .line 2
    .line 3
    iget-object v0, p0, Lx1/s;->k:Lx1/t;

    .line 4
    .line 5
    invoke-direct {p2, v0, p1}, Lx1/s;-><init>(Lx1/t;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lx1/s;->k:Lx1/t;

    .line 5
    .line 6
    iget-object v0, p1, Lx1/t;->j:Lx1/r;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    iget-object v1, v0, Lx1/r;->k:Li2/S;

    .line 11
    .line 12
    invoke-static {v1}, Li2/u;->b(Li2/S;)V

    .line 13
    .line 14
    .line 15
    iget-object v1, v0, Lx1/r;->i:Lz1/a;

    .line 16
    .line 17
    instance-of v2, v1, Landroidx/lifecycle/t;

    .line 18
    .line 19
    iget-object v3, v0, Lx1/r;->j:LB0/e;

    .line 20
    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    invoke-virtual {v3, v1}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    invoke-virtual {v3, v0}, LB0/e;->k(Landroidx/lifecycle/t;)V

    .line 27
    .line 28
    .line 29
    :cond_1
    const/4 v0, 0x0

    .line 30
    iput-object v0, p1, Lx1/t;->j:Lx1/r;

    .line 31
    .line 32
    sget-object p1, LM1/k;->a:LM1/k;

    .line 33
    .line 34
    return-object p1
.end method
