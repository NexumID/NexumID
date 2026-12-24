.class public final LE1/l;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:LE1/m;

.field public final synthetic m:LS1/h;


# direct methods
.method public constructor <init>(LE1/m;LY1/l;LQ1/d;)V
    .locals 0

    .line 1
    iput-object p1, p0, LE1/l;->l:LE1/m;

    .line 2
    .line 3
    check-cast p2, LS1/h;

    .line 4
    .line 5
    iput-object p2, p0, LE1/l;->m:LS1/h;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    .line 9
    .line 10
    .line 11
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
    invoke-virtual {p0, p2, p1}, LE1/l;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/l;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/l;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance p2, LE1/l;

    .line 2
    .line 3
    iget-object v0, p0, LE1/l;->m:LS1/h;

    .line 4
    .line 5
    iget-object v1, p0, LE1/l;->l:LE1/m;

    .line 6
    .line 7
    invoke-direct {p2, v1, v0, p1}, LE1/l;-><init>(LE1/m;LY1/l;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/l;->k:I

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    if-eq v1, v3, :cond_1

    .line 10
    .line 11
    if-ne v1, v2, :cond_0

    .line 12
    .line 13
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 18
    .line 19
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 20
    .line 21
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    throw p1

    .line 25
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iget-object p1, p0, LE1/l;->l:LE1/m;

    .line 33
    .line 34
    iget-wide v4, p1, LE1/m;->b:J

    .line 35
    .line 36
    iput v3, p0, LE1/l;->k:I

    .line 37
    .line 38
    invoke-static {v4, v5, p0}, Li2/u;->d(JLS1/h;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-ne p1, v0, :cond_3

    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_3
    :goto_0
    iput v2, p0, LE1/l;->k:I

    .line 46
    .line 47
    iget-object p1, p0, LE1/l;->m:LS1/h;

    .line 48
    .line 49
    invoke-interface {p1, p0}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    if-ne p1, v0, :cond_4

    .line 54
    .line 55
    return-object v0

    .line 56
    :cond_4
    :goto_1
    sget-object p1, LM1/k;->a:LM1/k;

    .line 57
    .line 58
    return-object p1
.end method
