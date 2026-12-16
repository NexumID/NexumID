.class public final Landroidx/lifecycle/o;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Landroidx/lifecycle/p;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/p;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/lifecycle/o;->l:Landroidx/lifecycle/p;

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
    invoke-virtual {p0, p2, p1}, Landroidx/lifecycle/o;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Landroidx/lifecycle/o;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, Landroidx/lifecycle/o;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-object p2
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance v0, Landroidx/lifecycle/o;

    .line 2
    .line 3
    iget-object v1, p0, Landroidx/lifecycle/o;->l:Landroidx/lifecycle/p;

    .line 4
    .line 5
    invoke-direct {v0, v1, p1}, Landroidx/lifecycle/o;-><init>(Landroidx/lifecycle/p;LQ1/d;)V

    .line 6
    .line 7
    .line 8
    iput-object p2, v0, Landroidx/lifecycle/o;->k:Ljava/lang/Object;

    .line 9
    .line 10
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Landroidx/lifecycle/o;->k:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p1, Li2/r;

    .line 7
    .line 8
    iget-object v0, p0, Landroidx/lifecycle/o;->l:Landroidx/lifecycle/p;

    .line 9
    .line 10
    iget-object v1, v0, Landroidx/lifecycle/p;->g:LB0/e;

    .line 11
    .line 12
    invoke-virtual {v1}, LB0/e;->c()Landroidx/lifecycle/n;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    sget-object v3, Landroidx/lifecycle/n;->h:Landroidx/lifecycle/n;

    .line 17
    .line 18
    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-ltz v2, :cond_0

    .line 23
    .line 24
    invoke-virtual {v1, v0}, LB0/e;->a(Landroidx/lifecycle/t;)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    invoke-interface {p1}, Li2/r;->b()LQ1/i;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    sget-object v0, Li2/p;->h:Li2/p;

    .line 33
    .line 34
    invoke-interface {p1, v0}, LQ1/i;->l(LQ1/h;)LQ1/g;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    check-cast p1, Li2/S;

    .line 39
    .line 40
    if-eqz p1, :cond_1

    .line 41
    .line 42
    check-cast p1, Li2/a0;

    .line 43
    .line 44
    new-instance v0, Li2/T;

    .line 45
    .line 46
    invoke-virtual {p1}, Li2/a0;->r()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    const/4 v2, 0x0

    .line 51
    invoke-direct {v0, v1, v2, p1}, Li2/T;-><init>(Ljava/lang/String;Ljava/lang/Throwable;Li2/a0;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p1, v0}, Li2/a0;->p(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    :cond_1
    :goto_0
    sget-object p1, LM1/k;->a:LM1/k;

    .line 58
    .line 59
    return-object p1
.end method
